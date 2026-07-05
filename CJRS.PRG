
set safety off
set talk off
set date french
set key 28 to
set safety off
couleur2='w+/b,gr+/b+,b+/b,gr+/b'
couleur22='w+/g,w+/r,B+/b,gr+/b'
public fich
close data
date=''
public las,cpt,dtf,nt,date,autr
public rst,cli,net,let1,let2,choix
facture=.f.
rst=0
nfont := getfont()
STORE "" TO ECR,ECR1
las=0
setcolor(couleur2)
clear
@ 1,0 to 21,32
@ 22,0 to 24,79
@10,33 to 21,79
@ 0,13 SAY " DEPOUILLEMENT JOURNEE  EN COURS "
save screen to alp10
**********
res_acc=''
declare fli[20]
tabl=res_acc+'*.ph5'
adir("&tabl",fli)
select 5


fic='wr_ph5'
use &fic  alias vt_jr
zap
or_d=1
ln=len(fli)
do while or_d <ln
   fcli=fli[or_d]
    if fcli=NIL
       EXIT
     ENDIF
   cl=res_acc+fcli
   append from &cl
   or_d=or_d+1
enddo
index on trans to trs_ph5
dt_jr=ctod(date)
select 10
fich=res_acc+'ph9'
use &fich shared
index on date+str(trans,4,0) to ph9_trs

copy to wr_ph9 for ctod(date_reg)=dt_jr .and. nature='02' .and. montant_c>0
select 1
fich=res_acc+'ph1'
fich=res_acc+'ph1'
ph1_0=res_acc+'ph1_n'
ph1_1=res_acc+'ph1_c'
use &fich shared index &ph1_0,&ph1_1
set order to 2
select 6
use wr_trs
zap
index on trans to wr_trs1
select 4
fich=res_acc+'cos00'
ind0=res_acc+'cos_c'
ind1=res_acc+'cos_n'
use &fich shared index &ind0,&ind1
select 9
fich=res_acc+'prp0'
ind0=res_acc+'prp_c'
ind1=res_acc+'prp_n'
use &fich shared index &ind0,&ind1  &&prp_c,prp_n
select 7
use ph02
zap
append from PH_table for codetb='D'
index on code to ph02
replace all montant with 0
select 6
zap
select 5
go top
date=vt_jr->date
do while .not. eof()
   trs=trans
   nt=mode_sort
   if etat='R'
      nt='RB'
   endif
   select 6
   seek  trs
   if eof()
      append blank
      replace trans with trs
      replace time with vt_jr->time
      replace mode with nt
   endif
   select 5
   skip
enddo
select 6
go top
select 3
fich=res_acc+'ph_user'
use &fich
autr=.f.
do while .not. eof()
   if trim(prg1)='CLT_JRS'  .or. trim(prg1)='MENU'
      autr=.t.
   endif
   skip
enddo
setcolor(couleur22)
if autr
   @ 22,12 say "F1 /Recapitulatif    F10/Consultaion journee clotur‚e"
else
   @ 22,32 say "F10/Consultaion journee clotur‚e"
endif
setcolor(couleur2)
select 5
go top
do while .not. eof()
   trs=trans
   nt=mode_sort
   select 6
   seek trs
   if .not. eof()
      replace total with total+vt_jr->quantite*vt_jr->prix
   endif
   select 7
   seek nt
   if .not. eof()
      replace montant with montant+vt_jr->quantite*vt_jr->prix
   endif
   select 5
   skip
enddo
select 6
go top
public hab[3],rab[3]
public tab[3],cab[3]
public cap[2],dab[3]
tab[1]='trans'
tab[2]='time'
tab[3]='Total'
hab[1]='ORDRE'
hab[2]='HEURE'
*rab[3]='MONTANT'
rab[1]='9999'
*ab[2]='99 99 '
rab[3]='9999 999.99'
dab[1]='!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!'
dab[2]= '99'
dab[3]= '9999.99'
cap[1]='DESIGNATION'
cap[2]='Qt'
cab[1]='substr(NOM_COMM,1,25)'
cab[2]='quantite'
cab[3]='Prix'
SET COLOR TO w+/b
keyboard chr(32)
setcolor(couleur2)
*enddo
*go top
var=''
nb=0
ns=0
test=0
select 7
tot=0
sum montant to tot
go top
declare fab[2]
fab[1]='libelle'
fab[2]='MONTANT'
*ep='ÂÄÄÄÄÄÄÄ'
sep='ÂÄ'
select 6
do while .t.
   keyboard(chr(24))
   *set relation to code into ph1
   dbedit(2,1,20,30,tab,'c115',rab,hab,sep,0)
   if lastkey()=27
      *set color to b/n,b/w
      clear
      exit
   endif
