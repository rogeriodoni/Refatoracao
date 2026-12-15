// Monta a Fase 6 em Formsigparam.prg:
//   1) property this_lEmLookup (guarda de reentrancia dos lookups)
//   2) chamadas de ConfigurarCamposPagina9/10/11 + ConfigurarLookups no InicializarForm
//   3) metodos das paginas 9, 10 e 11 (gerados por emit9.js)
//   4) funil ExecutarLookup/AtribuirParLookup + os 141 handlers (gerados por emitlkp.js)
const fs = require('fs');

const ALVO = 'C:/4c/projeto/app/forms/operacionais/Formsigparam.prg';
let src = fs.readFileSync(ALVO, 'latin1');
const NL = '\r\n';

// ---------------------------------------------------------------- 1) property
const propAnchor = '    *-- Business Object\r\n    this_oBusinessObject = .NULL.\r\n';
if (src.indexOf(propAnchor) < 0) throw new Error('ancora da property nao encontrada');
if (src.indexOf('this_lEmLookup') < 0) {
  src = src.replace(propAnchor, propAnchor +
    NL +
    '    *-- Guarda de reentrancia dos lookups: o FormBuscaAuxiliar eh MODAL,' + NL +
    '    *-- tira o foco do campo e faria o proprio LostFocus disparar de novo,' + NL +
    '    *-- empilhando um segundo picker (regra #37/#47).' + NL +
    '    this_lEmLookup = .F.' + NL);
}

// ------------------------------------------------- 2) chamadas no InicializarForm
const callAnchor = '                THIS.ConfigurarCamposPagina8()\r\n';
if (src.indexOf(callAnchor) < 0) throw new Error('ancora das chamadas nao encontrada');
src = src.replace(callAnchor, callAnchor +
  '                THIS.ConfigurarCamposPagina9()' + NL +
  '                THIS.ConfigurarCamposPagina10()' + NL +
  '                THIS.ConfigurarCamposPagina11()' + NL);

// o comentario das fases anteriores dizia que 9/10/11 ficariam para a Fase 6
src = src.replace(
  '                *-- Campos de cada pagina de parametros. A Fase 5 entrega as\r\n' +
  '                *-- paginas 1 a 8 (161 dos 280 TextBox do legado); as paginas\r\n' +
  '                *-- 9, 10 e 11 - que tem PageFrame ANINHADO - ficam para a\r\n' +
  '                *-- Fase 6, junto com os eventos/lookups.\r\n',
  '                *-- Campos de cada pagina de parametros. As paginas 9 e 11 tem\r\n' +
  '                *-- PageFrame ANINHADO, por isso delegam a sub-metodos\r\n' +
  '                *-- (ConfigurarDivisao9_N / ConfigurarIntegracao9_2_N /\r\n' +
  '                *-- ConfigurarFiscal11_N). Total: 917 dos 924 objetos do dump.\r\n');

// a chamada de ConfigurarLookups entra DEPOIS de todos os controles existirem
const lkpAnchor = '                THIS.ConfigurarBotoesAcao()\r\n';
if (src.indexOf(lkpAnchor) < 0) throw new Error('ancora de ConfigurarBotoesAcao nao encontrada');
src = src.replace(lkpAnchor, lkpAnchor +
  NL +
  '                *-- BINDEVENT dos lookups - por ultimo, quando TODOS os' + NL +
  '                *-- controles das 11 paginas ja existem (BINDEVENT sobre' + NL +
  '                *-- objeto inexistente estoura no proprio bind)' + NL +
  '                THIS.ConfigurarLookups()' + NL);

// ------------------------------------------------- 3)+4) corpo dos novos metodos
const paginas = fs.readFileSync('C:/tmp/paginas9a11.prg', 'latin1');
const lookups = fs.readFileSync('C:/tmp/lookups.prg', 'latin1');
const funil   = fs.readFileSync('C:/4c/tasks/task862/funil.prg', 'latin1');

// ponto de insercao: logo antes de ConfigurarBotoesAcao
const marcaMetodo = '    *--------------------------------------------------------------------------\r\n' +
                    '    * ConfigurarBotoesAcao - Grupo Confirmar/Cancelar';
const pos = src.indexOf(marcaMetodo);
if (pos < 0) throw new Error('ponto de insercao dos metodos nao encontrado');

const bloco = paginas + NL + funil + NL + lookups + NL;
src = src.slice(0, pos) + bloco + src.slice(pos);

fs.writeFileSync(ALVO, src, 'latin1');
console.log('Formsigparam.prg atualizado -', src.split(/\r?\n/).length, 'linhas');
