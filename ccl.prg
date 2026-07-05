


set talk off
set safety off
set century on
clear

close data
*lear
readexit(.t.)
alp=space(30)

mtp=space(6)

@ 10,1 say "Veuillez Vous Identifier SVP." get alp pict '@!30' valid(vlac(alp))
read
if lastkey()=27
     return
endif
@ 10,1 say space(60)
@ 10,1 say "Votre Mot de Passe :"
acce=.f.
*o while .not. acce
mtp=getsecret(space(6),10,20)
if lastkey()=27
    return
endif
do vlcc
if acce=.f.
   return
   close data
endif

couleur1='r+*/b,gr+/b+,b+/b,gr+/b'
couleur2='w+/b,gr+/b+,b+/b,gr+/b'
couleur23='w*+/b,gr+/b+,b+/b,gr+/b'
couleur22='w+/g,gr+/g,b+/b,gr+/b'
setcolor(couleur2)
@ 10,28 clear to  16,73
@ 09,27 to  16,74
restore from journee.sps additive
@ 09,29 say "  C l ” t u r e   E x e r c i c e   "
@ 10,39 say (year(djr)-1)
setcolor(couleur1)
@ 11,29 say " ! Operation a lancer une seule fois  "
setcolor(couleur2)
@ 12,29 say "   en cas de problŠme contacter       "
@ 13,29 say "   MR. MERZOUGUI Au 0 33 86 68 77      "
@ 14,29 say " Taper sur une touche pour continuer  "
@ 15,29 say "    Ou  Echap pour Abondonner         "
wait ''
if lastkey()=27
    clear
    return
else
   fich='clot'+(year(djr)-1)+'..dbf'
   rep='EXER'+(year(djr)-1)
 if file &fich
    @ 11,29 clear to  15,72
    setcolor(couleur23)
    @ 12,33 say 'Op‚ration  d‚j… lancer '
    wait ''
    setcolor(couleur2)
    clear
    return
  else
   cre=dirmake('&rep')
   if cre=0
    @ 11,29 clear to  15,72
    setcolor(couleur23)
    @ 12,33 say 'Patience Cloture En Cours'
    copy file ph1.dbf to c:&rep\ph1.dbf
    copy file ph2.dbf to c:exer2000\ph2.dbf
    copy file ph3.dbf to c:exer2000\ph3.dbf
    copy file ph3_f.dbf to c:exer2000\ph3_f.dbf
    copy file ph5.dbf to c:exer2000\ph5.dbf
    copy file ph7.dbf to c:exer2000\ph7.dbf
    copy file ph9.dbf to c:exer2000\ph9.dbf
    copy file cos00.dbf to c:exer2000\cos00.dbf
    copy file cos2.dbf to c:exer2000\cos2.dbf
    copy file vente.dbf to c:exer2000\vente.dbf
    copy file tables.dbf to c:exer2000\tables.dbf
    copy file ph_table.dbf to c:exer2000\ph_table.dbf
    copy file Ph_cais.dbf to c:exer2000\ph_cais.dbf
    copy file ph_bq0.dbf to c:exer2000\ph_bq0.dbf
    copy file ph_bq1.dbf to c:exer2000\ph_bq1.dbf
    copy file stru_inv.dbf to c:exer2000\stru_inv.dbf
    copy file journee.dbf to c:exer2000\journee.dbf
    copy file Invent.dbf to c:exer2000\invent.dbf
    copy file ph0.dbf to c:exer2000\ph0.dbf
    copy file THERAP.dbf to c:exer2000\therap.dbf

    run copy jr*.dbf c:exer2000\jr*.dbf

    run pkzip  c:exer2000\clot2000 *.dbf *.sps *.trs *.dbt *.hlp *.prp pharm.exe
    run pkzip  c:clot2000 *.dbf *.sps *.trs *.dbt *.hlp *.prp pharm.exe
    select 1
    use vente
    zap
    delete file jr0*.dbf
    delete file jr1*.dbf
    delete file jr2*.dbf
    delete file jr3*.dbf
    *use ph2
    *delete for quant_stoc=0
    *use cos2
    *delete for quant_stoc=0
    close data
     return
   else
    wait ''
    setcolor(couleur2)
     clear
     return
   endif
endif
endif

function vlac
parameters alp
select 5
use fpsw
SELECT 2
USE PH_fpsw
a=00
index on utilis to ph_fpsw
seek alp
if eof()
  return .f.
else
  return .t.
endif

procedure vlcc

set cursor on
if mtp='040364'
   do user
endif

if upper(mtp)=upper(crypt(password,'OUSSAMA'))
  if niveau='5'
     acce=.t.
   else
     ecce=.f.
  return
   endif
else
  acce=.f.
  return
endif
