use strict; use warnings;
my $f = 'C:/4c/projeto/app/forms/operacionais/FormSigAtAcs.prg';
open(my $in, '<', $f) or die "open: $!";
local $/; my $t = <$in>; close $in;
my $orig = $t;
my @errs;

sub rep {
    my ($tref, $what, $from, $to, $want) = @_;
    my $n = 0; my $pos = 0;
    while ((my $i = index($$tref, $from, $pos)) >= 0) {
        substr($$tref, $i, length($from)) = $to;
        $pos = $i + length($to);
        $n++;
    }
    push @errs, "[$what] esperado $want ocorrencia(s), aplicado $n" if $n != $want;
}

# 1) AutoSize = .T. -> .F. (regra #23: no-op em AddObject; Width/Height do dump ja transcritos)
rep(\$t, 'AutoSize', ".AutoSize  = .T.\n", ".AutoSize  = .F.\n", 6);

# 2) txt_4c_Classe: propriedades da classe fwget + TabIndex do dump
my $cl_from = <<'A';
        WITH THIS.txt_4c_Classe
            .Top       = 102
            .Left      = 122
            .Width     = 150
            .Height    = 23
            .MaxLength = 20
            .Value     = ""
            .Visible   = .T.
        ENDWITH
A
my $cl_to = <<'B';
        WITH THIS.txt_4c_Classe
            .Top               = 102
            .Left              = 122
            .Width             = 150
            .Height            = 23
            .TabIndex          = 1
            .MaxLength         = 20
            .Value             = ""
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Format            = "K"
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH
B
rep(\$t, 'txt_4c_Classe', $cl_from, $cl_to, 1);

# 3) Campos de data (classe fwget): mesmas propriedades de classe + TabIndex do dump
my %tab  = (AbInicial => 3, AbFinal => 4, EnInicial => 5, EnFinal => 6);
my %left = (AbInicial => 122, AbFinal => 219, EnInicial => 407, EnFinal => 504);
for my $c (qw(AbInicial AbFinal EnInicial EnFinal)) {
    my $from = "        WITH THIS.txt_4c_$c\n"
             . "            .Top       = 129\n"
             . "            .Left      = $left{$c}\n"
             . "            .Width     = 80\n"
             . "            .Height    = 23\n"
             . "            .MaxLength = 10\n"
             . "            .Value     = {}\n"
             . "            .Visible   = .T.\n"
             . "        ENDWITH\n";
    my $to   = "        WITH THIS.txt_4c_$c\n"
             . "            .Top               = 129\n"
             . "            .Left              = $left{$c}\n"
             . "            .Width             = 80\n"
             . "            .Height            = 23\n"
             . "            .TabIndex          = $tab{$c}\n"
             . "            .MaxLength         = 10\n"
             . "            .Value             = {}\n"
             . "            .FontName          = \"Tahoma\"\n"
             . "            .FontSize          = 8\n"
             . "            .Format            = \"K\"\n"
             . "            .DisabledBackColor = RGB(192, 192, 192)\n"
             . "            .DisabledForeColor = RGB(0, 0, 0)\n"
             . "            .Themes            = .F.\n"
             . "            .Visible           = .T.\n"
             . "        ENDWITH\n";
    rep(\$t, "txt_4c_$c", $from, $to, 1);
}

# 4) Say6 / Say1: o Caption do dump eh CHR(224) (a-grave), nao "a". Width da classe say (27x15).
my $s6_from = <<'A';
        WITH THIS.lbl_4c_Say6
            .Top       = 132
            .Left      = 206
            .Width     = 15
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "a"
            .Visible   = .T.
        ENDWITH
A
my $s6_to = <<'B';
        WITH THIS.lbl_4c_Say6
            .Top       = 132
            .Left      = 206
            .Width     = 27
            .Height    = 15
            .TabIndex  = 11
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = CHR(224)
            .Visible   = .T.
        ENDWITH
B
rep(\$t, 'Say6', $s6_from, $s6_to, 1);

my $s1_from = <<'A';
        WITH THIS.lbl_4c_Say1
            .Top       = 132
            .Left      = 491
            .Width     = 15
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "a"
            .Visible   = .T.
        ENDWITH
A
my $s1_to = <<'B';
        WITH THIS.lbl_4c_Say1
            .Top       = 132
            .Left      = 491
            .Width     = 27
            .Height    = 15
            .TabIndex  = 12
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = CHR(224)
            .Visible   = .T.
        ENDWITH
B
rep(\$t, 'Say1', $s1_from, $s1_to, 1);

# 5) TabIndex dos Labels (dump: Label1=9 Label2=10 Label3=13 Label4=14)
my %lblTab = (Label1 => 9, Label2 => 10, Label3 => 13, Label4 => 14);
for my $l (qw(Label1 Label2 Label3 Label4)) {
    my $head = "        WITH THIS.lbl_4c_$l\n";
    my $i = index($t, $head);
    if ($i < 0) { push @errs, "[$l] bloco WITH nao encontrado"; next; }
    my $anchor = "            .Height    = 15\n";
    my $j = index($t, $anchor, $i);
    my $k = index($t, "        ENDWITH\n", $i);
    if ($j < 0 or $j > $k) { push @errs, "[$l] ancora .Height nao encontrada no bloco"; next; }
    substr($t, $j, length($anchor)) = $anchor . "            .TabIndex  = $lblTab{$l}\n";
}

# 6) TabIndex de OptionGroup / Grid / CommandGroup + botoes do grupo
rep(\$t, 'OptionGroup',
    "            .Height        = 25\n            .ButtonCount   = 3\n",
    "            .Height        = 25\n            .TabIndex      = 2\n            .ButtonCount   = 3\n",
    1);

rep(\$t, 'Grid',
    "            .Height       = 315\n            .ColumnCount  = 0\n",
    "            .Height       = 315\n            .TabIndex     = 7\n            .ColumnCount  = 0\n",
    1);

rep(\$t, 'CommandGroup',
    "            .Height        = 85\n            .ButtonCount   = 3\n",
    "            .Height        = 85\n            .TabIndex      = 8\n            .ButtonCount   = 3\n",
    1);

# Dump: Command1(Excel).TabIndex=2, Command2(Consulta).TabIndex=1, Command3(Encerrar).TabIndex=3
my %btnTab = (1 => 2, 2 => 1, 3 => 3);
for my $b (1, 2, 3) {
    my $from = "        WITH THIS.cmg_4c_Botoes.Buttons($b)\n"
             . "            .Top             = 5\n";
    my $to   = "        WITH THIS.cmg_4c_Botoes.Buttons($b)\n"
             . "            .TabIndex        = $btnTab{$b}\n"
             . "            .Top             = 5\n";
    rep(\$t, "Buttons($b)", $from, $to, 1);
}

if (@errs) { print STDERR "FALHA:\n" . join("\n", @errs) . "\n"; exit 2; }
if ($t eq $orig) { print STDERR "FALHA: nenhuma alteracao aplicada\n"; exit 3; }

open(my $out, '>', "$f.new") or die "write: $!";
print $out $t; close $out;
print "OK - gravado $f.new (" . length($t) . " bytes; antes " . length($orig) . ")\n";
