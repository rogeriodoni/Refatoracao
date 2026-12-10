CLOSE DATABASES ALL
IF USED("fw")
   USE IN fw
ENDIF
USE Framework\framework.vcx ALIAS fw
LOCATE FOR UPPER(ALLTRIM(ObjName)) == "FWBTNP"
IF FOUND()
    ? "ObjName=" + ObjName
    ? "Class=" + Class
    ? "ParentClass=" + ParentClass
    STRTOFILE(Properties, "C:\4c\tasks\task854\fwbtnp_props.txt")
ELSE
    ? "NOT FOUND"
ENDIF
CLOSE DATABASES ALL
QUIT
