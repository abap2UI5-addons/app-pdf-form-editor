# AGENTS.md

Single source of truth for agents working on this repository: the PDF form editor, an
[abap2UI5](https://github.com/abap2UI5/abap2UI5) addon.

Everything is in English: code, comments, commit messages, documentation.

## What this repository is

| Path | Contents |
| --- | --- |
| `src/z2ui5_cl_pdf_editor` | **The editor - the one class written here.** An abap2UI5 app with its ABAP Unit tests |
| `src/z2ui5_cl_pdf*`, `src/z2ui5_if_pdf_font` | The PDF engine and the form renderer - **copies from abap-util, see below** |
| `src/z2ui5_cl_pdf_context`, `src/z2ui5_cx_pdf_error` | The utility context, trimmed, and its exception - copies |
| `src/z2ui5_cl_pdf_source` | The class of a form as source code - written here, no copy, with its ABAP Unit tests |
| `src/z2ui5_cl_pdf_samples` | The forms the editor starts from, each with the definition of its class - written here, with tests |
| `src/z2ui5_cl_pdf_designer` | Adds the canvas control to a view - written here, no copy |
| `app/webapp/pdf/Designer.js` | **The canvas control**, `z2ui5_ccc.pdf.Designer`: pdfme's Designer between the rows of a form and the user |
| `src/01/` | **Generated**: the BSP `Z2UI5_CCC` with the control and the pdfme bundle, and its ICF nodes |
| `tools/` | `build-pdfme.mjs` (pdfme as one UI5 module), `app2bsp.mjs` and `wrap-lines.mjs` (both from abap2UI5-addons/custom-controls), `designer.test.mjs` |
| `web/` | The editor as a static site, a project of its own |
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
3. `abaplint.jsonc` exempts the two utility copies (`_context`, `_error`) from the rules the
   master does not follow, and the demo class from `unused_variables` (its public attributes
   are what a form prints; nothing in the class reads them). Do not widen that list for the
   editor.

## Build & verify

```bash
npm ci
npm run check        # abaplint: Standard ABAP, ABAP Cloud, the 7.02 downport - and the abap2UI5 linter
npm run test:unit    # the ABAP Unit tests in the transpiled abap2UI5 backend
npm run fix          # the linter's mechanical corrections (the layout of a view chain)
npm run build:bsp    # regenerate src/01 after a change under app/webapp or of the pdfme version
```

All of it runs without an SAP system; abaplint clones the framework at the release tag
`abaplint.jsonc` pins. A green run proves that the code parses, lints, downports and runs under
the transpiler - not that a system activates it. Say which checks ran.

## The designer control

`app/webapp/pdf/Designer.js` is the only JavaScript written here. It knows two descriptions of
a page - the rows of `z2ui5_cl_pdf_editor=>ty_s_design` and the template of pdfme - and its
two plain functions `toTemplate( )` and `toRows( )` are everything that is decided in it.

- **`src/01` is generated - change `app/webapp` or the pinned versions, then `npm run
  build:bsp`, and commit what it writes.** The job `bsp` of CI regenerates it and fails on a
  diff. `app/webapp/pdf/pdfme.js` is the intermediate file and ignored.
- **A row keeps what the user did not change.** `toRows( )` compares what an element says now
  with what it said when it was made of the row, field by field (and column by column), and
  takes over the differences only: a size left to the default, a column that shares the rest
  of the width, a name the row does not have stay as ABAP wrote them. Without this every drag
  would rewrite the whole form with the canvas's defaults.
- **`ID` is the position of the element in `mt_element`** when the rows were built
  (`design_load`); `design_store` finds the element by it and keeps what a row does not carry
  (the bytes of an image). A row drawn on the canvas has no id. The canvas keeps its own key
  (`zkey`, the position of the row) in the template for the same purpose.
- **The editor takes the canvas's rows over before every event**, not only on `DESIGN`: a
  button pressed in the 300 ms before the control raises its event must not lose a drag. For
  the same reason `edit_store` writes only the properties that differ from what was put on
  screen (`ms_edit_sent`) - otherwise the stale position in the property pane would put a
  dragged element back.
- **A BSP page gives back its lines without the blanks at their end.** `build-pdfme.mjs`
  refuses a bundle with a line that ends in one, rewrites the three template literals that had
  one, turns regular expressions longer than a line into `new RegExp( )`, and proves with the
  token stream that the wrapped file reads as the bundle does. `web/` serves the committed
  pages with the padding removed, as a system would.
- **The abap2UI5 linter does not see the canvas**: its render gate cannot load a control from a
  BSP, and `z2ui5_cl_pdf_designer=>render( )` is a call it does not follow. The canvas is
  checked by `npm run check:js` and by the browser smoke of `web/`.
- **An image travels as a data URI** (`IMAGE` of the row); the grey square of an image that
  takes its bytes from the data is no picture and never comes back as one. A barcode shows its
  text with the sample values (`values`) in it, and its text goes back only when the user typed
  another one on the canvas - the placeholders stay.
- The same control lives on as `z2ui5_cci.cc.PdfDesigner` in abap2UI5-addons/custom-controls,
  served out of ABAP classes instead of a BSP: a change here belongs there as well.
- The licence notices of the bundle are written to `THIRD_PARTY_LICENSES.txt` by the build.

## The draft in the browser

`draft_store( )` puts the class as `Export` shows it into the local storage of the browser
after every event that changes something (the frontend action `STORE_DATA`), and the control
`z2ui5.cc.Storage` reads it back - **on the first view only**. A view drawn again would read
the storage before the draft the same event just stored has arrived, and the event `DRAFT`
would put the form of the event before back. `draft_restore( )` opens a draft that is a form
and differs from what is on screen.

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
- The designer control is copied from the committed BSP pages (`src/01`) to
  `build/z2ui5_ccc/pdf/`, and `web.mjs` rewrites the resource root the frontend bundle names
  (`/sap/bc/ui5_ui5/sap/z2ui5_ccc`) to that folder. The custom controls bundle the frontend
  asks for next to its own (`?z2ui5-bundle=cc`, by the blob URL of the running script) is
  answered from the backend like the frontend bundle.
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
- **A form is a class, and the editor stores nothing.** There is no table and no test with a
  risk level. Do not bring a store back for convenience: that a form is a repository object is
  the point.
- **The definition of the class is the model, as source** (`mv_definition`, in a
  `sap.ui.codeeditor.CodeEditor`; taken over when the editor loses the focus, event `MODEL`).
  Everything is read from it on every roundtrip (`refresh`): the name of the class, the fields
  (`z2ui5_cl_pdf_source=>fields`) and the data of the preview (`sample_data` - a structure made
  with RTTI from the declarations and filled by `z2ui5_cl_pdf_form=>sample`). **The editor
  never creates a class**: there is no `Open`, no instance, nothing a typed name could start.
- **`Import`** (event `PASTE`) takes the source of a class: its definition part becomes
  `mv_definition`, its implementation is kept in `mv_implementation`. **`Export`** (event
  `CODE`) shows `code( )` - the definition as it is on screen and behind it that
  implementation with the form in its `get( )` (`with_form`; the first line of the method,
  and so the interface as the class names it, stays), or a new implementation - and `call( )`,
  the statements that print it. Without a class in the editor `class_of_form` makes one for
  the fields the form names.
- **The left pane is one of three** (`mv_tab`: `CLASS`, `ELEMENTS`, `FIELDS`), built by
  `view_display` - not an `IconTabBar`, whose header laid itself over the other panes of the
  splitter. A list that is not on screen is not in the model: a test that reads `/MT_LIST` or
  `/MT_FIELD` switches the tab first (`setup` starts on `ELEMENTS`).
- **A sample is a source, not a class** (`z2ui5_cl_pdf_samples`): the definition as text and
  the form as data. Its tests hold a form to its class - every placeholder a declared field,
  every table a declared table - so a sample cannot drift from its model.
- **No functional method with a CHANGING or EXPORTING parameter** - it does not compile
  before 7.40, and neither abaplint nor the downport says so (`type_of`).
- **`z2ui5_cl_pdf_source` reads declarations, not ABAP.** It cuts the public section into
  statements (a period or a quotation mark inside a literal does not count, a chain is its
  parts) and knows `DATA`, `TYPES`, `BEGIN OF`, `END OF`, `TABLE OF`, `REF TO`. Everything
  else - a data element, a type of another class, `INCLUDE TYPE` - is a value or is skipped.
  Widen it with a test in its test class, not with a parser.
- **The text of a form is written and read by `z2ui5_cl_pdf_form`, not here** - and there with
  string handling of its own, because the identity transformation behaves differently on a
  system and in the transpiled runtime. The editor only wraps it into ABAP source.