enddo
**********
function c115
parameters ch,lc
*et cursor on
@ 23,1 say space(30)
dt=space(10)
ls=0
l1=row()
c1=col()
if mode='RB'
   @ 23,1 say 'REMBOURSEMENT'
endif
if mode='02' .or. mode='07'
   set relation to mode into ph02
   aa=trim(ph02->libelle)
   trs=trans
   select 5
   seek trs
   dt=date
   select 6
   set relation to dt+str(trans,4,0) into ph9
   @ 23,1 say aa+':'+ IF(len(trim(ph9->nom))=0,substr(ph9->reference,1,20),substr(ph9->nom,1,20))
endif
@ 11,34 clear to 20,78
trs=trans
select 8
use wr_dep
if .not. facture
zap
select 5
seek trs
l0=11
do while .not. eof() .and. trans=trs
   if nature='1'
      set relation to code into ph1
   elseif nature='2'
      set relation to code into cos00
   elseif nature='3'
      set relation to code into prp0
   endif
   lb=space(28)
   if nature='1'
      lb =substr(ph1->nom_comm,1,26)
   elseif nature='2'
      lb=substr(cos00->nom_comm,1,26)
   elseif nature='3'
      lb=substr(prp0->nom_comm,1,26)
   endif
   *@ l0,34 say lb
   *@ l0,61 say quantite pict '9999'
   *@ l0,66 say (quantite*prix) pict '99999.99'
   *@ l0,75 say etat pict '!!'
   select 8
   append blank
   REPLACE nom_comm with lb
   replace quantite with vt_jr->quantite
   replace prix with (vt_jr->quantite*vt_jr->prix)
   replace etat with vt_jr->etat
   *l0=l0+1
   *    skip
   *if l0=21
   *   exit
   *endif
   select 5
   skip
enddo
else
@ 09,43 say 'F A C T U R A T I O N '
select 8
sum quantite*prix to tg
@ 23,66 say tg pict '9 999 999.99'
endif
select 8
public tab[2],cab[3],dAB[3]
sep='ÂÄÄÄÄÄÄÄÄ'
cap[1]='DESIGNATION'
cap[2]='QTTE'
dab[2]= '9999'
dab[3]= '9999999.99'
cab[1]='substr(NOM_COMM,1,25)'
cab[2]='quantite'
cab[3]='PRIX'
go top
   dbedit(11,34,20,78,cab,'allp',dab,cap,sep,'³')
select 6
DO CASE
   case lastkey()=13 .and. facture
    select 5
seek trs
l0=11
do while .not. eof() .and. trans=trs
   if nature='1'
      set relation to code into ph1
   elseif nature='2'
      set relation to code into cos00
   elseif nature='3'
      set relation to code into prp0
   endif
   lb=space(28)
   if nature='1'
      lb =substr(ph1->nom_comm,1,26)
   elseif nature='2'
      lb=substr(cos00->nom_comm,1,26)
   elseif nature='3'
      lb=substr(prp0->nom_comm,1,26)
   endif
   select 8
   append blank
   REPLACE nom_comm with lb
   replace code with vt_jr->code
   replace quantite with vt_jr->quantite
   replace prix with vt_jr->prix
   replace etat with vt_jr->etat
   select 5
   skip
enddo
   select 6
    keyboard chr(32)
    return 1
   case lastkey()=-1
        select 11
        use wr_ph9
        replace reference with nom for trim(reference)='' .and. trim(nom)#''
        index on reference to ref
        go top
       declare reg[2]
       reg[1]='Reference'
       reg[2]='Montant_c'
       dbedit(11,34,20,78,reg,0,0,0,sep,'³')
       select 6
        keyboard chr(32)
       return 1
   case (lastkey()=-8 .or. lastkey()=-18) .and. facture
   choix=lastkey()
   do factur
   keyboard chr(32)
   RETURN 1
   case lastkey()=-3
   cli=space(30)
   @ 08,34 say 'Client:' get cli pict '@s30!'
   read
   facture=.t.
   select 8
   zap
   select 6
   keyboard chr(32)
   RETURN 1
   case lastkey()=-9
   save screen to alp12
   select 2
   fich=res_acc+'journee'
   ind0=res_acc+'jrs_1'
   use &fich shared index &ind0
   declare jrs[1]
   set date french
   jrs[1]='DATE'
   @ 2,34 to 20,49
   keyboard chr(18)+chr(3)+chr(3)
   go bottom
   dbedit(3,35,19,48,jrs,'fn2',0,0,0,0)
   if las=27
      rest screen from alp12
      keyboard chr(32)
      select 6
      return 2
   elseif las=13
      dt=date
   endif
   rest screen from alp10
   @ 0,13 SAY " DEPOUILLEMENT JOURNEE DU: "+date
   fi=substr(dt,1,2)+ltrim(substr(dt,4,2))+ltrim(substr(dt,9,2))
   fic=res_acc+"JR"+LTRIM(fi)
   select 5
   *fic=res_acc+'ph5'
   use &fic shared alias vt_jr
   dt_jr=ctod(date)
   index on trans to trs_ph5
   select 11
   use
   select 10
