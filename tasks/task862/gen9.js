// Gerador auxiliar da Fase 6 - transcreve as paginas 9, 10 e 11 do dump SCX
// para o estilo de codigo das paginas 1-8 ja entregues em Formsigparam.prg.
const fs = require('fs');

const props  = JSON.parse(fs.readFileSync('/tmp/props.json', 'utf8'));
const boTxt  = fs.readFileSync('C:/4c/projeto/app/classes/sigparamBO.prg', 'latin1');
const boList = [...new Set(boTxt.match(/this_[a-zA-Z0-9_]+/g) || [])];
const boLower = {};
boList.forEach(p => { boLower[p.toLowerCase()] = p; });

const srcLines = fs.readFileSync('C:/4c/tasks/task862/sigparam_form_codigo_fonte.txt', 'latin1').split(/\r?\n/);
const tree = [];
{
  let o = null;
  for (let i = 8; i < 5292; i++) {
    const l = srcLines[i];
    let m = l.match(/^Objeto:\s*(.+?)\s*$/);
    if (m) { o = { name: m[1] }; tree.push(o); continue; }
    if (!o) continue;
    m = l.match(/^\s+Parent:\s*(.+?)\s*$/);
    if (m) { o.parent = (m[1] === '(raiz)' ? '' : m[1]); continue; }
    m = l.match(/^\s+BaseClass:\s*(.+?)\s*$/);
    if (m) { o.base = m[1]; continue; }
    m = l.match(/^\s+Class:\s*(.+?)\s*$/);
    if (m) { o.cls = m[1]; continue; }
  }
}
const byPath = {};
tree.forEach(o => { o.path = (o.parent ? o.parent + '.' : '') + o.name; byPath[o.path] = o; });

const DQ = String.fromCharCode(34);
function esc(s) {
  if (s === '') return DQ + DQ;
  const parts = [];
  let buf = '';
  for (const ch of s) {
    const c = ch.charCodeAt(0);
    if (c > 126) {
      if (buf) { parts.push(DQ + buf + DQ); buf = ''; }
      parts.push('CHR(' + c + ')');
    } else {
      buf += ch;
    }
  }
  if (buf) parts.push(DQ + buf + DQ);
  return parts.join(' + ');
}
function rgb(v) { return 'RGB(' + v.split(',').map(x => x.trim()).join(', ') + ')'; }

const uc = s => (s ? s.charAt(0).toUpperCase() + s.slice(1) : s);
const deacc = s => s.replace(/[^\x30-\x39\x41-\x5a\x61-\x7a_]/g, '');

function nameFor(o) {
  const n = o.name;
  const b = (o.base || '').toLowerCase();
  const strip = x => x.replace(/^[gG][eE][tT]_?/, '');
  switch (b) {
    case 'label':
      if (/^Say(\d+)$/.test(n))   return 'lbl_4c_Label' + n.match(/^Say(\d+)$/)[1];
      if (/^Label(\d+)$/.test(n)) return 'lbl_4c_Lbl'   + n.match(/^Label(\d+)$/)[1];
      return 'lbl_4c_' + uc(deacc(n));
    case 'textbox':      return 'txt_4c_' + uc(deacc(strip(n)) || deacc(n));
    case 'editbox':      return 'edt_4c_' + uc(deacc(strip(n)) || deacc(n));
    case 'combobox':     return 'cbo_4c_' + uc(deacc(strip(n)) || deacc(n));
    case 'spinner':      return 'spn_4c_' + uc(deacc(strip(n)) || deacc(n));
    case 'checkbox':     return 'chk_4c_' + uc(deacc(n));
    case 'optiongroup':  return 'opt_4c_' + uc(deacc(strip(n)) || deacc(n));
    case 'commandgroup': return 'cmg_4c_' + uc(deacc(n));
    case 'commandbutton':return 'cmd_4c_' + uc(deacc(n));
    case 'shape':        return 'shp_4c_' + uc(deacc(n));
    case 'image':        return 'img_4c_' + uc(deacc(n));
    case 'pageframe':    return 'pgf_4c_' + uc(deacc(n));
    default:             return 'obj_4c_' + uc(deacc(n));
  }
}

