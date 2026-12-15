// Driver: emite os BINDEVENT + handlers de lookup da Fase 6 para Formsigparam.
const fs = require('fs');
const g  = require('./gen9.js');
const DQ = g.DQ;
const ms = JSON.parse(fs.readFileSync('/tmp/methods.json', 'utf8'));
const I  = n => ' '.repeat(n);

// ---------------------------------------------------------------- catalogo
// Uma entrada por tabela de lookup. aliasCod/aliasDesc viram o CAPTION da
// coluna no FormBuscaAuxiliar (DefinirCursor usa o nome do campo como header),
// por isso o SELECT do funil usa "<expr> AS <alias>".
const CAT = {
  SigCdGcr: { cod: 'codigos', desc: 'descrs',      ac: 'Codigo',   ad: 'Descricao',  tit: 'Grupo de Contas' },
  SigCdMoe: { cod: 'cmoes',   desc: 'dmoes',       ac: 'Codigo',   ad: 'Descricao',  tit: 'Moedas' },
  SigCdUni: { cod: 'cunis',   desc: 'dunis',       ac: 'Codigo',   ad: 'Descricao',  tit: 'Unidades' },
  SigCdOpe: { cod: 'dopes',   desc: 'CAST(ndopes AS VARCHAR(6))', ac: 'Operacao', ad: 'Codigo', tit: 'Operações', single: true },
  SigCdOpd: { cod: 'dopps',   desc: 'CAST(ndopps AS VARCHAR(6))', ac: 'Operacao', ad: 'Codigo', tit: 'Operações de Produção', single: true },
  SigCdGrp: { cod: 'cgrus',   desc: 'dgrus',       ac: 'Codigo',   ad: 'Descricao',  tit: 'Grupos de Produtos' },
  SigCdTom: { cod: 'CAST(Codigos AS VARCHAR(6))', desc: 'Descrs', ac: 'Codigo', ad: 'Descricao', tit: 'Tipos de Operações' },
  SigCdPro: { cod: 'cpros',   desc: 'dpros',       ac: 'Codigo',   ad: 'Descricao',  tit: 'Produtos' },
  SigCdPsg: { cod: 'Codigos', desc: 'Descricaos',  ac: 'SubGrupo', ad: 'Descricao',  tit: 'Sub-Grupos' },
  SigOpOpt: { cod: 'Cods',    desc: 'Descs',       ac: 'Codigo',   ad: 'Descricao',  tit: 'Tipos de OP' },
  SigCdCfo: { cod: 'codigos', desc: 'descricaos',  ac: 'CFO',      ad: 'Descricao',  tit: 'C.F.O.' },
  SigCdSer: { cod: 'cods',    desc: 'descs',       ac: 'Serie',    ad: 'Descricao',  tit: 'Séries' },
  SigPrTrn: { cod: 'codigos', desc: 'descrs',      ac: 'Codigo',   ad: 'Descricao',  tit: 'Tipo Transporte' },
  SigCdObs: { cod: 'CAST(Codigos AS VARCHAR(6))', desc: 'CAST(Observas AS VARCHAR(80))', ac: 'Codigo', ad: 'Observacao', tit: 'Cadastro de Observações' },
  SigCdTif: { cod: 'Codigos', desc: 'Descricaos',  ac: 'Codigo',   ad: 'Descricao',  tit: 'Tipos de Faturamento' },
  SigCdCst: { cod: 'Codigos', desc: 'Descrs',      ac: 'Codigo',   ad: 'Descricao',  tit: 'Situações', filtro: 'Autos <> 2' },
  SigCdEmp: { cod: 'Cemps',   desc: 'Razas',       ac: 'Codigo',   ad: 'Razao',      tit: 'Seleção de Empresa' },
  SigCdCli: { cod: 'Iclis',   desc: 'RClis',       ac: 'Conta',    ad: 'Razao',      tit: 'Contas' }
};

