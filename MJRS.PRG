
set date french
set safety off
close data
set century on
restore from journee.sps additive
select 6
use ph_table
index on codetb+code to ph_tables
index on codetb+varia2 to ab_tables
use ph_table index ph_tables
copy stru extend to jrs_beta
select 2
use jrs_beta
zap
append blank
replace field_name with 'DATE'
replace field_type with 'C'
replace field_len with 10
replace field_dec with 0
select 6
go top
seek 'F'
do while .not. eof()
   if codetb='F'
      select 2
      append blank
      replace field_name with 'AP'+ltrim(ph_table->code)
      replace field_type with 'N'
      replace field_len with 12
      replace field_dec with 2
      select 6
      skip
   else
      exit
   endif
enddo
select 6
go top
seek 'H'
do while .not. eof()
   if codetb='H'
      select 2
      append blank
      replace field_name with 'PR'+ltrim(ph_table->code)
      replace field_type with 'N'
      replace field_len with 12
      replace field_dec with 2
      select 6
      skip
   else
      exit
   endif
enddo
select 6
go top
seek 'D'
do while .not. eof()
   if codetb='D'
      select 2
      append blank
      replace field_name with 'SR'+ltrim(ph_table->code)
      replace field_type with 'N'
      replace field_len with 12
      replace field_dec with 2
      select 6
      skip
   else
      exit
   endif
enddo
select 1
use
select 2
use
creat wr_jr2 from jrs_beta
close data
rep_edit=dirname()
couleur2='w+/b,gr+/g,b+/b,gr+/b'
couleur22='w+/bg,gr+/bg+,bg/b,gr+/b'
setcolor(couleur2)
clear
@ 3,0 to 21,52
@ 22,00 to 24,53
*@ 22,0 say 'Ã'
@ 03,53  TO 24,79
@ 22,53 say '´'
@ 22,11 say 'Â'
@ 23,11 say '³'
@ 24,11 say 'Á'
@ 22,25 say 'Â'
@ 23,25 say '³'
@ 24,25 say 'Á'
@ 22,39 say 'Â'
@ 23,39 say '³'
@ 24,39 say 'Á'
@ 23,53 say '³'
@ 24,53 say 'Á'
@ 0,22 SAY "CONSULTATIONS DES ARRETES JOURNALIERS"
store date() to d_deb,d_fin
@ 1,26 say 'Du:' get d_deb
@ 1,38 say 'Au:' get d_fin
read
select 6
use ph_table index ph_tables
select 1
use JOURNEE
copy stru to wr_journ
use wr_journ
append from journee for ctod(date)>=d_deb .and. ctod(date)<=d_fin
select 5
use ph3_f
index on trans_cos2 to ph3_fc
index on trans_ph2 to ph3_ff
use ph3_f index ph3_ff,ph3_fc
set order to 1
select 8
use ph_cais
index on ctod(date) to phcais
select 1
use JOURNEE
index on ctod(date) to jrs_1
select 2
use wr_journ
index on ctod(date) to jrs
select 3
use wr_jr2
do depp
select 3
use wr_jr2
index on ctod(date) to wr_jr2
select 2
go top
store 0 to mtesp,mtple,mtthe,mtshp,mtrec
do while .not. eof()
   mtesp=mtesp+montant_es
   mtthe=mtthe+caisse_the
   mtple=mtple+caisse_ple
   mtshp=mtshp+autres
   mtrec=mtrec+credit
   skip
enddo
go top
public tab[4],cab[4]
public dab[3],cap[2]
public tt[2],cc[2]
tab[1]='Date'
tab[2]='MONTANT_ES'
tab[3]='CAISSE_PLE'
tab[4]='caisse_ple-montant_es'
cab[2]='Espece jour'
cab[3]='Espece r‚el  '
cab[4]=' Difference'
*SET COLOR TO w+/b
keyboard chr(32)
*setcolor(couleur2)
var=''
car=''
nb=0
ns=0
test=0
select 2
sep='ÂÄÄÄÄÄÄÄÄ'
do while .t.
   * rest screen from sais1
   *  keyboard(chr(24))
   niv=1
   *set order to 2
   @ 23,1 say 'TOTAL'
   @ 23,12 say mtesp pict '99 999 999.99'
   @ 23,26 say mtple pict '99 999 999.99'
   @ 23,40 say (mtple-mtesp) pict '99 999 999.99'
   save screen to ecrsais
   dbedit(4,1,20,51,tab,'det',0,cab,sep,'³')
   if lastkey()=27
      exit
   endif
