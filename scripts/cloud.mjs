#!/usr/bin/env node
/*
 * cloud - the source of main with the SQL of ABAP Cloud.
 *
 * main is written for NetWeaver 7.02: its SELECTs have host variables
 * without @ and INTO before WHERE, which ABAP Cloud refuses - and 7.02 does
 * not know the strict form. The branch `cloud` is main with nothing changed
 * but that: `abaplint --fix` with .github/abaplint/sql_cloud.jsonc escapes
 * every host variable and puts INTO last, then the copy is linted as ABAP
 * Cloud (.github/abaplint/abap_cloud.jsonc).
 *
 *   node scripts/cloud.mjs           a copy in a temporary folder, linted
 *                                    and thrown away (npm run check:cloud)
 *   node scripts/cloud.mjs --write   src/ itself - for the workflow that
 *                                    pushes the branch `cloud`; never commit
 *                                    the result to main
 */
import { spawnSync } from 'node:child_process';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const FIX = '.github/abaplint/sql_cloud.jsonc';
const LINT = '.github/abaplint/abap_cloud.jsonc';
const abaplint = path.join(ROOT, 'node_modules', '.bin', 'abaplint');
if (!fs.existsSync(abaplint)) {
  console.error('cloud: abaplint is not installed - run npm ci first');
  process.exit(2);
}

const write = process.argv.includes('--write');
const dir = write ? ROOT : fs.mkdtempSync(path.join(os.tmpdir(), 'pdf-forms-cloud-'));
let status = 1;
try {
  if (!write) {
    fs.cpSync(path.join(ROOT, 'src'), path.join(dir, 'src'), { recursive: true });
    for (const config of [FIX, LINT]) fs.cpSync(path.join(ROOT, config), path.join(dir, config));
  }
  const run = (args) => spawnSync(abaplint, args, { cwd: dir, encoding: 'utf8', maxBuffer: 1 << 28 });
  run(['--fix', FIX]);
  // the fix leaves a blank where it took INTO away
  for (const file of fs.readdirSync(path.join(dir, 'src'))) {
    if (!file.endsWith('.abap')) continue;
    const full = path.join(dir, 'src', file);
    const text = fs.readFileSync(full, 'utf8');
    const clean = text.replace(/[ \t]+$/gm, '');
    if (clean !== text) fs.writeFileSync(full, clean);
  }
  const lint = run([LINT]);
  process.stdout.write(`${lint.stdout}${lint.stderr}`.split('\n').filter((l) => /\[E\]|\[W\]|issue\(s\) found/.test(l)).join('\n') + '\n');
  status = lint.status ?? 1;
} finally {
  if (!write) fs.rmSync(dir, { recursive: true, force: true });
}
if (status !== 0) console.error('cloud: the source with the SQL of ABAP Cloud does not lint as ABAP Cloud - see above');
process.exit(status === 0 ? 0 : 1);
