/*
 * The three repositories the editor runs on, at the commits
 * .github/upstream.json pins:
 *
 *   abap2UI5         main - the framework that serves the controls of
 *                    custom-controls as ?z2ui5-bundle=cci, in no release
 *                    yet. A checkout of its own, built the way its CI
 *                    builds it (downport, transpile), for the unit tests
 *                    and for the node-runtime package of the static site
 *   custom-controls  PdfDesigner, the canvas of an absolute form: its
 *                    classes, and the generated ones that serve it
 *   ui-toolkit       the copies of abap-util the editor builds on
 *                    (src/00): the PDF classes z2ui5_cl_utk_pdf*, the
 *                    context class and the exception
 *
 * Everything lands under .deps/ (ignored by git), a folder per commit, and
 * is made once. abaplint.jsonc follows main itself; bump the commits here
 * when a change on main is wanted, and nothing else moves by itself.
 */
import { execFileSync } from "node:child_process";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

export const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
export const DEPS = path.join(ROOT, ".deps");
export const PINS = JSON.parse(fs.readFileSync(path.join(ROOT, ".github", "upstream.json"), "utf8"));

// the classes of custom-controls the editor names
export const CONTROL_CLASSES = ["z2ui5_cl_cci", "z2ui5_cl_cci_pdf_designer"];

const run = (cmd, args, cwd, env = {}) =>
  execFileSync(cmd, args, { cwd, stdio: "inherit", env: { ...process.env, ...env } });

/** A checkout of a pinned repository: .deps/<name>-<commit>, made once. */
export function checkout(name) {
  const { url, commit } = PINS[name];
  const dir = path.join(DEPS, `${name}-${commit}`);
  if (fs.existsSync(path.join(dir, ".git"))) return dir;
  fs.mkdirSync(dir, { recursive: true });
  run("git", ["init", "-q"], dir);
  run("git", ["fetch", "-q", "--depth", "1", url, commit], dir);
  run("git", ["checkout", "-q", "--detach", "FETCH_HEAD"], dir);
  return dir;
}

/** abap2UI5 at its pin, downported and transpiled: what `--home` of the unit
 *  runner takes, and what pack:node-runtime packs. */
export function builtFramework() {
  const dir = checkout("abap2UI5");
  if (fs.existsSync(path.join(dir, "node", "output", "init.mjs"))) return dir;
  const env = { PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD: "1" };
  run("npm", ["ci", "--no-audit", "--no-fund"], dir, env);
  run("npm", ["run", "downport"], dir, env);
  run("npm", ["run", "auto_transpile"], dir, env);
  return dir;
}

/** The classes of custom-controls the editor names, alone in a folder: what
 *  the unit tests deploy next to the editor. */
export function controlClasses() {
  const source = path.join(checkout("custom-controls"), "src");
  const dir = path.join(DEPS, `cci-classes-${PINS["custom-controls"].commit}`);
  fs.mkdirSync(dir, { recursive: true });
  for (const name of CONTROL_CLASSES) {
    for (const ext of ["clas.abap", "clas.xml"]) {
      fs.copyFileSync(path.join(source, `${name}.${ext}`), path.join(dir, `${name}.${ext}`));
    }
  }
  return dir;
}

/** The abap-util copies of ui-toolkit (its src/00 with the packages below
 *  it), flat in a folder and without their tests - they run in ui-toolkit
 *  and in abap-util: what the unit tests and the static site deploy next
 *  to the editor. */
export function toolkitClasses() {
  const source = path.join(checkout("ui-toolkit"), "src", "00");
  const dir = path.join(DEPS, `utk-classes-${PINS["ui-toolkit"].commit}`);
  fs.rmSync(dir, { recursive: true, force: true });
  fs.mkdirSync(dir, { recursive: true });
  const copy = (from) => {
    for (const entry of fs.readdirSync(from, { withFileTypes: true })) {
      const file = path.join(from, entry.name);
      if (entry.isDirectory()) copy(file);
      else if (/^z2ui5_.*\.(abap|xml)$/.test(entry.name) && !entry.name.endsWith(".testclasses.abap")) {
        let text = fs.readFileSync(file, "utf8");
        if (entry.name.endsWith(".xml")) text = text.replace(/^[ \t]*<WITH_UNIT_TESTS>X<\/WITH_UNIT_TESTS>\r?\n/m, "");
        fs.writeFileSync(path.join(dir, entry.name), text);
      }
    }
  };
  copy(source);
  return dir;
}
