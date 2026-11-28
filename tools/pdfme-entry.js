// What the designer control needs of pdfme: the canvas and the element types
// a form can print - texts, tables, lines, boxes, images and barcodes.
// tools/build-pdfme.mjs bundles this into one UI5 module.
import { Designer } from "@pdfme/ui";
import { text, multiVariableText, table, line, rectangle, image, barcodes } from "@pdfme/schemas";

// barcodes: Code 128 and the others pdfme has; the canvas offers Code 128
export { Designer, text, multiVariableText, table, line, rectangle, image, barcodes };
