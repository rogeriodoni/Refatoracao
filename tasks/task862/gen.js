const fs = require('fs');

const full = JSON.parse(fs.readFileSync('/tmp/full.json', 'utf8'));
const bodict = JSON.parse(fs.readFileSync('/tmp/bodict.json', 'utf8'));

const prefixMap = {
  textbox: 'txt_4c_', label: 'lbl_4c_', combobox: 'cbo_4c_', checkbox: 'chk_4c_',
  optiongroup: 'opt_4c_', commandbutton: 'cmd_4c_', commandgroup: 'cmg_4c_',
  container: 'cnt_4c_', shape: 'shp_4c_', spinner: 'spn_4c_', pageframe: 'pgf_4c_',
  editbox: 'edt_4c_', image: 'img_4c_'
};

function stripAccents(s) {
  // transliterate common latin1 accented chars to ascii for identifiers
  const map = {
    'á':'a','à':'a','â':'a','ã':'a','ä':'a',
    'Á':'A','À':'A','Â':'A','Ã':'A','Ä':'A',
    'é':'e','è':'e','ê':'e','ë':'e',
    'É':'E','È':'E','Ê':'E','Ë':'E',
    'í':'i','ì':'i','î':'i','ï':'i',
    'Í':'I','Ì':'I','Î':'I','Ï':'I',
    'ó':'o','ò':'o','ô':'o','õ':'o','ö':'o',
    'Ó':'O','Ò':'O','Ô':'O','Õ':'O','Ö':'O',
    'ú':'u','ù':'u','û':'u','ü':'u',
    'Ú':'U','Ù':'U','Û':'U','Ü':'U',
    'ç':'c','Ç':'C','ñ':'n','Ñ':'N'
  };
  return s.split('').map(ch => map[ch] || ch).join('');
}

function deriveName(baseClass, legacyName) {
  let suffix = legacyName;
  if (baseClass === 'label' && /^Say\d+$/i.test(suffix)) {
    suffix = suffix.replace(/^Say/i, 'Label');
  } else if (baseClass === 'label' && /^Label\d+$/i.test(suffix)) {
    suffix = suffix.replace(/^Label/i, 'Lbl');
  } else {
    const m = suffix.match(/^get_?(.+)$/i);
    if (m && m[1].length) {
      suffix = m[1];
    }
    suffix = suffix.charAt(0).toUpperCase() + suffix.substring(1);
  }
  suffix = stripAccents(suffix);
  // sanitize any remaining non-identifier chars
  suffix = suffix.replace(/[^A-Za-z0-9_]/g, '');
  const prefix = prefixMap[baseClass] || 'obj_4c_';
  return prefix + suffix;
}

function unquote(v) {
  if (v === undefined) return undefined;
  if (v.startsWith('"') && v.endsWith('"')) {
    return v.substring(1, v.length - 1);
  }
  return v;
}

function vfpStringLiteral(raw) {
  // raw is already unquoted content (may contain accented chars as real unicode chars from latin1 read)
  let parts = [];
  let cur = '';
  for (const ch of raw) {
    const code = ch.codePointAt(0);
    if (code > 127) {
      if (cur.length) { parts.push(JSON.stringify(cur)); cur = ''; }
      parts.push('CHR(' + code + ')');
    } else {
      cur += ch;
    }
  }
  if (cur.length || parts.length === 0) parts.push(JSON.stringify(cur));
  return parts.join(' + ');
}

function colorLiteral(v) {
  const parts = v.split(',').map(s => s.trim());
  return 'RGB(' + parts.join(', ') + ')';
}

function boCommentFor(controlSource) {
  if (!controlSource) return '';
  const cs = unquote(controlSource);
  const dot = cs.indexOf('.');
  if (dot < 0) return '';
  const col = cs.substring(dot + 1).toLowerCase();
  const info = bodict[col];
  if (!info) return '  (legado ControlSource = ' + cs + ' -> BO: coluna ' + col + ' NAO encontrada em sigparamBO)';
  return '  (legado ControlSource = ' + cs + ' -> BO.' + info.prop + ', ' + info.type + ')';
}

module.exports = {
  full, bodict, prefixMap, deriveName, unquote, vfpStringLiteral, colorLiteral, boCommentFor, stripAccents
};
