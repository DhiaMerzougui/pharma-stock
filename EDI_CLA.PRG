
set talk off
set date french
set century on
close data
couleur2='w+/ ,r+/ +,w/ ,r+/ '
setcolor(couleur2)
clear
clas=space(10)
ntr=''
a=''
b=''
c=''
car=''
public sais1,th1,th2,th3,th4,th5,d_deb,c_cla
select 7
use therap
index on crypt(nom1,'OUSSAMA') to c_therap
index on cod0 to therap
use therap index therap,c_therap
public car,aa,ntr
save screen to cb3
keyboard chr(13)
@ 10,66  get Clas pict '9999999999' valid vllass(clas)
read
rest screen from cb3
@ 1,14  say substr(th1,1,26)
@ 2,15  say substr(th2,1,42)
@ 3,16  say substr(th3,1,42)
@ 4,17  say substr(th4,1,41)
@ 5,18  say substr(th5,1,40)
select 3
use ph_tables index ph_tables,ab_tables
seek 'F'
save screen to alp
public net[1]
net[1]='LIBELLE'
set filter to codetb='F'
go top
keyboard(chr(32))
*@ 2,49 to 05,71
save screen to et2
@ 5,24 to 09,51
dbedit(6,25,08,50,net,'f5',0,a,b,0)
d_deb =date()
@2,40  get d_deb
read
select 1
if substr(c_cla,9,2)='00'
   c_cla=substr(c_cla,1,8)
endif
if substr(c_cla,7,2)='00'
   c_cla=substr(c_cla,1,6)
endif
if substr(c_cla,5,2)='00'
   c_cla=substr(c_cla,1,4)
endif
if substr(c_cla,3,2)='00'
   c_cla=substr(c_cla,1,2)
endif
use ph1
select 2
use ph2 index ph2_cd
*copy stru to wrph2
select 3
use ph3_f
index on trans_ph2 to ph3trs
select 5
use wrph2
zap
select 1
go top
do while .not. eof()
   if c_cla=substr(classe,1,len(c_cla))
      cd=code
      select 2
      seek cd
      do while .not. eof() .and. cd=code
         set relation to num_trans into ph3_f
         if ctod(ph3_f->date)>(d_deb) .and. ph3_f->type=ntr
            select 5
            append blank
            replace code with cd
            replace num_trans with ph1->dci
            replace quantite with ph2->quantite
            replace lot with ph3_f->nfact
            replace date_per with ph2->date_per
            replace fourniss with ph3_f->fourniss
            replace nt with ph3_f->type
            select 2
         endif
         skip
      enddo
   endif
   select 1
   skip
enddo
close data
select 5
use wrph2
*ndex on num_trans to tr_wr
select 1
use ph1 index ph1_c
select 2
use ph0 index ph0_c
select 3
use ph3
index on code to ph3
select 5
set relation to num_trans into ph0
replace all message with substr(crypt(ph0->nom_comm,'OUSSAMA'),1,30)
index on message to wrph
go top
set relation to code into ph1
public tab[3],cad[3]
tab[1]='ph1->nom_comm'
cad[1]='NOM COMMERCIAL'
tab[2]='QUANTITE'
tab[3]='lot+posologie+date_per'
cad[3]="REFERENCE D'ACHAT"
clear
@ 1,10 say 'LISTE DES ACHATS CLASSE:'+' '+trim(th1)
@ 2,15 say  'A PARTIR DU :'+dtoc(d_deb)
@ 3,1 to  20,79
set intensity on
dbedit(4,2,19,78,tab,'fgt',0,CAD,0,0,0)
function fgt
set cursor on
@ 22,2 say 'DCI:'+MESSAGE
set relation to fourniss into ph3
@ 23,2 say 'FOURNISSEUR:'+ph3->RAISON
set relation to code into ph1
do case
   case lastkey()=-9
   go top
   test=0
   setcolor(couleur2)
   go top
   l=0
   set device to print
   page=1
   do while .not. eof()
      if test=0
     *   @ 1,1 say identif
         @ 1,70 say date()
         @ 2,70 say time()
