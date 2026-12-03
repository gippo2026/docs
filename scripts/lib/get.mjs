// Read a dotted key from a JSON state file. Usage: node get.mjs <file> <key...>
import fs from 'node:fs';
const [file, ...keys] = process.argv.slice(2);
if (!file || keys.length === 0) {
  console.error('usage: node get.mjs <file> <key...>');
  process.exit(2);
}
let value = JSON.parse(fs.readFileSync(file, 'utf8'));
for (const key of keys.flatMap((k) => k.split('.'))) {
  if (value == null || !(key in value)) {
    console.error(`missing key: ${keys.join('.')}`);
    process.exit(1);
  }
  value = value[key];
}
console.log(typeof value === 'object' ? JSON.stringify(value) : String(value));