const CLS = {
  label: 'Label', textbox: 'TextBox', editbox: 'EditBox', combobox: 'ComboBox', spinner: 'Spinner',
  checkbox: 'CheckBox', optiongroup: 'OptionGroup', commandgroup: 'CommandGroup',
  commandbutton: 'CommandButton', shape: 'Shape', image: 'Image', pageframe: 'PageFrame'
};

const SKIP = new Set(['Name', 'ZOrderSet', 'Comment', '_memberdata', 'ControlSource',
                      'WhatsThisHelpID', 'ColorSource', 'NullDisplay', 'ErasePage']);
const NUM = new Set(['Top', 'Left', 'Width', 'Height', 'TabIndex', 'MaxLength', 'ButtonCount', 'PageCount',
  'SpecialEffect', 'BorderStyle', 'BackStyle', 'Style', 'Margin', 'Alignment', 'ColumnCount', 'BoundColumn',
  'RowSourceType', 'PicturePosition', 'Curvature', 'FillStyle', 'BorderWidth', 'ScrollBars', 'ActivePage',
  'ListIndex', 'Stretch', 'PasswordChar', 'SpinnerLowValue', 'SpinnerHighValue', 'KeyboardLowValue',
  'KeyboardHighValue', 'Increment']);
const COLOR = new Set(['ForeColor', 'BackColor', 'BorderColor', 'DisabledForeColor', 'DisabledBackColor',
  'FillColor', 'ItemForeColor', 'ItemBackColor']);
const ORDER = ['ButtonCount', 'PageCount', 'Style', 'Caption', 'Value', 'Top', 'Left', 'Width', 'Height', 'Curvature', 'FillStyle',
  'Stretch', 'AutoSize', 'WordWrap', 'Alignment', 'ColumnCount', 'BoundColumn', 'RowSourceType',
  'RowSource', 'Format', 'InputMask', 'PasswordChar', 'MaxLength', 'Margin', 'SpinnerLowValue',
  'SpinnerHighValue', 'KeyboardLowValue', 'KeyboardHighValue', 'FontName', 'FontSize', 'FontBold',
  'FontItalic', 'FontUnderline', 'ForeColor', 'BackColor', 'BackStyle', 'BorderColor', 'BorderStyle',
  'BorderWidth', 'SpecialEffect', 'Themes', 'Picture', 'ToolTipText', 'ReadOnly', 'Enabled', 'TabIndex',
  'Visible'];
const ordKey = p => { const i = ORDER.indexOf(p); return i < 0 ? 500 : i; };

function parsePm(path) {
  const raw = props[path] || [];
  const pm = {}, groups = {};
  for (const line of raw) {
    const i = line.indexOf('=');
    if (i < 0) continue;
    const n = line.slice(0, i).trim();
    const v = line.slice(i + 1).trim();
    const m = n.match(/^(Option|Command|Page)(\d+)\.(.+)$/);
    if (m) {
      const key = m[1] + m[2];
      groups[key] = groups[key] || {};
      groups[key][m[3]] = v;
      continue;
    }
    pm[n] = v;
  }
  return { pm, groups };
}

function boType(pm) {
  const cs = pm['ControlSource'];
  if (!cs) return '';
  const col = cs.replace(/^"|"$/g, '').split('.').pop().toLowerCase();
  if (boLower['this_n' + col]) return 'N';
  if (boLower['this_c' + col]) return 'C';
  if (boLower['this_l' + col]) return 'L';
  if (boLower['this_d' + col]) return 'D';
  return '';
}