// ------------------------------------------------- caminho do container
function containerExpr(parentPath) {
  const p = parentPath.replace(/^SIGPARAM\.Page\./, '');
  let m;
  if ((m = p.match(/^[Pp]age(\d+)$/))) {
    const n = parseInt(m[1], 10);
    return 'THIS.pgf_4c_Paginas.Page' + (n === 12 ? 11 : n);
  }
  if ((m = p.match(/^Page9\.Pageframe1\.Page(\d+)$/)))
    return 'THIS.pgf_4c_Paginas.Page9.pgf_4c_Divisoes.Page' + m[1];
  if ((m = p.match(/^Page9\.Pageframe1\.Page2\.Pageframe1\.Page(\d+)$/)))
    return 'THIS.pgf_4c_Paginas.Page9.pgf_4c_Divisoes.Page2.pgf_4c_Integracoes.Page' + m[1];
  if ((m = p.match(/^Page12\.Pageframe1\.Page(\d+)$/)))
    return 'THIS.pgf_4c_Paginas.Page11.pgf_4c_Fiscal.Page' + m[1];
  throw new Error('container desconhecido: ' + parentPath);
}

// nome do controle migrado a partir do caminho legado
function ctlName(path) {
  const o = g.byPath[path];
  if (!o) throw new Error('objeto nao encontrado no dump: ' + path);
  return g.nameFor(o);
}

// -------------------------------------------- extracao dos lookups do legado
// campos de senha cuja chamada fAcessoEmpresa do legado eh defeito reconhecido
const IGNORAR = new Set([
  'SIGPARAM.Page.Page9.Pageframe1.Page4.getBlosenha',
  'SIGPARAM.Page.Page9.Pageframe1.Page4.getTensenhas',
  'SIGPARAM.Page.Page9.Pageframe1.Page4.getNdiasenha',
  // Page3.Get1/Get2/Get_Config: o Valid do legado NAO le This.Value - ele valida
  // thisform.page.page2.get_nm_operacao, que esta em OUTRA pagina. Os tres campos
  // sao numericos (Qtde. Bits / Qtde. Bits Paridade / Tabela de Configuracao da
  // balanca), logo a chamada eh copy-paste do bloco de operacao e abriria um
  // picker de Operacao ao sair de um campo numerico, gravando na pagina 2.
  'SIGPARAM.Page.Page3.Get1',
  'SIGPARAM.Page.Page3.Get2',
  'SIGPARAM.Page.Page3.Get_Config'
]);


// junta as continuacoes de linha (";" no fim) para casar assinaturas multi-linha
function juntarContinuacoes(txt) {
  const re = new RegExp(";[ \\t]*\\r?\\n[ \\t]*", "g");
  return txt.replace(re, " ");
}