@ 3,20 say 'LISTE DES ACHATS CLASSE:'+' '+trim(th1)
@ 4,15 say  'A PARTIR DU :'+dtoc(d_deb)
         @ 5,72 say "PAGE:"+str(page,2,0)
         page=page+1
         @ 8,1 say '.-----------------------------.-------------------.------.----------------------.'
         @ 9,1 say '³     DCI                     |   FOURNISSEUR     |QUANT.|REFERENCE ACHAT       ³'
        @ 10,1 say '³-----------------------------+-------------------+------+----------------------³'
         st=0
         ll=11
         test=1
      endif
      @ ll,1 say '|'
      set relation to code into ph1
      @ ll,2 say substr(message,1,29)
      @ ll,31 say '|'
      set relation to fourniss into ph3
      @ ll,32 say substr(ph3->raison,1,18)
      @ ll,51  say '|'
      @ ll,52 say quantite pict '9 999'
      @ ll,58 say '|'
      @ ll,60 say trim(lot)+' '+'Du'+date_per
      @ ll,81 say '|'
      st=st+1
      if st=5
         ll=ll+1
         @ ll,1 say '³                             |                   |      |                      ³'
         st=0
      endif
      ll=ll+1
      skip
      if (ll>50 .and. st=0) .or. eof()
         @ ll,1 say "'-----------------------------'-------------------'------'---------------------'"
         ll=ll+1
         test=0
      endif
   enddo
   set device to screen
   keyboard chr(32)
   return 2
   case lastkey()=-8
   go top
   test=0
   ECR1=SAVESCREEN(6,0,22,79)
   *etcolor(couleur22)
   @ 11,12 clear to 14,68
   @ 11,12 to 14,68
   @ 12,20 say "Inserer Une disquette viŠrge dans le lecteur A:"
   @ 13,20 say "       et Taper sur une touche   "
   wait ''
   restscreen(6,0,22,79,ecr1)
   setcolor(couleur2)
   go top
   set console off
   set device to print
   set printer to a:etat_psy.txt
   l=0
   set device to print
   page=1
   do while .not. eof()
      if test=0
     *   @ 1,1 say identif
         @ 1,70 say date()
         @ 2,70 say time()
@ 3,20 say 'LISTE DES ACHATS CLASSE:'+' '+trim(th1)
@ 4,15 say  'A PARTIR DU :'+dtoc(d_deb)
         @ 5,72 say "PAGE:"+str(page,2,0)
         page=page+1
         @ 8,1 say '.-----------------------------.-------------------------.--------.----------------- .---------------------.'
         @ 9,1 say '³  NOM COMMERCIAL             |   DCI                   | QUANT. | FOURNISSEUR      | REFERENCE ACHAT     ³'
        @ 10,1 say '³-----------------------------+-------------------------+--------+------------------+---------------------³'
         st=0
         ll=11
         test=1
      endif
      @ ll,1 say '|'
      set relation to code into ph1
      @ ll,2 say substr(ph1->nom_comm,1,25)
      @ ll,31 say '|'
      @ ll,32 say substr(message,1,24)
      @ ll,57  say '|'
      @ ll,58 say quantite pict '9 999'
      @ ll,66 say '|'
      set relation to fourniss into ph3
      @ ll,67 say substr(ph3->raison,1,18)
      @ ll,85 say '|'
      @ ll,86 say trim(lot)+' '+'Du'+date_per
      @ ll,107 say '³'
      st=st+1
      if st=5
         ll=ll+1
         @ ll,1 say '³                             |                         |        |                  |                     ³'
         st=0
      endif
      ll=ll+1
      skip
      if (ll>50 .and. st=0) .or. eof()
         @ ll,1 say "'-----------------------------'-------------------------'--------'------------------'---------------------'"
         ll=ll+1
         test=0
      endif
   enddo
   set device to screen
   keyboard chr(32)
   return 2
   case lastkey()=27
   return 0
   otherwise
   return 1
endcase
function vllass
parameter clas
save screen to mc18
*ET COLOR TO r+/b, g+/b
set order to 1
seek clas
if .not. eof()
   do clther12
   *etcolor(couleur2)
   @ 11,34  say substr(th1,1,26)
   @ 12,35  say substr(th2,1,42)
   @ 13,36  say substr(th3,1,42)
   @ 14,37  say substr(th4,1,41)
   @ 15,38  say substr(th5,1,40)
   car=''
   *etcolor(couleur5)
   return  .t.
