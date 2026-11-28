# PDF form editor

A form editor for PDF documents, as an [abap2UI5](https://github.com/abap2UI5/abap2UI5) app - and
the engine that prints the forms, written in plain ABAP. No Adobe Document Services, no Smart
Forms, no spool, no external service.

![The editor: the class of the form as source, the properties of an element, the printout](docs/editor.png)

![The designer: an absolute form drawn on a canvas](docs/designer.png)

> **Status: a first version.** Nothing here has run on an SAP system yet - it is checked by the
> lints for Standard ABAP, ABAP Cloud and the 7.02 downport, by unit tests in the transpiled
> framework and in a headless browser. See [What is missing](#what-is-missing).

## What it does

- **The editor** (`z2ui5_cl_pdf_editor`) works like a playground: on the left the class of the
  form as source - its definition part, the model - in the middle the properties of the
  selected element, on the right the printout. Every change prints the form again. The left
  pane switches between the class, the elements of the form and the fields of the class.
- **A form is data** (`z2ui5_cl_pdf_form=>ty_s_form`): a list of elements, each either in the
  flow - texts, tables, rules and spaces follow each other down the page and go on on the next
  one - or fixed at a position of the first or of every page (an address window, a logo line).
- **Or a form is drawn**: a form with the absolute layout has no flow - every element stands
  where it was put. The third pane is then a canvas, the [designer](#the-designer), on which
  the elements are moved, resized, added and removed with the mouse. A table is as high as its
  rows make it, and what stands below it follows where it ends.
- **Placeholders**: a text names components of the data in braces, `Dear {NAME}`,
  `{ADDRESS-CITY}`. A table names the table component its rows come from and one component per
  column.
- **A form is one class**: it implements `z2ui5_if_pdf_data`, its public attributes are the data
  the form prints, and its method `get( )` returns the form. What is declared in the code editor
  is what the form can name: an attribute typed there is a field at once - a click puts it
  into the selected text, makes a table the source of a table element or adds a column - and
  the preview prints with sample values for it. The class need not exist anywhere.
- **Five samples** to start from (`Samples`): a delivery note that flows and the same one
  drawn, an invoice with totals that follow its table, a business letter, a certificate in
  landscape.
- **No table, no repository of its own**: `Export` shows the whole class - the definition and an
  implementation with the form - and the statements that print it, and `Import` takes the
  source of a class back. A form is then transported, versioned and compared
  like any other class - and it can be designed anywhere, also in the
  [editor without a system](#the-editor-without-a-system).

## A form is a class

```abap
CLASS zcl_delivery_note DEFINITION PUBLIC CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES z2ui5_if_pdf_data.
    " what is PUBLIC is what the form can print
    DATA vbeln   TYPE string.
    DATA name    TYPE string.
    DATA t_items TYPE ty_t_item.
ENDCLASS.

CLASS zcl_delivery_note IMPLEMENTATION.
  METHOD z2ui5_if_pdf_data~get.
    " written by the editor: Export
    result = `<form version="1"><FORMAT>A4</FORMAT><ORIENTATION>P</ORIENTATION><MARGIN_LEFT>20.00</MARG` &&
             `IN_LEFT>...</form>`.
  ENDMETHOD.
ENDCLASS.
```

That is the whole form. The class needs a constructor without mandatory parameters; how its
attributes get their values for a print is up to the caller. `z2ui5_cl_pdf_data_demo` is a
complete one, and the sample of the editor is its form.

![Export: the form as an ABAP class](docs/code.png)

**A class goes in, a class comes out.**

1. **Start** from a sample, or `Import` the source of a class of your own - with its
   implementation or the definition alone. Its definition part goes into the code editor; an
   implementation is kept aside, so that its other methods come back with the export.
2. **Maintain the model** in the code editor: `DATA` and `TYPES` of the public section, with
   `BEGIN OF` and `TABLE OF`. A type the source does not declare itself - a data element, a
   dictionary table type, a type of another class - is taken as a single value.
3. **Build** the form: its elements in the list or on the canvas, the fields of the class a
   click away.
4. **`Export`** shows two sources, each with a copy button: the class to create or replace, and
   how a program prints it.

![Export: the whole class, and how to print it](docs/code.png)

An editor that holds no class at all - the code editor is empty - still exports one: its
attributes are then the fields the form names (`{ORDER_ID}` becomes `DATA order_id TYPE
string.`).

For the preview the editor never creates the class. It makes a structure of what the
definition declares and fills it with sample values: a text gets the name of its field, a
number a number, a table three rows.

The text is XML, written and read by `z2ui5_cl_pdf_form` (`stringify`, `parse`) - without what
is initial, and the same on every release, which is what lets a form move between systems as
text. An image of the form is part of it, as base64: such a form is a long method.

## Print a form from ABAP

```abap
DATA(lo_note) = NEW zcl_delivery_note( ).
lo_note->vbeln = `80004711`.
" ... the other attributes

DATA(lv_pdf) = z2ui5_cl_pdf_form=>print( lo_note ). " => xstring
```

A form that is data rather than a class prints with `render( val = ls_form data = ls_data )`,
where `data` is any structure with the components the form names. The editor is not needed to
print - `z2ui5_cl_pdf_form` and the classes under it have no dependency on abap2UI5.

## Installation

Install [abap2UI5](https://github.com/abap2UI5/abap2UI5) (1.151.0 or newer), then this repository
with [abapGit](https://abapgit.org), and start the editor with `?app_start=z2ui5_cl_pdf_editor`.

## The designer

The canvas is the Designer of [pdfme](https://pdfme.com) (MIT), wrapped in the UI5 control
`z2ui5_ccc.pdf.Designer`. It only draws: the form stays the ABAP structure it is, and the PDF
is written by the ABAP engine, never by the browser.

- Three of the samples are drawn (`Samples`: the drawn delivery note, the invoice, the
  certificate); `Layout` in the form properties switches a form over. `Printout` shows the
  PDF instead of the canvas.
- The editor hands the canvas the elements as flat rows (`mt_design`). The control turns them
  into a pdfme template and back, and writes the rows the user changed into the bound table
  before it raises `DESIGN`. What the canvas cannot draw - an image, a line that is not
  horizontal, an element of every page it only shows - comes back as it went.
- The control and the library are served by the BSP `Z2UI5_CCC` (`src/01`), which the abap2UI5
  frontend finds through its reserved resource root `z2ui5_ccc`. `z2ui5_cl_pdf_designer` adds
  the control to a view.

Three things to know before installing it on a system:

- **`Z2UI5_CCC` is the slot abap2UI5 reserves for a customer's own controls.** A system that
  already has a BSP of that name (from abap2UI5/customer-frontend-extension) cannot take this
  one beside it - the control would have to move into that BSP, or abap2UI5 would have to
  reserve a root for this addon.
- **A BSP needs Standard ABAP.** On ABAP Cloud, leave `src/01` out of the pull: forms with the
  flow layout are edited and printed as before, and an absolute form still prints - but a view
  with the canvas does not load without the BSP, so the absolute layout cannot be edited there.
- **The library is one BSP page of 8.6 MB** (pdfme with React and its other dependencies, 33,000
  lines of 255 characters). Whether every release imports and serves a page of that size has
  not been tried.

```bash
npm run build:bsp    # bundle pdfme (tools/build-pdfme.mjs), then generate src/01 (tools/app2bsp.mjs)
npm run check:js     # the control's syntax and the tests of its conversions
```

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
npm run serve        # http://localhost:8081/test/
npm test             # the browser smoke
```

The workflow `pages` builds and smoke-tests the site on every pull request and publishes it
from `main` with GitHub Pages - once Pages is switched on in the repository settings (source
"GitHub Actions").

## The classes

| Class | Purpose |
|---|---|
| `z2ui5_cl_pdf_editor` | the editor app |
| `z2ui5_cl_pdf_source` | the class of a form as source code: its name, its fields, its form and sample data read from it, a form written back into it, the call that prints it |
| `z2ui5_cl_pdf_samples` | the five forms to start from, each with the definition of its class |
| `z2ui5_cl_pdf_designer` | adds the canvas control to a view |
| `z2ui5_cl_pdf_form` | the form as data, and its printout |
| `z2ui5_if_pdf_data`, `z2ui5_cl_pdf_data_demo` | what makes a class a form, and one by example |
| `z2ui5_cl_pdf`, `_page`, `_layout`, `_font_std`, `_font_ttf`, `_image`, `_writer`, `z2ui5_if_pdf_font` | the PDF engine: document, drawing, flowing text and tables, fonts, images, file format |
| `z2ui5_cl_pdf_context`, `z2ui5_cx_pdf_error` | the system calls behind one class, and the exception |

Everything except the editor, the source class, the samples and the designer is a renamed copy of a class of
[abap-util](https://github.com/abap-util/abap-util) - see [AGENTS.md](AGENTS.md).

## What is missing

- **No test on a real system** - activation on NetWeaver 7.02, Standard ABAP and ABAP Cloud is
  the next step.
- **No authorization check**: whoever can start an abap2UI5 app can open the editor. It reads
  and writes nothing of the system - no class is created, no table touched - but add the
  check your system needs at the top of `main` before it leaves a sandbox.
- **The model is read, not compiled**: the code editor has no syntax check. A definition that
  does not compile is found when the exported class is activated.
- **Nothing is kept between sessions**: a form that was not copied out with `Export` is gone
  when the editor is closed.
- **A name the data class does not have is not marked**: a placeholder that is typed wrong
  prints as it is written.
- **No image upload** in the editor (the engine prints JPEG and PNG, an element of the type
  `IMAGE` takes the bytes from the data or from the form).
- **The canvas is not the printout**: it draws every text in one font (the printout has the
  font of the element), shows a table with three rows of placeholders, and knows nothing of
  images. A flow form switched to the absolute layout has its elements at the top left - they
  have no positions yet.
- **The BSP of the designer** has the three open points named [above](#the-designer).
- The engine: one font per text, standard fonts in the editor (an embedded TrueType font is
  there in the engine, not in the editor), no font subsetting, no barcodes.
