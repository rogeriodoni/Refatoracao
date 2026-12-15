SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
COMPILE C:\4c\projeto\app\utils\messages.prg
COMPILE C:\4c\projeto\app\classes\formbase.prg
STRTOFILE("messages.fxp=" + TRANSFORM(FILE("C:\4c\projeto\app\utils\messages.fxp")) + CHR(13) + CHR(10) + ;
          "formbase.fxp=" + TRANSFORM(FILE("C:\4c\projeto\app\classes\formbase.fxp")) + CHR(13) + CHR(10) + ;
          "messages.err=" + TRANSFORM(FILE("C:\4c\projeto\app\utils\messages.err")) + CHR(13) + CHR(10) + ;
          "formbase.err=" + TRANSFORM(FILE("C:\4c\projeto\app\classes\formbase.err")) + CHR(13) + CHR(10), ;
          "C:\4c\tasks\task861\logs\recompilacao.txt")
QUIT
