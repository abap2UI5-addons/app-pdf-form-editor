# PDF form editor

A form editor for PDF documents, as an [abap2UI5](https://github.com/abap2UI5/abap2UI5) app - and
the engine that prints the forms, written in plain ABAP.

![The editor: the class of the form as source, the properties of an element, the printout](docs/editor.png)

![The designer: a pallet label with its barcodes and a logo, drawn on a canvas](docs/designer.png)

> **Status: a first version.** Nothing here has run on an SAP system yet - it is checked by the
> lints for Standard ABAP, ABAP Cloud and the 7.02 downport, by unit tests in the transpiled
> framework and in a headless browser. See [What is missing](#what-is-missing).

## What it does

- **The editor** (`z2ui5_cl_pdf_editor`) works like a playground: on the left the class of the
  form as source - its definition part, the model - in the middle the properties of the
  selected element, on the right the printout. Every change prints the form again. The left
  pane switches between the class, the elements of the form and the fields of the class.
- **A form is data** (`z2ui5_cl_utk_pdf_form=>ty_s_form`): a list of elements, each either in the
  flow - texts, tables, rules and spaces follow each other down the page and go on on the next
  one - or fixed at a position of the first or of every page (an address window, a logo line).
- **Or a form is drawn**: a form with the absolute layout has no flow - every element stands
  where it was put. The third pane is then a canvas, the [designer](#the-designer), on which
  the elements are moved, resized, added and removed with the mouse. A table is as high as its
  rows make it, and what stands below it follows where it ends.
- **Placeholders**: a text names components of the data in braces, `Dear {NAME}`,
  `{ADDRESS-CITY}` - and in a format for the user who prints: `{FKDAT:date}`, `{TIME:time}`,
  `{MENGE:number:2}`, `{NETWR:amount:WAERK}` (`Fields`, *Insert as*). A table names the table
  component its rows come from and one component per column. What the class does not declare
  - a placeholder, a table, a column, a condition, a block - is marked in the list of
  elements, at the element and in `Export` (`z2ui5_cl_utk_pdf_form=>check( )`), and printed as it
  is written.
- **Barcodes and images**: an element `BARCODE` prints Code 128 of its text - a delivery, a
  storage bin -, GS1-128 for data in the notation `(00){SSCC}` or
  `(02){GTIN}(37){COUNT}(10){BATCH}`, EAN-13, a QR code or a Data Matrix (*Symbology*). An
  `IMAGE` is a PNG or JPEG the user picks, which the form then carries as bytes (a logo), or
  the bytes of a field of the class.
- **What else a form does**: an element printed only when a field is filled (*Printed if*,
  `!FIELD` when empty); a *Block* printed once per row of a table, with the elements that name
  it; sums, subtotals per group, carry-over at a page break, stripes and lines of a table;
  bold, italic, underlined and coloured words (*Markup*), justified paragraphs, bookmarks; an
  angle, an opacity (a watermark) and rounded corners at a fixed position; header and footer
  areas of three parts, a first page of its own, paragraph spacing, lines kept together; a
  PDF as the paper of every or of the first page (*Background*), a TrueType font for what
  the standard fonts lack, PDF/A - and `Export` shows how a ZUGFeRD / Factur-X invoice is
  attached to it.
- **A form is one class**: it implements `z2ui5_if_utk_pdf_data`, its public attributes are the data
  the form prints, and its method `get( )` returns the form. What is declared in the code editor
  is what the form can name: an attribute typed there is a field at once - a click puts it
  into the selected text, makes a table the source of a table element or adds a column - and
  the preview prints with sample values for it. The class need not exist anywhere.
- **Eighteen samples** to start from (`Samples`), in four groups. Sales (SD): a delivery note
  that flows and the same one drawn, a quotation, an order confirmation (sold-to and ship-to,
  the barcode of the order), an invoice, an invoice with subtotals per order, header and
  footer areas and formatted amounts. Finance (FI): a dunning letter (overdue items, days in
  arrears, charges, the amount due), a statement of account (the postings between an opening and
  a closing balance), a payment advice (the invoices a payment settles, cash discount, the
  barcode of the payment). Logistics: a pick list (storage bins in the order of the way, the
  barcodes of the list and of the delivery), a goods receipt with its put-away (a barcode in
  the flow, handling units and destination bins), a pallet label (SSCC and GS1-128, A5), a
  storage bin label (A5 landscape), a parcel label (QR code, Data Matrix, EAN-13, a FRAGILE
  that is there only when it applies) and a packing list (a block per package). Office: a
  business letter, a certificate, a letter on letterhead (a PDF as the paper, markup, a COPY
  stamp). The documents
  carry the logo of abap2UI5; their fields have the names SAP gives them (`VBELN`, `KUNNR`,
  `BELNR`, `NETWR`).
- **A check of the definition** above the code: no class, no `ENDCLASS`, no interface of a form,
  a structure that is not closed, an attribute declared twice - and a type that is neither the
  class's nor the system's.
- **A flow form switched to the canvas** keeps its look: every element is put where the flow
  printed it (`z2ui5_cl_utk_pdf_form=>to_absolute( )`).
- **A draft in the browser**: the class as `Export` would show it is kept in the storage of the
  browser after every change, and the editor opens on it the next time.
- **No table, no repository of its own**: `Export` shows the whole class - the definition and an
  implementation with the form - and the statements that print it, and `Import` takes the
  source of a class back. A form is then transported, versioned and compared
  like any other class - and it can be designed anywhere, also in the
  [editor without a system](#the-editor-without-a-system).

## A form is a class

```abap
CLASS zcl_delivery_note DEFINITION PUBLIC CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES z2ui5_if_utk_pdf_data.
    " what is PUBLIC is what the form can print
    DATA vbeln   TYPE string.
    DATA name    TYPE string.
    DATA t_items TYPE ty_t_item.
ENDCLASS.

CLASS zcl_delivery_note IMPLEMENTATION.
  METHOD z2ui5_if_utk_pdf_data~get.
    " written by the editor: Export
    result = `<form version="1"><FORMAT>A4</FORMAT><ORIENTATION>P</ORIENTATION><MARGIN_LEFT>20.00</MARG` &&
             `IN_LEFT>...</form>`.
  ENDMETHOD.
ENDCLASS.
```

That is the whole form. The class needs a constructor without mandatory parameters; how its
attributes get their values for a print is up to the caller. `z2ui5_cl_utk_pdf_demo` is a
complete one, and the sample of the editor is its form.

![Export: the form as an ABAP class](docs/code.png)

**A class goes in, a class comes out.**

1. **Start** from a sample, or `Import` the source of a class of your own - with its
   implementation or the definition alone. Its definition part goes into the code editor; an
   implementation is kept aside, so that its other methods come back with the export.
2. **Maintain the model** in the code editor: `DATA` and `TYPES` of the public section, with
   `BEGIN OF` and `TABLE OF`. A type the source does not declare itself is looked up in the
   dictionary of the system - a data element, a structure, a table type, with their fields; in
   the editor without a system, and for a type of another class, it is a single value.
3. **Build** the form: its elements in the list or on the canvas, the fields of the class a
   click away.
4. **`Export`** shows three sources, each with a copy button: the class to create or replace,
   how a program prints it, and the same for a release before 7.40 (`CREATE OBJECT`, a work
   area per table, no inline declarations).

![Export: the whole class, and how to print it](docs/code.png)

An editor that holds no class at all - the code editor is empty - still exports one: its
attributes are then the fields the form names (`{ORDER_ID}` becomes `DATA order_id TYPE
string.`).

For the preview the editor never creates the class. It makes a structure of what the
definition declares and fills it with sample values: a text gets the name of its field, a
number a number, a table three rows.

The text is XML, written and read by `z2ui5_cl_utk_pdf_form` (`stringify`, `parse`) - without what
is initial, and the same on every release, which is what lets a form move between systems as
text. An image of the form is part of it, as base64: such a form is a long method.

## Print a form from ABAP

```abap
DATA lo_note TYPE REF TO zcl_delivery_note.
DATA lv_pdf  TYPE xstring.

CREATE OBJECT lo_note.
lo_note->vbeln = `80004711`.
" ... the other attributes

lv_pdf = z2ui5_cl_utk_pdf_form=>print( lo_note ).
```

A form that is data rather than a class prints with `render( val = ls_form data = ls_data )`,
where `data` is any structure with the components the form names. The editor is not needed to
print - `z2ui5_cl_utk_pdf_form` and the classes under it have no dependency on abap2UI5.

## Installation

Install with [abapGit](https://abapgit.org), in this order:

1. [abap2UI5](https://github.com/abap2UI5/abap2UI5) **from `main`** - the editor needs the
   framework that serves the controls of custom-controls (`?z2ui5-bundle=cci`), which no
   release has yet; on 7.02 the branch `702`
2. [custom-controls](https://github.com/abap2UI5-addons/custom-controls) - the canvas of an
   absolute form is its control `PdfDesigner`; on 7.02 its branch `702`
3. [ui-toolkit](https://github.com/abap2UI5-addons/ui-toolkit) - the PDF engine, the form and
   the utility class the editor runs on (`z2ui5_cl_utk_pdf*`, `z2ui5_cl_utk_util_context`); on
   7.02 its branch `702`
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
- An image is drawn from the bytes the form carries, or as a grey square when it takes them
  from the data; a picture put on it on the canvas goes into the form. A barcode is drawn in
  its symbology with the sample values in it - GS1 data of Code 128 as its digits; the
  printout encodes GS1-128. A block is a tinted box with its elements inside; an element
  turned or see-through is drawn so.
- **The barcodes of the PDF are not the control's**: the engine
  (`z2ui5_cl_utk_pdf_barcode`) writes them as bars of the PDF, in ABAP - on a system as in the
  browser. The canvas only shows where they are.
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
npm run build        # transpile + bundle into web/build
npm run serve        # http://localhost:8081/pdf-forms/
npm test             # the browser smoke
```

The workflow `pages` builds and smoke-tests the site on every pull request and publishes it
from `main` with GitHub Pages - once Pages is switched on in the repository settings (source
"GitHub Actions").

## The classes

| Class | Purpose |
|---|---|
| `z2ui5_cl_pdf_editor` | the editor app |
| `z2ui5_cl_utk_pdf_source` | the class of a form as source code: its name, its fields, its form and sample data read from it, a form written back into it, the call that prints it |
| `z2ui5_cl_pdf_samples` | the eighteen forms to start from, each with the definition of its class, and the logo of abap2UI5 they print |
| `z2ui5_cl_utk_pdf_form` | the form as data, its printout, and what it names that its class does not declare |
| `z2ui5_if_utk_pdf_data`, `z2ui5_cl_utk_pdf_demo` | what makes a class a form, and one by example |
| `z2ui5_cl_utk_pdf`, `_page`, `_layout`, `_font_std`, `_font_ttf`, `_image`, `_barcode`, `_writer`, `_reader`, `_crypt`, `z2ui5_if_utk_pdf_font` | the PDF engine: document, drawing, flowing text and tables, fonts, images, barcodes (Code 128, GS1-128, EAN-13, QR, Data Matrix), file format, reading an existing PDF for a background, encryption |
| `z2ui5_cl_utk_util_context`, `z2ui5_cx_utk_util_error` | the system calls behind one class, and the exception |

This repository holds the editor and the samples. Everything else is part of
[ui-toolkit](https://github.com/abap2UI5-addons/ui-toolkit), which takes it from
[abap-util](https://github.com/abap-util/abap-util) - see [AGENTS.md](AGENTS.md).

## Where it comes from

The editor grew out of the [abap2UI5](https://github.com/abap2UI5/abap2UI5) ecosystem, in
steps:

1. **A PDF writer in plain ABAP** in [abap-util](https://github.com/abap-util/abap-util), the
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

The PDF engine stays in abap-util and reaches this addon through ui-toolkit (see
[The classes](#the-classes)); a fix to it is made in abap-util first.

## Open source projects and sources

What the editor is built on, what it is checked with, and the specifications it follows.

**Built on**

| Project | Licence | What for |
|---|---|---|
| [abap2UI5](https://github.com/abap2UI5/abap2UI5) | MIT | the framework the editor is an app of |
| [abap-util](https://github.com/abap-util/abap-util) | MIT | the master of the PDF engine, the form and the barcodes - in ui-toolkit as `z2ui5_cl_utk_pdf*` |
| [custom-controls](https://github.com/abap2UI5-addons/custom-controls) | MIT | `PdfDesigner`, the canvas of an absolute form |
| [pdfme](https://pdfme.com) ([GitHub](https://github.com/pdfme/pdfme)) | MIT | the Designer the canvas is - with React, Ant Design, pdf-lib, fontkit, bwip-js and the other packages it brings along; their licences are listed in custom-controls (`LICENSES-THIRD-PARTY.txt`) |
| [OpenUI5](https://github.com/SAP/openui5) / SAPUI5 | Apache 2.0 | the controls of the editor, `sap.ui.codeeditor` (with [Ace](https://ace.c9.io), BSD) for the source |
| the logo of abap2UI5 | - | printed by the samples, from the site of abap2UI5-addons |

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

- **No test on a real system** - activation on NetWeaver 7.02, Standard ABAP and ABAP Cloud is
  the next step.
- **No authorization check**: whoever can start an abap2UI5 app can open the editor. It reads
  and writes nothing of the system - no class is created, no table touched - but add the
  check your system needs at the top of `main` before it leaves a sandbox.
- **The model is read, not compiled**: the check above the code finds what keeps a definition
  from being the model of a form, not every syntax error. A definition that does not compile
  is found when the exported class is activated.
- **The draft is the browser's**: it is kept in the storage of the browser the editor runs in
  - not on the system, not for another browser, and not when the storage is cleared.
- **The canvas is not the printout**: it draws every text in one font (the printout has the
  font of the element) and without its markup, a table with three rows of placeholders and
  without its sums, a block once, and a barcode in GS1 data as the plain Code 128 of its
  digits. Header and footer areas and the background are not on it. A flow form switched to
  the canvas has the elements of later pages on the first one - an absolute form has one page
  to draw on.
- **Barcodes**: a barcode cannot be a column of a table - a block per row can hold one. The
  quiet zone (ten modules left and right) is the form's to leave free. A GS1 check digit is
  not computed.
- **PDF/A and e-invoices are checked, not validated**: the engine writes PDF/A-3b and the
  Factur-X metadata. qpdf (pikepdf) finds no problem in such a file and reads the claim 3B;
  the factur-x reference library extracts the XML byte for byte and finds it XSD-valid.
  veraPDF and Mustang have not been run. The XML of an e-invoice is the program's.
- **PDF/A prints in one font**: every text is written in the font the form carries - bold and
  italic of markup and of the standard cuts are not there (colours are).
- **abap2UI5 from `main`**: until the framework releases what serves custom-controls, the
  editor runs on its `main` (CI and the static site at the commit `.github/upstream.json` pins).
- The engine: one font per text; a TrueType font is the form's fallback (for what the
  standard fonts lack, and for PDF/A), not the font of an element.
