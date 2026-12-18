// Checks the installed Node.js is new enough (used by install.bat / start.bat; also: npm run check:node).
const [major, minor] = process.versions.node.split('.').map(Number);
if (!(major > 20 || (major === 20 && minor >= 12))) {
  console.error(`\n  Node.js ${process.version} is too old. AU-LAB needs 20.12 or newer (22 LTS recommended).\n  Download the current LTS from https://nodejs.org and run this again.\n`);
  process.exit(1);
}
console.log(`  Node.js ${process.version} - OK`);
