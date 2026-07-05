set talk off
set date french
set century on
clear
restore from journee.sps additive
@ 09,29 say "  C l ” t u r e   E x e r c i c e   "
@ 10,39 say (year(djr)-1)
fich='clot'+str((year(djr)-1),4,0)
rep='EXER'+str((year(djr)-1),4,0)
    run pkzip  &rep\clot2000 *.dbf *.sps *.trs *.dbt *.hlp *.prp pharm.exe

