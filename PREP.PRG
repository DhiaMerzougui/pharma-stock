
set date french
set escape on
set confirm on
set key 28 to bota1
set safety off
public name1,clas,mat1,dos,unt,unt2,unt3,dos2,dos3,pos,cond,md,mld
public dos4,unt4,unt5,unt6,dos5,dos6
public stock_sec,stock_alr,mess,rec
public las,cpt,dtf,niv,ps,c_dci2,c_dci3
public nom_d,cdc,var,aa,car,code_init,pv
public c_dci,c_dci2,c_dci3
public c_dci4,c_dci5,c_dci6
public cdc,mod
public sais1,th1,th2,th3,th4,th5
aa=00
mod=0
nfont := getfont()
STORE "" TO ECR,ECR1
*fontselect(1)
*vgapalette("g",30,01,10)
*vgapalette("r",15,32,10)
*vgapalette("k",60,57,30)
*vgapalette("w",11,63,31)
*lear
public aide
vgapalette("l",07,30,20)
vgapalette("b",07,01,20)
keyboard chr(32)
las=0
SET COLOR TO   &&r/b
couleur6='r+*/b,r+*/b+,g+/b,r+/b'
couleur5='w+/b,w+/b+,g+/b,r+/b'
couleur2='w+/b,gr+/b+,g+/b,gr+/b'
couleur7='w+/r,r/b+,g+/b,gr+/b'
couleur9='w+*/rb,r*+/b+,g+/b,gr+/b'
couleur3='w+/rb,r/b+,g+/b,gr+/b'
couleur8='w+/g,r+*/b+,g+/b,r+/b'
*ET COLOR TO r+/g, g+/b
SET COLOR TO GR+/b, g+/b
clear
@ 3,0 to 21,32
@ 22,00 to 24,79
*@ 22,0 say 'Ã'
@ 03,33  TO 22,79
@ 22,79 say '´'
@ 22,33 say 'Á'
*@ 22,33 say 'À'
@ 0,09 SAY " MISE A JOUR NOMOCLATURE DES PREPARATIONS "
         select 8
         use ph0 index ph0_c,ph0_n
select 3
use pharm.hlp
locate for code='SAISIE'
aide=texte
select 1
use prp0
index on nom_comm to prp_n
index on code to prp_c
use prp0 index prp_c,prp_n
set order to 2
go top
public tab[2],cab[3]
public dab[3],cap[2]
public tt[2],cc[2]
tab[1]='NOM_COMM'
*tab[1]='substr(NOM_COMM,1,25)'
*tab[2]='CODE'
*SET COLOR TO w+/b
keyboard chr(32)
*setcolor(couleur2)
var=''
car=''
nb=0
ns=0
test=0
select 1
do while .t.
 * rest screen from sais1
   @ 2,40 say 'Recherche Nom:'
   *  keyboard(chr(24))
   niv=1
   *set order to 2
   @ 04,34  SAY "NOM:"
   @ 04,69  SAY "CODE:"
   @ 05,34  SAY "         DCI             DOSAGE     UNITE"
   @ 06,34  SAY "-"
   @ 07,34  SAY "-"
   @ 08,34  SAY "-"
   @ 09,34  SAY "-"
   @ 10,34  SAY "-"
   @ 11,34  SAY "-"
   @ 12,51 say '----------'
   @ 13,34  SAY "CLASSES PHARMACOTHERAPEUTIQUES:"
 * @ 14,51 say '----------'
   @ 20,34  SAY "NOM MEDECIN:"
   @ 20,55  SAY "NOM MALADE:"
   @ 21,34  SAY 'PRIX_VENTE:'
   setcolor(couleur2)
   ecr=savescreen(3,34,19,78)
   save screen to ecrsais
   dbedit(4,1,20,31,tab,'k17',0,0,0,'³')
   if lastkey()=27  .or. lastkey()=13
      if lastkey()=13
         cdc=code
      else
         cdc=0
      endif
      set color to b/n,b/w
      select 8
      set order to 1
      select 7
      use
      return
   endif
