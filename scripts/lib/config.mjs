// Merge the two MCP servers and the Ponytail plugin into an existing opencode.json.
// Other MCP servers, plugins and config keys are preserved.
// Usage: node config.mjs <configPath> <chromeBin> <depsLib> <logFile>
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '../..');
const [configPath, chromeBin, depsLib, logFile] = process.argv.slice(2);
if (!configPath || !chromeBin || !depsLib || !logFile) {
  console.error('usage: node config.mjs <configPath> <chromeBin> <depsLib> <logFile>');
  process.exit(2);
}
const stack = JSON.parse(fs.readFileSync(path.join(root, 'state/stack.json'), 'utf8'));
let cfg = {};
if (fs.existsSync(configPath)) cfg = JSON.parse(fs.readFileSync(configPath, 'utf8'));
cfg.$schema ??= 'https://opencode.ai/v2/opencode.json';
cfg.mcp ??= {};
cfg.mcp.servers ??= {};

const cd = structuredClone(stack.mcp['chrome-devtools']);
cd.command = cd.command.map((arg) =>
  arg.startsWith('--executable-path=') ? `--executable-path=${chromeBin}`
    : arg.startsWith('--log-file=') ? `--log-file=${logFile}`
      : arg);
cd.environment.LD_LIBRARY_PATH = depsLib;
cfg.mcp.servers['chrome-devtools'] = cd;
cfg.mcp.servers.shadcn = structuredClone(stack.mcp.shadcn);
cfg.plugins = [...new Set([...(cfg.plugins ?? []), '@dietrichgebert/ponytail'])];

fs.mkdirSync(path.dirname(configPath), { recursive: true });
fs.writeFileSync(configPath, JSON.stringify(cfg, null, 2) + '\n');
console.log(`config: merged chrome-devtools, shadcn and ponytail into ${configPath}`);
