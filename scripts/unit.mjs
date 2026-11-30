/*
 * The ABAP Unit tests of the editor in the transpiled backend of abap2UI5
 * main (scripts/upstream.mjs), with the classes of custom-controls the
 * editor names and the abap-util copies of ui-toolkit deployed next to it -
 * no SAP system.
 *
 *   node scripts/unit.mjs
 *
 * The runner is abap2ui5-unit of @abap2ui5/mcp-server; --home hands it the
 * built framework instead of a release.
 */
import { spawnSync } from "node:child_process";
import { builtFramework, controlClasses, toolkitClasses, ROOT } from "./upstream.mjs";

const framework = builtFramework();
const classes = controlClasses();
const toolkit = toolkitClasses();
const result = spawnSync(
  "npx",
  ["--yes", "-p", "@abap2ui5/mcp-server", "abap2ui5-unit", "src", classes, toolkit, "--home", framework],
  { cwd: ROOT, stdio: "inherit" },
);
process.exit(result.status ?? 1);
