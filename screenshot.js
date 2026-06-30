const { chromium } = require('playwright');
const path = require('path');

(async () => {
  const browser = await chromium.launch();
  const context = await browser.newContext({
    viewport: { width: 1440, height: 2800 },
    deviceScaleFactor: 2,
  });
  
  const page = await context.newPage();
  
  const filePath = path.join(__dirname, 'cesilap-landing.html');
  const fileUrl = 'file:///' + filePath.replace(/\\/g, '/');
  
  await page.goto(fileUrl);
  await page.waitForTimeout(1000); // Wait a bit for animations if any
  
  const outputPath = path.join(
    'C:', 'Users', 'Pablo', '.gemini', 'antigravity', 'brain', 'c3793069-8f6a-4ada-b466-1fdfe2229695', 'preview.png'
  );
  
  await page.screenshot({ path: outputPath, fullPage: true });
  console.log('Screenshot saved to:', outputPath);
  
  await browser.close();
})();
