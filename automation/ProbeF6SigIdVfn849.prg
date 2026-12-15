* ProbeF6SigIdVfn849.prg
* Instancia FormSigIdVfn pelo harness oficial (TestFormWrapper) para provar
* que a Fase 6 (lookups canonicos) nao quebrou o Init.
SET SAFETY OFF
SET RESOURCE OFF
SET DEFAULT TO C:\4c\projeto\app\start
DO C:\4c\automation\vfp_helpers\TestFormWrapper.prg WITH ;
    "FormSigIdVfn", "C:\4c\automation\_f6sigidvfn_instancia.log"
QUIT