enddo
**********
function k17
parameters ch,lc
set cursor on
do affich
ls=0
l1=row()
c1=col()
@ 2,54 say var
@ 23,02 clear to 23,65
@ 23,01 say str(code,4,0)+' '+nom_comm
*set relation to code into ph2
* SET COLOR TO R+/b*
* @ 2,2 say ph2->message
*  sET COLOR TO R+/b
save screen to mc17
save screen to sais1
setcolor(couleur2)
DO CASE
   CASE lastkey()=8
   lng=len(trim(var))
   var=substr(var,1,lng-1)
   @ 2,54 say space(20)
   @ 2,54 say var
   seek var
   keyboard chr(32)
   return 2
   CASE lastkey()=07
  *@ 2,10 say space(len(var))
   var=''
   @ 2,54 say space(20)
   keyboard chr(32)
   *  c11=1
   return 1
   CASE lastkey()=27  .or. lastkey()=13
   if niv=2
      niv=1
      keyboard chr(32)
   endif
   return 0
   CASE lastkey()=-1
   return 0
   CASE (lastkey()>64 .and. lastkey()<91)  .or. lastkey()=45 .or. (lastkey()>96 .and. lastkey()<123) &&.or. lastkey()=(32)
   var1=var
   var=var+ltrim(UPPER(chr(lastkey())))
   seek Var
   if eof()
   seek Var1
      mod=1
      keyboard chr(4)
   else
      keyboard(chr(32))
   endif
   return 1
   case lastkey()=4
*  var=''
   @ 2,54 say space(20)
   save screen to mc17
   setcolor(couleur5)
   if mod=1
      restore from code.prp additive
      keyboard var
      mat1=a+1
      save screen to sais1
      clas=space(10)
       store 0 to c_dci,c_dci2,c_dci3,c_dci4,c_dci5,c_dci6
      MD=.f.
      MlD=.f.
      cond=SPACE(4)
      NAME1=space(30)
      POS=SPACE(2)
      rec=SPACE(2)
     * rec='  '
      store 0 to dos,dos2,dos3
      mess=space(30)
      store space(5)  to unt,unt2,unt3
      STOCK_alR=0
      STOCK_SEC=0
     pv=0
      restscreen(3,34,19,78,ecr)
   endif
   var1=name1
   do while .t.
      @ 04,39  get Name1 pict '@s26!' valid(vlnm(name1))
      @ 04,74  get MAT1 pict '9999' valid vlcod(mat1)
      @ 06,35  get C_DcI pict '9999' valid vldci(c_dci)
      @ 06,62  get dos pict '9999999.99'
      @ 06,73  get unt pict 'XXXXX' valid(vlunit(unt))
      @ 07,35  get C_DcI2 pict '9999' valid vldci(c_dci2)
      @ 07,62  get dos2 pict '9999999.99'
      @ 07,73  get unt2 pict 'XXXXX' valid(vlunit(unt2))
      @ 08,35  get C_DcI3 pict '9999' valid vldci(c_dci3)
      @ 08,62  get dos3 pict '9999999.99'
      @ 08,73  get unt3 pict 'XXXXX' valid(vlunit(unt3))
      @ 09,35  get C_DcI4 pict '9999' valid vldci(c_dci4)
      @ 09,62  get dos4 pict '9999999.99'
      @ 09,73  get unt4 pict 'XXXXX' valid(vlunit(unt4))
      @ 10,35  get C_DcI5 pict '9999' valid vldci(c_dci5)
      @ 10,62  get dos5 pict '9999999.99'
      @ 10,73  get unt5 pict 'XXXXX' valid(vlunit(unt5))
      @ 11,35  get C_DcI6 pict '9999' valid vldci(c_dci6)
      @ 11,62  get dos6 pict '9999999.99'
      @ 11,73  get unt6 pict 'XXXXX' valid(vlunit(unt6))




