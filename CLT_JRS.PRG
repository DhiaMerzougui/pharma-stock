
set talk off
set talk off
set date french
set date format to 'dd/mm/yyyy'
*vgapalette("o",22,37,31)
couleur2='w+/b,gr+/r,b/b,gr+/b'
couleur5='w+/r,gr+/r,b/b,r+/b'
couleur9='r+*/b,g/b+,g+/b,gr+/b'
couleur8='w+/b,r/b+,b/b,gr+/b'
couleur7='w+/r,r/b+,b/b,gr+/b'
couleur77='w+/o,r/b+,b/b,gr+/b'
set safety off
close data
restore from journee.sps additive
public djr,jor
jour=space(10)
djr_fe=djr
cvr(djr)
jrferm=jor
select 5
use ph_ferri
index on date to ph_ferri
do while .t.
     djr=djr+1
     djr_ou=djr
     seek dtoc(djr_ou)
     if eof()
        cvr(djr)
        exit
     endif
enddo
jrouv=jor
setcolor(couleur2)
clear
clear typeahead
@ 0,61 say trim(jrsem)+' '+trim(dtoc(date()))
@ 21,1 clear to 24,79
@ 21,1 to 24,79
@ 22,4 say ' Cloture de la journee ouvrable du :  '+trim(jrferm)+' '+trim(dtoc(djr_fe))
set color to gr+/b
@ 0,19 say ' Cloture Ouverture journ‚es'
set color to r+*/b
@ 23,25 say ' P a t i e n c e '
setcolor(couleur2)

public tot,rlc,mtsc,slc,trec
select 7
use ph02
zap
copy stru to ph_02
select 11
use ph_02
append from ph_tables for codetb='D'
index on code to ph_02
replace all montant with 0
select 5
use ph_ferri index ph_ferri
select 7
append from ph_tables for codetb='F'
index on code to ph02
replace all montant with 0
select 2
use ph9
go top
trec=0
do while .not. eof()
   if nature='02' .and. ctod(date_reg)=djr_fe
    trec=trec+montant_c
   endif
   skip
enddo
select 2
use journee
go bottom
rlc=solde_c_s
select 8
use ph3_f
index on trans_cos2 to ph3_fc
index on trans_ph2 to ph3_ff
use ph3_f index ph3_ff,ph3_fc
set order to 1
select 4
use ph2
index on num_trans to ph2tr
select 10
use ph_fpsw
index on code to fpsw_c
copy stru to wr_phfps
select 6
use wr_phfps
index on code to fpsw_wr
go top
select 1
declare fli[20]
tabl="*.ph5"
adir("&tabl",fli)
fic='ph5'
use &fic alias ph5
zap
or_d=1
ln=len(fli)
do while or_d <ln
   fcli=fli[or_d]
if fcli=NIL
EXIT
ENDIF
   append from &fcli
   or_d=or_d+1
enddo
go top




if eof()
  return
endif
go top
do while .not. eof()
   trs=trans
   nt=mode_sort
   in=initiat
   select 11
   seek nt
   if .not. eof()
      replace montant with montant+ph5->quantite*ph5->prix
   endif
   select 6
   seek in
   if eof()
      append blank
      replace code with in
      set relation to code into ph_fpsw
      replace utilis with ph_fpsw->utilis
   endif

   select 1
   skip
enddo
select 1
go bottom
nbr=recno()
go top
store 0 to tot,qtt,tnat1,tnat2,tnat3,ttshp,totr
save screen to pt1

@ 23,29 say ' /'+str(nbr,4,0)
do while .not. eof()

   if etat#'R'
      if etat='O'
         tot=tot+(quantite*prix)
      endif
      qtt=(quantite*prix)
      trs=num_trans
      ntr=nature
      if nature='1'
         tnat1=tnat1+(quantite*prix)
         @ 23,25 say recno() pict '9999'
         select 4
         seek trs
         do while num_trans=trs
            if code=ph5->code .and. p_vent_pub=ph5->prix
               ttshp=ttshp+(ph5->quantite*shp)
               exit
            endif
            skip
         enddo
         select 1
      elseif nature='2'
         tnat2=tnat2+(quantite*prix)
      elseif nature='3'
         tnat3=tnat3+(quantite*prix)
      endif
      select 8
      if ntr='1'
         set order to 1
      elseif ntr='2'
         set order to 2
      endif
      seek trs
      if .not. eof()
         md=type
         select 7
         seek md
         if .not. eof()
            replace montant with montant+qtt
         endif
      endif
      select 1
   elseif etat='R'
      totr=totr-(quantite*prix)
      tot=tot+(quantite*prix)
      trs=num_trans
      select 4
      seek trs
      do while num_trans=trs
         if code=ph5->code .and. p_vent_pub=ph5->prix
            ttshp=ttshp-(ph5->quantite*shp)
            exit
         endif
         skip
      enddo
      select 1
   endif
   skip
enddo

