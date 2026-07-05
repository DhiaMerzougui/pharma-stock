
set talk off
set date french
set century on
close data
couleur2='w+/b,r/b+,g+/b,gr+/b'
setcolor(couleur2)
clear
public h11
h11=0
select 3
store space(20) to djserv ,djcnas
if file ("journee.sps")
restore from journee.sps additive
res_acc=alltrim(djserv)
fich=res_acc+'ph_tables'
ind1=res_acc+'ab_tables'
ind0=res_acc+'ph_tables'
h11=2
if file ("&fich.dbf")

use &fich shared index &ind0,&ind1
count for codetb='H' to h11
endif
use
endif
store space(1) to var,djicl,djivnt,djqtdem,djcos,djsig,djpcnat,djrec,djvtmed
store space(30) to var,djpharm,djmfisc,djadr1,djadr2,djtel,djvil
store space(2) to djdis,djdis2,djris
store space(20) to djserv,djcnas
store space(8) to djrep,djnfac

store 0 to djntb
djr=ctod('  /  /    ')
if file ("journee.sps")
restore from journee.sps additive
endif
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
djrep=djrep+space(8-len(djrep))
@ 00,1 to 24,79
@ 00,25 say 'P R A M E T R A G E S'
@ 01,03 say "Journee Ouvrable:" +jrouv  get djr valid(vldr(djr))
@ 02,03 say "Cloture Automatique:" get djicl pict '!' valid(vlon(djicl))
@ 02,32 say "Saisie recette jour:" get djrec pict '!' valid(vlon(djrec))
@ 03,03 say "Activation Inventaire Dans VENTE :" get djivnt pict '!' valid(vlon(djivnt))
@ 04,03 say "Quantite Par Defaut=1 Dans VENTE :" get djqtdem pict '!' valid(vlon(djqtdem))
@ 05,03 say "Vente d'un produit avec prix different dans la meme ordonnance :" get djvtmed pict '!' valid(vlon(djvtmed))
@ 06,03 say "Nombres de tables  Dans VENTE :" get djntb pict '9' valid(vlot(djntb))
@ 07,03 say "Affichage des produits cosmetiques dont quantite=0" get djcos pict '!' valid(vlon(djcos))
@ 08,03 say "Signalisation produits en voie de rupture dans Vente" get djsig pict '!' valid(vlon(djsig))
@ 09,03 say "Autorisation des transferts   :" && "&"get djntb pict '9' valid(vlot(djntb))
@ 10,03 say "Nature PC (Princial/Secondaire):"  get djpcnat pict '!' valid(vlpc(djpcnat))
@ 11,3 say "Repertoire des Editions:" +dirname()+'\' get djrep pict '!!!!!!!!'
@ 12,03 say "Disque de Sauvegarde 1 :" get djdis pict '!:' && valid(vldis(djdis))
@ 13,03 say "Disque de sauvegarde 2 :" get djris pict '!:' && valid(vldis(djris))
@ 14,03 say "Amovible disque Sauvegarde (FALSH DISQUE):" get djdis2 pict '!:' && valid(vldis(djdis))
@ 15,03 say "Chemin du serveur :" get djserv
@ 16,03 say "Chemin fichiers Cnas:" get djcnas
@ 18,03 say "Pharmacie:" get djpharm pict '@s26!'
@ 18,43 say "Mat.Fisc :" get djmfisc pict '@15!'
@ 19,03 say "Adresse 1:" get djadr1 pict '@s20'
@ 19,43 say "Adresse 2:" get djadr2 pict '@s20'
@ 20,03 say "TŠl & Fax:" get djtel pict '@s20'
@ 21,03 say "Numero Depart Fact.:" get djnfac pict '9999'
@ 22,03 say "Ville 'Ex  Batna Le :" get djvil pict '@20'
read
save all like dj* to journee.sps

bb=dirname()
rep=djdis+'\s_garde'
if dirchange('&rep')=-3
   cre=dirmake('&rep')
     i=1
    do while i<32
       if i<10
        rep=djdis+'\s_garde\0'+str(i,1,0)
        cre=dirmake('&rep')
       elseif i>9
        rep=djdis+'\s_garde\'+str(i,2,0)
        cre=dirmake('&rep')
       endif
       i=i+1
    enddo
endif

rep=djdis2+'\s_garde'
if dirchange('&rep')=-3
   cre=dirmake('&rep')
     i=1
    do while i<32
       if i<10
        rep=djdis2+'\s_garde\0'+str(i,1,0)
        cre=dirmake('&rep')
       elseif i>9
        rep=djdis2+'\s_garde\'+str(i,2,0)
        cre=dirmake('&rep')
       endif
       i=i+1
    enddo
endif
dirchange('&bb')

rep=dirname()+'\'+djrep



if dirchange('&rep')=-3
        cre=dirmake('&rep')
endif
dirchange('&bb')


use ph5
replace all date with dtoc(djr)
function vlot
parameters  var
if var <=h11
     return .t.
else
  return .f.
endif

function vlon
parameters  var
if upper(var)='O' .or. upper(var)='N'
     return .t.
else
  return .f.
endif

function vlpc
parameters  var
if upper(var)='P' .or. upper(var)='N' .or. upper(var)='S'
     return .t.
else
  return .f.
endif


function vldr
parameters  var
select 6
use journee
index on ctod(date) to journee
seek djr
if eof()
   return .t.
else
save screen to p_ecr
  @ 4,50 say  'Journ‚e D‚j… Clotur‚e'
  wait ''
rest screen from p_ecr
   return .f.
endif
function vldis
parameters  var
declare dis[10]
j=2
   dis[1]='C:'

for i=asc('C') to asc('Z')
   if netdisk(chr(i))
      dis[j]=chr(i)+':'
      j=j+1
   endif
next i
save screen to ac_par

vara=achoice(22,36,24,39,dis,0,'fn_dis')
rest screen from ac_par

return .t.

function fn_dis
parameters m,ch1,f
do case
  case lastkey()=13
*         keyboard dis[ch1] &&+chr(19)
         djdis=dis[ch1]
     return  0
  otherwise
    return 2
endcase