const specs = [];
for (const m of ms) {
  if (!/fwbusca|facesso/i.test(m.body)) continue;
  if (m.ev.toLowerCase() !== 'valid') continue;
  if (IGNORAR.has(m.obj)) continue;

  // junta as continuacoes de linha (';' no fim) antes de casar as assinaturas
  const b = juntarContinuacoes(m.body);
  const parent = m.obj.replace(/\.[^.]+$/, '');
  const leg    = m.obj.replace(/^.*\./, '');
  let tab = null, byDesc = false, filtro = '', descPath = null, grpPath = null;

  let x;
  if ((x = b.match(/CreateObject\(\s*'fwbuscaint'\s*,\s*'([^']+)'\s*,\s*'([^']+)'/i))) {
    tab = x[1]; byDesc = isDescField(x[1], x[2]);
  } else if ((x = b.match(/CreateObject\(\s*'fwbuscaext'\s*,[^,]+,\s*'([^']+)'\s*,\s*'([^']+)'\s*,\s*'([^']+)'/i))) {
    tab = x[1]; byDesc = isDescField(x[1], x[3]);
  } else if ((x = b.match(/CreateObject\(\s*'fwbuscasel'\s*,\s*'([^']+)'\s*,\s*'([^']+)'/i))) {
    tab = x[1] === 'crListaRemota' ? 'SigCdCst' : x[1];
    byDesc = isDescField(tab, x[2]);
  } else if (/fAcessoContas/i.test(b)) {
    tab = 'SigCdCli';
    byDesc = /,\s*'D'\s*,/i.test(b);
    const gm = b.match(/lcGrupo\s*=\s*this\.parent\.(\w+)\.value/i);
    if (gm) grpPath = parent + '.' + realName(parent, gm[1]);
  } else if (/fAcessoEmpresa/i.test(b)) {
    tab = 'SigCdEmp';
  } else if (/fAcessoMovmto/i.test(b)) {
    tab = 'SigCdOpe';
  } else if (/fAcessoContab/i.test(b)) {
    tab = 'SigCdGcr';
  }
  if (!tab || !CAT[tab]) { console.error('SEM CATALOGO: ' + m.obj + ' tab=' + tab); continue; }

  // controle de descricao pareado (This.Parent.<x>.Value = / 4o-6o arg de fAcessoContas)
  const cands = [...b.matchAll(/This\.Parent\.(\w+)/gi)].map(y => y[1]);
  for (const c of cands) {
    const rn = realName(parent, c);
    if (!rn) continue;
    if (grpPath && parent + '.' + rn === grpPath) continue;
    if (rn.toLowerCase() === leg.toLowerCase()) continue;
    descPath = parent + '.' + rn;
    break;
  }
  if (CAT[tab].single) descPath = null;

  specs.push({ legPath: m.obj, parent, leg, tab, byDesc, descPath, grpPath });
}

function realName(parent, name) {
  const kids = g.children(parent);
  const hit = kids.find(k => k.name.toLowerCase() === name.toLowerCase());
  return hit ? hit.name : null;
}
function isDescField(tab, fld) {
  const c = CAT[tab];
  if (!c) return false;
  const f = fld.toLowerCase();
  if (c.single) return false;
  return f === c.desc.toLowerCase();
}

// ------------------------------------------------- nomes dos handlers
const used = new Set();
for (const s of specs) {
  const ctl = ctlName(s.legPath);                 // ex: txt_4c_Cd_moeda
  s.ctl = ctl;
  const pageTag = s.parent.replace(/^SIGPARAM\.Page\./, '')
                          .replace(/Pageframe1/g, 'Pf')
                          .replace(/[^A-Za-z0-9]/g, '');
  let base = pageTag + '_' + ctl.replace(/^[a-z]{3}_4c_/, '');
  if (used.has(base)) base += 'B';
  used.add(base);
  s.hname = base;                                  // ex: Page4_Cons1
  s.contExpr = containerExpr(s.parent);
  s.descCtl = s.descPath ? ctlName(s.descPath) : null;
  s.grpCtl  = s.grpPath ? ctlName(s.grpPath) : null;
}

// ------------------------------------------------- emissao
const out = [];
out.push(I(4) + '*' + '-'.repeat(74));
out.push(I(4) + '* ConfigurarLookups - BINDEVENT de TODOS os campos que o legado valida');
out.push(I(4) + '* com fwBuscaInt / fwBuscaExt / fwBuscaSel / fAcessoContas / fAcessoEmpresa /');
out.push(I(4) + '* fAcessoContab / fAcessoMovmto no Valid (' + specs.length + ' campos).');
out.push(I(4) + '*');
out.push(I(4) + '* O legado valida no Valid (ao SAIR do campo), logo o evento aqui eh');
out.push(I(4) + '* "LostFocus" - NUNCA "KeyPress" sem testar a tecla, que abriria o picker a');
out.push(I(4) + '* cada caractere digitado (regra #47). O F4 fica num handler separado que');
out.push(I(4) + '* TESTA o par_nKeyCode e delega ao mesmo funil.');
out.push(I(4) + '*' + '-'.repeat(74));
out.push(I(4) + 'PROTECTED PROCEDURE ConfigurarLookups()');
out.push(I(8) + 'LOCAL loc_oCt');
out.push('');
let lastCont = '';
for (const s of specs) {
  if (s.contExpr !== lastCont) {
    out.push(I(8) + '*-- ' + s.parent.replace(/^SIGPARAM\./, ''));
    out.push(I(8) + 'loc_oCt = ' + s.contExpr);
    lastCont = s.contExpr;
  }
  out.push(I(8) + 'BINDEVENT(loc_oCt.' + s.ctl + ', "LostFocus", THIS, "' + s.hname + 'LostFocus")');
  out.push(I(8) + 'BINDEVENT(loc_oCt.' + s.ctl + ', "KeyPress",  THIS, "' + s.hname + 'KeyPress")');
  out.push(I(8) + 'BINDEVENT(loc_oCt.' + s.ctl + ', "DblClick",  THIS, "' + s.hname + 'DblClick")');
}
out.push(I(4) + 'ENDPROC');
out.push('');

for (const s of specs) {
  const c = CAT[s.tab];
  const filtro = [];
  if (c.filtro) filtro.push(DQ + c.filtro + DQ);
  out.push(I(4) + '*' + '-'.repeat(74));
  out.push(I(4) + '* ' + s.hname + ' - lookup de ' + s.leg + ' (' +
           s.parent.replace(/^SIGPARAM\.Page\./, '') + ')');
  out.push(I(4) + '* Legado: ' + s.legPath.replace(/^SIGPARAM\./, '') + '.Valid -> ' + s.tab +
           ' por ' + (s.byDesc ? c.desc : c.cod) + (s.grpCtl ? ' (filtrado pelo grupo em ' + s.grpCtl + ')' : ''));
  out.push(I(4) + '* Chamados por BINDEVENT: PUBLIC obrigatoriamente (regra #3).');
  out.push(I(4) + '*' + '-'.repeat(74));
  out.push(I(4) + 'PROCEDURE ' + s.hname + 'LostFocus()');
  out.push(I(8) + 'IF THIS.this_lEmLookup');
  out.push(I(12) + 'RETURN');
  out.push(I(8) + 'ENDIF');
  out.push(I(8) + 'THIS.this_lEmLookup = .T.');
  out.push(I(8) + 'THIS.AbrirLookup' + s.hname + '()');
  out.push(I(8) + 'THIS.this_lEmLookup = .F.');
  out.push(I(4) + 'ENDPROC');
  out.push('');
  out.push(I(4) + 'PROCEDURE ' + s.hname + 'KeyPress(par_nKeyCode, par_nShiftAltCtrl)');
  out.push(I(8) + '*-- F4 abre o picker na hora; demais teclas seguem o fluxo normal');
  out.push(I(8) + 'IF par_nKeyCode = -3 OR par_nKeyCode = 115');
  out.push(I(12) + 'THIS.' + s.hname + 'LostFocus()');
  out.push(I(8) + 'ENDIF');
  out.push(I(4) + 'ENDPROC');
  out.push('');
  out.push(I(4) + 'PROCEDURE ' + s.hname + 'DblClick()');
  out.push(I(8) + 'THIS.' + s.hname + 'LostFocus()');
  out.push(I(4) + 'ENDPROC');
  out.push('');
  out.push(I(4) + 'PROTECTED PROCEDURE AbrirLookup' + s.hname + '()');
  out.push(I(8) + 'LOCAL loc_oCt, loc_oDesc, loc_cFiltro');
  out.push(I(8) + 'loc_oCt   = ' + s.contExpr);
  out.push(I(8) + 'loc_oDesc = ' + (s.descCtl ? 'loc_oCt.' + s.descCtl : '.F.'));
  if (s.grpCtl) {
    out.push(I(8) + '*-- o legado restringe as contas ao grupo informado no campo irmao');
    out.push(I(8) + 'loc_cFiltro = "RTRIM(' + c.cod.replace(/.*/, 'grupos') + ') = " + ;');
    out.push(I(12) + 'EscaparSQL(ALLTRIM(loc_oCt.' + s.grpCtl + '.Value))');
  } else {
    out.push(I(8) + 'loc_cFiltro = ' + (c.filtro ? DQ + c.filtro + DQ : DQ + DQ));
  }
  out.push(I(8) + 'THIS.ExecutarLookup(loc_oCt.' + s.ctl + ', loc_oDesc, ;');
  out.push(I(12) + DQ + s.tab + DQ + ', ' + DQ + c.cod + DQ + ', ' + DQ + c.desc + DQ + ', ;');
  out.push(I(12) + DQ + c.ac + DQ + ', ' + DQ + c.ad + DQ + ', ' + g.esc(c.tit) + ', ;');
  out.push(I(12) + 'loc_cFiltro, ' + (s.byDesc ? '.T.' : '.F.') + ')');
  out.push(I(4) + 'ENDPROC');
  out.push('');
}

fs.writeFileSync('C:/tmp/lookups.prg', out.join('\r\n'), 'latin1');
fs.writeFileSync('C:/tmp/lookups_spec.json', JSON.stringify(specs, null, 1));
console.log('lookups:', specs.length, 'linhas:', out.length);
