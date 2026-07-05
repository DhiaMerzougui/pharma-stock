
set date french
set escape on
set confirm on
set safety off
set key 28 to tota4
public name1,clas,mat1,dos,unt,unt2,unt3,dos2,dos3,pos,cond,md,mld
public stock_sec,stock_alr,mess,rec
public las,cpt,dtf,niv,ps,c_dci2,c_dci3
public nom_d,cdc,var,aa,car,code_init
public c_dci,c_dci2,c_dci3,lib_op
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
couleur10='w+*/g,r+*/b+,r/b,r+/b'
couleur6='r+*/b,r+*/b+,r/b,r+/b'
couleur5='w+/b,w+/b+,r/b,r+/b'
couleur2='w+/b,gr+/b+,r/b,gr+/b'
couleur7='w+/r,r/b+,r/b,gr+/b'
couleur9='w+*/rb,r*+/b+,r/b,gr+/b'
couleur3='w+/rb,r/b+,r/b,gr+/b'
couleur8='w+/g,r+*/b+,r/b,r+/b'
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
@ 0,09 SAY " MISE A JOUR NOMOCLATURE DES SPECIALITES "
select 3
use pharm.hlp
locate for code='majp'
aide=texte
select 1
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
   @ 09,51 say '----------'
   @ 10,34  SAY "CLASSES PHARMACOTHERAPEUTIQUES:"
   @ 16,51 say '----------'
   @ 17,34  SAY 'CLASSEMENT:'
   @ 18,34  SAY "FORME:"
   @ 19,34  SAY "CONDITIONNEMENT:"
   @ 20,34  SAY "NOM MEDECIN:"
   @ 20,55  SAY "NOM MALADE:"
   @ 21,34  SAY "NB/JRS AVANT PREMP.:"
   @ 21,60  SAY "STOCK ALERTE:"
   setcolor(couleur2)
   ecr=savescreen(3,34,19,78)
   save screen to ecrsais
   dbedit(4,1,20,31,tab,'c17',0,0,0,'³')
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
function c17
parameters ch,lc
set cursor on
do affic
ls=0
l1=row()
c1=col()
@ 2,54 say var
@ 23,02 clear to 23,65
@ 23,01 say str(code,4,0)+' '+nom_comm
@ 23,36 say 'STOCK REEL :'+str(stock_reel,6,0)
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
   lib_op=space(30)
   save screen to mc17
   setcolor(couleur5)
   if mod=1
      lib_op='Cr‚ation'
      restore from code.sps additive
      keyboard var
      mat1=a+1
      save screen to sais1
      clas=space(10)
      c_dci=0
      c_dci2=0
      c_dci3=0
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
      restscreen(3,34,19,78,ecr)
   endif
   var1=name1
   do while .t.
      @ 04,39  get Name1 pict '@s26!' valid(valnm(name1))
      @ 04,74  get MAT1 pict '9999' valid valcod(mat1)
      @ 06,35  get C_DcI pict '9999' valid valdci(c_dci)
      @ 06,62  get dos pict '9999999.99'
      @ 06,73  get unt pict 'XXXXX' valid(valunit(unt))
      @ 07,35  get C_DcI2 pict '9999' valid valdci(c_dci2)
      @ 07,62  get dos2 pict '9999999.99'
      @ 07,73  get unt2 pict 'XXXXX' valid(valunit(unt2))
      @ 08,35  get C_DcI3 pict '9999' valid valdci(c_dci3)
      @ 08,62  get dos3 pict '9999999.99'
      @ 08,73  get unt3 pict 'XXXXX' valid(valunit(unt3))
      @ 10,66  get Clas pict '9999999999' valid valclas(clas)
      @ 17,50  get rec pict '!!' valid(valrec(rec))
      @ 18,42  get pos pict '!!' valid valpos(pos)
      @ 19,51  get cond pict '!!' valid valcond(cond)
      @ 20,47  get md pict 'l'
      @ 20,69  get mld pict 'l'
      @ 21,54  get stock_sec pict '9999'
      @ 21,73  get stock_alR pict '9999'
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
      if code_init#mat1  .and. mod#1
         mod=1
         lib_op='Duplication'
         restore from code.sps additive
         mat1=a+1
      endif
      if mod=1
         select 1
         set order to 2
         name2=ltrim(substr(trim(name1),1,25))+" "+trim(ps)+' '+if(dos=0,' ',ltrim(ls2))+" "+trim(unt)
         seek name2
         if .not. eof()
            save screen to a1
            @ 15,49 to 17,67
            setcolor(couleur10)
            @ 16,50 say ' Nom D‚j… Saisie '
            wait ''
            rest screen from a1
            keyboard chr(83)
            setcolor(couleur2)
         endif
         set order to 2
      else
         lib_op='Modification'
      endif
      save screen to a1
      select 1
      setcolor(couleur6)
      @ 23,50 say trim(lib_op)+' '+"correcte O/N"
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
         MAT1=code_init
         loop
      endcase
   enddo
   if lastkey()#27
      aa=00
      car=''