copy to wr_ph9 for ctod(date_reg)=dt_jr .and. nature='02' .and. montant_c>0
   select 7
   use ph02
   zap
   append from PH_table for codetb='D'
   index on code to ph02
   replace all montant with 0
   select 6
   zap
   select 5
   go top
   date=vt_jr->date
   do while .not. eof()
      trs=trans
      nt=mode_sort
      if etat='R'
         nt='RB'
      endif
      select 6
      seek  trs
      if eof()
         append blank
         replace trans with trs
         replace time with vt_jr->time
         replace mode with nt
      endif
      select 5
      skip
   enddo
   select 6
   go top
   select 5
   go top
   do while .not. eof()
      trs=trans
      nt=mode_sort
      select 6
      seek trs
      if .not. eof()
         replace total with total+vt_jr->quantite*vt_jr->prix
      endif
      select 7
      seek nt
      if .not. eof()
         replace montant with montant+vt_jr->quantite*vt_jr->prix
      endif
      select 5
      skip
   enddo
   select 6
   go top
   keyboard chr(32)
   return 2
   CASE lastkey()=9
   select 8
   go top
   setcolor(couleur2)
   dbedit(11,34,20,78,cab,'alop',dab,cap,sep,'³')
   select 6
   CASE lastkey()=27
   return 0
   CASE LASTKEY()=28 .and. autr
   keyboard chr(32)
   select 7
   declare fab[2]
   fab[1]='libelle'
   fab[2]='MONTANT'
   @ 3,34 clear to 09,78
   @ 2,34 to 09,78
   set filter to montant#0
   go top
   dbedit(3,35,08,76,fab,'d1',0,0,0,0)
   SELECT 6
   do case
      case lastkey()=10
      set filter to
      keyboard chr(32)
      case lastkey()=13
      set filter to mode=nt
      keyboard chr(32)
      otherwise
      set filter to
   endcase
   keyboard chr(32)
   RETURN 2
   OTHERWISE
   RETURN 1
endcase
function d0
parameters ch,lc
set cursor on
return 0
function d1
parameters ch,lc
do case
   case lastkey()=13
   nt=code
   return 0
   case lastkey()=10
   nt=''
   return 0
   case lastkey()=27
   return 0
endcase
function fn2
parameters ch,lc
las=0
do case
   case lastkey()=27
   las=27
   return 0
   case lastkey()=13
   las=13
   return 0
   otherwise
   return 1
endcase
function alop
parameters ch,lc
do case
   case lastkey()=27
   keyboard chr(32)
   return 0
   otherwise
   return 1
endcase
function allp
parameters ch,lc
do case
   case lastkey()=27
   keyboard chr(32)
   return 0
   otherwise
   return 0
endcase

procedure factur
fich=res_acc+'journee.sps'
restore from &fich additive
if lastkey()=-18
   set device to screen
   ECR1=SAVESCREEN(6,0,22,79)
   setcolor(couleur22)
   @ 11,12 clear to 14,68
   @ 11,12 to 14,68
   bb=dirname()
   @ 12,20 say "Edition sur disque dur chemin :"+trim(bb)+'\'+'fact.txt'
   @ 13,20 say "          Taper sur une touche   "
   wait ''
   restscreen(6,0,22,79,ecr1)
set device to print
   set printer to fact.txt