enddo
return
function det
parameters ch,lc
l1=row()
c1=col()
@ 04,54 clear TO 23,78
djr=ctod(date)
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
@ 4,56 say trim(jrouv)+':'+date
@ 5,55 say replicate('Ä',14)
if lastkey()#27
   dt=ctod(date)
   select 3
   seek dt
   nbr=fcount()
   nb=2
   l=6
   do while nb<=nbr
      if substr(fieldname(nb),1,2)='AP'
         cdtb='F'
      elseif substr(fieldname(nb),1,2)='PR'
         cdtb='H'
      elseif substr(fieldname(nb),1,2)='SR'
         cdtb='D'
      endif
      vl=substr(fieldname(nb),1,2)
      champ=fieldname(nb)
      if &champ#0
         set relation to cdtb+substr(fieldname(nb),3,2) into ph_table
         @l,54 say substr(ph_table->libelle,1,13)
         @l,67 say &champ
         l=l+1
      endif
      nb=nb+1
      if substr(fieldname(nb),1,2)#vl
         if vl='AP'
            @l,54 say 'SHP:'
            @l,67 say wr_journ->autres
            l=l+1
         endif
         @ l,63 say '--------'
         l=l+1
      endif
   enddo
   select 2
   @l,54 say 'RECOUVREMENT:'
   @l,67 say credit
   l=l+1
endif
do case
   case lastkey()=-4
   select 7
   setcolor(couleur22)
   @ 04,54 clear TO 23,78
   @ 04,55 say 'RECAPITULATIF PERIODE'
   @ 5,55 say replicate('Ä',14)
   l=6
   nb=2
   do while nb<=nbr
      if substr(fieldname(nb),1,2)='AP'
         cdtb='F'
      elseif substr(fieldname(nb),1,2)='PR'
         cdtb='H'
      elseif substr(fieldname(nb),1,2)='SR'
         cdtb='D'
      endif
      vl=substr(fieldname(nb),1,2)
      champ=fieldname(nb)
      if &champ#0
         set relation to cdtb+substr(fieldname(nb),3,2) into ph_table
         @l,54 say substr(ph_table->libelle,1,13)
         @l,67 say &champ
         l=l+1
      endif
      nb=nb+1
      if substr(fieldname(nb),1,2)#vl
         if vl='AP'
            @l,54 say 'SHP:'
            @l,66 say mtshp
            l=l+1
         endif
         @ l,60 say '--------'
         l=l+1
      endif
   enddo
   @l,54 say 'RECOUVREMENT:'
   @l,66 say mtrec
   l=l+1
   setcolor(couleur2)
   wait ''
   keyboard chr(32)
   select 2
   return 2
   case lastkey()=-9 .or. lastkey()=-18
     touche=lastkey()
   ECR1=SAVESCREEN(6,0,22,79)
   setcolor(couleur22)
   @ 11,12 clear to 14,68
   @ 11,12 to 14,68
   if lastkey()=-18
   @ 12,13 say "Demarrage de l'editions sur disque dur "+rep_edit+'\'+djrep
   @ 13,20 say "        Taper sur une touche   "
   endif
   wait ''
   restscreen(6,0,22,79,ecr1)
   setcolor(couleur2)
   go top
   set console off
   set device to print
   if touche=-18
   fich=rep_edit+'\'+djrep+'\'+'Arretes'+'.txt'
   set printer to &fich  &&etat_med.txt
   else
   set printer to
   endif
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
         @ 2,20 say 'ETAT DES RECETTES DU:           AU:'
         @ 2,41 say d_deb
         @ 2,55 say d_fin
         @ 3,72 say "PAGE:"+str(page,2,0)
         page=page+1




         @ 5,1 say '.----------.----------------.----------------.------------------.'
         @ 6,1 say '³  Date    |Montant Micro   | R‚el Pr‚lever  |     E c a r t s  ³'
         @ 7,1 say '³----------+----------------+----------------+------------------³'
         st=0
         ll=08
         test=1
      endif
