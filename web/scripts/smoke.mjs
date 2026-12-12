/*
 * Browser smoke of the static build: the backend boots in the browser, the
 * editor opens on the class of a sample, a roundtrip answers, the preview
 * holds a PDF, a row is deleted and copied and both are undone, an attribute
 * typed into the definition becomes a field, the
 * canvas of a drawn sample takes a drag, Export shows the whole class and a
 * call, a pallet label has its barcodes and its logo on the canvas, a file
 * picked for an image goes into the form, an imported class comes back out
 * with its form - and is there again after a reload.
 *
 *   node scripts/smoke.mjs
 *
 * A blank page is what every failure of this build looks like, and nothing
 * but a browser sees it - so this runs before the site is published.
 */
import {chromium} from "playwright";
import {serve} from "./serve.mjs";

const PORT = 8391;
const problems = [];
const server = await serve(PORT);
const browser = await chromium.launch();
try {
  const page = await browser.newPage({viewport: {width: 1600, height: 950}});
  page.on("console", (message) => {
    if (message.type() === "error") problems.push(`console: ${message.text()}`);
  });
  page.on("pageerror", (error) => problems.push(`page error: ${error.message}`));
  page.on("response", (response) => {
    if (response.status() >= 400) problems.push(`HTTP ${response.status()} ${response.url()}`);
  });

  await page.goto(`http://localhost:${PORT}/app-pdf-form-editor/`, {waitUntil: "load", timeout: 120000});

  // the page opens like a playground: the class of the form as source on
  // the left, its printout on the right
  await page.waitForSelector(".ace_editor", {timeout: 120000});
  const source = (inDialog) => page.evaluate((dialog) => {
    const editors = [...document.querySelectorAll(dialog ? ".sapMDialog .ace_editor" : ".ace_editor")];
    return editors.map((element) => element.env.editor.getValue());
  }, inDialog);
  if (!(await source(false))[0].startsWith("CLASS zcl_delivery_note DEFINITION")) {
    problems.push("the editor does not open on the definition of the sample's class");
  }
  const pdf = () => page.evaluate(() => document.querySelector("iframe[title=Preview]")?.src || "");
  const first = await pdf();
  if (!first.startsWith("data:application/pdf;base64,JVBERi0")) {
    problems.push("the preview holds no PDF after the start");
  }
  const tab = async (name) => {
    await page.click(`.sapMSegBBtn:has-text("${name}")`);
    await page.waitForTimeout(1200);
  };
  // a form with changes is asked for before it is replaced
  const replace = async () => {
    const yes = page.locator('.sapMDialog button:has-text("Replace")');
    if (await yes.count()) {
      await yes.click();
      await page.waitForTimeout(1500);
    }
  };
  const sample = async (title) => {
    // the dialog lists the forms and prints the selected one; Open takes it
    await page.click('button:has-text("Samples")');
    await page.waitForSelector(".sapMDialog .sapMSLI", {timeout: 30000});
    await page.locator(".sapMDialog .sapMSLI", {has: page.getByText(title, {exact: true})}).click();
    await page.waitForTimeout(1500);
    await page.click('.sapMDialog button:has-text("Open")');
    await page.waitForTimeout(1500);
    await replace();
  };

  // a new element comes out of the menu Add
  const add = async (name) => {
    await page.click('button:has-text("Add")');
    await page.click(`[role="menuitem"]:has-text("${name}")`);
    await page.waitForTimeout(1500);
  };

  // one roundtrip that has to change the document
  await tab("Elements");
  await page.click("text=Headline");
  await page.waitForSelector("textarea", {timeout: 30000});
  await page.fill("textarea", "Smoke {VBELN}");
  await page.keyboard.press("Tab");
  await page.waitForFunction((before) => {
    const now = document.querySelector("iframe[title=Preview]")?.src || "";
    return now !== "" && now !== before;
  }, first, {timeout: 30000}).catch(() => problems.push("the preview did not change after an edit"));

  // a row has its bin and its copy, and the history takes both back - by
  // its button and by Ctrl+Z
  const rows = () => page.locator(".sapMCLI").count();
  const count = await rows();
  await page.locator(".sapMCLI").nth(2).locator('button[title="Delete"]').click();
  await page.waitForTimeout(1500);
  if (await rows() !== count - 1) problems.push("the bin of a row did not delete its element");
  await page.click('button[title="Undo (Ctrl+Z)"]');
  await page.waitForTimeout(1500);
  if (await rows() !== count) problems.push("Undo did not bring the deleted element back");
  await page.locator(".sapMCLI").nth(0).locator('button[title="Duplicate"]').click();
  await page.waitForTimeout(1500);
  if (await rows() !== count + 1) problems.push("Duplicate made no copy of the element");
  await page.keyboard.press("Control+z");
  await page.waitForTimeout(1500);
  if (await rows() !== count) problems.push("Ctrl+Z did not take the copy back");

  // the Delete key belongs to the list: with the focus on a row it deletes
  // the selected element, in an input field it deletes a character
  await page.locator(".sapMCLI").nth(3).click();
  await page.waitForTimeout(1500);
  await page.keyboard.press("Delete");
  await page.waitForTimeout(1500);
  if (await rows() !== count - 1) problems.push("the Delete key in the list did not delete the selected element");
  await page.click('button[title="Undo (Ctrl+Z)"]');
  await page.waitForTimeout(1500);
  const name = page.locator('.sapMPanel:has-text("Content") input').first();
  await name.click();
  await page.keyboard.press("Home");
  await page.keyboard.press("Delete");
  await page.waitForTimeout(1500);
  if (await rows() !== count) problems.push("the Delete key in an input field deleted an element");
  await page.keyboard.press("Tab");
  await page.waitForTimeout(1500);
  await page.click('button[title="Undo (Ctrl+Z)"]');
  await page.waitForTimeout(1500);

  // the eye of a row: the element stays in the list and leaves the printout
  const shown = await pdf();
  await page.locator(".sapMCLI").nth(1).locator('button[title^="Hide"]').click();
  await page.waitForTimeout(1500);
  if (await rows() !== count) problems.push("a hidden element left the list");
  if ((await pdf()) === shown) problems.push("a hidden element is still in the printout");
  await page.locator(".sapMCLI").nth(1).locator('button[title^="Hidden"]').click();
  await page.waitForTimeout(1500);
  if ((await pdf()) !== shown) problems.push("an element shown again is not in the printout");

  // the model is the source: an attribute typed into the definition is a
  // field of the form
  await tab("Class");
  await page.evaluate(() => {
    const editor = document.querySelector(".ace_editor").env.editor;
    editor.setValue(editor.getValue().replace("    DATA name    TYPE string.", "    DATA name    TYPE string.\n    DATA route   TYPE string."), -1);
    editor.focus();
    editor.blur();
  });
  await page.waitForTimeout(1500);
  await tab("Fields");
  await page.waitForSelector("text=ROUTE", {timeout: 30000})
    .catch(() => problems.push("an attribute added to the definition is no field of the form"));

  // a drawn sample: the designer control and pdfme load, draw the form, and
  // what is dragged stays where it was dropped after the roundtrip
  await sample("Delivery note, drawn");
  await page.waitForSelector('.selectable[title="Closing"]', {timeout: 60000});
  const top = () => page.evaluate(() => {
    const element = document.querySelector('.selectable[title="Closing"]');
    return element ? element.getBoundingClientRect().y : -1;
  });
  const box = await page.evaluate(() => {
    const r = document.querySelector('.selectable[title="Closing"]').getBoundingClientRect();
    return {x: r.x + 60, y: r.y + r.height / 2};
  });
  const before = await top();
  await page.mouse.click(box.x, box.y);
  await page.mouse.move(box.x, box.y);
  await page.mouse.down();
  await page.mouse.move(box.x, box.y + 80, {steps: 12});
  await page.mouse.up();
  await page.waitForTimeout(2500);
  const after = await top();
  if (!(after > before + 40)) problems.push(`the canvas did not keep a dragged element (top ${before} -> ${after})`);

  // a click on the canvas selects the element in the list, where its
  // properties are
  await tab("Elements");
  const picked = () => page.locator(".sapMCLI.sapMLIBSelected .sapMLabel").first().textContent().catch(() => "");
  const headline = await page.locator('.selectable[title="Headline"]').boundingBox();
  await page.mouse.click(headline.x + 40, headline.y + headline.height / 2);
  await page.waitForTimeout(2000);
  if ((await picked()) !== "Headline") problems.push(`a click on the canvas did not select the element in the list (${await picked()})`);

  // and a click in the list selects the element on the canvas: pdfme puts
  // its handles around it
  const handles = () => page.evaluate(() => [...document.querySelectorAll(".moveable-control-box")]
    .filter((box) => box.style.display !== "none" && box.querySelector(".moveable-control")).length);
  await page.keyboard.press("Escape");
  await page.locator(".sapMCLI", {has: page.locator(".sapMLabel", {hasText: /^Closing$/})}).click();
  await page.waitForTimeout(2500);
  const closing = await page.evaluate(() => {
    const element = document.querySelector('.selectable[title="Closing"]').getBoundingClientRect();
    return [...document.querySelectorAll(".moveable-control-box")].some((box) => {
      const first = box.querySelector(".moveable-control");
      if (!first || box.style.display === "none") return false;
      const at = first.getBoundingClientRect();
      return Math.abs(at.top - element.top) < 40 || Math.abs(at.bottom - element.bottom) < 40;
    });
  });
  if (!(await handles()) || !closing) problems.push("a click in the list did not select the element on the canvas");

  // Export: the whole class - the definition and an implementation with the
  // form in its get( ) - and the statements that print it
  await page.click('button:has-text("Export")');
  await page.waitForSelector(".sapMDialog .ace_editor", {timeout: 30000});
  await page.waitForTimeout(800);
  const exported = (await source(true))[0] || "";
  if (!exported.startsWith("CLASS zcl_delivery_note_drawn DEFINITION")
      || !exported.includes("    DATA vbeln   TYPE string.")
      || !exported.includes("CLASS zcl_delivery_note_drawn IMPLEMENTATION.")
      || !exported.includes('result = `<form version="1">')) {
    problems.push("Export is not the whole class of the sample with its form");
  }
  await page.click('.sapMDialog .sapMITBItem:has-text("Print it"), .sapMDialog .sapMITBFilter:has-text("Print it")');
  await page.waitForTimeout(800);
  if (!(await source(true)).some((text) => text.includes("=>print( lo_form )"))) {
    problems.push("Export shows no call that prints the form");
  }
  await page.click('.sapMDialog button:has-text("Close")');
  await page.waitForTimeout(500);

  // and the printout of that form is a PDF again
  await page.click('.sapMSegBBtn:has-text("Printout")');
  await page.waitForSelector("iframe[title=Preview]", {timeout: 30000});
  if (!(await pdf()).startsWith("data:application/pdf;base64,JVBERi0")) {
    problems.push("the printout of the absolute form is no PDF");
  }

  // a document of the warehouse: its barcodes and its logo on the canvas
  await page.click('.sapMSegBBtn:has-text("Canvas")');
  await sample("Pallet label (SSCC)");
  await page.waitForSelector('.selectable[title="SSCC barcode"]', {timeout: 60000})
    .catch(() => problems.push("the pallet label shows no barcode on the canvas"));
  if (!(await page.locator('.selectable[title="Logo"] img').count())) {
    problems.push("the pallet label shows no logo on the canvas");
  }

  // an image of the user's: picked as a file, carried by the form
  await page.click('button:has-text("New")');
  await page.waitForTimeout(1500);
  await replace();
  await tab("Elements");
  await add("Image");
  await page.setInputFiles('input[type="file"]', {
    name: "grey.png",
    mimeType: "image/png",
    buffer: Buffer.from("iVBORw0KGgoAAAANSUhEUgAAAAgAAAAICAAAAADhZOFXAAAADklEQVR4nGO4CwUMlDEAxbE3QUfnw0sAAAAASUVORK5CYII=", "base64"),
  });
  await page.waitForSelector("text=PNG, 8 x 8 pixels", {timeout: 30000})
    .catch(() => problems.push("an image picked as a file did not go into the form"));

  // a class goes in, a class comes out: the source of a class the page does
  // not have is imported, and Export hands it back with a form in its get( )
  const imported = [
    "CLASS zcl_smoke DEFINITION PUBLIC.",
    "  PUBLIC SECTION.",
    "    INTERFACES zabaputil_if_util_pdf_data.",
    "    DATA order_id TYPE string.",
    "ENDCLASS.",
    "",
    "CLASS zcl_smoke IMPLEMENTATION.",
    "  METHOD zabaputil_if_util_pdf_data~get.",
    "  ENDMETHOD.",
    "ENDCLASS.",
  ].join("\n");
  await page.click('button:has-text("Import")');
  await page.waitForSelector(".sapMDialog textarea", {timeout: 30000});
  await page.fill(".sapMDialog textarea", imported);
  await page.keyboard.press("Tab");
  await page.click('.sapMDialog button:has-text("Import")');
  await page.waitForSelector("text=PDF Form Editor: zcl_smoke", {timeout: 30000});
  await tab("Elements");
  await add("Text");
  await page.click('button:has-text("Export")');
  await page.waitForSelector(".sapMDialog .ace_editor", {timeout: 30000});
  await page.waitForTimeout(800);
  const code = (await source(true))[0] || "";
  if (!code.startsWith("CLASS zcl_smoke DEFINITION PUBLIC.") || !code.includes('result = `<form version="1">')) {
    problems.push("Export did not hand back the imported class with a form in its get( )");
  }
  await page.click('.sapMDialog button:has-text("Close")');
  await page.waitForTimeout(800);

  // the browser keeps the form: a page loaded again opens on it
  await page.reload({waitUntil: "load"});
  await page.waitForSelector("text=PDF Form Editor: zcl_smoke", {timeout: 120000})
    .catch(() => problems.push("the form of the last session did not come back after a reload"));
} catch (error) {
  problems.push(error.message);
} finally {
  await browser.close();
  server.close();
}

if (problems.length > 0) {
  console.error(`smoke: ${problems.length} problem(s)`);
  for (const problem of problems) console.error(`  ${problem}`);
  process.exit(1);
}
console.log("smoke: the editor boots, prints, reads its model from source, draws on the canvas, takes an image, exports a class and keeps it over a reload");
