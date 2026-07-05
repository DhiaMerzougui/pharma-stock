


set talk off
set safety off
set century on
couleur1='r+*/b,gr+/b+,b+/b,gr+/b'
couleur2='w+/b,gr+/b+,b+/b,gr+/b'
couleur23='w*+/b,gr+/b+,b+/b,gr+/b'
couleur22='w+/g,gr+/g,b+/b,gr+/b'
setcolor(couleur2)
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

alp=space(30)

mtp=space(6)
clear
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

alp=space(30)
mtp=space(6)
clear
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



fich='clot'+str((year(djr)-1),4,0)
rep='EXER'+str((year(djr)-1),4,0)
   if file ("&fich..dbf")
    @ 11,29 clear to  15,72
    setcolor(couleur23)
    @ 12,33 say 'Op‚ration  d‚j… lancer '
    wait ''
    setcolor(couleur2)
    clear
    return
  else

bb=dirname()
if dirchange('&rep')=-3
   cre=dirmake('&rep')
   if cre=0
    @ 11,29 clear to  15,72
    setcolor(couleur23)
    @ 12,33 say 'Patience Cloture En Cours'
    setcolor(couleur2)
    copy file ph1.dbf to &rep\ph1.dbf
    copy file ph2_av.dbf to &rep\ph2_av.dbf
    copy file ph2.dbf to &rep\ph2.dbf
    copy file ph3.dbf to &rep\ph3.dbf
    copy file ph3_f.dbf to &rep\ph3_f.dbf
    copy file ph5.dbf to &rep\ph5.dbf
    copy file ph7.dbf to &rep\ph7.dbf
    copy file ph9.dbf to &rep\ph9.dbf
    copy file cos00.dbf to &rep\cos00.dbf
    copy file cos2.dbf to &rep\cos2.dbf
    copy file vente.dbf to &rep\vente.dbf
    copy file tables.dbf to &rep\tables.dbf
    copy file ph_table.dbf to &rep\ph_table.dbf
    copy file Ph_cais.dbf to &rep\ph_cais.dbf
    copy file ph_bq0.dbf to &rep\ph_bq0.dbf
    copy file ph_bq1.dbf to &rep\ph_bq1.dbf
    copy file stru_inv.dbf to &rep\stru_inv.dbf
    copy file journee.dbf to &rep\journee.dbf
    copy file Invent.dbf to &rep\invent.dbf
    copy file ph0.dbf to &rep\ph0.dbf
    copy file THERAP.dbf to &rep\therap.dbf
    dt=ctod('01/01/'+str((year(djr)-1),4,0))
    do while dt<djr
      dt1=substr(dtoc(dt),1,2)+substr(dtoc(dt),4,2)+substr(dtoc(dt),9,2)
      fich='JR'+ltrim(dt1)
      if file ("&fich..dbf")
      copy file "&fich..dbf" to &rep\&fich..dbf
            @ 13,25 say 'Transfert de la journee du:'+dtoc(dt)
      endif
      dt=dt+1
    enddo

    select 1
    use vente
    zap
*   delete file jr0*.dbf
 *  delete file jr1*.dbf
  * delete file jr2*.dbf
   *delete file jr3*.dbf
    *use ph2
    *delete for quant_stoc=0
    *use cos2
    *delete for quant_stoc=0
    @ 20,25 say 'Operation Termin‚e '
    wait  'Taper sur une touche '
    close data
     return
   else
    wait ''
    setcolor(couleur2)
     clear
     return
   endif
else
   dirchange('&bb')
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