*****************

      @ 13,66  get Clas pict '9999999999' valid vlclas(clas)
      @ 20,47  get md pict 'l'
      @ 20,69  get mld pict 'l'
      @ 21,45  get pv pict '99 999.99'
      read
      if lastkey()=27
         select 1
         set order to 2
         SEEK trim(VAR1)
         var=''
         keyboard chr(32)
         mod=0
         rest screen from mc17
         return 2
      endif
      keyboard ''
      save screen to a1
      select 1
      setcolor(couleur6)
      @ 23,60 say "Saisie correcte O/N"
      select 1
      aa=00
      aa=inkey()
      do while aa=00
         aa=inkey()
      enddo
      rest screen from a1
      setcolor(couleur2)
      do case
         case aa=79 .or. aa=111
         keyboard ''
         exit
         otherwise
         loop
      endcase
   enddo
   if lastkey()#27
      aa=00
      car=''
      if code_init#mat1
         mod=1
         restore from code.prp additive
         mat1=a+1
      endif
      if mod=1
         seek mat1
         if  eof()
         append blank
         replace code with mat1
         else
         go top
          max=0
          do while .not. eof()
             if code>max
                max=code
              endif
              skip
           enddo
        a=max+1
        mat1=a
         append blank
         replace code with mat1
         endif
      endif
      if dos>0
         ls=(str(dos,10,2))
         if substr(ls,9,2)='00'
            ls2=ltrim(substr(ls,1,7))
         elseif substr(ls,10,1)='0'
            ls2=ltrim(substr(ls,1,7))+','+substr(ls,9,1)
         else
            ls2=ltrim(substr(ls,1,7))+','+substr(ls,9,2)
         endif
      else
         ls2=''
      endif
      replace nom_comm with ltrim(substr(trim(name1),1,30))
      replace dci with c_dci
      replace dci_2 with c_dci2
      replace dci_3 with c_dci3
      replace dci_4 with c_dci4
      replace dci_5 with c_dci5
      replace dci_6 with c_dci6
      replace dosage with dos
      replace dos_2 with dos2
      replace dos_3 with dos3
      replace dos_4 with dos4
      replace dos_5 with dos5
      replace dos_6 with dos6

      replace prix_vente with pv
      replace message with mess
      replace stock_s with stock_sec
      replace stock_al with stock_alr
      replace unite with unt
      replace unite_2 with unt2
      replace unite_3 with unt3
      replace unite_4 with unt4
      replace unite_5 with unt5
      replace unite_6 with unt6
      replace medecin with md
      replace malade with mld
      replace classe with clas
      if mod=1
         a=(mat1)
         select 3
         use
         save all like a to code.prp
         cdc=mat1
      endif
      keyboard(chr(27))
      rest screen from sais1
   endif
   select 1
   set order to 2
   keyboard(chr(32))
   *rest screen from sais1
   *     var1=''
   var=''
*  @ 2,54 say var
   mod=0
   return 2
   OTHERWISE
   return 1
endCASE
function vlunit
parameter unt
do case
   case lastkey()=5
        return .t.
   case row()=6
   if c_dci= 9999
      unt=space(5)
      return .t.
   endif
   cda=c_dci
   case row()=7
   if c_dci2= 9999
      unt=space(5)
      return .t.
   endif
   case row()=08
   if c_dci3= 9999
      unt=space(5)
      return .t.
   endif
   case row()=9
   if c_dci4= 9999
      unt=space(5)
      return .t.
   endif
   cda=c_dci
   case row()=10
   if c_dci5= 9999
      unt=space(5)
      return .t.
   endif
   case row()=11
   if c_dci6= 9999
      unt=space(5)
      keyboard chr(13)
      return .t.
   endif
endcase
select 3
use ph_tables index ab_tables
seek 'B'+unt
if eof()
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to alp
   public nt[1]
   nt[1]='LIBELLE'
   set filter to codetb='B'
   go top
   keyboard(chr(32))
   @ 3,49 to 10,71
   setcolor(couleur5)
   set color to b/n,b/w
   dbedit(4,50,9,70,nt,0,0,0,0,0)
   keyboard(varia2)
   restore screen from alp
   select 3
   use
   select 1
   return .f.
else
   select 3
   use
   select 1
   keyboard chr(13)
   return .t.
endif
function vlrec
parameter rec
select 3
use ph_tables index ph_tables
seek 'I'+rec
if eof()
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to alp
   public nt[1]
   nt[1]='LIBELLE'
   set filter to codetb='I'
   go top
   keyboard(chr(32))
   @ 3,49 to 10,71
   setcolor(couleur5)
   set color to b/n,b/w
   dbedit(4,50,9,70,nt,0,0,0,0,0)
   keyboard(code)
   restore screen from alp
   select 3
   use
   select 1
   return .f.
else
   @ 21,54 say TRIM(libelle)
   select 1
   return .t.
endif
********
function vlcod
parameter mat1
if mod=0
   keyboard chr(13)
   return .t.
endif
set order to 1
seek  mat1
if eof()
   keyboard chr(13)
   return .t.
else
   tone(100,3)
   tone(100,3)
   return .f.
endif

function vldci
parameter cdi
save screen to mc18
*SET COLOR TO r+/b, g+/b
setcolor(couleur8)
lcc=row()
do case
   case row()=06
   cda=c_dci
   case row()=07
   cda=c_dci2
   case row()=08
   cda=c_dci3
   case row()=09
   cda=c_dci4
   case row()=10
   cda=c_dci5
   case row()=11
   cda=c_dci6
