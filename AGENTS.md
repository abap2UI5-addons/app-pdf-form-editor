# AGENTS.md

Single source of truth for agents working on this repository: the PDF form editor, an
[abap2UI5](https://github.com/abap2UI5/abap2UI5) addon.

Everything is in English: code, comments, commit messages, documentation.

## main is Standard ABAP and ABAP Cloud, the branch 702 is generated

**main runs on ABAP Cloud and on Standard ABAP from 7.50 on.** `abaplint.jsonc` lints it at
`v750`, `.github/abaplint/abap_cloud.jsonc` the same source as ABAP Cloud - so the SQL is the
strict one (`@` before a host variable, `INTO` last) and only objects ABAP Cloud releases are
named. The newer syntax (inline declarations, `VALUE #( )`, `NEW`, table expressions) is fine.

- **The branch `702` is main downported to NetWeaver 7.02**, the lowest release abap2UI5 runs
  on. `scripts/downport.mjs` writes it: `abaplint --fix` with `.github/abaplint/abap_702.jsonc`
  (the rule `downport`, which also writes the SQL of 7.02), then what the downport cannot keep
  (an `ASSERT` for the exception of a table expression, no blank at a line end), then the lint
  of the result at `v702`. `npm run check:702` does it to a copy; the workflow `downport.yaml`
  pushes it to `702` on every push to main. **Never commit the downported source to main**, and
  never commit to `702` by hand - it is overwritten.
- What the downport cannot lower fails `check:702`: write main so that it can. **Never
  RETURNING together with EXPORTING or CHANGING** (does not compile before 7.40, the downport
  leaves it) - `mix_returning` refuses it.
- abaplint resolves abap2UI5, custom-controls and abap-pdf from their `main` for main and from
  their branches `702` for the downport: what the editor names must exist in both.

## What this repository is

| Path | Contents |
| --- | --- |
| `src/z2ui5_cl_pdf_editor` | **The editor - the one class written here.** An abap2UI5 app with its ABAP Unit tests |
| `src/z2ui5_cl_pdf_samples` | The forms the editor starts from, each with the definition of its class - written here, with tests |
| `scripts/upstream.mjs`, `.github/upstream.json` | abap2UI5 main, custom-controls and abap-pdf at pinned commits, checked out and built under `.deps/` - for the unit tests and the static site |
| `scripts/unit.mjs` | The unit tests against them |
| `web/` | The editor as a static site, a project of its own |

## The PDF engine comes from abap-pdf

This repository holds the editor and its samples, nothing else. **The PDF engine, the form and
the barcodes are [abap-util/abap-pdf](https://github.com/abap-util/abap-pdf)'s**, installed next
to this addon, and the editor names them directly: `zabaputil_cl_util_pdf*`,
`zabaputil_if_util_pdf_data`, `zabaputil_if_util_pdf_font`. For the few system calls of its
own (`conv_encode_x_base64`, `conv_decode_x_base64`, `rtti_get_ref_type_name`) and for the
exception it uses abap-pdf's copies too: `zabaputil_cl_util_pdf_context`,
`zabaputil_cx_util_pdf_error`. The editor needs no other utility repository. (Until 2026-11
the classes were copies here, then in ui-toolkit as `z2ui5_cl_utk_pdf*`.)

1. **A fix to the engine belongs in abap-pdf**, with a test there, and this repository moves
   its pin. A method of the context class the editor needs and abap-pdf's copy has not is
   added in abap-util/technical-api, the master of that copy, and taken over by abap-pdf.
2. **The pins**: abaplint takes abap-pdf's `main` (`abaplint.jsonc`,
   `.github/abaplint/abap_cloud.jsonc`) and its branch `702` (`.github/abaplint/abap_702.jsonc`);
   the unit tests and the static site take the commit `.github/upstream.json` pins
   (`scripts/upstream.mjs`, `pdfClasses( )`: abap-pdf's `src` without its tests).

## Build & verify

```bash
npm ci
npm run check        # abaplint at 7.50, as ABAP Cloud, the 7.02 downport of a copy - and the abap2UI5 linter
npm run test:unit    # the ABAP Unit tests in the transpiled backend of abap2UI5 main
npm run fix          # the linter's mechanical corrections (the layout of a view chain)
```


All of it runs without an SAP system. **The editor runs on abap2UI5 `main`**: its canvas is
`PdfDesigner` of abap2UI5-addons/custom-controls, which the framework serves as
`?z2ui5-bundle=cci` - in no release yet. abaplint clones the `main` of both and of abap-pdf (the
7.02 lint their branches `702`; only the classes `z2ui5_cl_cci*` of custom-controls); the unit
tests and the
static site take the commits `.github/upstream.json` pins (`scripts/upstream.mjs` checks them
out and builds the framework under `.deps/`, once per commit). Bump those commits to move on;
once abap2UI5 releases, pin the release again. A green run proves that the code parses, lints at 7.50, as ABAP Cloud and downported at 7.02 and runs under
the transpiler - not that a system activates it. Say which checks ran.

## The canvas

The canvas is `z2ui5_cci.cc.PdfDesigner` of abap2UI5-addons/custom-controls
(`z2ui5_cl_cci_pdf_designer=>render( )`, `z2ui5_cl_cci=>xmlns( )`). Its JavaScript, its tests
and pdfme live there - **a change to the canvas belongs in custom-controls**. The editor's rows
are the control's type (`ty_s_design` is `z2ui5_cl_cci_pdf_designer=>ty_s_element`).

- **`ID` is the position of the element in `mt_element`** when the rows were built
  (`design_load`); `design_store` finds the element by it and keeps what a row does not carry.
  A row drawn on the canvas has none.
- **The editor takes the canvas's rows over before every event**, not only on `DESIGN`: a
  button pressed in the 300 ms before the control raises its event must not lose a drag. For
  the same reason `edit_store` writes only the properties that differ from what was put on
  screen (`ms_edit_sent`) - otherwise the stale position in the property pane would put a
  dragged element back.
- **A row carries a table's columns as `name|title|width|align`**, one line each - not the
  barcode of a column (`symbology`, `height`). `design_columns` keeps those of the column at
  the same place with the same name, so a drag on the canvas does not turn a barcode column
  back into text.
- **A click on the canvas selects the element** (the control's event `select`, here
  `CANVAS_SELECT` with the position of the row, counted from 0): the rows are taken over
  first, as before every event, and they are the elements in their order by then - so the
  position is the element. No draft and no step of the history, and no busy indicator.
- **The canvas shows the selected element as the list does** (the control's property
  `selected`, bound to `mv_canvas_row`): the position of its row, which `design_load` knows
  when it builds the rows, -1 for a hidden one. The control does not select a second time
  what the user has just clicked there.
- **The abap2UI5 linter does not see the canvas**: `render( )` is a call into another class,
  which it does not follow. The canvas is checked by the browser smoke of `web/`.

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
the samples. `scripts/runtime.mjs` packs `@abap2ui5/node-runtime` from abap2UI5 main at its
pin and installs it over the release `package.json` names (`--no-save`);
`scripts/transpile.mjs` copies `src/` to `web/src` and transpiles it together with that
framework; webpack bundles the result with `app/web.mjs`, which boots the backend in the
browser and routes the page's requests into it.

- **`npm run build` installs that runtime first** (`build:runtime`, a no-op once it is
  there), and `transpile.mjs` refuses a runtime of another commit than the pin. With the
  release of `package.json` alone - what `npm ci` leaves - the backend does not serve
  `?z2ui5-bundle=cci`, and the frontend asks for the canvas by its resource path
  (`/sap/bc/ui5_ui5/sap/z2ui5_cci/cc/PdfDesigner.js`, a 404): a site that boots without a canvas.
- The runtime, the transpiler and Playwright are pinned exactly in `web/package.json`; the
  runtime names the transpiler version it needs, and `transpile.mjs` refuses another one.
- `app/zlib-shim.mjs` answers the `zlib` calls of open-abap's `cl_abap_gzip` (the PDF writer
  compresses its streams) with pako, `app/crypto-shim.mjs` the hash of every roundtrip.
- From abap2UI5 1.151 on the frontend loads its bundles with a script element
  (`?z2ui5-bundle=...`); `web.mjs` answers those from the backend through the `src` property.
  Every request goes through the backend one at a time (`backendFetch` queues them): the
  transpiled ABAP is not reentrant, and the frontend asks for two bundles at once.
  A framework release that changes how the page loads its frontend shows up in
  `npm test` (`scripts/smoke.mjs`), which is why the workflow runs it before it publishes.
- **custom-controls in the browser**: `transpile.mjs` takes `z2ui5_cl_cci`, the builder of
  PdfDesigner, the facade `z2ui5_cl_cci_bundle` and the control modules into the transpile, so
  the backend answers `?z2ui5-bundle=cci&z2ui5-name=PdfDesigner` as a system does. Its library
  classes (14 MB of literals) go in as empty ones; the one the canvas needs, `lib/pdfme.js`, is
  read back from its classes into `web/cci/` and copied next to the page, and `web.mjs` sends a
  request for a library file there. The bundles the frontend asks for by the blob URL of the
  running script are put on the page's URL again.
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
- **The sample data is made once per roundtrip, never kept**: `refresh` asks
  `zabaputil_cl_util_pdf_source=>sample_data` for a structure of what the definition declares - no
  instance of a class - `field_list` and `preview` both use it, and no reference to it is an
  attribute - the draft could not carry one.
- **An object named in a text literal is a rename trap.** The sample form takes the name of the
  demo data class from a reference typed with it (`rtti_get_ref_type_name`), so a renamed
  installation names its own class.
- **A form is a class, and the editor stores nothing.** There is no table and no test with a
  risk level. Do not bring a store back for convenience: that a form is a repository object is
  the point.
- **The definition of the class is the model, as source** (`mv_definition`, in a
  `sap.ui.codeeditor.CodeEditor`; taken over when the editor loses the focus, event `MODEL`).
  Everything is read from it on every roundtrip (`refresh`): the name of the class, the fields
  (`zabaputil_cl_util_pdf_source=>fields`) and the data of the preview (`sample_data` - a structure made
  with RTTI from the declarations and filled by `zabaputil_cl_util_pdf_form=>sample`). **The editor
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
- **What belongs to one element is on its row**: the list is a `CustomListItem` per element
  with its copy and its bin, and `DELETE` and `DUPLICATE` take the position of the row as
  their argument (counted from 0) - without one they mean the selected element. A row is
  dragged to its place (`dragDropConfig`, event `MOVE`: the dragged row, the row it was dropped
  on, `Before` or `After`); `Add` is one menu, not a button per type.
- **The middle pane is one of two** (`mv_pane`: `ELEMENT`, `FORM`), and unlike the left pane
  both are in the view, bound to the flags of `ms_pane`: the switch needs no new view, and a
  test sets `/MS_HEAD/...` whatever is on screen. The properties of an element are groups
  (`Panel`s bound to `ms_show-look`, `-place`, `-table`, `-more`) - which group has something
  to show is decided in `edit_load`, like every other `visible`.
- **The history is the form of the last roundtrip** (`ms_undo_now`) and the steps before it
  (`mt_undo`, `mt_redo`): `undo_commit( )` at the end of every event compares and adds a step,
  so no event has to say that it changed something. What was typed or drawn and not sent yet
  is a step too. A sample, an import and the draft start it again (`undo_reset`); `New` and
  the other layout are steps. It keeps `c_undo_steps` steps and `c_undo_bytes` of images and
  files - it travels with every roundtrip.
- **The keys are bound by the framework** (`cs_event-keyboard_shortcut`: Ctrl+Z, Ctrl+Y,
  Ctrl+D and their Mac spellings, as the events `UNDO_KEY`, `REDO_KEY`, `DUPLICATE_KEY`) - and
  only while the elements are on screen (`shortcuts( )`): on the tab `Class` and while a dialog
  is open they are freed, because the code editor and a text area have a Ctrl+Z of their own.
  A dialog says when it closes (`afterClose`, event `POPUP_CLOSED`). **Delete is not bound
  for the page**: a key bound there is taken from every input field. It is the list's -
  `KeyPress` of custom-controls listens for it while the focus is in the list (`elements`)
  and raises `DELETE_KEY`: the ticked rows, or the selected element. That control is in
  every view, so the namespace of custom-controls is declared in every view too; the
  framework that serves it is the one the bound keys need anyway. A key pressed on the canvas
  reaches pdfme first - `UNDO_KEY` with news from the canvas takes them over and undoes
  nothing again.
- **A colour is typed or picked**: the button next to the field opens a popover with a
  `sap.m.ColorPalette` (`popover_color`, anchored to the id `color_<field>`), and `COLOR_SET`
  writes what `color_hex( )` reads of it - `#RRGGBB`, `#RGB` or `rgb(r, g, b)` - into the
  element.
- **The eye of a row hides an element** (`HIDE`): `hidden` is an attribute of the form's
  element, abap-pdf's - not printed, and still in the form and in what `Export` shows. The
  canvas is not given a hidden element (`design_load`), and `design_store`, which takes a
  missing row for a removed element, keeps the hidden ones the canvas never had, before the
  element that stood behind them. A row of the canvas is therefore not the element of the
  same position: `CANVAS_SELECT` counts the elements that are not hidden.
- **A printout is made when there is something new to print**: `refresh` prints when the
  form differs from that of the last roundtrip (`ms_undo_now`), when the definition is
  another one, when nothing was printed yet or when `mv_print_force` says so (a step of the
  history, other sample values) - not for a selection, a tab or a dialog. The iframe of the
  preview then stays the node it is, and the viewer keeps its page and its zoom. What was
  typed and comes with an event that draws nothing anew is in the form all the same:
  `on_event` calls `refresh` for it before it ends (`mv_refreshed`).
  **While the canvas is on screen nothing is printed at all**: a drag needs no file. The
  printout is then older than the form (`mv_stale`) and is made when the switch goes to
  `Printout` or the file is downloaded - a form that does not print says so only then.
- **The data of the preview is `sample( )`**, never `sample_data` directly: the values the
  editor makes for the definition, and over them what the user set in the dialog
  `Sample values` (`mt_sample_set`, by path; of the session, no part of the form or the
  draft). Of a table the value is the number of its rows: the rows the class is filled
  with, again and again, up to `c_sample_rows` - what shows a page break. The dialog
  compares with what it was opened with (`mt_sample_base`).
  **The data of a real document comes in as JSON** (`mv_json`, the text area of the same
  dialog): an object with the attributes of the class as its names, read by `json_value( )`
  into the structure `sample_data` made - values, structures, the rows of tables; what the
  class has no place for is read past, and what is no JSON is refused in the dialog. That is
  how the preview shows a document of a system **without the editor creating a class or
  reading anything**: the rule further down stands.
- **A field is inserted in a format** (`placeholder( )`, for the menu next to a text and for
  the tab Fields): `mv_field_format`, and for an amount or a quantity the field of its
  currency or unit (`mv_field_ref`).
- **A condition and a block are picked** (`mt_choice_cond`, `mt_choice_block`, built in
  `edit_load`) - a `ComboBox`, because `!FIELD` is typed. A row dropped onto a block
  (`MOVE` with `On`) becomes one of its elements.
- **The columns of a table fit the pane**: field, title, width and alignment in the row, the
  barcode of a column in a dialog bound to that row of `mt_column` (`popup_column`), and a
  column is dragged to its place (`COLUMN_MOVE`).
- **`Check` lists what to look at** (`problems( )`, `mt_problem`): what keeps the definition
  from being a class of a form, what the form names that the class does not declare, and
  what is hidden. A row leads to the element, the class or the form (`CHECK_GO`).
  It also lists what stands outside the page - of the elements that have a place.
- **A form with changes is asked for before it is replaced** (`popup_confirm`, `CONFIRM_OK`):
  by `New`, which Undo takes back, and by a sample, which it does not. Changes are steps of
  the history; a form nobody touched is replaced without a word.
- **The look of one element for many** (`MULTI_LOOK`, `look_copy`): font, size, colour and -
  between texts - alignment of the selected element for every ticked one that has them.
- **A group of the properties is `view_group( )`**: a panel with its title and a button
  that says what the group is for (`popover_help`, anchored to `help_<group>`).
- **The palette offers the colours of the form first** (`colors_used`), once there are two.
- **The class is a file too**: `Export` downloads it (`CODE_DOWNLOAD`, `<class>.clas.abap`)
  and `Import` reads a file as it reads what is pasted (`PASTE_FILE`).
- **The header and the footer have a row above the list** (`mv_head_info`, `PANE_FORM`): they
  are properties of the form, and that is where the row leads.
- **Several rows at once** (`mv_multi`): the list is a `MultiSelect` then, the ticks are the
  rows' `MARK` - bound, so they are in `mt_list` when an event comes and `marked( )` reads
  them before `refresh` builds the list again (it keeps them while the rows are the same
  ones; what moves or removes rows clears `mt_list` first). `COPY` keeps the ticked or the
  selected elements in `mt_clip` - of the session, not of the form, so `Add` pastes them into
  another form too.
- **The font is its parts on screen** (`ms_edit-family`, `-bold`, `-italic`; `font_of`,
  `font_parts`): the form still names one of the standard fonts, `Times-BoldItalic`.
- **A field goes into a text where the text is**: the menu next to it lists `mt_insert`, the
  values of the class and - for an element of a block - the components of a row
  (`insert_list`). `Declare in the class` (`declare`) writes an attribute of type string into
  the public section for every plain placeholder the class does not have; the definition is
  source, and that is the one place the editor writes into it.
- **Samples is a dialog** (`popup_samples`, `mt_gallery`): it prints the selected form
  (`gallery_pick`, `mv_gallery`) before `SAMPLE_OPEN` replaces the one on screen. The event
  `SAMPLE` with an id still opens one directly.
- **A sample is a source, not a class** (`z2ui5_cl_pdf_samples`): the definition as text and
  the form as data. Its tests hold a form to its class - every placeholder a declared field,
  every table a declared table - so a sample cannot drift from its model.
- **Never RETURNING together with EXPORTING or CHANGING** in one method: bad style, and it
  does not compile before 7.40 - the downport to the branch `702` leaves it as it is.
  abaplint's `mix_returning` refuses it; a method that hands back more than one thing exports
  all of it (`type_of`).
- **`zabaputil_cl_util_pdf_source` reads declarations, not ABAP.** It cuts the public section into
  statements (a period or a quotation mark inside a literal does not count, a chain is its
  parts) and knows `DATA`, `TYPES`, `BEGIN OF`, `END OF`, `TABLE OF`, `REF TO`. A type of the
  dictionary it looks up through the context; everything else - a type of another class,
  `INCLUDE TYPE` - is a value or is skipped. It is abap-pdf's: widen it there
  (`zabaputil_cl_util_pdf_source`), with a test there, not with a parser.
- **What a form names that its class does not declare** is `zabaputil_cl_util_pdf_form=>check( )` of
  the form with the sample data of the definition (`refresh`, kept in `mt_unknown`): it knows
  conditions, blocks and the components of a row in a block as the printout does. The row and
  the properties of an element show its part of it, the message strip all of it.
- **What is not on screen of the form** - the size and the images of the header and footer
  areas, the fallback font, the background pages - is kept in `ms_form_rest`; `form( )` starts
  from it, `form_set( )` fills it. The files come in through `form_upload( )`, which refuses
  what the engine cannot read before it is in the form.
- **An HTML element** (`ADD_HTML`, abap-pdf's type `HTML`): its source is `ms_edit-text` in a
  text area of its own (`ms_show-html`), with a font, a size, a colour, an alignment and a
  direction; the fields of the class go into it as into a text. Its row of the list says what
  it says (`html_info`: `zabaputil_cl_util_pdf_html=>plain_text`, the first line). **The canvas
  has no HTML**: `design_load` hands it a `TEXT` row with that plain text, in the box of the
  element, and `design_store` takes the place and the size of such a row and never its type
  or its text - what is typed into it on the canvas is not the HTML. In an absolute form the
  engine flows it from its y on between x and x + w, like a table.
- **From right to left**: `ms_head-rtl` is the form's `rtl` (the form pane), `ms_edit-rtl` the
  `options-rtl` of a table or an HTML element (`ms_show-rtl`, in the group Appearance). The
  canvas does not mirror; the printout does.
- **The canvas's rows carry symbology, angle, opacity, radius and block** - the type of
  custom-controls at the commit `.github/upstream.json` pins. abaplint reads custom-controls
  from `main` (and from `702` for the downport): a component added there has to be merged
  before the editor names it.
- **The text of a form is written and read by `zabaputil_cl_util_pdf_form`, not here** - and there with
  string handling of its own, because the identity transformation behaves differently on a
  system and in the transpiled runtime. The editor only wraps it into ABAP source.
