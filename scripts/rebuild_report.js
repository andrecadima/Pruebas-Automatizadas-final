const fs = require('node:fs');
const path = require('node:path');

const reportsDirectory = path.resolve(__dirname, '..', 'reports');

function resolveReport(fileName) {
  const reportPath = path.resolve(fileName);
  if (path.relative(reportsDirectory, path.dirname(reportPath)) !== ''
      || path.extname(reportPath).toLowerCase() !== '.html') {
    throw new Error('Choose an HTML file directly inside reports/.');
  }

  const file = fs.lstatSync(reportPath, { throwIfNoEntry: false });
  if (file && !file.isFile()) {
    throw new Error('The report path must be a regular file.');
  }
  return reportPath;
}

function rebuildCucumberReport(inputPath, outputPath) {
  const html = fs.readFileSync(resolveReport(inputPath), 'utf8');
  const messagesBlock = /(<script>\s*)(window\.CUCUMBER_MESSAGES\s*=\s*\[[\s\S]*?\];)(\s*<\/script>)/i;
  const match = html.match(messagesBlock);
  if (!match) {
    throw new Error('The input does not contain a Cucumber messages block.');
  }

  const [, opening, messages, closing] = match;
  const escapedMessages = messages.replace(/<\/script/gi, (tag) => '<\\/' + tag.slice(2));
  // The original report already contains the formatter and its styles.
  const rebuilt = html.replace(messagesBlock, () => opening + escapedMessages + closing);
  const destination = resolveReport(outputPath);
  fs.writeFileSync(destination, rebuilt, 'utf8');
  console.log('Rebuilt Cucumber report:', destination);
}

const inputReport = process.argv[2] || 'reports/full_report.html';
const outputReport = process.argv[3] || inputReport;
try {
  rebuildCucumberReport(inputReport, outputReport);
} catch (error) {
  console.error(`Could not rebuild the Cucumber report. ${error.message}`);
  process.exitCode = 1;
}
