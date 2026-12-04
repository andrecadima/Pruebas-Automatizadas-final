const fs = require('fs');

function rebuildCucumberReport(cucumberHtmlPath, outputPath) {
  if (!fs.existsSync(cucumberHtmlPath)) return;

  const html = fs.readFileSync(cucumberHtmlPath, 'utf8');

  // Extract CUCUMBER_MESSAGES script block from raw Cucumber HTML
  const msgMatch = html.match(/<script>\s*(window\.CUCUMBER_MESSAGES\s*=\s*\[[\s\S]*?\]);\s*<\/script>/i);
  const msgScript = (msgMatch ? msgMatch[1].trim() : 'window.CUCUMBER_MESSAGES = [];')
    .replace(/<\/script/gi, '<\\/script');

  console.log('Extracted messages length:', msgScript.length);

  // Locate official Cucumber HTML formatter assets
  const assetPaths = [
    process.env.CUCUMBER_FORMATTER_ASSETS,
    'node_modules/@cucumber/html-formatter/dist/main.js',
    'C:\\Users\\Camila Carvajal\\.local\\share\\gem\\ruby\\3.4.0\\gems\\cucumber-html-formatter-24.4.0\\assets\\main.js',
    'C:\\Users\\Camila Carvajal\\.local\\share\\gem\\ruby\\3.4.0\\gems\\cucumber-html-formatter-21.15.1\\assets\\main.js'
  ].filter(Boolean);

  let mainJs = '';
  let css = '';

  for (const p of assetPaths) {
    if (fs.existsSync(p)) {
      mainJs = fs.readFileSync(p, 'utf8').trim();
      const cssPath = p.replace('main.js', 'main.css');
      if (fs.existsSync(cssPath)) {
        css = fs.readFileSync(cssPath, 'utf8');
      }
      break;
    }
  }

  const rebuiltHtml = `<!DOCTYPE html>
<html lang="en">
<head>
  <title>Cucumber</title>
  <meta content="text/html;charset=utf-8" http-equiv="Content-Type">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <style>${css}</style>
</head>
<body>
<div id="content"></div>
<script>
${msgScript};
</script>
<script>
${mainJs}
</script>
</body>
</html>`;

  fs.writeFileSync(outputPath, rebuiltHtml, 'utf8');
  console.log('Successfully rebuilt clean HTML report at:', outputPath);
}

const inputReport = process.argv[2] || 'reports/full_report.html';
const outputReport = process.argv[3] || inputReport;
rebuildCucumberReport(inputReport, outputReport);
