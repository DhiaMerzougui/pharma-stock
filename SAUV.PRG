
set talk off
set date french
set century on
close data
clear
restore from journee.sps additive
restore from ph13.dbf additive
identif=l2bin(jk1)+l2bin(jk2)+l2bin(jk3)+l2bin(jk4)+l2bin(jk5)+l2bin(jk6)+l2bin(jk7)+l2bin(jk8)
al2=(trim(identif))
al2=trim(substr(al2,11,8))
if UPPER(CDOW(Djr))='SATURDAY'
    var='Samedi'
elseif UPPER(CDOW(Djr))='SUNDAY'
    var='Dimanche'
elseif upper(CDOW(Djr))='MONDAY'
    var='Lundi'
elseif upper(CDOW(Djr))='TUESDAY'
    var='Mardi'
elseif upper(CDOW(Djr))='WEDNESDAY'
    var='Mercredi'
elseif upper(CDOW(Djr))='THURSDAY'
    var='Jeudi'
elseif upper(CDOW(Djr))='FRIDAY'
    var='Vendredi'
endif
jrouv=var
sauve='sauve'+substr(dtoc(djr),2,1)
sauve0='SV_gle' &&+substr(dtoc(djr),2,1)
sauve1='SV_PART' &&+substr(dtoc(djr),2,1)
sauve2='SV_arc' &&+substr(dtoc(djr),2,1)
couleur2='w+/b,gr+/b+,b+/b,gr+/b'
couleur22='w+/g,gr+/g,n+/b,gr+/b'
setcolor(couleur2)
@ 09,27 to  12,74
@ 10,28 clear to  11,73
@ 10,29 say "     Demarrage de la Sauvegarde sur Disque "
@ 11,29 say "            Taper sur une touche   "
rep=djdis+'\s_garde\'+substr(dtoc(djr),1,2)
rep1=trim(djris)+'\s_garde\'+substr(dtoc(djr),1,2)
if len(trim(djdis2))>0
rep2=trim(djdis2)
   set console off
   set device to print
   set printer to toto.
   @ 1,1 say "journee.dbf"
   @ 2,1 say "ph9.dbf"
   @ 3,1 say "ph3_f.dbf"
   @ 4,1 say "ph2.dbf"
   @ 5,1 say "ph1.dbf"
   @ 6,1 say "ph3.dbf"
   @ 7,1 say "cos00.dbf"
   @ 8,1 say "ph5.dbf"
   @ 9,1 say "ph7.dbf"
   @ 10,1 say "ph_cais.dbf"
   @ 11,1 say "ph_bq0.dbf"
   @ 12,1 say "ph_bq1.dbf"
   @ 13,1 say "ph7.dbf"
   @ 14,1 say  "*.trs"
   @ 15,1 say  "*.sps"
   @ 16,1 say  "*.prp"
   @ 17,1 say  "ph_user.dbf"
   @ 18,1 say  "fpsw.dbf"
   @ 19,1 say  "ph_fpsw.dbf"
   @ 20,1 say "cos00.dbf"
   @ 21,1 say  "vente.dbf"
   @ 22,1 say  "jr????" + ltrim(substr(dtoc(djr),9,2))+".dbf"
 endif
set printer to
bb=dirname()
wait ''
if lastkey()=27
    clear
    return
endif
   set device to screen
   @ 20,30 say 'P a t i e n c e ...'
   set console off
   set device to print
   set printer to s_v.bat
   chaine='pkzip '+rep+ '\sauvegarde'+ ' *.dbf *.dbt *.hlp *.trs pharm*.exe *.ovl *.sps sv.bat pharm_r.exe glob?_r.ovl *.ntx'
   chaine2='pkzip '+rep1+ '\sauvegarde'+ ' *.dbf *.dbt *.hlp *.trs pharm*.exe *.ovl *.sps sv.bat pharm_r.exe glob?_r.ovl *.ntx'
   @ 1,1 say 'echo off'
   @ 2,1 say chaine
   @ 3,1 say "pause"
   @ 4,1 say chaine2
   @ 5,1 say 'echo on'
if len(trim(djdis2))>0
   chaine1='pkzip '+rep2+ al2+ ' @toto  -xph13.dbf'
   @ 6,1 say chaine1
endif
   @ 7,1 say 'echo on'

