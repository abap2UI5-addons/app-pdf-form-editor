// Bundles pdfme (https://pdfme.com, MIT) into one UI5 module:
// app/webapp/pdf/pdfme.js, the library the control z2ui5_ccc.pdf.Designer
// loads.
//
//   npm run build:pdfme
//
// pdfme is published as ES modules with a tree of dependencies (React, antd,
// pdf-lib, fontkit). A BSP serves single files to the UI5 loader, so esbuild
// makes one script of it and this file wraps the script in sap.ui.define.
// The lines are then broken for the BSP page format (tools/wrap-lines.mjs) -
// nothing but newlines is added to the bundle.
//
// The versions are pinned exactly in package.json: the generated file is
// committed as a BSP page (src/01), and a rebuild of the same commit has to
// write the same bytes.
import { tokenizer, tokTypes } from "acorn";
import { build } from "esbuild";
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { overlongLines, wrapJs } from "./wrap-lines.mjs";

const TARGET = "app/webapp/pdf/pdfme.js";
const LICENSES = "THIRD_PARTY_LICENSES.txt";
const GLOBAL = "__z2ui5_pdfme";
// the BSP page format takes 255 characters a line
const LINE_WIDTH = 255;

// the package does not export its package.json, so the file is read
const version = (name) =>
  JSON.parse(readFileSync(`node_modules/${name}/package.json`, "utf8")).version;

const result = await build({
  entryPoints: ["tools/pdfme-entry.js"],
  bundle: true,
  format: "iife",
  globalName: GLOBAL,
  minify: true,
  write: false,
  outfile: "pdfme.js",
  // the licence comments of everything in the bundle, in a file of their own
  legalComments: "external",
  // ASCII only: a BSP page is text in the code page of the system
  charset: "ascii",
  // Node's modules are named by code paths a browser never takes
  external: ["node:*"],
  // pdfme's PDF importer computes the URLs of its worker and of pdfium's
  // WebAssembly from import.meta.url when the module loads. A script has no
  // such URL; the form's page is a blank one, so neither is ever fetched,
  // and the name only has to be one `new URL( )` accepts.
  define: { "import.meta.url": '"https://pdfme.invalid/"' },
});

// Two things of the bundle have no faithful place on a BSP page, and are
// written another way that reads the same:
//
// - A regular expression literal cannot be continued on the next line, and
//   the bundle has a dozen that are longer than a BSP line (lists of HTML
//   entities, of currencies, of month names). `new RegExp(source, flags)`
//   builds the same expression from a string, and a string can be continued.
// - A system keeps a page as lines of 255 characters and gives it back
//   without the blanks at the end of a line. A template literal whose text
//   has a blank before a line break would lose that blank - so such a line
//   break is written as the escape \n, which is the same text.
//
// Nothing else of the bundle is rewritten.
const REGEX_MAX = 200;

function rewrite(source) {
  const edits = [];
  let regexes = 0;
  let templates = 0;
  const ascii = (text) =>
    JSON.stringify(text).replace(/[\u0080-\uffff]/g, (c) => `\\u${c.charCodeAt(0).toString(16).padStart(4, "0")}`);
  for (const token of tokenizer(source, { ecmaVersion: "latest" })) {
    if (token.type === tokTypes.regexp && token.end - token.start > REGEX_MAX) {
      regexes += 1;
      edits.push({
        start: token.start,
        end: token.end,
        text: `new RegExp(${ascii(token.value.pattern)},${ascii(token.value.flags)})`,
      });
    } else if (token.type === tokTypes.template) {
      const raw = source.slice(token.start, token.end);
      if (/[ \t]\n/.test(raw)) {
        templates += 1;
        edits.push({ start: token.start, end: token.end, text: raw.replace(/([ \t])\n/g, "$1\\n") });
      }
    }
  }
  let result = source;
  for (const edit of edits.reverse()) {
    result = result.slice(0, edit.start) + edit.text + result.slice(edit.end);
  }
  return { text: result, regexes, templates };
}

// the text of every template literal, as the program sees it
const templateTexts = (source) => {
  const list = [];
  for (const token of tokenizer(source, { ecmaVersion: "latest" })) {
    if (token.type === tokTypes.template) list.push(token.value.cooked);
  }
  return list;
};

