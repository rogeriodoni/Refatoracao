// Lista as colunas reais das tabelas de lookup usadas na Fase 6.
// docs/schema.sql eh UTF-16 (regra #14) - ler com encoding explicito.
const fs = require('fs');
const t = fs.readFileSync('C:/4c/docs/schema.sql', 'utf16le');
const want = process.argv.slice(2);

const blocks = {};
const re = /CREATE TABLE \[dbo\]\.\[(\w+)\]([\s\S]*?)\r?\nGO/gi;
let m;
while ((m = re.exec(t))) blocks[m[1].toLowerCase()] = m[2];

for (const n of want) {
  const b = blocks[n.toLowerCase()];
  if (!b) { console.log(n + ': *** TABELA NAO ENCONTRADA ***'); continue; }
  const cols = [...b.matchAll(/\[(\w+)\]\s+\[(\w+)\](\(([^)]*)\))?/g)]
    .filter(x => x[2] !== 'dbo')
    .map(x => x[1] + ' ' + x[2] + (x[4] ? '(' + x[4] + ')' : ''));
  console.log(n + ' [' + cols.length + ']: ' + cols.join(' | '));
  console.log('');
}
