// Driver: emite os metodos ConfigurarCamposPagina9/10/11 (+ sub-paginas)
const fs = require('fs');
const g = require('./gen9.js');
const DQ = g.DQ;

const I = n => ' '.repeat(n);

function pageBlock(pfVar, pageIdx, pm, indent) {
  // pm = propriedades PageN.* do dump
  const out = [];
  out.push(indent + 'WITH ' + pfVar + '.Page' + pageIdx);
  const keys = Object.keys(pm).filter(k => k !== 'Name');
  const w = keys.reduce((a, n) => Math.max(a, n.length), 1);
  const order = ['Caption', 'FontName', 'FontSize', 'BackColor', 'ForeColor', 'Picture'];
  keys.sort((a, b) => (order.indexOf(a) < 0 ? 99 : order.indexOf(a)) - (order.indexOf(b) < 0 ? 99 : order.indexOf(b)));
  for (const k of keys) {
    const v = pm[k];
    if (k === 'Picture') {
      const f = v.replace(/"/g, '').replace(/\\/g, '/').split('/').pop();
      out.push(indent + '    IF FILE(gc_4c_CaminhoIcones + ' + DQ + f + DQ + ')');
      out.push(indent + '        .Picture = gc_4c_CaminhoIcones + ' + DQ + f + DQ);
      out.push(indent + '    ENDIF');
      continue;
    }
    let rhs;
    if (k === 'Caption') rhs = g.esc(v.replace(/^"|"$/g, ''));
    else if (/Color$/.test(k)) rhs = g.rgb(v);
    else if (/^"/.test(v)) rhs = g.esc(v.replace(/^"|"$/g, ''));
    else rhs = v;
    out.push(indent + '    ' + ('.' + k).padEnd(w + 1) + ' = ' + rhs);
  }
  out.push(indent + 'ENDWITH');
  return out;
}

// emite um PageFrame aninhado: cria o objeto, configura cada Page, e devolve
// a lista de sub-paginas (indice -> caminho legado) para os metodos filhos
function emitNestedPageFrame(path, parentVar, pfName, indent, names) {
  const { pm, groups } = g.parsePm(path);
  const out = [];
  out.push(indent + '*-- ' + path.split('.').pop() + ' (PageFrame aninhado do legado)');
  out.push(indent + parentVar + '.AddObject(' + DQ + pfName + DQ + ', ' + DQ + 'PageFrame' + DQ + ')');
  out.push(indent + 'WITH ' + parentVar + '.' + pfName);
  const keep = {};
  ['PageCount', 'Top', 'Left', 'Width', 'Height', 'ActivePage', 'Tabs', 'TabStyle', 'TabStretch'].forEach(k => {
    if (k in pm) keep[k] = pm[k];
  });
  const w = Object.keys(keep).reduce((a, n) => Math.max(a, n.length), 1);
  const ordp = ['PageCount', 'Top', 'Left', 'Width', 'Height', 'Tabs', 'TabStyle', 'TabStretch', 'ActivePage'];
  Object.keys(keep).sort((a, b) => ordp.indexOf(a) - ordp.indexOf(b))
    .forEach(k => out.push(indent + '    ' + ('.' + k).padEnd(w + 1) + ' = ' + keep[k]));
  out.push(indent + '    ' + '.Visible'.padEnd(w + 1) + ' = .T.');
  out.push(indent + 'ENDWITH');
  out.push('');
  const n = parseInt(pm['PageCount'] || '1', 10);
  for (let i = 1; i <= n; i++) {
    const gp = groups['Page' + i] || {};
    out.push(...pageBlock(parentVar + '.' + pfName, i, gp, indent));
    out.push('');
  }
  names.add(pfName);
  return { code: out, pageCount: n };
}

function emitChildren(path, parentVar, indent, names) {
  const out = [];
  for (const c of g.children(path)) {
    if ((c.base || '').toLowerCase() === 'pageframe') continue; // tratado pelo chamador
    out.push(...g.emitObject(c.path, parentVar, indent, names));
  }
  return out;
}

const chunks = [];
const allNames = new Set();

// ---------------------------------------------------------------- Pagina 9
{
  const names = new Set(); allNames.add('P9');
  const out = [];
  out.push(I(4) + '*' + '-'.repeat(74));
  out.push(I(4) + '* ConfigurarCamposPagina9 - pagina "Diversos" (SIGPARAM.Page.Page9).');
  out.push(I(4) + '* A pagina do legado NAO tem controle direto nenhum: todo o conteudo esta');
  out.push(I(4) + '* dentro de um PageFrame ANINHADO de 7 paginas (SIGPARAM.Page.Page9.Pageframe1),');
  out.push(I(4) + '* cujas abas o legado MOSTRA (Tabs default = .T.) - por isso aqui o');
  out.push(I(4) + '* pgf_4c_Divisoes nao repete o Top = -48 do PageFrame externo: os Top/Left');
  out.push(I(4) + '* dos controles das sub-paginas ja sao relativos a cada Page e a transcricao');
  out.push(I(4) + '* segue 1:1 com o dump (sem offset).');
  out.push(I(4) + '*' + '-'.repeat(74));
  out.push(I(4) + 'PROTECTED PROCEDURE ConfigurarCamposPagina9()');
  out.push(I(8) + 'LOCAL loc_oPag');
  out.push(I(8) + 'loc_oPag = THIS.pgf_4c_Paginas.Page9');
  out.push('');
  const r = emitNestedPageFrame('SIGPARAM.Page.Page9.Pageframe1', 'loc_oPag', 'pgf_4c_Divisoes', I(8), names);
  out.push(...r.code);
  out.push(I(8) + '*-- Controles de cada sub-pagina (metodos dedicados para manter cada');
  out.push(I(8) + '*-- PROCEDURE legivel - o legado tem 240 objetos nestas 7 paginas)');
  for (let i = 1; i <= r.pageCount; i++) out.push(I(8) + 'THIS.ConfigurarDivisao9_' + i + '()');
  out.push(I(4) + 'ENDPROC');
  out.push('');
  chunks.push(out.join('\r\n'));

  for (let i = 1; i <= r.pageCount; i++) {
    const base = 'SIGPARAM.Page.Page9.Pageframe1.Page' + i;
    const sub = [];
    const nm = new Set();
    const pfChild = g.children(base).filter(c => (c.base || '').toLowerCase() === 'pageframe');
    sub.push(I(4) + '*' + '-'.repeat(74));
    sub.push(I(4) + '* ConfigurarDivisao9_' + i + ' - ' + base.replace('SIGPARAM.Page.', '') +
      ' (' + g.children(base).length + ' objetos no dump)');
    sub.push(I(4) + '*' + '-'.repeat(74));
    sub.push(I(4) + 'PROTECTED PROCEDURE ConfigurarDivisao9_' + i + '()');
    sub.push(I(8) + 'LOCAL loc_oPag');
    sub.push(I(8) + 'loc_oPag = THIS.pgf_4c_Paginas.Page9.pgf_4c_Divisoes.Page' + i);
    sub.push('');
    sub.push(...emitChildren(base, 'loc_oPag', I(8), nm));
    let inner = null;
    if (pfChild.length) {
      inner = emitNestedPageFrame(pfChild[0].path, 'loc_oPag', 'pgf_4c_Integracoes', I(8), nm);
      sub.push(...inner.code);
      for (let j = 1; j <= inner.pageCount; j++) sub.push(I(8) + 'THIS.ConfigurarIntegracao9_' + i + '_' + j + '()');
    }
    sub.push(I(4) + 'ENDPROC');
    sub.push('');
    chunks.push(sub.join('\r\n'));

    if (inner) {
      for (let j = 1; j <= inner.pageCount; j++) {
        const b2 = pfChild[0].path + '.Page' + j;
        const s2 = [];
        const nm2 = new Set();
        s2.push(I(4) + '*' + '-'.repeat(74));
        s2.push(I(4) + '* ConfigurarIntegracao9_' + i + '_' + j + ' - ' + b2.replace('SIGPARAM.Page.', '') +
          ' (' + g.children(b2).length + ' objetos no dump)');
        s2.push(I(4) + '*' + '-'.repeat(74));
        s2.push(I(4) + 'PROTECTED PROCEDURE ConfigurarIntegracao9_' + i + '_' + j + '()');
        s2.push(I(8) + 'LOCAL loc_oPag');
        s2.push(I(8) + 'loc_oPag = THIS.pgf_4c_Paginas.Page9.pgf_4c_Divisoes.Page' + i +
          '.pgf_4c_Integracoes.Page' + j);
        s2.push('');
        s2.push(...emitChildren(b2, 'loc_oPag', I(8), nm2));
        s2.push(I(4) + 'ENDPROC');
        s2.push('');
        chunks.push(s2.join('\r\n'));
      }
    }
  }
}

// --------------------------------------------------------------- Pagina 10
{
  const names = new Set();
  const base = 'SIGPARAM.Page.Page10';
  const out = [];
  out.push(I(4) + '*' + '-'.repeat(74));
  out.push(I(4) + '* ConfigurarCamposPagina10 - pagina "Inventario / Producao"');
  out.push(I(4) + '* (SIGPARAM.Page.Page10 legado - ' + g.children(base).length + ' objetos).');
  out.push(I(4) + '* Top/Left/Width/Height/Font/cores EXATOS do dump (PILAR 1), sem offset.');
  out.push(I(4) + '*' + '-'.repeat(74));
  out.push(I(4) + 'PROTECTED PROCEDURE ConfigurarCamposPagina10()');
  out.push(I(8) + 'LOCAL loc_oPag');
  out.push(I(8) + 'loc_oPag = THIS.pgf_4c_Paginas.Page10');
  out.push('');
  out.push(...emitChildren(base, 'loc_oPag', I(8), names));
  out.push(I(4) + 'ENDPROC');
  out.push('');
  chunks.push(out.join('\r\n'));
}

// --------------------------------------------------------------- Pagina 11
{
  const names = new Set();
  const base = 'SIGPARAM.Page.Page12';
  const out = [];
  out.push(I(4) + '*' + '-'.repeat(74));
  out.push(I(4) + '* ConfigurarCamposPagina11 - pagina "Fiscal / TEF".');
  out.push(I(4) + '* ATENCAO: no dump esta pagina se chama Page12 (Name = "Page12"), mas eh a');
  out.push(I(4) + '* 11a e ULTIMA do PageFrame (PageCount = 11) - o nome nao eh o indice.');
  out.push(I(4) + '* Igual a Page9, todo o conteudo esta num PageFrame ANINHADO (2 paginas).');
  out.push(I(4) + '*' + '-'.repeat(74));
  out.push(I(4) + 'PROTECTED PROCEDURE ConfigurarCamposPagina11()');
  out.push(I(8) + 'LOCAL loc_oPag');
  out.push(I(8) + 'loc_oPag = THIS.pgf_4c_Paginas.Page11');
  out.push('');
  const r = emitNestedPageFrame(base + '.Pageframe1', 'loc_oPag', 'pgf_4c_Fiscal', I(8), names);
  out.push(...r.code);
  for (let j = 1; j <= r.pageCount; j++) out.push(I(8) + 'THIS.ConfigurarFiscal11_' + j + '()');
  out.push(I(4) + 'ENDPROC');
  out.push('');
  chunks.push(out.join('\r\n'));

  for (let j = 1; j <= r.pageCount; j++) {
    const b2 = base + '.Pageframe1.Page' + j;
    const nm = new Set();
    const s = [];
    s.push(I(4) + '*' + '-'.repeat(74));
    s.push(I(4) + '* ConfigurarFiscal11_' + j + ' - ' + b2.replace('SIGPARAM.Page.', '') +
      ' (' + g.children(b2).length + ' objetos no dump)');
    s.push(I(4) + '*' + '-'.repeat(74));
    s.push(I(4) + 'PROTECTED PROCEDURE ConfigurarFiscal11_' + j + '()');
    s.push(I(8) + 'LOCAL loc_oPag');
    s.push(I(8) + 'loc_oPag = THIS.pgf_4c_Paginas.Page11.pgf_4c_Fiscal.Page' + j);
    s.push('');
    s.push(...emitChildren(b2, 'loc_oPag', I(8), nm));
    s.push(I(4) + 'ENDPROC');
    s.push('');
    chunks.push(s.join('\r\n'));
  }
}

fs.writeFileSync('/tmp/paginas9a11.prg', chunks.join('\r\n'), 'latin1');
console.log('linhas geradas:', chunks.join('\n').split('\n').length);