tab[2]='MONTANT_ES'
tab[3]='CAISSE_PLE'
      tc=tc+montant_es
      tt=tt+caisse_plee
      tr=tr+(Caisse_ple-montant_es)
      @ ll,1 say '|'
      @ ll,2 say date
      @ ll,12 say '|'
      @ ll,13 say MONTANT_ES pict '999 999 999.99'
      @ ll,29 say '|'
      @ ll,30 say CAISSE_PLE pict '999 999 999.99'
      @ ll,46 say '|'
      @ ll,47 say caisse_ple-montant_es  pict '999 999 999.99'
      @ ll,65 say '|'
      st=st+1
      if st=5
         ll=ll+1
        @ ll,1 say '|          |                |                |                  |'
         st=0
      endif
      ll=ll+1
      skip
      if (ll>50 .and. st=0) .or. eof()
        @ ll,1 say "'----------'----------------'----------------'------------------'"
         ll=ll+1
         if eof()
            @ ll,30 say 'TOTAL CAISSE PHARMACIE :'
            @ ll,57 say tc pict '99 999 999.99'
            @ ll+1,30 say 'TOTAL REELEMENT PRELEVER:'
            @ ll+1,57 say tt pict '99 999 999.99'
            @ ll+2,30 say 'TOTAL DES ECARTS:'
            @ ll+2,57 say tr pict '99 999 999.99'
            eject
         endif
         test=0
      endif
   enddo
   set device to screen
   keyboard chr(32)
   return 2
   case lastkey()=13 .and. lc=3
   select 8
   dt=date()
   dt=ctod(wr_journ->date)
   seek dt
   do while .not. eof() .and. wr_journ->date=date
      if op='99'  .and. valid=' '
         select 2
         champ='CAISSE_PLE'
         vari=&champ
         setcolor(couleur22)
         @ l1,c1 get vari
         read
         if lastkey()=27
            *eyboard chr(32)
            return 0
         endif
         setcolor(couleur2)
         mtple=mtple-caisse_ple
         replace caisse_ple with vari
         mtple=mtple+caisse_ple
         dt=ctod(date)
         select 8
         replace montant_c  with vari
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
         @ 23,26 say mtple pict '99 999 999.99'
         @ 23,40 say (mtple-mtesp) pict '99 999 999.99'
         keyboard chr(32)
         exit
      else
         select 2
         skip
      endif
      skip
   enddo
   select 2
   return 1
   case lastkey()=27
   return 0
   otherwise
   return 1
endcase
procedure depp
select 2
go top
@ 11,15 say 'P a t i e n c e'
do while .not. eof()
   var='JR'+substr(date,1,2)+subst(date,4,2)+substr(date,9,2)
   @ 12,18 say wr_journ->date
   if file ("&var..dbf")
      select 3
      append blank
      replace date with WR_journ->date
      select 4
      use &var
      go top
      do while .not. eof()
         qtt=(quantite*prix)
         trs=num_trans
         ntr=nature
         mds=mode_sort
         * if etat#'R'
         *   if etat='O'
         champ='PR0'+ltrim(ntr)
         select 3
         replace &champ with &champ+qtt
         select 4
         *  endif
         *endif
         select 5
         if ntr='1'
            set order to 1
         elseif ntr='2'
            set order to 2
         endif
         seek trs
         if .not. eof()
            md=type
            select 3
            champ='AP'+ltrim(md)
            replace &champ with &champ+qtt
         endif
         select 3
         champ='SR'+ltrim(mds)
         replace &champ with &champ+qtt
         select 4
         skip
      enddo
   else
      select 2
      skip
   endif
   select 2
   skip
enddo
select 3
copy stru to recap_jr
go top
select 7
use recap_jr
append blank
replace date with 'R E C A P'
select 3
nbr=fcount()
go top
nb=2
do while .not. eof()
   do while nb<=nbr
      champ=field(nb)
      select 7
      replace &champ with &champ+wr_jr2->&champ
      nb=nb+1
   enddo
   select 3
   skip
   nb=2
enddo
