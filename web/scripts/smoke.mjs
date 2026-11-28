/*
 * Browser smoke of the static build: the backend boots in the browser, the
 * editor opens, a roundtrip answers and the preview holds a PDF.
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
console.log("smoke: the editor boots, answers a roundtrip and renders a PDF");
