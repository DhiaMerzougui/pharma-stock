set talk off
set date french
set century on
close data
clear
restore from journee.sps additive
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

couleur2='w+/b,gr+/b+,b+/b,gr+/b'
couleur22='w+/g,gr+/g,n+/b,gr+/b'
setcolor(couleur2)
@ 09,20 to  13,74
@ 10,21 clear to  12,73
@ 10,22 say "     Demarrage de la Sauvegarde sur Disquette "
@ 11,22 say " Veuillez inserer la premiere disquette du lot "
@ 12,22 say  "---"+var+"---  et Taper sur une touche   "
wait ''
if lastkey()=27
    clear
    return
endif
   set console off
   set device to print
   set printer to toto.
   @ 1,1 say "ph1.dbf"
   @ 2,1 say "ph2.dbf"
   @ 3,1 say "ph3.dbf"
   @ 4,1 say "ph3_f.dbf"
   @ 5,1 say "ph5.dbf"
   @ 6,1 say "ph7.dbf"
   @ 7,1 say "ph9.dbf"
   @ 8,1 say "cos00.dbf"
   @ 9,1 say "cos2.dbf"
   @ 10,1 say "journee.dbf"
   @ 11,1 say "ph_cais.dbf"
   @ 12,1 say "ph_bq0.dbf"
   @ 13,1 say "ph_bq1.dbf"
   @ 14,1 say  "ph_user.dbf"
   @ 15,1 say  "fpsw.dbf"
   @ 16,1 say  "ph_fpsw.dbf"
   @ 17,1 say  "vente.dbf"
   @ 18,1 say  "ph2_av.dbf"
   @ 19,1 say  "*.trs"
   @ 20,1 say  "*.sps"
   @ 21,1 say  "*.prp"
   @ 22,1 say  "jr????" + ltrim(substr(dtoc(djr),9,2))+".dbf"


