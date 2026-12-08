use strict; use warnings;

# Splice do ramo REPORT-SEM-FILTRO no `case 6` do OrquestradorMigracao.ps1.
#
# Edicao em BYTES (<:raw / >:raw), sem camada de encoding: o arquivo e' UTF-8
# COM BOM e tem line endings MISTOS (21479 linhas, das quais 73 CRLF) - trocar
# tudo por CRLF ou por LF, ou reescrever com encoding default, corromperia o
# arquivo. Por isso NAO se usa sed -i aqui (licao: sed_i_remove_crlf_do_orquestrador).
# A regiao editada e' LF, entao o bloco novo entra em LF.

my $f = 'C:/4c/automation/OrquestradorMigracao.ps1';
my $b = 'C:/4c/tmp/f6_827/f6_block.txt';

open(my $in, '<:raw', $f) or die "orq: $!";
local $/;
my $t = <$in>;
close $in;
my $orig = length($t);

open(my $ib, '<:raw', $b) or die "block: $!";
my $block = <$ib>;
close $ib;
$block =~ s/\r\n/\n/g;

my $A1 = '                    $temLayoutArvoreF6) {' . "\n";
my $anchor =
    '                if ($temPaginaDados -or $temLayoutFlat -or $temLayoutDespachanteF6 -or $temLayoutExibicaoF6 -or' . "\n" .
    '                    $temLayoutVisualizadorF6 -or $temLayoutGradeUnicaF6 -or $temLayoutCapturaF6 -or $temLayoutPagSemDadosF6 -or' . "\n" .
    $A1;

my $n = () = $t =~ /\Q$anchor\E/g;
die "anchor count=$n (esperado 1)\n" unless $n == 1;

my $A1_novo = '                    $temLayoutArvoreF6 -or $temLayoutRelSemFiltroF6) {' . "\n";
my $anchor_novo = $anchor;
$anchor_novo =~ s/\Q$A1\E/$A1_novo/;

my $repl = $block . $anchor_novo;
$t =~ s/\Q$anchor\E/$repl/;

my $msg_old = 'paridade numerica de campos, BINDEVENT e handler de validacao no migrado" -ForegroundColor Yellow';
my $m = () = $t =~ /\Q$msg_old\E/g;
die "msg anchor count=$m (esperado 1)\n" unless $m == 1;
my $msg_new = 'paridade numerica de campos, BINDEVENT e handler de validacao no migrado; dialogo de relatorio sem filtro proprio (REPORT) exige dump provando legado sem lista, sem campos e sem lookup + BINDEVENT, funil FormParaRelatorio transferindo metade dos filtros lidos do chamador, handlers Visualizar/Imprimir e BO instanciado" -ForegroundColor Yellow';
$t =~ s/\Q$msg_old\E/$msg_new/;

open(my $out, '>:raw', $f) or die "write: $!";
print $out $t;
close $out;

printf("OK: %d -> %d bytes (+%d)\n", $orig, length($t), length($t) - $orig);
