/*
 * Browser smoke of the static build: the backend boots in the browser, the
 * editor opens, a roundtrip answers, the preview holds a PDF, the canvas of
 * an absolute form draws and takes a drag, and a pasted class comes back out
 * with its form.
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

  await page.goto(`http://localhost:${PORT}/test/`, {waitUntil: "load", timeout: 120000});
  await page.waitForSelector("text=Elements", {timeout: 120000});

  const pdf = () => page.evaluate(() => document.querySelector("iframe")?.src || "");
  const first = await pdf();
  if (!first.startsWith("data:application/pdf;base64,JVBERi0")) {
    problems.push("the preview holds no PDF after the start");
  }

  // one roundtrip that has to change the document
  await page.click("text=Headline");
  await page.waitForSelector("textarea", {timeout: 30000});
  await page.fill("textarea", "Smoke {VBELN}");
  await page.keyboard.press("Tab");
  await page.waitForFunction((before) => {
    const now = document.querySelector("iframe")?.src || "";
    return now !== "" && now !== before;
  }, first, {timeout: 30000}).catch(() => problems.push("the preview did not change after an edit"));

  // the canvas of an absolute form: the designer control and pdfme load,
  // draw the form, and what is dragged stays where it was dropped after the
  // roundtrip that follows
  await page.click("text=Designer sample");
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

  // and the printout of that form is a PDF again
  await page.click("text=Printout");
  await page.waitForSelector("iframe", {timeout: 30000});
  if (!(await pdf()).startsWith("data:application/pdf;base64,JVBERi0")) {
    problems.push("the printout of the absolute form is no PDF");
  }

  // Export is a whole class, also for the sample: the demo class, written
  // from its public attributes
  await page.click('button:has-text("Sample")');
  await page.waitForTimeout(1500);
  await page.click('button:has-text("Export")');
  await page.waitForSelector(".sapMDialog textarea", {timeout: 30000});
  const sample = await page.evaluate(() => document.querySelector(".sapMDialog textarea").value);
  if (!sample.startsWith("CLASS z2ui5_cl_pdf_data_demo DEFINITION") || !sample.includes("DATA vbeln TYPE string.")) {
    problems.push("Export of the sample is not the demo class with its attributes");
  }
  await page.click('.sapMDialog button:has-text("Close")');
  await page.waitForTimeout(500);

  // a class goes in, a class comes out: the source of a class the page does
  // not have is imported, its fields are listed, and Export hands the class
  // back with a form in its get( )
  const source = [
    "CLASS zcl_smoke DEFINITION PUBLIC.",
    "  PUBLIC SECTION.",
    "    INTERFACES z2ui5_if_pdf_data.",
    "    DATA order_id TYPE string.",
    "ENDCLASS.",
    "",
    "CLASS zcl_smoke IMPLEMENTATION.",
    "  METHOD z2ui5_if_pdf_data~get.",
    "  ENDMETHOD.",
    "ENDCLASS.",
  ].join("\n");
  await page.click('button:has-text("Import")');
  await page.waitForSelector(".sapMDialog textarea", {timeout: 30000});
  await page.fill(".sapMDialog textarea", source);
  await page.keyboard.press("Tab");
  await page.click('.sapMDialog button:has-text("Import")');
  await page.waitForSelector("text=ORDER_ID", {timeout: 30000});
  await page.click('button:has-text("Text")');
  await page.waitForTimeout(1500);
  await page.click('button:has-text("Export")');
  await page.waitForSelector(".sapMDialog textarea", {timeout: 30000});
  const code = await page.evaluate(() => document.querySelector(".sapMDialog textarea").value);
  if (!code.startsWith("CLASS zcl_smoke DEFINITION PUBLIC.") || !code.includes('result = `<form version="1">')) {
    problems.push("Export did not hand back the imported class with a form in its get( )");
  }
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
console.log("smoke: the editor boots, prints, draws on the canvas and turns a pasted class into a form");