rest screen from pt1
if tot=0
*  return
else
tot=tot+trec
endif
mtsc=0
save screen to alp11
set color to gr+/b
@ 02,1 say 'RECAPITULATIF SELON NATURE PRODUITS'
@ 11,43 say 'C A I S S E   J O U R N E E'
@ 11,1 say  'RECAPITULATIF SELON FORMES DE SORTIES'
@ 02,40 say "RECAPITULATIF SELON FORMES D'APPROVIS."
*****************************
******************************************
setcolor(couleur77)
@ 13,41 clear to 20,79
   setcolor(couleur7)
@ 12,39 clear to 19,78
@ 13,40 say 'TOTAL VENTES ESPECES-->:'
@ 14,40 say 'RELIQUAT VEILLE------->:'
@ 15,40 say 'TOTAL----------------->:'
@ 16,40 say 'NOUVEAU RELIQUAT------>:'
@ 17,40 say 'MONTANT A PRELEVER---->:'

setcolor(couleur2)
@ 04,3 say 'TOTAL MEDICAMENT---->:'
@ 05,3 say 'TOTAL COSMETIQUE--->:'
@ 06,3 say 'TOTAL  PREPARATION-->:'
@ 07,3 say 'TOTAL SHP----------->:'
@ 08,3 say 'TOTAL REMBOURSEMENT->:'
@ 09,3 say 'TOTAL RECOUVREMENT-->:'

@ 04,25 say tnat1
@ 05,25 say tnat2
@ 06,25 say tnat3
@ 07,25 say ttshp
@ 08,25 say totr
@ 09,25 say trec
@ 03,2 to 10,38
@ 23,4 say ' Ouverture  de la prochaine journee:  '+trim(jrouv)+' '+trim(dtoc(djr_ou))
select 11
   declare gab[2]
   gab[1]='libelle'
   gab[2]='MONTANT'
   @ 12,0 clear to 19,38
   @ 12,0 to 20,38
   delete for montant=0
   pack
    keyboard chr(32)
    go top
a=''
b=''
gab[1]='substr(libelle,1,20)'
gab[2]='MONTANT'
   dbedit(13,1,19,37,gab,'d111',0,a,b,0)
select 7
go top
declare fab[2]
fab[1]='substr(libelle,1,20)'
fab[2]='MONTANT'
delete for montant=0
pack
@ 03,40 to 10,77
dbedit(4,41,09,76,fab,'h0',0,a,b,0)

select 1
do while .t.
   setcolor(couleur5)
   @ 13,65 say tot pict '99 999 999.99'
   @ 14,65 say rlc pict '99 999 999.99'
   @ 15,65 SAY rlc+tot pict '99 999 999.99'
   @ 16,65 GET mtsc pict '99 999 999.99' valid(valmsc(mtsc))
   read
   @ 17,65 SAY slc pict '99 999 999.99'
   slo=0
   @ 18,40 say "MONT.REELEMENT PRELEVER:"
   @ 18,65 get slo pict '99 999 999.99'
   read
   if lastkey()=27
      keyboard chr(32)
      return
   endif
   save screen to cf

   set color to b*/r
   set confirm on
   @ 23,42 say trim(jrouv)+' '+trim(dtoc(djr_ou))
   @ 19,50 say "Saisie correcte OUI/NON"
   a1=space(3)
   @ 19,74 get a1  valid(valsi(a1)) pict '!!!'
   read
   set confirm off
   do case
      case upper(a1)='OUI'
      select 9
      use ph_cais
      go bottom
      sld=solde
      append blank
      replace montant_c with  slo
      replace solde with sld+montant_c
      replace op with '99'
      replace date with dtoc(djr_fe)
      replace libelle with 'VERST RECETTE JOURNEE'
      select 2
      append blank
      replace date with dtoc(djr_fe)
      replace montant_es with tot
      replace caisse_the with slc
      replace caisse_ple with slo
      replace reliquat_c with mtsc
      replace solde_c_s with mtsc
      replace autres with ttshp
      replace credit with trec
      replace status with .t.
      dt1=dtoc(djr_fe)
      dt=substr(dt1,1,2)+substr(dt1,4,2)+substr(dt1,9,2)
      fich='JR'+ltrim(dt)
      select 1
      use ph5
      Copy stru to &fich
      use wr_tri
      zap
      use
      select 1
      use &fich
      append from ph5
      select 1
      use vente
      append from ph5
      select 1
      use ph5
      zap
     or_d=1
     ln=len(fli)
     do while or_d <ln
        fcli=fli[or_d]
        if fcli=NIL
           EXIT
        endif
           use &fcli
           zap
          filedelete("&fcli")
           or_d=or_d+1
       enddo
      run del *.ph5
      djr=djr_ou
save all like dj* to journee.sps
      exit
      otherwise
      setcolor(couleur2)
   endcase
enddo
close data
return

function valmsc
parameters mtc
if mtsc <=tot+rlc
   slc=(rlc+tot)-mtc
   return .t.
else
   return .f.
endif

function d111
return 0

function cvr
parameters djr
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
jor=var
return
function h0
return 0
function valsi
parameters a1
    do case
      case upper(A1)='OUI'
           return .t.
      case upper(a1)='NON'
           return .t.
      otherwise
            return .f.
     endcase


