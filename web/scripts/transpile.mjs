/*
 * The transpile: abap2UI5 and this addon into ./output, in one run.
 *
 *   node scripts/transpile.mjs
 *
 * The recipe of abap2UI5/browser-demo with the addon as "your own apps":
 * the framework comes as the npm package @abap2ui5/node-runtime (its ABAP of
 * one release, downported, the commits of open-abap-core and express-icf-shim
 * it was built against, and the transpile itself). This file
 *
 *   1. copies ../src to ./src - the transpiler reads every folder relative
 *      to the project, and the project is this folder
 *   2. checks out the two libraries at the commits the package records,
 *      once, under ./deps
 *   3. runs the transpiler the package names on the package's own config
 *
 * The addon goes in as it is written: the transpiler reads modern ABAP.
 */
import fs from "node:fs";
import path from "node:path";
import {createRequire} from "node:module";
import {fileURLToPath} from "node:url";

const ROOT = fileURLToPath(new URL("../", import.meta.url));
const RUNTIME = "@abap2ui5/node-runtime";
const SOURCE = path.join(ROOT, "..", "src");
const ABAP = path.join(ROOT, "src");
const OUTPUT = path.join(ROOT, "output");

// abap2UI5's src/99 is its frozen legacy package; nothing the framework
// proper or this addon uses lives there, except the one interface
// z2ui5_cl_ui5_user_exit still names. Leaving the rest out is a sixth of the
// bundle. The transpile checks the syntax of everything it reads, so a class
// that needs more of src/99 fails the build by name.
const LEGACY = "[\\\\/]downport[\\\\/]99[\\\\/](?!package\\.devc\\.xml$|z2ui5_if_exit\\.)";

function fail(message) {
  console.error(`transpile: ${message}`);
  process.exit(1);
}

if (!fs.existsSync(SOURCE)) fail(`${SOURCE} does not exist`);
fs.rmSync(ABAP, {recursive: true, force: true});
fs.cpSync(SOURCE, ABAP, {recursive: true});
fs.rmSync(OUTPUT, {recursive: true, force: true});

const require = createRequire(path.join(ROOT, "package.json"));
let manifest;
try {
  manifest = require(`${RUNTIME}/package.json`);
} catch {
  fail(`${RUNTIME} is not installed - run \`npm ci\` first`);
}
const built = manifest.abap2ui5 || {};
const {transpile, transpileConfig, ensureCheckout, OPEN_ABAP_CORE_URL, EXPRESS_ICF_SHIM_URL} =
  await import(`${RUNTIME}/setup/transpile.mjs`);
console.log(`transpile: ${RUNTIME} ${manifest.version} (abap2UI5 @ ${built.commit}, transpiler ${built.transpiler})`);

// The transpiled output runs on @abaplint/runtime, and the package pins the
// one its transpiler belongs to. output/init.mjs imports it from this
// project's node_modules - another copy there would be the one the bundle
// carries.
const wanted = manifest.dependencies["@abaplint/runtime"];
const found = require("@abaplint/runtime/package.json").version;
if (found !== wanted) fail(`@abaplint/runtime ${found} is installed, ${RUNTIME} ${manifest.version} pins ${wanted}`);

const libs = {};
for (const library of [
  {name: "open-abap-core", url: OPEN_ABAP_CORE_URL, recorded: "openAbapCore"},
  {name: "express-icf-shim", url: EXPRESS_ICF_SHIM_URL, recorded: "expressIcfShim"},
]) {
  const commit = built[library.recorded];
  if (!commit) fail(`${RUNTIME} ${manifest.version} does not record abap2ui5.${library.recorded}`);
  const dir = path.join(ROOT, "deps", `${library.name}-${commit}`);
  try {
    libs[library.name] = ensureCheckout({dir, commit, library, log: (line) => console.log(line)});
  } catch (e) {
    const why = e.cause?.stderr?.toString().trim() || e.cause?.message || e.message;
    fail(`${library.name} @ ${commit} could not be checked out into ${path.relative(ROOT, dir)} (${why})`);
  }
}

try {
  const config = transpileConfig({
    cwd: ROOT,
    abap: ABAP,
    output: OUTPUT,
    core: libs["open-abap-core"],
    shim: libs["express-icf-shim"],
    unitTests: false,
  });
  config.exclude_filter = [LEGACY];
  const configFile = path.join(ROOT, "abap_transpile.run.json");
  fs.writeFileSync(configFile, JSON.stringify(config, null, 2) + "\n");
  transpile({cwd: ROOT, config: path.relative(ROOT, configFile), log: (line) => console.log(line)});
} catch (e) {
  fail(e.message);
}