else
set device to print
endif
select 8
index on code to wr_fac
go top
test=0
tgen=0
or=1
do while .not. eof()
 if test=0
    @ 0,58 say trim(DJVIL)+dtoc(date())
    @ 1,1 say trim(DJpharm)
    @ 2,1 say trim(DJadr1)
    @ 3,1 say trim(DJadr2)
    @ 4,1 say 'Mat.Fiscal :'+trim(DJmfisc)
    @ 5,1 say 'TŠl & Fax:'+trim(DJtel)
    @ 7,40 say 'Client :'
    @ 8,40 say trim(cli)
    @ 10,25  say 'Facture Nr:'
    @ 10,37  say rtrim(djnfac)+'/'+substr(dtoc(date()),7,4)
    @ 12,1 say '.----.-------.--------------------------------.-------.----------.-----------.'
    @ 13,1 say '|Ord.|Code   |   D E S I G N A T I O N        |Quant. |P._Unit.  |MONTANT    |'
    @ 14,1 say '|----|-------|--------------------------------|-------|----------|-----------|'
    l=15
    test=1
    sep=0
 endif
 @ l,1 say '|'
 @ l,2 say or pict '999'
 @ l,6 say '|'
 @ l,7 say code pict '9999'
 @ l,14 say '|'
 @ l,15 say NOM_COMM pict '!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!'
 @ l,47 say '|'
 @ l,48 say quantite pict '9999'
 @ l,55 say '|'
 @ l,56 say prix pict '999 999.99'
 @ l,66 say '|'
 @ l,67 say quantite*prix pict '9999 999.99'
 @ l,78 say '|'
 mt=quantite*prix
 mt1=str(mt,12,2)
 tgen=tgen+mt
 l=l+1
 sep=sep+1
 if sep=5
    sep=0
    @ l,1 say '|    |       |                                |       |          |           |'
    l=l+1
 endif
 or=or+1
skip

 if eof() .or.( l>40 .and. sep=0)
   net=tgen
   let1=space(60)
   let2=space(60)
    @ l,1 say "'----'-------'--------------------------------'-------'----------'-----------'"
    test=0
 if eof()
   net=tgen
   let1=space(60)
   let2=space(60)
    l=l+1
   @ l,55 say ' T o t a l:'
   @ l,67 say tgen pict '9999 999.99'
   do conv_let with net,let1,let2
   l=l+2
   @l,1 say "Arr‚t‚e la pr‚sente facture … la somme de:"
   @l,44 say let1
   @l+1,1 say let2
   l=l+4
   @l,60 say djpharm
  endif
  endif
enddo
select 6
set device to screen

   save screen to cf
if choix=-18
text= MEMOEDIT((memoread('fact.txt')),4,0,21,79,.F.)
*ext= MEMOEDIT(fact.txt,1,1,21,79,.F.)

endif
set color to 'w+*/b,gr+/b+,b+/b,gr+/b'
   @ 24,25 say "Facture & Edition correcte O/N"
   a1='O'
   @ 20,50 get a1
   read
   setcolor(couleur2)
   do case
      case a1='o' .OR. A1='O'
fich=res_acc+'journee.sps'
restore from &fich additive
       nfac=val(djnfac)+1
       djnfac=str(nfac,4,0)
save all like dj* to &fich
    otherwise
   endcase

setcolor(couleur2)
    rest screen from cf
return