const output = (suffix) => {
  const file = result.outputFiles.find((entry) => entry.path.endsWith(suffix));
  if (!file) {
    console.error(`build-pdfme: esbuild wrote no ${suffix}`);
    process.exit(1);
  }
  return new TextDecoder().decode(file.contents);
};
const original = output("pdfme.js");
const rewritten = rewrite(original);
if (JSON.stringify(templateTexts(original)) !== JSON.stringify(templateTexts(rewritten.text))) {
  console.error("build-pdfme: a template literal reads differently after the rewrite");
  process.exit(1);
}
const bundle = rewritten.text;
const module =
  `// pdfme ${version("@pdfme/ui")} (https://pdfme.com, MIT), with its dependencies, as one UI5 module.\n` +
  "// The licence notices of what is bundled: THIRD_PARTY_LICENSES.txt in the repository.\n" +
  "// Generated by tools/build-pdfme.mjs - do not edit.\n" +
  "sap.ui.define([], function () {\n" +
  `${bundle}\n` +
  `return ${GLOBAL};\n` +
  "});\n";

// A line the wrapper left too long (it loses track of a template literal now
// and then, and takes no break until the statement ends) is broken here,
// after a comma or a semicolon that is outside of every string and template
// of that line.
function breakLine(line) {
  const out = [];
  let rest = line;
  while (rest.length > LINE_WIDTH) {
    let depth = 0;
    let at = -1;
    try {
      for (const token of tokenizer(rest, { ecmaVersion: "latest" })) {
        if (token.end > LINE_WIDTH - 15) break;
        if (token.type === tokTypes.backQuote) depth = depth === 0 ? 1 : depth - 1;
        else if (token.type === tokTypes.dollarBraceL) depth += 1;
        else if (token.type === tokTypes.braceR && depth > 1) depth -= 1;
        else if (depth === 0 && (token.type === tokTypes.comma || token.type === tokTypes.semi)) at = token.end;
      }
    } catch {
      // a line that does not tokenize by itself is left as it is - and reported
    }
    if (at <= 0) break;
    out.push(rest.slice(0, at));
    rest = rest.slice(at);
  }
  out.push(rest);
  return out.join("\n");
}

// What the browser reads: the kind and the value of every token. A newline
// that landed inside a string, a template or a regular expression would
// change a value, one that ended a statement early would change the kinds.
function meaning(source) {
  const list = [];
  for (const token of tokenizer(source, { ecmaVersion: "latest" })) {
    const value =
      token.type === tokTypes.template ? token.value.cooked
      : token.type === tokTypes.regexp ? `${token.value.pattern}/${token.value.flags}`
      : token.value;
    list.push(`${token.type.label}\u0000${String(value)}`);
  }
  return list;
}

const wrapped = wrapJs(module)
  .split("\n")
  .map((line) => (line.length > LINE_WIDTH ? breakLine(line) : line))
  .join("\n");

const long = overlongLines(wrapped, LINE_WIDTH);
if (long.length > 0) {
  for (const line of wrapped.split("\n")) if (line.length > LINE_WIDTH) console.error(line);
  console.error(`build-pdfme: ${long.length} line(s) are longer than ${LINE_WIDTH} characters after wrapping`);
  process.exit(1);
}

// what a system would hand back has to be what is written here
const trimmed = wrapped.split("\n").filter((line) => /[ \t]$/.test(line)).length;
if (trimmed > 0) {
  console.error(`build-pdfme: ${trimmed} line(s) end in a blank, which a BSP page does not keep`);
  process.exit(1);
}

const before = meaning(module);
const after = meaning(wrapped);
const differs = before.length !== after.length || before.some((token, index) => token !== after[index]);
if (differs) {
  console.error("build-pdfme: the wrapped file does not read as the bundle does - a line break changed a token");
  process.exit(1);
}

writeFileSync(
  LICENSES,
  "The licence notices of pdfme and of the packages bundled with it into the BSP page\n" +
    "src/01/z2ui5_ccc.wapa.pdf_-pdfme.js, as their sources carry them.\n" +
    "Generated by tools/build-pdfme.mjs - do not edit.\n\n" +
    output(".LEGAL.txt"),
  "utf8",
);

mkdirSync("app/webapp/pdf", { recursive: true });
writeFileSync(TARGET, wrapped, "utf8");
console.log(
  `build-pdfme: ${TARGET}, ${(wrapped.length / 1e6).toFixed(1)} MB, ${wrapped.split("\n").length} lines, ` +
    `${rewritten.regexes} long regular expressions as strings, ${rewritten.templates} line breaks in templates escaped`,
);