endif
nm=crypt(nom,'OUSSAMA')
public cap[2],tap[2]
cap[1]="crypt(nom,'OUSSAMA')"
tap[1]='       CLASSES  PHARMACOTHERAPEUTIQUES  '
keyboard chr(32)
var=''
nb=0
ns=0
test=0
*etcolor(couleur8)
@ 10,11 clear to 20,69
@ 09,09 to 21,70
* 18,06 to 20,65
go top
do while .t.
   keyboard(chr(19))
   couleur5='w+/l,rg/l+,g+/l,r+/l'
   *etcolor(couleur5)
   niv=1
   set order to 1
   dbedit(10,10,20,69,cap,'c199',0,tap,0,0,0)
   if lastkey()=4
      *clear
      exit
   elseif lastkey()=13
      c_CLA=cod0
      nom_d=nom1
      *     keyboard cod0+chr(13)
      return .t.
   endif
enddo
select 1
restore screen from mc18
*ET COLOR TO w+/b
return .f.
function c199
ls=0
l1=row()
c1=col()
*************r
clas=cod0
set order to 1
seek substr(clas,1,2)
@ 2,54 say car
do clther12
@ 01,1 clear to 07,52
@ 01,1 to 07,52
@ 02,2  say substr(th1,1,26)
@ 03,3  say substr(th2,1,42)
@ 04,4  say substr(th3,1,42)
@ 05,5  say substr(th4,1,41)
@ 06,6  say substr(th5,1,40)
DO CASE
   CASE lastkey()=01
   set order to 2
   skip-1
   ccc=cod0
   set order to 1
   seek ccc
   *keyboard ''
   keyboard chr(55)
   return 1
   CASE lastkey()=06
   set order to 2
   skip
   ccc=cod0
   set order to 1
   seek ccc
   keyboard chr(55)
   return 1
   CASE lastkey()=07
   car=''
   @ 2,54 say space(20)
   set order to 1
   keyboard ''
   return 1
   CASE lastkey()=13
   cdc=cod0
   return 0
   CASE (lastkey()>64 .and. lastkey()<91)  .or. lastkey()=45 .or. (lastkey()>96 .and. lastkey()<123) .or. lastkey()=32
   set order to 2
   car1=car
   car=car+if(lastkey()=32,' ',ltrim(UPPER(chr(lastkey()))))
   seek car
   keyboard ''
   if eof()
      tone(300,3)
      tone(300,3)
      car=car1
      keyboard 'N'
   endif
   ccc=cod0
   set order to 1
   seek ccc
   keyboard ''
   return 0
   otherwise
   return 1
endcase
procedure clther12
store space(45) to th1,th2,th3,th4,th5
do while .t.
   seek substr(clas,1,2)
   nom_d=trim(substr(crypt((nom1,'OUSSAMA')),1,15))+'/'
   th1=substr(crypt(nom1,'OUSSAMA'),1,30)
   if substr(clas,3,2)#'00'
      seek substr(clas,1,4)
      nom_d=trim(nom_d)+trim(substr(crypt((nom1,'OUSSAMA')),1,15))+'/'
      th2=substr(crypt(nom1,'OUSSAMA'),1,42)
   else
      exit
   endif
   if substr(clas,5,2)#'00'
      seek substr(clas,1,6)
      nom_d=trim(nom_d)+trim(substr(crypt((nom1,'OUSSAMA')),1,15))+'/'
      th3=substr(crypt(nom1,'OUSSAMA'),1,42)
   else
      exit
   endif
   if substr(clas,7,2)#'00'
      seek substr(clas,1,8)
      * nom_d=trim(nom_d)+substr(nom1,1,15)+'/'
      nom_d=trim(nom_d)+trim(substr(crypt((nom1,'OUSSAMA')),1,15))+'/'
      th4=substr(crypt(nom1,'OUSSAMA'),1,42)
   else
      exit
   endif
   if substr(clas,9,2)#'00'
      seek clas
      * nom_d=trim(nom_d)+substr(nom1,1,15)+'/'
      nom_d=trim(nom_d)+trim(substr(crypt((nom1,'OUSSAMA')),1,15))+'/'
      th5=substr(crypt(nom1,'OUSSAMA'),1,42)
   else
      exit
   endif
   exit
enddo
return
function f5
parameters lc,ch
do case
   case lastkey()=-9
   ntr='XX'
   libnt="TOUTES LES FORMES D'ACHAT"
   keyboard chr(32)
   case lastkey()=13
   if ntr#'XX'
      ntr=code
      libnt=libelle
   endif
   ntr=code
   return 0
   case lastkey()=27
   keyboard(chr(32))
   frs=''
   return 0
   otherwise
   return 1
endcase
