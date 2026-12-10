# task862 / SIGPARAM - migracao INTERROMPIDA: como retomar

> Estado levantado em 2026-12-10 11:00, no pre-teste dos forms migrados desde 04/12.
> Esta task eh a UNICA das 41 do periodo que nao fechou (as outras estao `COMPLETED`).

## Estado real

`task_state.json`: `status = PENDING`, `05_migracao = IN_PROGRESS` (tentativa 1 de 3).
Pendentes: `05b_corrigirAutomatico`, `05c_validarCompilacao`, `06_testForm`,
`06b_testeAutomatico`, `07_validarUI`, `08_gerarTestManual`.

Fases do multi-fase que rodaram (por timestamp dos `fase_N_output.txt`):

| Fase | Saida | Hora | Resultado |
|------|-------|------|-----------|
| 1 | fase_1_output.txt | 07:10 | ok |
| 2 | fase_2_output.txt | 07:30 | ok |
| 3 | fase_3_output.txt | 07:36 | ok |
| 4 | fase_4_output.txt + _retry | 08:03 | ok (com retry) |
| 5 | fase_5_output.txt + _retry | 08:37 | ok (com retry) |
| 6 | fase_6_output.txt | 08:49 | **NAO CONCLUIU** |
| 7 | - | - | nao rodou |
| 8 | - | - | nao rodou |

## Por que a fase 6 morreu (esta no proprio fase_6_output.txt)

A fase 6 delegou o trabalho a um agente em background e foi **cortada pelo teto de
espera de tarefa em background**:

```
Background tasks still running after 600s; terminating.
Set CLAUDE_CODE_PRINT_BG_WAIT_CEILING_MS=0 to wait indefinitely.
```

Nao foi erro de VFP, de SQL nem de prompt: o agente foi morto no meio. O proprio
output diz o que falta e o que ele ia fazer:

- paginas **9** (com PageFrame ANINHADO de 7 abas), **10** e **12** nunca foram criadas;
- **nenhum lookup existe no arquivo** - zero `AbrirLookup*`, zero handler de lookup,
  em TODAS as 12 paginas (nao so nas novas).

## O que esta pronto e o que falta, medido

`Formsigparam.prg` tem `ConfigurarCamposPagina1()` .. `ConfigurarCamposPagina8()` -
as 8 paginas de layout plano. Instanciando o form (probe de leitura, 2026-12-10):

| Classe de controle | Legado (layout.json) | Runtime do migrado | Falta |
|---|---|---|---|
| TextBox | 280 | 161 | **119** |
| OptionGroup | 70 | 41 | 29 |
| CheckBox | 44 | 27 | 17 |
| ComboBox | 42 | 39 | 3 |
| Spinner | 7 | 6 | 1 |
| EditBox | 1 | 0 | 1 |
| **total de campos** | **444** | **274** | **170** |

O form ABRE e compila (519 controles no total, `DataSession = 2`); o que falta sao
campos e os eventos das fases 6-8.

## Como retomar - ATENCAO: nao retoma da fase 7

O laco de fases do orquestrador eh

```powershell
for ($fase = 1; $fase -le $totalFases; $fase++) { ... }   # OrquestradorMigracao.ps1:15735
```

**sem nenhum skip por `fase_N_output.txt` ja existente**. Entao:

```powershell
cd C:\4c\automation
.\OrquestradorMigracao.ps1 -TaskId task862
```

re-executa as **8 fases do zero** (regenerando o `.prg`, inclusive as 8 paginas que
ja estao prontas) e so depois corre 05b/05c/06/06b/07/08. Pelas fases 1-6 de hoje
(1h45), contar **3-5 h** no total. Rodar sem supervisao, que eh como o pipeline foi
desenhado.

**Antes de disparar**, exportar o teto de espera de background, senao a fase 6 tende
a morrer do mesmo jeito:

```powershell
$env:CLAUDE_CODE_PRINT_BG_WAIT_CEILING_MS = 0
```

Conferir no fim: `task_state.json` com `status = COMPLETED` e as 6 etapas pendentes
em `COMPLETED`, e a contagem de campos acima fechando em 444.

## Ainda falta ligar no menu

A barra existe mas esta DESLIGADA de proposito (`menu.prg`, popFerrConfig BAR 8):

```foxpro
DEFINE BAR 8 OF popFerrConfig PROMPT "Par" + CHR(226) + "metros do Sistema" ;
       SKIP FOR .T. ;
       MESSAGE "Tela ainda n" + CHR(227) + "o migrada (SIGPARAM)"
```

Depois que a migracao fechar: tirar o `SKIP FOR .T.`, trocar a MESSAGE e acrescentar
`ON SELECTION BAR 8 OF popFerrConfig DO AbrirFormsigparam`, com o `AbrirFormsigparam`
seguindo o padrao do menu (`GarantirClasse` + `CREATEOBJECT` + `Show()` FORA do TRY -
CLAUDE.md regra #29). Enquanto o SKIP estiver la, o usuario nao cai numa tela
incompleta - deixar como esta ate a task fechar.