function valueInit(pm, base) {
  const bt = boType(pm);
  if (base !== 'spinner') {
    if (bt === 'N') return '0';
    if (bt === 'C') return DQ + DQ;
    if (bt === 'D') return '{}';
  }
  if (base === 'spinner') return '0';
  const im = (pm['InputMask'] || '').replace(/"/g, '');
  const fm = (pm['Format'] || '').replace(/"/g, '');
  if (/M/.test(fm)) return DQ + DQ;              // multiple choice -> caractere
  if (im && /^[9#.,$*]+$/.test(im)) return '0';  // mascara puramente numerica
  return DQ + DQ;
}

function emitProps(pm, indent, isMember, base) {
  const keys = Object.keys(pm).filter(k => !SKIP.has(k));
  const w = keys.reduce((a, n) => Math.max(a, n.length), 1);
  keys.sort((a, b) => (ordKey(a) - ordKey(b)) || a.localeCompare(b));
  const out = [];
  for (const k of keys) {
    const v = pm[k];
    let rhs;
    if (k === 'Picture') {
      const f = v.replace(/"/g, '').replace(/\\/g, '/').split('/').pop();
      out.push(indent + 'IF FILE(gc_4c_CaminhoIcones + ' + DQ + f + DQ + ')');
      out.push(indent + '    .Picture = gc_4c_CaminhoIcones + ' + DQ + f + DQ);
      out.push(indent + 'ENDIF');
      continue;
    }
    if (k === 'Caption')                           rhs = esc(v.replace(/^"|"$/g, ''));
    else if (COLOR.has(k))                         rhs = rgb(v);
    else if (k === 'AutoSize' && v === '.T.' && !isMember && base === 'label') rhs = '.F.';
    else if (/^\.[TF]\.$/.test(v))                 rhs = v;
    else if (NUM.has(k))                           rhs = v;
    else if (/^"/.test(v))                         rhs = esc(v.replace(/^"|"$/g, ''));
    else if (v === '')                             rhs = DQ + DQ;
    else                                           rhs = v;
    out.push(indent + ('.' + k).padEnd(w + 1) + ' = ' + rhs);
  }
  return out;
}

function boComment(path) {
  const { pm } = parsePm(path);
  const cs = pm['ControlSource'];
  if (!cs) return '';
  const clean = cs.replace(/^"|"$/g, '');
  const col = clean.split('.').pop().toLowerCase();
  const bp = boLower['this_c' + col] || boLower['this_n' + col] ||
             boLower['this_l' + col] || boLower['this_d' + col];
  return '  (legado ControlSource = ' + clean + (bp ? ' -> BO.' + bp : ' -> sem property no BO') + ')';
}

function emitObject(path, parentVar, indent, names) {
  const o = byPath[path];
  if (!o) return [];
  const base = (o.base || '').toLowerCase();
  const cls = CLS[base];
  if (!cls) return [];
  const nm = nameFor(o);
  if (names.has(nm)) throw new Error('COLISAO de nome: ' + nm + ' em ' + path);
  names.add(nm);
  const { pm, groups } = parsePm(path);
  if (base === 'textbox' || base === 'editbox' || base === 'spinner') pm['Value'] = valueInit(pm, base);
  if (base === 'checkbox') pm['Value'] = (/^\d+$/.test(pm['Value'] || '') ? pm['Value'] : '0');
  if (base === 'combobox') delete pm['Value'];
  if (base === 'optiongroup') { delete pm['ForeColor']; delete pm['FontName']; delete pm['FontSize']; delete pm['FontBold']; }
  if (base === 'commandgroup') delete pm['ForeColor'];
  if (base === 'pageframe') { delete pm['ForeColor']; delete pm['BackColor']; delete pm['BackStyle']; }
  if (base === 'shape') delete pm['ForeColor'];
  if (!('Visible' in pm)) pm['Visible'] = '.T.';

  const out = [];
  out.push(indent + '*-- ' + o.name + boComment(path));
  out.push(indent + parentVar + '.AddObject(' + DQ + nm + DQ + ', ' + DQ + cls + DQ + ')');
  out.push(indent + 'WITH ' + parentVar + '.' + nm);
  out.push(...emitProps(pm, indent + '    ', false, base));
  const gk = Object.keys(groups).filter(k => /^(Option|Command)\d+$/.test(k))
                                .sort((a, b) => parseInt(a.replace(/\D/g, '')) - parseInt(b.replace(/\D/g, '')));
  for (const g of gk) {
    const n = parseInt(g.replace(/\D/g, ''));
    const gm = groups[g];
    delete gm['Name']; delete gm['WhatsThisHelpID'];
    delete gm['Value'];
    out.push(indent + '    WITH .Buttons(' + n + ')');
    out.push(...emitProps(gm, indent + '        ', true, base));
    out.push(indent + '    ENDWITH');
  }
  out.push(indent + 'ENDWITH');
  out.push('');
  return out;
}

const children = path => tree.filter(o => o.parent === path);

module.exports = { props, byPath, tree, emitObject, children, nameFor, parsePm, esc, rgb, CLS, boComment, DQ };
