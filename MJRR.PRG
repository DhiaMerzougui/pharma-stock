
set date french
set safety off
close data
couleur2='w+/b,gr+/g,b+/b,gr+/b'
couleur22='w+/b,gr+/bg+,bg/b,gr+/b'
setcolor(couleur2)
clear
@ 3,0 to 21,52
@ 22,00 to 24,79
*@ 22,0 say 'Ã'
@ 03,53  TO 22,79
@ 22,79 say '´'
@ 22,53 say 'Á'
*@ 22,53 say 'À'
@ 0,09 SAY " CONSULTATIONS DES ARRETES JOURNALIERS"
   store date() to d_deb,d_fin
   @ 1,20 say 'Du:' get d_deb
   @ 1,35 say 'Au:' get d_fin
read
select 1
use JOURNEE
copy stru to wr_journ
use wr_journ
append from journee for ctod(date)>=d_deb .and. ctod(date)<=d_fin
select 1
use JOURNEE
index on ctod(date) to jrs_1
select 2
use wr_journ
index on ctod(date) to jrs
go top
store 0 to mtesp,mtple,mtthe
do while .not. eof()
   mtesp=mtesp+montant_es
   mtthe=mtthe+caisse_the
   mtple=mtple+caisse_ple
  skip
enddo
go top
public tab[4],cab[4]
public dab[3],cap[2]
public tt[2],cc[2]
tab[1]='Date'
tab[2]='MONTANT_ES'
tab[3]='CAISSE_THE'
tab[4]='CAISSE_PLE'

cab[2]='Esp.Journee'
cab[3]='Esp.T.Pr‚lev.'
cab[4]='Esp.R.Pr‚lev.'
*SET COLOR TO w+/b
keyboard chr(32)
*setcolor(couleur2)
var=''
car=''
nb=0
ns=0
test=0
select 2
do while .t.
 * rest screen from sais1
   *  keyboard(chr(24))
   niv=1
   *set order to 2
   @ 04,54  SAY "T. MEDICAMENT:"
   @ 05,54  SAY "T. COSMETIQUE:"
   @ 06,54  SAY "T. PREPARATION:"
   @ 08,54  SAY "T. S.H.P:"
   @ 09,54  SAY "T. REMBOURSEMENT:"
   @ 10,54  SAY "T. RECOUVEREMENT:"
   @ 12,54  SAY "T. ESPECES:"
   @ 13,54  SAY "M. RELIQUAT:"
   @ 23,1 say 'TOTAL'
   @ 23,12 say mtesp pict '99 999 999.99'
   @ 23,26 say mtthe pict '99 999 999.99'
   @ 23,39 say mtple pict '99 999 999.99'
   save screen to ecrsais
   dbedit(4,1,20,51,tab,'det',0,cab,0,'³')
   if lastkey()=27  .or. lastkey()=13
      return
   endif
enddo
function det
parameters ch,lc
l1=row()
c1=col()
do case
*****************************************
   case lastkey()=-9
   go top
   test=0
   tc=0
   tt=0
   tr=0
   set device to print
   page=1
   do while .not. eof()
      if test=0
         @ 0,1 say identif
         @ 0,70 say date()
         @ 1,70 say time()
         @ 2,20 say 'ETAT DES RECETTES DU:            AU:'
         @ 2,40 say dtd
         @ 2,55 say dtf
         @ 3,72 say "PAGE:"+str(page,2,0)
         page=page+1
         @ 5,1 say '.----------.------------.------------.------------.-------------.'
         @ 6,1 say '³  Date    |Mont.Global |  Reliquat  |Montant The.|Montant Reel ³'
         @ 6,1 say '³          |  Caisse    |  Caisse    | a pr‚lever | pr‚lever    ³'
         @ 7,1 say '³----------+------------+------------+------------+-------------³'
         st=0
         ll=08
         test=1
      endif
      tc=tc+montant_es
      tt=tt+montant_the
      tr=tr+montant_ple
      @ ll,1 say '|          |            |            |            |             |'
      @ ll,2 say date
      @ ll,13 say MONTANT_ES
      @ ll,26 say CAISSE_THE
      @ ll,39 say montant_es-caisse_the
      @ ll,52 say CAISSE_PLE
      st=st+1
      if st=5
         ll=ll+1
         @ ll,1 say '|          |            |            |            |             |'
         st=0
      endif
      ll=ll+1
      skip
      if (ll>50 .and. st=0) .or. eof()
         @ ll,1 say "'----------'------------'------------'------------'-------------'"
         ll=ll+1
         if eof()
            @ ll,40 say 'TOTAL CAISSE PHARMACIE :'
            @ ll,67 say tc pict '99 999 999.99'
            @ ll+1,40 say 'TOTAL THEORIQUEMENT PRELEVER:'
            @ ll+1,67 say tt pict '99 999 999.99'
            @ ll+2,40 say 'TOTAL REELEMENT PRELEVER:'
            @ ll+2,67 say tr pict '99 999 999.99'
            eject
         endif
         test=0
      endif
   enddo
   set device to screen
   keyboard chr(32)
   return 2
   otherwise
   *   keyboard chr(32)
   return 1
*****************************************
   case lastkey()=13 .and. lc=4
   champ=field(6)
   vari=&champ
   setcolor(couleur22)
   @ l1,c1 get vari
   read
   if lastkey()=27
    keyboard chr(32)
     return 1
   endif
   setcolor(couleur2)
   mtple=mtple-caisse_ple
   replace caisse_ple with vari
   mtple=mtple+caisse_ple
   dt=ctod(date)
   select 1
   seek dt
   do while dt=ctod(date)
   if caisse_the=wr_journ->caisse_the
      replace caisse_ple with vari
      exit
   endif
   skip
   enddo
   select 2
   @ 23,39 say mtple pict '99 999 999.99'
    keyboard chr(32)
     return 1
case lastkey()=27
     return 0
otherwise
     return 1
endcase
