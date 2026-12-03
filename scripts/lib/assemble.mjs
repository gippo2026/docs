// Idempotent skill installer: copies the 15 managed design skills and applies
// the documented patches. Source paths come from state/stack.json via setup.sh.
import fs from 'node:fs';
import path from 'node:path';

const SRC = process.env.SETUP_SRC;
const DST = process.env.SETUP_DST;
const TPL = process.env.SETUP_TEMPLATES;
const ABS = path.join(DST, 'impeccable');
if (!SRC || !DST || !TPL) throw new Error('SETUP_SRC, SETUP_DST and SETUP_TEMPLATES are required');

const KREHEL = [
  'better-interface', 'better-accessibility', 'better-colors', 'better-layout',
  'better-motion', 'better-typography', 'better-ui', 'better-writing',
  'interface-review', 'state-machine', 'break',
];
const MANAGED = ['hallmark', 'impeccable', 'frontend-design', 'design-toolkit', ...KREHEL];

fs.mkdirSync(DST, { recursive: true });
for (const id of MANAGED) fs.rmSync(path.join(DST, id), { recursive: true, force: true });
const copy = (from, to) => fs.cpSync(path.join(SRC, from), path.join(DST, to), { recursive: true });

copy('hallmark/skills/hallmark', 'hallmark');
copy('impeccable/.opencode/skills/impeccable', 'impeccable');
for (const id of KREHEL) copy(`krehel/skills/${id}`, id);
copy('anthropic/skills/frontend-design', 'frontend-design');

// design-toolkit is a custom skill: our instructions + the MIT dataset (data only).
fs.mkdirSync(path.join(DST, 'design-toolkit'), { recursive: true });
fs.cpSync(path.join(TPL, 'design-toolkit'), path.join(DST, 'design-toolkit'), { recursive: true });
copy('uipro/cli/assets/data', 'design-toolkit/reference/catalog/data');
copy('uipro/cli/assets/scripts', 'design-toolkit/reference/catalog/scripts');
fs.copyFileSync(path.join(SRC, 'uipro/LICENSE'), path.join(DST, 'design-toolkit/reference/catalog/LICENSE'));

const walk = (dir, fn) => {
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    const p = path.join(dir, entry.name);
    if (entry.isDirectory()) walk(p, fn);
    else fn(p);
  }
};

// Impeccable assumes a project-local path; point it at the global install.
let hits = 0;
let files = 0;
walk(path.join(DST, 'impeccable'), (f) => {
  const before = fs.readFileSync(f, 'utf8');
  const after = before.replace(/\.opencode\/skills\/impeccable/g, ABS);
  if (after !== before) {
    hits += (before.match(/\.opencode\/skills\/impeccable/g) || []).length;
    files++;
    fs.writeFileSync(f, after);
  }
});

// Narrow the trigger so impeccable stops competing with hallmark and better-interface.
const imp = path.join(DST, 'impeccable', 'SKILL.md');
let text = fs.readFileSync(imp, 'utf8');
const narrow = 'description: "Audit, critique, polish, harden and verify an EXISTING UI, including DESIGN.md capture and the deterministic `detect` command. For NEW pages use hallmark; for read-only, multi-domain reviews use better-interface. Not for greenfield design or backend-only tasks."';
text = text.replace(/^description: .*$/m, narrow);
fs.writeFileSync(imp, text);

// Archived `variant` must never be recommended by live skills.
const repoints = [
  ['break/SKILL.md', 'exploring design alternatives is `variant`;', 'exploring design alternatives is owned by hallmark and impeccable;'],
  ['break/SKILL.md', 'Where `variant` insists on the real page, this skill isolates on purpose.', 'Where ordinary design exploration insists on the real page, this skill isolates on purpose.'],
  ['state-machine/SKILL.md', 'exploring alternative designs is `variant`', 'exploring alternative designs is owned by hallmark and impeccable'],
];
for (const [file, from, to] of repoints) {
  const p = path.join(DST, file);
  const before = fs.readFileSync(p, 'utf8');
  if (before.includes(from)) fs.writeFileSync(p, before.replace(from, to));
  else if (!before.includes(to)) throw new Error(`variant repoint missing in ${file}`);
}

const installed = fs.readdirSync(DST).filter((id) => fs.existsSync(path.join(DST, id, 'SKILL.md')));
console.log(`assemble: ${installed.length} managed skills (${hits} path refs patched in ${files} files on this run)`);