set order to 1

      if mod=1
         seek mat1
         if  eof()
            append blank
            replace code with mat1
         else
            go top
            max=1
            do while .not. eof()
               if code=max
                  max=max+1
                  skip
               else
                  exit
               endif
            enddo
            mat1=max
            append blank
            replace code with max
         endif
      endif
      replace nom_comm with ltrim(substr(trim(name1),1,25))+" "+trim(ps)+' '+if(dos=0,' ',ltrim(ls2))+" "+trim(unt)
      replace dci with c_dci
      replace dci_2 with c_dci2
      replace dci_3 with c_dci3
      replace posologie with pos
      replace condit with cond
      replace dosage with dos
      replace dos_2 with dos2
      replace dos_3 with dos3
      replace recom with rec
      replace message with mess
      replace stock_s with stock_sec
      replace stock_al with stock_alr
      replace unite with unt
      replace unite_2 with unt2
      replace unite_3 with unt3
      replace medecin with md
      replace malade with mld
      replace classe with clas
      if mod=1
         a=(mat1)
         select 3
         use
         save all like a to code.sps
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
function valunit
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
   case row()=8
   if c_dci3= 9999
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
function valrec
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
   @ 17,54 say substr(libelle,1,24)
   select 1
   return .t.
endif
********
function valcond
parameter cond
select 3
use ph_tables index ph_tables
seek 'C'+cond
if eof()
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to alp
   public nt[1]
   nt[1]='LIBELLE'
   set filter to codetb='C'
   go top
   keyboard(chr(32))
   @ 3,49 to 10,71
   setcolor(couleur5)
   set color to b/n,b/w
   dbedit(4,50,9,70,nt,0,0,0,0,0)
   keyboard(code)+chr(13)
   restore screen from alp
   select 3
   use
   select 1
   return .f.
else
   @ 19,54 say TRIM(libelle)
   select 1
   return .t.
endif
function valpos
parameter pos
set procedure to menu
select 3
use ph_tables index ph_tables
seek 'A'+pos
if eof()
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to alp
   public nt[1]
   nt[1]='LIBELLE'
   set filter to codetb='A'
   go top
   keyboard(chr(32))
   @ 3,49 to 10,71
   setcolor(couleur8)
   * set color to b/n,b/w
   dbedit(4,50,9,70,nt,0,0,0,0,0)
   keyboard(code)+chr(13)
   restore screen from alp
   select 3
   use
   select 1
   return .f.
else
   setcolor(couleur2)
   @ 18,45 say TRIM(libelle) +' ( Abrev.)'+VARIA2
   ps=VARIA2
   select 3
   use
   select 1
   return .t.
endif
function valcod
parameter mat1
if mat1=0
   return .f.
endif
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
function valdci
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
cap[1]="crypt(nom_comm,'OUSSAMA')"
lap[1]="DENOMINATION COMMUNE"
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
   dbedit(07,20,17,50,cap,'c18',0,LAP,0,0,0)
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
function c18  &&(MAT2,famm,class, name3 ,mess4)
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
function valnm
parameters name1
if len(trim(name1))>0
   if mod=0 .or. lib_op='Cr‚ation'
      keyboard chr(13)
   endif
   return .t.
else
   return .f.
endif
function valclas
parameter clas
save screen to mc18
SET COLOR TO r+/b, g+/b
select 7
use therap index therap,c_therap
set order to 1
seek clas
if .not. eof()
   do clther
   setcolor(couleur2)
   @ 11,34  say substr(th1,1,26)
   @ 12,35  say substr(th2,1,42)
   @ 13,36  say substr(th3,1,42)
   @ 14,37  say substr(th4,1,41)
   @ 15,38  say substr(th5,1,40)
   car=''
   setcolor(couleur5)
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
setcolor(couleur8)
@ 10,11 clear to 24,69
@ 09,09 to 24,70
@ 20,11 to 20,68
go top
do while .t.
   keyboard(chr(19))
   couleur5='w+/l,rg/l+,g+/l,r+/l'
   setcolor(couleur8)
   niv=1
   @ 21,11 say 'A...Z Rech.Alphabet. FIN/END Proposition Suivante'
   @ 22,11 say "TAB/SUPPR/DEL  Pour recherche d'un nouveau mot"
   @ 23,11 say "F10   Recherche d'un mot au milieu d'une phrase "
   setcolor(couleur5)
   dbedit(10,10,19,69,cap,'c19',0,tap,0,0,0)
   if lastkey()=4 .OR. aa=111  .or. aa=79
      set color to b/n,b/w
      *clear
      exit
   elseif lastkey()=13
      CLAS=cod0
      nom_d=nom1
      keyboard cod0+chr(13)
      exit
   elseif lastkey()=27
   keyboard ''
      exit
   endif
