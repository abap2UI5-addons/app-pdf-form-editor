# PDF form editor

A form editor for PDF documents, as an [abap2UI5](https://github.com/abap2UI5/abap2UI5) app - and
the engine that prints the forms, written in plain ABAP.

![The editor: the elements of the form, the properties of the selected one, the printout](docs/editor.png)

![The designer: a pallet label with its barcodes and a logo, drawn on a canvas](docs/designer.png)

## A form is a class

```abap
CLASS zcl_delivery_note DEFINITION PUBLIC CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zabaputil_if_util_pdf_data.
    " what is PUBLIC is what the form can print
    DATA vbeln   TYPE string.
    DATA name    TYPE string.
    DATA t_items TYPE ty_t_item.
ENDCLASS.

CLASS zcl_delivery_note IMPLEMENTATION.
  METHOD zabaputil_if_util_pdf_data~get.
    " written by the editor: Export
    result = `<form version="1"><FORMAT>A4</FORMAT><ORIENTATION>P</ORIENTATION><MARGIN_LEFT>20.00</MARG` &&
             `IN_LEFT>...</form>`.
  ENDMETHOD.
ENDCLASS.
```

That is the whole form. The class needs a constructor without mandatory parameters; how its
attributes get their values for a print is up to the caller. `zabaputil_cl_util_pdf_demo` is a
complete one, and the sample of the editor is its form.

**A class goes in, a class comes out.**

1. **Start** from a sample, or `Import` the source of a class of your own - with its
   implementation or the definition alone. Its definition part goes into the code editor; an
   implementation is kept aside, so that its other methods come back with the export.
2. **Maintain the model** in the code editor: `DATA` and `TYPES` of the public section, with
   `BEGIN OF` and `TABLE OF`. A type the source does not declare itself is looked up in the
   dictionary of the system - a data element, a structure, a table type, with their fields; in
   the editor without a system, and for a type of another class, it is a single value.
3. **Build** the form: its elements in the list or on the canvas, the fields of the class a
   click away. `Add` puts a new element behind the selected one; every row has its copy and
   its bin, rows are dragged to their place, and several are ticked to copy, duplicate or
   delete them together. A click on the canvas selects the element in the list. Undo and redo
   keep the last twenty steps (Ctrl+Z, Ctrl+Y; Ctrl+D duplicates).
   `Check` lists what the form names that the class does not have, and `Sample values` on
   the tab `Fields` sets what the printout is made with - a long name, a large amount, sixty
   rows of a table to see a page break, or the data of a real document as JSON.
4. **`Export`** shows three sources, each with a copy button - and downloads the class as a
   file, which `Import` reads again: the class to create or replace,
   how a program prints it, and the same for a release before 7.40 (`CREATE OBJECT`, a work
   area per table, no inline declarations).

![Export: the whole class, and how to print it](docs/code.png)

An editor that holds no class at all - the code editor is empty - still exports one: its
attributes are then the fields the form names (`{ORDER_ID}` becomes `DATA order_id TYPE
string.`).

For the preview the editor never creates the class. It makes a structure of what the
definition declares and fills it with sample values: a text gets the name of its field, a
number a number, a table three rows.

The text is XML, written and read by `zabaputil_cl_util_pdf_form` (`stringify`, `parse`) - without what
is initial, and the same on every release, which is what lets a form move between systems as
text. An image of the form is part of it, as base64: such a form is a long method.

## Print a form from ABAP

```abap
DATA lo_note TYPE REF TO zcl_delivery_note.
DATA lv_pdf  TYPE xstring.

CREATE OBJECT lo_note.
lo_note->vbeln = `80004711`.
" ... the other attributes

lv_pdf = zabaputil_cl_util_pdf_form=>print( lo_note ).
```

A form that is data rather than a class prints with `render( val = ls_form data = ls_data )`,
where `data` is any structure with the components the form names. The editor is not needed to
print - `zabaputil_cl_util_pdf_form` and the classes under it have no dependency on abap2UI5.

## Installation

Install with [abapGit](https://abapgit.org), in this order:

1. [abap2UI5](https://github.com/abap2UI5/abap2UI5) **from `main`** - the editor needs the
   framework that serves the controls of custom-controls (`?z2ui5-bundle=cci`), which no
   release has yet; on 7.02 the branch `702`
2. [custom-controls](https://github.com/abap2UI5-addons/custom-controls) - the canvas of an
   absolute form is its control `PdfDesigner`; on 7.02 its branch `702`
3. [abap-pdf](https://github.com/abap-util/abap-pdf) - the PDF engine, the form and the
   barcodes the editor runs on (`zabaputil_cl_util_pdf*`); on 7.02 its branch `702`
4. this repository: **`main` on ABAP Cloud and on Standard ABAP from 7.50 on**, **the branch
   `702` on every older release down to NetWeaver 7.02** - `main` downported to the syntax
   of 7.02, written by a workflow on every push to `main`

Start the editor with `?app_start=z2ui5_cl_pdf_editor`. Without custom-controls the editor
still edits and prints every form; only the canvas of an absolute form stays empty.

## The designer

The canvas is the control `PdfDesigner` of
[custom-controls](https://github.com/abap2UI5-addons/custom-controls) - the Designer of
[pdfme](https://pdfme.com) (MIT) between a bound table of elements and the user. It only
draws: the form stays the ABAP structure it is, and the PDF is written by the ABAP engine,
never by the browser.

- Nine of the samples are drawn; `Layout` in the form properties switches a form over.
  The switch `Canvas | Printout` above the right pane shows the PDF instead of the canvas; the
  choice stays when another sample is opened. A form of the flow has only the printout.
- The editor hands the canvas the elements as flat rows (`mt_design`, of the type
  `z2ui5_cl_cci_pdf_designer=>ty_t_element`). The control writes the rows the user changed
  into the bound table before it raises `DESIGN`. What the canvas cannot draw - a line that is
  not horizontal, an element of every page it only shows - comes back as it went.
- A text that is HTML (`Add > HTML`: headings, paragraphs, lists, tables - what
  `zabaputil_cl_util_pdf_html` reads) is a text on the canvas that says what the HTML says: it
  is moved and sized there, and written in the properties.
- An image is drawn from the bytes the form carries, or as a grey square when it takes them
  from the data; a picture put on it on the canvas goes into the form. A barcode is drawn in
  its symbology with the sample values in it - GS1 data of Code 128 as its digits; the
  printout encodes GS1-128. A block is a tinted box with its elements inside; an element
  turned or see-through is drawn so.
- **The barcodes of the PDF are not the control's**: the engine
  (`zabaputil_cl_util_pdf_barcode`) writes them as bars of the PDF, in ABAP - on a system as in the
  browser. The canvas only shows where they are.
- **A column of a table can be a barcode** (`Barcode` and `Bar mm` in the columns of a table):
  every row prints the value of the column as Code 128, EAN-13, QR or Data Matrix, its quiet
  zone inside the cell; the header row and the sums stay texts. The goods receipt scans its
  handling units and their bins this way. The canvas shows the column as text.
- **A GS1 key may be given one digit short**: `(00){SSCC}` with an SSCC of 17 digits, a GTIN
  of 13, a GLN of 12 - the printout adds the check digit, in the bars and in the text below
  them. A key of its full length is printed as it is.
- The control and pdfme are classes of custom-controls, served by the framework through its
  one endpoint: no BSP, no ICF node, and it runs on ABAP Cloud.

## The editor without a system

`web/` builds the editor as a static site: abap2UI5 and this repository are transpiled to
JavaScript ([open-abap](https://github.com/open-abap), the recipe of
[abap2UI5/browser-demo](https://github.com/abap2UI5/browser-demo)) and bundled into one page.
The ABAP runs in the browser - the editor with its designer, the data class and the PDF engine,
which writes the file right there. Nothing is sent anywhere and nothing is kept: a form leaves
the page as the class `Export` shows, and comes back with `Import`. The page is the playground
of a form: write its class on the left, build the form, copy the class out.

```bash
cd web
npm ci
npm run build        # abap2UI5 main at its pin as node-runtime, transpile + bundle into web/build
npm run serve        # http://localhost:8081/app-pdf-form-editor/
npm test             # the browser smoke
```

The workflow `pages` builds and smoke-tests the site on every pull request and publishes it
from `main` with GitHub Pages - once Pages is switched on in the repository settings (source
"GitHub Actions").

## The classes

| Class | Purpose |
|---|---|
| `z2ui5_cl_pdf_editor` | the editor app |
| `zabaputil_cl_util_pdf_source` | the class of a form as source code: its name, its fields, its form and sample data read from it, a form written back into it, the call that prints it |
| `z2ui5_cl_pdf_samples` | the eighteen forms to start from, each with the definition of its class, and the logo of abap2UI5 they print |
| `zabaputil_cl_util_pdf_form` | the form as data, its printout, and what it names that its class does not declare |
| `zabaputil_if_util_pdf_data`, `zabaputil_cl_util_pdf_demo` | what makes a class a form, and one by example |
| `zabaputil_cl_util_pdf`, `_page`, `_layout`, `_font_std`, `_font_ttf`, `_image`, `_barcode`, `_writer`, `_reader`, `_crypt`, `zabaputil_if_util_pdf_font` | the PDF engine: document, drawing, flowing text and tables, fonts, images, barcodes (Code 128, GS1-128, EAN-13, QR, Data Matrix), file format, reading an existing PDF for a background, encryption |
| `zabaputil_cl_util_pdf_context`, `zabaputil_cx_util_pdf_error` | the system calls behind one class, and the exception |

This repository holds the editor and the samples. Everything else is part of
[abap-pdf](https://github.com/abap-util/abap-pdf) - see [AGENTS.md](AGENTS.md).

## Where it comes from

The editor grew out of the [abap2UI5](https://github.com/abap2UI5/abap2UI5) ecosystem, in
steps:

1. **A PDF writer in plain ABAP** in [abap-util](https://github.com/abap-util/technical-api), the
   catalog of utilities the abap2UI5 addons share: objects, streams and the cross-reference
   table of the file format, the standard fonts with their metrics, an embedded TrueType font,
   JPEG and PNG, text that wraps, tables over several pages.
2. **A form as data** on top of it (`zabaputil_cl_util_pdf_form`): a list of elements with
   placeholders, printed from a structure - what Smart Forms and Adobe forms keep in a
   repository object, as one ABAP structure.
3. **An editor** for that structure as an abap2UI5 app - and a canvas to draw on, the
   Designer of [pdfme](https://pdfme.com), first as a control of this repository, then as
   `PdfDesigner` in [custom-controls](https://github.com/abap2UI5-addons/custom-controls).
4. **A form is a class**: no table to store it in - the form is the text a method of its data
   class returns, so it is transported, versioned and compared like any other source.
5. **A playground** like the one of abap2UI5: the definition of the class as source on the
   left, the form built on it, the class copied out - also
   [without a system](#the-editor-without-a-system), in the browser.
6. **The documents of the processes** a form is printed in - sales, finance, the warehouse -
   and what they need: barcodes (Code 128, GS1-128), a logo, a draft that is kept.

7. **A repository of its own** for the engine: [abap-pdf](https://github.com/abap-util/abap-pdf),
   installed next to this addon (see [The classes](#the-classes)); a fix to it is made there.

## Open source projects and sources

What the editor is built on, what it is checked with, and the specifications it follows.

**Built on**

| Project | Licence | What for |
|---|---|---|
| [abap2UI5](https://github.com/abap2UI5/abap2UI5) | MIT | the framework the editor is an app of |
| [abap-pdf](https://github.com/abap-util/abap-pdf) | MIT | the PDF engine, the form and the barcodes (`zabaputil_cl_util_pdf*`) |
| [custom-controls](https://github.com/abap2UI5-addons/custom-controls) | MIT | `PdfDesigner`, the canvas of an absolute form |
| [pdfme](https://pdfme.com) ([GitHub](https://github.com/pdfme/pdfme)) | MIT | the Designer the canvas is - with React, Ant Design, pdf-lib, fontkit, bwip-js and the other packages it brings along; their licences are listed in custom-controls (`LICENSES-THIRD-PARTY.txt`) |
| [OpenUI5](https://github.com/SAP/openui5) / SAPUI5 | Apache 2.0 | the controls of the editor, `sap.ui.codeeditor` (with [Ace](https://ace.c9.io), BSD) for the source |
| the logo of abap2UI5 | the project's own - no licence is stated for it | printed by the samples, from the site of abap2UI5-addons. It is the mark of the project, not a part of what the MIT licence of this repository gives away: a form of your own carries your logo |

The samples are this repository's own and under its licence. Their companies, addresses and
bank details are made up - `ACME Corporation`, `www.example.com`, an IBAN of zeros - and a form
that goes to a customer carries yours. QR Code is a registered trademark of DENSO WAVE
INCORPORATED, GS1 a registered trademark of GS1 AISBL; a label that is used in trade needs a
GS1 Company Prefix of the company that prints it.

**The editor without a system** (`web/`)

| Project | Licence | What for |
|---|---|---|
| [abaplint transpiler](https://github.com/abaplint/transpiler), [@abaplint/runtime](https://www.npmjs.com/package/@abaplint/runtime) | MIT | ABAP as JavaScript in the browser |
| [open-abap-core](https://github.com/open-abap/open-abap-core), [express-icf-shim](https://github.com/open-abap/express-icf-shim) | MIT | the standard classes and the HTTP handling the transpiled ABAP calls |
| [@abap2ui5/node-runtime](https://www.npmjs.com/package/@abap2ui5/node-runtime) | MIT | abap2UI5 transpiled - here packed from `main` |
| [abap2UI5/browser-demo](https://github.com/abap2UI5/browser-demo) | MIT | the recipe of the static site |
| [sql.js](https://github.com/sql-js/sql.js) | MIT | the database of the backend in the browser |
| [pako](https://github.com/nodeca/pako) | MIT and Zlib | the compression of the PDF streams |
| [webpack](https://webpack.js.org) | MIT | the bundle |

**Checked with**

| Project | Licence | What for |
|---|---|---|
| [abaplint](https://github.com/abaplint/abaplint) | MIT | Standard ABAP, ABAP Cloud, the 7.02 downport |
| [abap2UI5 linter](https://github.com/abap2UI5/linter) | MIT | the views the editor builds, rendered headless |
| [@abap2ui5/mcp-server](https://github.com/abap2UI5/mcp-server) | MIT | the ABAP Unit tests in the transpiled backend |
| [Playwright](https://playwright.dev) | Apache 2.0 | the browser smoke of the site |
| [zxing-wasm](https://github.com/Sec-ant/zxing-wasm) (ZXing-C++, Apache 2.0) | MIT | reads the printed barcodes back, while they were developed |
| [Mustang](https://www.mustangproject.org) ([GitHub](https://github.com/ZUGFeRD/mustangproject)) with [veraPDF](https://verapdf.org) | Apache 2.0; veraPDF GPLv3+ or MPL 2.0 | validates PDF/A-3b and Factur-X files of the engine - in abap-pdf's workflow `pdf_validate` |
| [bwip-js](https://github.com/metafloor/bwip-js) | MIT | the symbol table of Code 128 was compared with its own |

**Specifications**

- PDF 1.4 - the file format the engine writes (Adobe, *PDF Reference*, third edition; ISO 32000-1
  is its successor)
- the Adobe font metrics (AFM) of the 14 standard fonts - the widths of Helvetica, Times and
  Courier, which Adobe lets everybody use, copy and distribute
- TrueType (`head`, `hhea`, `hmtx`, `cmap`) for an embedded font; PNG (ISO/IEC 15948) and
  JPEG/JFIF for images; zlib and deflate (RFC 1950, RFC 1951) for the streams
- Code 128 (ISO/IEC 15417) and the GS1 General Specifications - GS1-128, the application
  identifiers and their lengths, the SSCC and the GS1 logistic label the pallet label follows

## What is missing

- **No authorization check**: whoever can start an abap2UI5 app can open the editor. It reads
  and writes nothing of the system - no class is created, no table touched - but add the
  check your system needs at the top of `main` before it leaves a sandbox.
- **The model is read, not compiled**: the check above the code finds what keeps a definition
  from being the model of a form, not every syntax error. A definition that does not compile
  is found when the exported class is activated.
- **The draft is the browser's**: it is kept in the storage of the browser the editor runs in
  - not on the system, not for another browser, and not when the storage is cleared.
- **The canvas is not the printout**: it draws every text in one font (the printout has the
  font of the element) and without its markup, an HTML text as its plain text (as long as it
  is in the printout, not as high as its box), a table with three rows of placeholders and
  without its sums, a form from right to left with its tables as they are (the printout
  mirrors them), a block once, a barcode in GS1 data as the plain Code 128 of its
  digits, and a barcode column as text. Header and footer areas and the background are not on it. A flow form switched to
  the canvas has the elements of later pages on the first one - an absolute form has one page
  to draw on.
- **Barcodes**: the quiet zone of a barcode element (ten modules left and right) is the
  form's to leave free - a barcode column has it inside its cells. A key of its full length is
  not checked: a wrong check digit is printed as it is.
- **The XML of an e-invoice is the program's**: the engine writes PDF/A-3b and the Factur-X
  metadata, and abap-pdf validates both on every change of the engine (workflow
  `pdf_validate`): veraPDF finds no failed assertion in a form printed as PDF/A-3b, Mustang a
  Factur-X file valid as a whole. What the invoice XML says, and whether it fits EN 16931 or
  XRechnung, is up to the program that makes it.
- **PDF/A prints in one font**: every text is written in the font the form carries - bold and
  italic of markup and of the standard cuts are not there (colours are).
- **abap2UI5 from `main`**: until the framework releases what serves custom-controls, the
  editor runs on its `main` (CI and the static site at the commit `.github/upstream.json` pins).
- The engine: one font per text; a TrueType font is the form's fallback (for what the
  standard fonts lack, and for PDF/A), not the font of an element.
