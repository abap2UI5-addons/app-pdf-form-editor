# AGENTS.md

Single source of truth for agents working on this repository: the PDF form editor, an
[abap2UI5](https://github.com/abap2UI5/abap2UI5) addon.

Everything is in English: code, comments, commit messages, documentation.

## What this repository is

| Path | Contents |
| --- | --- |
| `src/z2ui5_cl_pdf_editor` | **The editor - the one class written here.** An abap2UI5 app with its ABAP Unit tests |
| `src/z2ui5_cl_pdf*`, `src/z2ui5_if_pdf_font` | The PDF engine and the form renderer - **copies from abap-util, see below** |
| `src/z2ui5_cl_pdf_db`, `src/z2ui5_t_pdf_91` | The key-value store the forms are saved in - a copy |
| `src/z2ui5_cl_pdf_context`, `src/z2ui5_cx_pdf_error` | The utility context, trimmed, and its exception - copies |
| `scripts/vendor-abap-util.py` | Writes all the copies from an abap-util checkout |
| `.github/abap-util.json` | Names every copy and its master for abap-util's `sync-check` |

## The copies of abap-util

abapGit has no dependency management, so the engine is vendored: every class except the editor is
a renamed copy of a class of [abap-util](https://github.com/abap-util/abap-util), the master
catalog. `z2ui5_cl_pdf_context` is the copy of `zabaputil_cl_util_context` **trimmed to the
methods the other classes here call**, with the private helpers, types and attributes those need.

1. **Do not edit a copy by hand to improve it.** A fix belongs in abap-util
   (`src/pdf/`, `src/zabaputil_cl_util_*`), then the copies are written again:
   `python3 scripts/vendor-abap-util.py ../abap-util .` - it renames, trims the context class to
   the closure of what the copies and the editor need (the list `NEED` in the script names the
   editor's own calls) and leaves the test includes behind: the tests of the engine run in
   abap-util.
2. After a refresh, set `commit` in `.github/abap-util.json` to the abap-util commit the copies
   were taken from, and run the checks.
3. `abaplint.jsonc` exempts the three utility copies (`_context`, `_error`, `_db`) from four
   rules the master does not follow. Do not widen that list for the editor.

## Build & verify

```bash
npm ci
npm run check        # abaplint: Standard ABAP, ABAP Cloud, the 7.02 downport - and the abap2UI5 linter
npm run test:unit    # the ABAP Unit tests in the transpiled abap2UI5 backend
npm run fix          # the linter's mechanical corrections (the layout of a view chain)
```

All of it runs without an SAP system; abaplint clones the framework at the release tag
`abaplint.jsonc` pins. A green run proves that the code parses, lints, downports and runs under
the transpiler - not that a system activates it. Say which checks ran.

## The static site

`web/` is a project of its own (its own `package.json` and lockfile) that builds the editor
for GitHub Pages - the recipe of `abap2UI5/browser-demo` with this repository in the place of
the samples. `scripts/transpile.mjs` copies `src/` to `web/src` and transpiles it together with
the framework of `@abap2ui5/node-runtime`; webpack bundles the result with `app/web.mjs`, which
boots the backend in the browser and routes the page's requests into it.

- The runtime, the transpiler and Playwright are pinned exactly in `web/package.json`; the
  runtime names the transpiler version it needs, and `transpile.mjs` refuses another one.
- `app/zlib-shim.mjs` answers the `zlib` calls of open-abap's `cl_abap_gzip` (the PDF writer
  compresses its streams) with pako, `app/crypto-shim.mjs` the hash of every roundtrip.
- From abap2UI5 1.151 on the frontend loads its bundles with a script element
  (`?z2ui5-bundle=...`); `web.mjs` answers those from the backend through the `src` property.
  A framework release that changes how the page loads its frontend shows up in
  `npm test` (`scripts/smoke.mjs`), which is why the workflow runs it before it publishes.
- `web/src`, `web/output`, `web/deps` and `web/build` are written by the build and ignored.

## The editor

- One class implementing `z2ui5_if_app`, built with `z2ui5_cl_ui5_view_builder`. The rules for an
  abap2UI5 app are the framework's guide,
  [building-apps.md](https://github.com/abap2UI5/abap2UI5/blob/main/docs/agents/building-apps.md).
- **PUBLIC is bound data only.** The form itself (`mt_element`) is PROTECTED; the properties on
  screen are the flat structure `ms_edit`, copied out of the selected element (`edit_load`) and
  back into it at the start of every event (`edit_store`), so nothing typed is lost when another
  element is selected.
- **Which properties show is decided in ABAP** (`ms_show`, set in `edit_load`) and bound to
  `visible` - no expression in the view.
- **A bound number is declared `TYPE p LENGTH 8 DECIMALS 2` in place**, not through an alias of
  another class: the linter reads the declaration to know that a `StepInput` gets a number.
- **The preview is an iframe in a `core:HTML` control**, its source the file as a data URI. Not
  `sap.m.PDFViewer`: on UI5 1.154 its URL check refuses a data URI and the frame stays empty
  (measured in a browser against the transpiled backend).
- **The data class is created once per roundtrip, never kept**: `data_sample` asks
  `z2ui5_cl_pdf_form=>data_sample` for an instance (it refuses a class without
  `z2ui5_if_pdf_data` before anything is created), `field_list` and `preview` both use it, and
  no reference to it is an attribute - the draft could not carry one.
- **An object named in a text literal is a rename trap.** The sample form takes the name of the
  demo data class from a reference typed with it (`rtti_get_ref_type_name`), so a renamed
  installation names its own class.
- The test that saves and loads writes the database and commits: it is a test class of its own
  with `RISK LEVEL DANGEROUS`.
