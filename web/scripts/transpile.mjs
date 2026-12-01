/*
 * The transpile: abap2UI5 and this addon into ./output, in one run.
 *
 *   node scripts/transpile.mjs
 *
 * The recipe of abap2UI5/browser-demo with the addon as "your own apps":
 * the framework comes as the npm package @abap2ui5/node-runtime (its ABAP,
 * downported, the commits of open-abap-core and express-icf-shim it was
 * built against, and the transpile itself) - here the one scripts/runtime.mjs
 * packed from abap2UI5 main. This file
 *
 *   1. copies ../src to ./src - the transpiler reads every folder relative
 *      to the project, and the project is this folder - the classes of
 *      custom-controls that serve PdfDesigner to ./src/cci, and the abap-util
 *      classes of abap-pdf the editor builds on (the PDF classes, their
 *      context class and exception) to ./src/pdf
 *   2. checks out the two libraries at the commits the package records,
 *      once, under ./deps
 *   3. runs the transpiler the package names on the package's own config
 *
 * The addon goes in as it is written: the transpiler reads modern ABAP.
 */
import fs from "node:fs";
import path from "node:path";
import {createRequire} from "node:module";
import {fileURLToPath, pathToFileURL} from "node:url";
import {checkout, CONTROL_CLASSES, PINS, pdfClasses} from "../../scripts/upstream.mjs";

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

// The canvas of an absolute form is PdfDesigner of custom-controls, which
// the framework serves as ?z2ui5-bundle=cci by calling z2ui5_cl_cci_bundle.
// Its classes go into the transpile: the two the editor names, the facade
// and the control modules. The library classes behind them are 14 MB of
// literals - in the bundle they would be twice that - so each goes in as an
// empty one, and the one library the canvas needs, lib/pdfme.js, is written
// next to the page from the literals of its classes (cci/lib/pdfme.js);
// app/web.mjs sends the browser there.
const CCI = path.join(ABAP, "cci");
const CCI_STATIC = path.join(ROOT, "cci");
{
  const controls = path.join(checkout("custom-controls"), "src");
  fs.mkdirSync(CCI, {recursive: true});
  for (const name of CONTROL_CLASSES) {
    for (const ext of ["clas.abap", "clas.xml"]) fs.copyFileSync(path.join(controls, `${name}.${ext}`), path.join(CCI, `${name}.${ext}`));
  }
  const generated = path.join(controls, "01");
  for (const name of ["z2ui5_cl_cci_bundle", "z2ui5_cl_cci_bundle_cc"]) {
    for (const ext of ["clas.abap", "clas.xml"]) fs.copyFileSync(path.join(generated, `${name}.${ext}`), path.join(CCI, `${name}.${ext}`));
  }
  const libraries = fs.readdirSync(generated).filter((f) => /^z2ui5_cl_cci_lib_\w+\.clas\.abap$/.test(f)).sort();
  for (const file of libraries) {
    const name = file.replace(".clas.abap", "");
    fs.writeFileSync(path.join(CCI, file), [
      `CLASS ${name} DEFINITION PUBLIC FINAL CREATE PUBLIC.`,
      "  PUBLIC SECTION.",
      "    CLASS-METHODS get RETURNING VALUE(result) TYPE string.",
      "ENDCLASS.",
      `CLASS ${name} IMPLEMENTATION.`,
      "  METHOD get.",
      "  ENDMETHOD.",
      "ENDCLASS.",
      "",
    ].join("\n"));
    fs.copyFileSync(path.join(generated, `${name}.clas.xml`), path.join(CCI, `${name}.clas.xml`));
  }

  // lib/pdfme.js: the classes of the file in the order the facade joins them
  const {abapMethodResult} = await import(pathToFileURL(path.join(controls, "..", "tools", "abap-text.mjs")).href);
  const part = (file) => Number(/_(\d+)\.clas\.abap$/.exec(file)?.[1] ?? 1);
  const pdfme = libraries.filter((f) => /^z2ui5_cl_cci_lib_pdfme(_\d+)?\.clas\.abap$/.test(f)).sort((a, b) => part(a) - part(b));
  const text = pdfme.map((f) => abapMethodResult(fs.readFileSync(path.join(generated, f), "utf8"), "get")).join("");
  fs.rmSync(CCI_STATIC, {recursive: true, force: true});
  fs.mkdirSync(path.join(CCI_STATIC, "lib"), {recursive: true});
  fs.writeFileSync(path.join(CCI_STATIC, "lib", "pdfme.js"), text);
  console.log(`transpile: custom-controls @ ${PINS["custom-controls"].commit}: ${CONTROL_CLASSES.length + 2} classes, ` +
    `${libraries.length} library classes as empty ones, lib/pdfme.js ${(text.length / 1e6).toFixed(1)} MB next to the page`);
}

// The PDF classes, their context class and exception are abap-pdf's, without
// their tests.
{
  const pdf = pdfClasses();
  fs.cpSync(pdf, path.join(ABAP, "pdf"), {recursive: true});
  console.log(`transpile: abap-pdf @ ${PINS["abap-pdf"].commit}: ${fs.readdirSync(pdf).length} files of src`);
}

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

// The framework has to be the one .github/upstream.json pins, not the
// release package.json names: a release does not serve the controls of
// custom-controls (?z2ui5-bundle=cci), and its frontend then asks for the
// canvas by a resource path nothing answers - a site that builds, boots and
// has no canvas. `npm run build` installs it first (scripts/runtime.mjs).
if (built.commit !== PINS.abap2UI5.commit) {
  fail(`${RUNTIME} ${manifest.version} is abap2UI5 @ ${built.commit || "a release"}, .github/upstream.json pins ` +
    `${PINS.abap2UI5.commit} - run \`node scripts/runtime.mjs\` (or \`npm run build\`, which does)`);
}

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
