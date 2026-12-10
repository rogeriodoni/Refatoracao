const fs = require('fs');
const L = fs.readFileSync('emitlkp.js', 'utf8').split('\n');
for (let i = 0; i < L.length; i++) {
  if (L[i].indexOf('const b = m.body.replace(') >= 0) {
    L[i] = '  const b = juntarContinuacoes(m.body);';
    // remove a linha orfa seguinte (resto da regex quebrada)
    if (L[i + 1].indexOf('/g,') >= 0) L.splice(i + 1, 1);
    break;
  }
}
const helper = [
  '',
  '// junta as continuacoes de linha (";" no fim) para casar assinaturas multi-linha',
  'function juntarContinuacoes(txt) {',
  '  const re = new RegExp(";[ \\\\t]*\\\\r?\\\\n[ \\\\t]*", "g");',
  '  return txt.replace(re, " ");',
  '}',
  ''
].join('\n');
let s = L.join('\n');
s = s.replace('const specs = [];', helper + '\nconst specs = [];');
fs.writeFileSync('emitlkp.js', s);
console.log('ok');