endcase
select 8
use ph0 index ph0_c,ph0_n
if cdi>0
   set order to 1
   seek cda
   if .not. eof()
   setcolor(couleur2)
      @ lcc,40 say substr(crypt(nom_comm,'OUSSAMA'),1,20)
      if cda=9999 .and. lastkey()#5
         do case
            case lcc=06
            keyboard chr(13)+chr(13)
            dos=0
            unt=space(5)
            case lcc=07
            keyboard chr(13)+chr(13)
            dos2=0
            unt2=space(5)
            case lcc=08
            keyboard chr(13)+chr(13)
            dos3=0
            unt3=space(5)
            case lcc=09
            keyboard chr(13)+chr(13)
            dos4=0
            unt4=space(5)
            case lcc=10
            keyboard chr(13)+chr(13)
            dos5=0
            unt5=space(5)
            case lcc=11
            keyboard chr(13)+chr(13)
            dos6=0
            unt6=space(5)
         endcase
      endif
      car=''
      return .t.
   endif
   nm=nom_comm
   set order to 2
   seek nm
else
   set order to 2
   setcolor(couleur2)
   go top
endif
********
public cap[2],lap[2]
cap[1]="CRYPT(NOM_COMM,'OUSSAMA')"
lap[1]='DENOMINATION COMMUNE'
SET COLOR TO w+/b
keyboard chr(32)
setcolor(couleur2)
var=''
setcolor(couleur8)
@ 06,19 clear to 18,51
@ 06,19 to 18,51
@ 18,06 to 20,65
do while .t.
   keyboard(chr(19))
   couleur5='w+/l,rg/l+,g+/l,r+/l'
   setcolor(couleur5)
   niv=1
   dbedit(07,20,17,50,cap,'k18',0,lap,0,0,0)
   restore screen from mc18
   if lastkey()=4 .OR. aa=111  .or. aa=79
      set color to b/n,b/w
      *clear
      exit
   elseif lastkey()=13
      cdc=code
      exit
   endif
enddo
select 1
*estore screen from mc18
keyboard str(cdc,4,0)+chr(13)
return .f.
*endif

function k18  &&(MAT2,famm,class, name3 ,mess4)
*parameters ch,lc
set cursor on
ls=0
l1=row()
c1=col()
@ 2,54 say space(20)
@ 2,54 say car
@ 19,07 clear to 19,60
@ 19,07 say substr(trim(crypt(nom_comm,'OUSSAMA')),1,50)
DO CASE
   CASE lastkey()=07
   *@ 2,10 say space(len(var))
   car=''
   *  c11=1
   return 1
   CASE lastkey()=13
   cdc=code
   return 0
   CASE (lastkey()>64 .and. lastkey()<91)  .or. lastkey()=45 .or. (lastkey()>96 .and. lastkey()<123) .or. lastkey()=32
   car1=car
   car=car+if(lastkey()=32,' ',ltrim(UPPER(chr(lastkey()))))
   seek car
   keyboard ''
   if eof()
      tone(300,3)
      tone(300,3)
      car=car1
      alp=1
      if alp=1
         SAVE SCREEN TO FL1
         @ l1-1,c1-1 clear to l1+1,c1+45
         @ l1-1,c1-1 to l1+1,c1+45
         @ l1,c1 say 'DCI Inexistante Vouliez vous la cre‚er  O/N'
         aa=00
         aa=inkey()
         do while aa=00
            aa=inkey()
         enddo
      endif
      keyboard 'N'
      car=''
      REST SCREEN FROM FL1
      IF AA=79 .or. aa=111
         save screen to bc17
         RETURN  0
      ENDIF
   endif
   keyboard ''
   return 0
   otherwise
   return 1
endcase
function vlnm
parameters name1
if len(trim(name1))>0
   if mod=0
      keyboard chr(13)
   endif
   return .t.
else
   return .f.
endif
function vlclas
parameter clas
save screen to mc18
SET COLOR TO r+/b, g+/b
select 7
use therap index therap,c_therap
set order to 1
seek clas
if .not. eof()
   do cl_ther
   setcolor(couleur2)
   @ 14,34  say substr(th1,1,26)
   @ 15,35  say substr(th2,1,42)
   @ 16,36  say substr(th3,1,42)
   @ 17,37  say substr(th4,1,41)
   @ 18,38  say substr(th5,1,40)
   car=''
   setcolor(couleur5)
   return  .t.
