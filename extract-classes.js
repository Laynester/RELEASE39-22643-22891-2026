const fs = require('fs');
const path = require('path');

const srcDir = path.join(__dirname, 'src');
const outFile = path.join(__dirname, 'classes.txt');
const entries = [];

function walk(dir) {
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    const full = path.join(dir, entry.name);
    if (entry.isDirectory()) {
      walk(full);
    } else if (entry.isFile() && entry.name.endsWith('.as') && entry.name !== 'habbo.as') {
      const content = fs.readFileSync(full, 'utf8');
      const pkgMatch = content.match(/^package\s+([\w.]+)/m);
      const classMatch = content.match(/public\s+(class|interface)\s+(\w+)/);
      if (classMatch) {
        const pkg = pkgMatch ? pkgMatch[1] : '';
        const cls = classMatch[2];
        entries.push(pkg ? `import ${pkg}.${cls}; ${pkg}.${cls};` : `import ${cls}; ${cls};`);
      }
    }
  }
}

walk(srcDir);
entries.sort();
fs.writeFileSync(outFile, entries.join('\n') + '\n', 'utf8');
console.log(`Wrote ${entries.length} entries to ${outFile}`);
