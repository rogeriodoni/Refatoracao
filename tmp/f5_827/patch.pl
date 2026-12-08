use strict; use warnings;
my $f = 'C:/4c/automation/OrquestradorMigracao.ps1';
open(my $in, '<:raw', $f) or die "open: $!";
local $/; my $raw = <$in>; close($in);
my @L = split /(?<=\n)/, $raw;
printf("LINHAS=%d\n", scalar(@L));

open(my $b, '<:raw', 'C:/4c/tmp/f5_827/bloco.txt') or die "bloco: $!";
my $bl = <$b>; close($b);

my ($i_arvore, $i_agg, $i_msg) = (-1,-1,-1);
for my $i (0..$#L) {
    $i_arvore = $i if $i_arvore < 0 && $L[$i] =~ /^\s{16}if \(\$temLayoutArvoreF5 -and -not \(\$temPaginaDados -or \$temLayoutFlat\)\) \{/;
    $i_agg    = $i if $i_agg    < 0 && $L[$i] =~ /^\s{16}if \(\$temPaginaDados -or \$temLayoutFlat -or \$temLayoutDespachanteF5 .*\$temLayoutPagSemDadosF5\) \{/;
    $i_msg    = $i if $i_msg    < 0 && $L[$i] =~ /Form nao passou na Fase 5:/;
}
die "ancora arvore nao achada\n" if $i_arvore < 0;
die "ancora agregado nao achada\n" if $i_agg < 0;
die "ancora msg nao achada\n" if $i_msg < 0;
printf("ANCORA_ARVORE=%d ANCORA_AGG=%d ANCORA_MSG=%d\n", $i_arvore+1, $i_agg+1, $i_msg+1);

$L[$i_msg] =~ s/(\+ metade dos campos do legado fora das colunas de grade)/$1; dialogo de relatorio sem filtro proprio (REPORT) exige dump provando legado sem lista (teste estrito) e sem campos + o funil FormParaRelatorio transferindo metade (teto) dos filtros que o legado le do form chamador + handlers Visualizar\/Imprimir + InicializarForm + BO instanciado/
  or die "msg nao substituida\n";

$L[$i_agg] =~ s/\$temLayoutPagSemDadosF5\) \{/\$temLayoutPagSemDadosF5 -or \$temLayoutRelSemFiltroF5) {/
  or die "agregado nao substituido\n";

my @info = (
 '                if ($temLayoutRelSemFiltroF5 -and -not ($temPaginaDados -or $temLayoutFlat -or $temLayoutDespachanteF5 -or $temLayoutExibicaoF5 -or $temLayoutArvoreF5 -or $temLayoutCapturaF5 -or $temLayoutPagSemDadosF5)) {',
 '                    Write-Host "  [i] Fase 5 (dialogo de relatorio sem filtro proprio): o legado nao tem lista nem campos - os filtros vem do form CHAMADOR; validado pelo funil FormParaRelatorio transferindo $nTransferenciasF5 valor(es) ao BO (piso de $pisoFiltrosF5, metade dos $nFiltrosChamadorF5 filtros lidos do chamador) + handlers Visualizar/Imprimir + BO instanciado" -ForegroundColor Cyan',
 '                }',
);
my $info = join('', map { $_ . "\n" } @info);
splice(@L, $i_agg, 0, $info);
splice(@L, $i_arvore, 0, $bl);

my $out = join('', @L);
open(my $o, '>:raw', 'C:/4c/tmp/f5_827/Orq_novo.ps1') or die "out: $!";
print $o $out; close($o);
printf("BYTES_ANTES=%d BYTES_DEPOIS=%d\n", length($raw), length($out));
