# PDF form editor

A form editor for PDF documents, as an [abap2UI5](https://github.com/abap2UI5/abap2UI5) app - and
the engine that prints the forms, written in plain ABAP. No Adobe Document Services, no Smart
Forms, no spool, no external service.

![The editor: elements, properties, preview](docs/editor.png)

> **Status: a first version.** Nothing here has run on an SAP system yet - it is checked by the
> lints for Standard ABAP, ABAP Cloud and the 7.02 downport, by unit tests in the transpiled
> framework and in a headless browser. See [What is missing](#what-is-missing).

## What it does

- **The editor** (`z2ui5_cl_pdf_editor`): the elements of a form on the left, the properties of
  the selected one in the middle, the printout on the right. Every change prints the form again.
- **A form is data** (`z2ui5_cl_pdf_form=>ty_s_form`): a list of elements, each either in the
  flow - texts, tables, rules and spaces follow each other down the page and go on on the next
  one - or fixed at a position of the first or of every page (an address window, a logo line).
- **Placeholders**: a text names components of the data in braces, `Dear {NAME}`,
  `{HEADER-CITY}`. A table names the table component its rows come from and one component per
  column. Printed without data, a form shows its placeholders - that is what the preview does.
- **Storage**: a form is saved under its name in the table `Z2UI5_T_PDF_91`.

## Print a form from ABAP

```abap
DATA(ls_form) = z2ui5_cl_pdf_editor=>load( `DELIVERY_NOTE` ).
DATA(lv_pdf)  = z2ui5_cl_pdf_form=>render( val  = ls_form
                                           data = ls_delivery ). " => xstring
```

`ls_delivery` is any structure with the components the form names: `VBELN`, `NAME`, a table
`T_ITEMS` with `POSNR`, `MATNR`, ... The editor is not needed to print - `z2ui5_cl_pdf_form` and
the classes under it have no dependency on abap2UI5.

## Installation

Install [abap2UI5](https://github.com/abap2UI5/abap2UI5) (1.151.0 or newer), then this repository
with [abapGit](https://abapgit.org), and start the editor with `?app_start=z2ui5_cl_pdf_editor`.

## The classes

| Class | Purpose |
|---|---|
| `z2ui5_cl_pdf_editor` | the editor app |
| `z2ui5_cl_pdf_form` | the form as data, and its printout |
| `z2ui5_cl_pdf`, `_page`, `_layout`, `_font_std`, `_font_ttf`, `_image`, `_writer`, `z2ui5_if_pdf_font` | the PDF engine: document, drawing, flowing text and tables, fonts, images, file format |
| `z2ui5_cl_pdf_db`, `z2ui5_t_pdf_91` | the key-value store the forms are saved in |
| `z2ui5_cl_pdf_context`, `z2ui5_cx_pdf_error` | the system calls behind one class, and the exception |

Everything except the editor is a renamed copy of a class of
[abap-util](https://github.com/abap-util/abap-util) - see [AGENTS.md](AGENTS.md).

## What is missing

- **No test on a real system** - activation on NetWeaver 7.02, Standard ABAP and ABAP Cloud is
  the next step.
- **No authorization check**: whoever can start an abap2UI5 app can open the editor and save a
  form. Add the check your system needs at the top of `main` before it leaves a sandbox.
- **The preview prints without data.** There is no connection to a data source yet: the names in
  braces are typed, not picked from a structure.
- **No image upload** in the editor (the engine prints JPEG and PNG, an element of the type
  `IMAGE` takes the bytes from the data or from the form).
- **No drag and drop**: positions are numbers.
- The engine: one font per text, standard fonts in the editor (an embedded TrueType font is
  there in the engine, not in the editor), no font subsetting, no barcodes.
