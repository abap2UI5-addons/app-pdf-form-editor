// What the designer control needs of pdfme: the canvas and the element types
// a form can print. tools/build-pdfme.mjs bundles this into one UI5 module.
import { Designer } from "@pdfme/ui";
import { text, multiVariableText, table, line, rectangle } from "@pdfme/schemas";

export { Designer, text, multiVariableText, table, line, rectangle };
