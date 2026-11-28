/*
 * The framework of the site: @abap2ui5/node-runtime packed from abap2UI5
 * main at the commit ../.github/upstream.json pins - the npm package holds
 * releases only, and the controls of custom-controls are served by main
 * (?z2ui5-bundle=cci). The checkout is built and packed the way abap2UI5
 * packs a release (npm run pack:node-runtime), and the tarball is installed
 * over the release package.json names, without saving.
 *
 *   node scripts/runtime.mjs        after npm ci, before npm run build
 */
import { execFileSync } from "node:child_process";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";
import { fileURLToPath } from "node:url";
import { builtFramework, PINS, DEPS } from "../../scripts/upstream.mjs";

const WEB = fileURLToPath(new URL("../", import.meta.url));
const commit = PINS.abap2UI5.commit;
const require = createRequire(path.join(WEB, "package.json"));

let installed = "";
try {
  installed = require("@abap2ui5/node-runtime/package.json").abap2ui5?.commit || "";
} catch {
  installed = "";
}
if (installed === commit) {
  console.log(`runtime: @abap2ui5/node-runtime of abap2UI5 @ ${commit} is installed`);
  process.exit(0);
}

const framework = builtFramework();
const out = path.join(DEPS, `node-runtime-${commit}`);
if (!fs.existsSync(out) || !fs.readdirSync(out).some((f) => f.endsWith(".tgz"))) {
  execFileSync("npm", ["run", "pack:node-runtime", "--", "--out", out], { cwd: framework, stdio: "inherit" });
}
const tarball = fs.readdirSync(out).find((f) => f.endsWith(".tgz"));
execFileSync("npm", ["install", "--no-save", "--no-audit", "--no-fund", path.join(out, tarball)], {
  cwd: WEB,
  stdio: "inherit",
});
console.log(`runtime: @abap2ui5/node-runtime of abap2UI5 @ ${commit} installed from ${tarball}`);
