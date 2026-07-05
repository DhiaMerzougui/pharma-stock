
set date french
set safety off
set century on
close data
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
select 2

append blank
replace field_name with 'CREDIT'
replace field_type with 'N'
replace field_len with 12
replace field_dec with 2
append blank
replace field_name with 'SHP'
replace field_type with 'N'
replace field_len with 12
replace field_dec with 2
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
couleur2='w+/b,gr+/g,b+/b,gr+/b'
couleur22='w+/bg,gr+/bg+,bg/b,gr+/b'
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
select 6
use ph_table index ph_tables
select 1
use JOURNEE
copy stru to wr_journ
use wr_journ
append from journee for ctod(date)>=d_deb .and. ctod(date)<=d_fin
select 9
use ph9
index on ctod(date_reg) to dtrg_ph9
select 8
use ph2
index on num_trans to ph2tr
select 5
use ph3_f
index on trans_cos2 to ph3_fc
index on trans_ph2 to ph3_ff
use ph3_f index ph3_ff,ph3_fc
set order to 1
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
   @ 23,1 say 'TOTAL'
   @ 23,12 say mtesp pict '99 999 999.99'
   @ 23,26 say mtthe pict '99 999 999.99'
   @ 23,39 say mtple pict '99 999 999.99'
   save screen to ecrsais
   dbedit(4,1,20,51,tab,'det',0,cab,0,'³')
   if lastkey()=27
      exit
   endif
enddo
return
function det
parameters ch,lc
l1=row()
c1=col()
@ 04,54 clear TO 21,78
if lastkey()#27
   dt=ctod(date)
   select 3
   seek dt
   nbr=fcount()
   nb=2
   l=5
   do while nb<=nbr-2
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
         @l,54 say substr(ph_table->libelle,1,10)
         @l,64 say &champ
         l=l+1
      endif
      nb=nb+1
      if substr(fieldname(nb),1,2)#vl
         @ l,60 say '--------'
         l=l+1
      endif
   enddo
         @ l,60 say '--------'
         l=l+1
         @l,54 say 'S.H.P:'
         @l,64 say shp
         l=l+1
         @l,54 say 'RECOUVEREMENT:'
         @l,64 say credit

   select 2
endif
do case
   case lastkey()=28
select 7
setcolor(couleur22)
@ 04,54 clear TO 21,78
   l=5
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
         @l,54 say substr(ph_table->libelle,1,10)
         @l,64 say &champ
         l=l+1
      endif
      nb=nb+1
      if substr(fieldname(nb),1,2)#vl
         @ l,60 say '--------'
         l=l+1
      endif
   enddo
setcolor(couleur2)
   wait ''
   keyboard chr(32)
   select 2
   return 2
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
         @ 2,20 say 'ETAT DES RECETTES DU:           AU:'
         @ 2,41 say d_deb
         @ 2,55 say d_fin
         @ 3,72 say "PAGE:"+str(page,2,0)
         page=page+1
         @ 5,1 say '.----------.------------.------------.------------.-------------.'
         @ 6,1 say '³  Date    |Mont.Global |  Reliquat  |Montant The.|Montant Reel ³'
         @ 7,1 say '³          |  Caisse    |  Caisse    | a pr‚lever | pr‚lever    ³'
         @ 8,1 say '³----------+------------+------------+------------+-------------³'
         st=0
         ll=09
         test=1
      endif
      tc=tc+montant_es
      tt=tt+caisse_the
      tr=tr+caisse_ple
      @ ll,1 say '|          |            |            |            |             |'
      @ ll,2 say date
      @ ll,13 say MONTANT_ES
      @ ll,26 say CAISSE_THE
      @ ll,38 say montant_es-caisse_the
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
            @ ll,30 say 'TOTAL CAISSE PHARMACIE :'
            @ ll,57 say tc pict '99 999 999.99'
            @ ll+1,30 say 'TOTAL THEORIQUEMENT PRELEVER:'
            @ ll+1,57 say tt pict '99 999 999.99'
            @ ll+2,30 say 'TOTAL REELEMENT PRELEVER:'
            @ ll+2,57 say tr pict '99 999 999.99'
            eject
         endif
         test=0
      endif
   enddo
   set device to screen
   keyboard chr(32)
   return 2
   case lastkey()=13 .and. lc=4
   champ=field(6)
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
procedure depp
select 2
go top
do while .not. eof()
   var='JR'+substr(date,1,2)+subst(date,4,2)+substr(date,9,2)
   if file ("&var..dbf")
      select 3
      append blank
      replace date with WR_journ->date
      select 9
      seek ctod(wr_jr2->date)
      trec=0
      do while .not. eof()  .and. ctod(date_reg)=ctod(wr_jr2->date)
         if nature='02'
          trec=trec+montant_c
         endif
         skip
      enddo
      select 3
      replace credit with credit+trec
      select 4
      use &var
      go top
      do while .not. eof()
         qtt=(quantite*prix)
         trs=num_trans
         ntr=nature
         mds=mode_sort
        *if etat#'R'
               champ='PR0'+ltrim(ntr)
               select 3
               replace &champ with &champ+qtt
               select 4
        *else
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
enddo