endif
nm=nom
public cap[2],tap[2]
cap[1]="crypt(nom,'OUSSAMA')"
tap[1]='       CLASSES  PHARMACOTHERAPEUTIQUES  '
keyboard chr(32)
var=''
nb=0
ns=0
test=0
setcolor(couleur8)
@ 10,11 clear to 20,69
@ 09,09 to 21,70
* 18,06 to 20,65
go top
do while .t.
   keyboard(chr(19))
   couleur5='w+/l,rg/l+,g+/l,r+/l'
   setcolor(couleur5)
   niv=1
   dbedit(10,10,20,69,cap,'k19',0,tap,0,0,0)
   if lastkey()=4 .OR. aa=111  .or. aa=79
      set color to b/n,b/w
      *clear
      exit
   elseif lastkey()=13
      CLAS=cod0
      nom_d=nom1
      keyboard cod0+chr(13)
      exit
   endif
enddo
select 1
restore screen from mc18
SET COLOR TO w+/b
return .f.
function k19 &&(MAT2,famm,class, name3 ,mess4)
*parameters ch,lc
set cursor on
ls=0
l1=row()
c1=col()
*************r
clas=cod0
seek substr(clas,1,2)
@ 2,54 say car
do cl_ther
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
procedure affich
store space(25) to ndci,ndci2,ndci3,ndci4,ndci5,ndci6
name1=nom_comm
mat1=code
code_init=code
set relation to dci into ph0
c_dci=dci
ndci=substr((crypt(ph0->nom_comm,'OUSSAMA')),1,19)
set relation to dci_2 into ph0
ndci2=substr((crypt(ph0->nom_comm,'OUSSAMA')),1,19)
c_dci2=dci_2

set relation to dci_3 into ph0
ndci3=substr((crypt(ph0->nom_comm,'OUSSAMA')),1,19)
c_dci3=dci_3


set relation to dci_3 into ph0
ndci4=substr((crypt(ph0->nom_comm,'OUSSAMA')),1,19)
c_dci4=dci_4

set relation to dci_3 into ph0
ndci5=substr((crypt(ph0->nom_comm,'OUSSAMA')),1,19)
c_dci5=dci_5

set relation to dci_3 into ph0
ndci6=substr((crypt(ph0->nom_comm,'OUSSAMA')),1,19)
c_dci6=dci_6

rec=recom
select 1
dos=dosage
dos2= dos_2
dos3= dos_3

dos4= dos_4
dos5= dos_5
dos6= dos_6
mess= message
rec=recom
stock_sec=stock_s
stock_alr=stock_al
unt=unite
unt2=unite_2
unt3=unite_3
unt4=unite_4
unt5=unite_5
unt6=unite_6
md=medecin
pv=prix_vente
mld=malade
clas=classe
select 7
use therap index therap,c_therap
set order to 1
seek clas
do cl_ther
classen=nom_d
select 1

@ 04,39  say space(30)
@ 04,39  say Name1
@ 04,74  say MAT1

@ 06,35  say C_DcI
@ 06,40  say ndci
@ 6,62  say dos
@ 06,73  say unt
@ 07,35  say C_DcI2
@ 07,40  say ndci2
@ 07,62  say dos2
@ 07,73  say unt2
@ 08,35  say C_DcI3
@ 08,40  say ndci3
@ 08,62  say dos3
@ 08,73  say unt3 pict 'xxxxx'
@ 09,35  say C_DcI4
@ 09,40  say ndci4
@ 9,62  say dos4
@ 09,73  say unt4
@ 10,35  say C_DcI5
@ 10,40  say ndci5
@ 10,62  say dos5
@ 10,73  say unt5
@ 11,35  say C_DcI6
@ 11,40  say ndci6
@ 11,62  say dos6
@ 11,73  say unt6 pict 'xxxxx'

@ 13,66  say Clas
@ 14,34  say substr(th1,1,26)
@ 15,35  say substr(th2,1,42)
@ 16,36  say substr(th3,1,42)
@ 17,37  say substr(th4,1,41)
@ 18,38  say substr(th5,1,40)
@ 20,47  say md
@ 20,69  say mld
@ 21,45  say pv pict '99 999.99'
return
procedure cl_ther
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

procedure bota1
setcolor(couleur3)
set key 28 to
save screen to aaaa
text= MEMOEDIT(aide,9,18,21,62,.F.)
restore screen from aaaa
setcolor(couleur2)
set key 28 to bota1
keyboard chr(32)
retur