enddo
select 1
restore screen from mc18
SET COLOR TO w+/b
return .f.
function c19 &&(MAT2,famm,class, name3 ,mess4)
*parameters ch,lc
set cursor on
ls=0
l1=row()
c1=col()
*************r
clas=cod0
seek substr(clas,1,2)
@ 2,54 say car
do clther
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
   CASE lastkey()=-9
   go top
   mot=''
   sig='|'
   do while .not. eof()
      ln=len(trim(nom1))
      i=1
      do while i<=ln
         mot=mot+substr((crypt(nom1,'OUSSAMA')),i,1)
         @ 06,47 say sig
         sig=if(sig='|','/','|')
         if upper(mot) =upper(trim(car))
            clas=cod0
            do clther
            @ 01,1 clear to 07,52
            @ 01,1 to 07,52
            @ 02,2  say substr(th1,1,26)
            @ 03,3  say substr(th2,1,42)
            @ 04,4  say substr(th3,1,42)
            @ 05,5  say substr(th4,1,41)
            @ 06,6  say substr(th5,1,40)
            wait ''
            if lastkey()=13
               car=substr(crypt(nom1,'OUSSAMA'),1,30)
               exit
            endif
         else
         endif
         if substr(crypt(nom1,'OUSSAMA'),i,1)=' '
            mot=''
         endif
         i=i+1
      enddo
      i=1
      mot=''
      skip
   enddo
   if lastkey()#13
      keyboard chr(55)
   endif
   return 2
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
   case lastkey()=27
   return 0
   otherwise
   return 1
endcase
procedure affic
store space(25) to ndci,ndci2,ndci3
name1=space(30)
mat1=code
code_init=code
set relation to dci into ph0
c_dci=dci
ndci=substr(crypt(ph0->nom_comm,'OUSSAMA'),1,19)
set relation to dci_2 into ph0
ndci2=substr(crypt(ph0->nom_comm,'OUSSAMA'),1,19)
c_dci2=dci_2
set relation to dci_3 into ph0
ndci3=substr(crypt(ph0->nom_comm,'OUSSAMA'),1,19)
c_dci3=dci_3
pos=posologie
rec=recom
cond=condit
select 3
use ph_tables index ph_tables
seek 'A'+pos
poslb=TRIM(libelle) +' ( Abrev.)'+varia2
ps=varia2
use ph_tables index ab_tables
nom=''
select 1
lg=1
name1=''
do while lg<=len(trim(nom_comm))
   if substr(nom_comm,lg,1)=space(1)
      select 3
      seek 'A'+nom
      if eof()
         select 1
         nom=nom+substr(nom_comm,lg,1)
         name1=ltrim(name1)+nom
         nom=''
      else
         select 1
         exit
      endif
   else
      nom=nom+substr(nom_comm,lg,1)
   endif
   lg=lg+1
enddo
name1=name1+space(29-len(trim(name1)))
select 3
use ph_tables index ph_tables
seek 'C'+cond
condn=libelle
seek 'I'+rec
recdn=libelle
use
select 1
dos=dosage
dos2= dos_2
dos3= dos_3
mess= message
rec=recom
stock_sec=stock_s
stock_alr=stock_al
unt=unite
unt2=unite_2
unt3=unite_3
md=medecin
mld=malade
clas=classe
select 7
use therap index therap,c_therap
set order to 1
seek clas
do clther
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
@ 10,66  say Clas
@ 11,34  say substr(th1,1,26)
@ 12,35  say substr(th2,1,42)
@ 13,36  say substr(th3,1,42)
@ 14,37  say substr(th4,1,41)
@ 15,38  say substr(th5,1,40)
@ 17,54  say substr(recdn,1,24)
@ 18,42  say space(36)
@ 18,42  say pos+' '+poslb
@ 19,51  say space(27)
@ 19,51  say cond+' '+substr(condn,1,25)
@ 20,47  say md
@ 20,69  say mld
@ 21,54  say stock_sec  pict "9999"
@ 21,73  say stock_alr  pict '9999'
return
procedure clther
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
return
