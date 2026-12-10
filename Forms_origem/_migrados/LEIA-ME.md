# Forms_origem\_migrados

SCX/SCT do legado cujo form **ja esta migrado** em `projeto\app\forms`. Separados
de `Forms_origem` em **2026-12-10** para que a pasta de cima mostre apenas o que
ainda falta migrar.

**42 forms** aqui (84 arquivos .scx + .sct). Em `Forms_origem` ficaram **84 forms
pendentes** (168 arquivos) mais 3 `.prg` soltos (`sigremcd.prg`, `sigrepmv.prg`,
`sigreppo.PRG`), que pertencem a forms AINDA NAO migrados e por isso continuam la.

## Como a lista foi montada

Para cada `.scx`, o nome base foi resolvido em classe do novo sistema por tres
fontes, na ordem - a primeira que responde vale:

1. `automation\class_mapping.json` (mapeamento explicito, ex.: `SIGCDSET -> FormSetor`)
2. `tasks\*\analise.json` - a task que processou aquele SCX declara o `formClass`
3. convencao `Form<base>`

Depois conferiu-se se o `.prg` da classe EXISTE em `projeto\app\forms\{cadastros,
operacionais,relatorios}`. Os 42 daqui satisfazem as DUAS condicoes: tem task
registrada **e** o `.prg` em disco.

Checagem independente contra falso negativo: varredura do nome de cada um dos 84
"nao migrados" dentro do texto de todos os forms migrados. Deu **1** suspeito,
`sigstats`, investigado e resolvido como NAO migrado (ver abaixo).

## O caso `sigstats` - dois SCX diferentes com a MESMA classe

`Formsoc.prg` tem no cabecalho `Legado: sigcdsoc.SCX (SIGSTATS - frmcadastro)`, o
que faz parecer que `sigstats.scx` ja foi migrado. Nao foi. Abrindo os dois SCX
como DBF (o `.scx` eh um DBF) e lendo o registro do form:

| arquivo | classe | Caption |
|---|---|---|
| `Forms_origem\sigstats.scx` | SIGSTATS | **Cadastro de Status de Movimentacoes** |
| `tasks\task523\sigcdsoc.scx` | SIGSTATS | **Cadastro de Meios de Comunicacao** |

Mesmo nome de classe (copia e cola no legado), formas e tabelas diferentes. O
`Formsoc` migrou o de Meios de Comunicacao; o de Status de Movimentacoes nao tem
form migrado nenhum - nenhum BO do projeto declara `this_cTabela = "SigStats"`.
**Licao: nao decidir "ja migrado" pelo nome da CLASSE do legado; o nome do ARQUIVO
SCX eh que identifica o form, e ainda assim conferir o Caption quando houver duvida.**

## Reverter

Os 84 arquivos foram movidos com `git mv`, entao aparecem como rename (`R`) e a
volta eh trivial:

```powershell
cd C:\4c
git reset HEAD Forms_origem
git checkout -- Forms_origem
```

## Observacao sobre as outras filas

Esta pasta **nao eh** a fila do pipeline. O `OrquestradorMigracao.ps1` le
`paths.origem` do `automation\config.json`, que aponta para `C:\4c\origem`.
Nenhum script do projeto le `Forms_origem` (a unica mencao no codigo eh um
comentario em `FormSigLcPesI.prg`), por isso mover arquivos daqui nao afeta o
pipeline.

Estado das outras duas filas em 2026-12-10:

- `C:\4c\origem` (6 forms): `SigReLcq` **ja migrado** (task826) e pode sair;
  pendentes `SIGRELCL`, `SigRePbc`, `sigstats`, `SigTrEnv`, `SigTrRec`.
- `C:\4c\ProximasMigracoes` (3 forms): `sigvtcfg`, `sigvtex`, `sigvtsld` - todos pendentes.