procedure conv_let
parameters net,let1,let2
declare A[999]
A[1]="Un"
A[2]="Deux"
A[3]="Trois"
A[4]="Quatre"
A[5]="Cinq"
A[6]="Six"
A[7]="Sept"
A[8]="Huit"
A[9]="Neuf"
A[10]="Dix"
A[11]="Onze"
A[12]="Douze"
A[13]="Treize"
A[14]="Quatorze"
A[15]="Quinze"
A[16]="Seize"
A[17]="Dix Sept"
A[18]="Dix Huit"
A[19]="Dix Neuf"
A[20]="Vingt"
A[21]="Vingt et Un"
A[22]="Vingt Deux"
A[23]="Vingt trois"
A[24]="Vingt Quatre"
A[25]="Vingt Cinq"
A[26]="Vingt Six"
A[27]="Vingt Sept"
A[28]="Vint Huit"
A[29]="Vint Neuf"
A[30]="Trente"
A[31]="Trente et Un"
A[32]="Trente Deux"
A[33]="Trente Trois"
A[34]="Trente quatre"
A[35]="Trente Cinq"
A[36]="Trente Six"
A[37]="Trente Sept"
A[38]="Trente Huit"
A[39]="Trente Neuf"
A[40]="Quarante"
A[41]="Quarante et Un"
A[42]="Quarante Deux"
A[43]="Quarante Trois"
A[44]="Quarante Quatre"
A[45]="Quarante Cinq"
A[46]="Quarante Six"
A[47]="Quarante sept"
A[48]="Quarante huit"
A[49]="Quarante neuf"
A[50]="Cinquante"
A[51]="Cinquante et Un"
A[52]="Cinquante Deux"
A[53]="Cinquante trois"
A[54]="Cinquante quatre"
A[55]="Cinquante Cinq"
A[56]="Cinquante Six"
A[57]="Cinquante sept"
A[58]="Cinquante Huit"
A[59]="Cinquante Neuf"
A[60]="Soixante"
A[61]="Soixante et Un"
A[62]="Soixante Deux"
A[63]="Soixante Trois"
A[64]="Soixante Quatre"
A[65]="Soixante Cinq"
A[66]="Soixante Six"
A[67]="Soixante Sept"
A[68]="Soixante Huit"
A[69]="Soixante Neuf"
A[70]="Soixante Dix"
A[71]="Soixante et Onze"
A[72]="Soixante Douze"
A[73]="Soixante Treize"
A[74]="Soixante Quatorze"
A[75]="Soixante Quinz"
A[76]="Soixante Seize"
A[77]="Soixante Dix Sept"
A[78]="Soixante Dix Huit"
A[79]="Soixante Dix Neuf"
A[80]="Quatre Vingt"
A[81]="Quatre Vingt et Un"
A[82]="Quatre Vingt Deux"
A[83]="Quatre Vingt Trois"
A[84]="Quatre Vingt Quatre"
A[85]="Quatre Vingt Cinq"
A[86]="Quatre Vingt Six"
A[87]="Quatre Vingt Sept"
A[88]="Quatre Vingt Huit"
A[89]="Quatre Vingt Neuf"
A[90]="Quatre Vingt Dix"
A[91]="Quatre Vingt et Onze"
A[92]="Quatre Vingt Douze"
A[93]="Quatre Vingt Treize"
A[94]="Quatre Vingt Quatorze"
A[95]="Quatre Vingt Quinze"
A[96]="Quatre Vingt Seize"
A[97]="Quatre Vingt Dix sept"
A[98]="Quatre Vingt Dix huit"
A[99]="Quatre Vingt Dix neuf"
*
declare b[9]
b[1]="Cent"
b[2]="Deux Cent"
b[3]="Trois Cent"
b[4]="Quatre Cent"
b[5]="Cinq Cent"
b[6]="Six Cent"
b[7]="Sept Cent"
b[8]="Huit Cent"
b[9]="Neuf Cent"
J=1
P=100
do while J<=9
   I=1
   do while I<=99
      if val(substr(ltrim(str(P)),2,2))=00
         A[P]=Rtrim(B[J])
         i=0
        else
         A[P]=Rtrim(B[J])+" "+rtrim(A[I])
      endif
      I=I+1
      P=P+1
   enddo
   J=J+1
enddo
*
***** procedure de convertion
VA=NET
lon=len(ltrim(str(int(VA))))
vac0=ltrim(str(int(VA)))
vac=replicate("0",9-Lon)+vac0
vad=str(VA,12,2)
vad1=substr(vad,11,2)
*
vchaine1=""
vchaine2=""
vchaine3=""
*
chaine1=substr(vac,7,3)
chaine2=substr(vac,4,3)
chaine3=substr(vac,1,3)
Vchaine4="zero"
*
if val(chaine1)<>00
   vchaine1=rtrim(A[val(chaine1)])
endif
if val(chaine2)<>00 .and. val(chaine2)>1
   vchaine2=rtrim(A[val(chaine2)])+" Mille"
endif
if val(chaine2)<>00 .and. val(chaine2)=1
   vchaine2=" Mille"
endif
if val(chaine3)<>00
   vchaine3=rtrim(A[val(chaine3)])+" Million"
endif
if val(vad1)<>00
   vchaine4=rtrim(A[val(vad1)])
endif
do case
   case val(chaine1)+val(chaine2)+val(chaine3)=00 .and. val(vad1)=00
        CT1=" Z‚ro Dinars et Z‚ro Centimes."
   case val(chaine1)+val(chaine2)+val(chaine3)<>00 .and. val(vad1)=00
        CT1=vchaine3+" "+vchaine2+" "+vchaine1+" dinars " && et Zero Centimes"
   case val(chaine1)+val(chaine2)+val(chaine3)=00 .and. val(vad1)<>00
        CT1="Z‚ro dinars et "+vchaine4+" Centimes."
   case val(chaine1)+val(chaine2)+val(chaine3)<>00 .and. val(vad1)<>00
        CT1=vchaine3+" "+vchaine2+" "+vchaine1+" dinars et "+vchaine4+" Centimes."
endcase

Let1=""
Let2=""
IP=1
Do while ip<=20
   if ip=20
      do while substr(ct1,IP,1)<>" " .and. ip<len(ct1)
         let1=let1+substr(ct1,IP,1)
         IP=IP+1
      enddo
      let2=substr(ct1,ip,len(ct1)-ip)
   endif
   let1=let1+substr(ct1,IP,1)
   IP=IP+1
enddo
declare a[1]
return
