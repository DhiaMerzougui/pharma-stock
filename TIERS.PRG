
set safety off
set talk on
set date french
*set delimiters on
set escape on
set confirm on
set safety off
use pharm.hlp
locate for code='TIERS '
aide=texte

set key 28 to tota_tr
close data
public nom,cd,nt1,rc1,aimp,mfisc,at,adr,adr2,adrp,adrp2,tel,fx,tlp
public unt,lib,clt,nt1,at,li,prc,nf
vgapalette("l",07,30,20)
vgapalette("b",07,01,20)
keyboard chr(32)
las=0
mod=0
public mod
couleur6='r+*/b,r+*/b+,b+/b,r+/b'
couleur5='w+/b,w+/b+,b+/b,r+/b'
couleur2='w+/b,gr+/b+,b+/b,gr+/b'
couleur22='w+/b*,gr+/b+,b+/b,gr+/b'
couleur33='gr+/b,gr+/b+,b+/b,gr+/b'
couleur7='w+/r,r/b+,b+/b,gr+/b'
couleur9='w+*/rb,r*+/b+,b+/b,gr+/b'
couleur3='w+/rb,r/b+,b+/b,gr+/b'
couleur8='w+/g,r+*/b+,b+/b,r+/b'
*LOCAL mat2, famm, class, name3 ,mess1
public las1
public las,cpt,dtf,niv,ps,c_dci2,c_dci3
public nom_d,cdc,var,aa,car
las1=0
aa=00
nfont := getfont()
STORE "" TO ECR,ECR1
keyboard chr(32)
las=0
setcolor(couleur2)
clear
@ 3,0 to 21,32
unt=space(2)
*@10,33 to 22,79
@ 0,27 SAY " MISE A JOUR DES TIERS "
@ 1,20 SAY " CLIENTS FOURNISSEURS PHARMACIENS(ECHANGES) "

select 3
use ph_tables index  ph_tables
select 1
use ph3
index on val(code) to ph3
go bottom
nf=val(code)+1
index on code to ph3
index on raison to ph3_n
use ph3 index ph3,ph3_n
set order to 2
go top
public tab[2],cab[3]
public dab[3],cap[2]
public tt[2],cc[2]
tab[1]='RAISON'
keyboard chr(32)
setcolor(couleur2)
var=''
car=''
nb=0
ns=0
test=0
select 1
save screen to sais1
do while .t.
   *  rest screen from sais1
   @ 3,40 say 'Recherche Nom:'
   keyboard(chr(24))
   setcolor(couleur2)
   niv=1
   *set order to 2
   @ 03,36  TO 21,78
   @ 04,37  SAY "NOM:"
   @ 04,67  SAY "CODE:"
   @ 05,37  SAY "NATURE TIER:"
   @ 06,37  SAY "R.C:"
   @ 06,57  SAY "ART.IMP."
   @ 07,37  SAY "MATRICULE FISCALE:"
   @ 08,37  SAY "ACTIVITE :"
   @ 10,37  SAY "ADRESSE:"
   @ 12,37  SAY "ADRESSE PERSONNELLE:"
   @ 15,37  SAY "TEL.:"
   @ 15,58  SAY "FAX:"
   @ 16,37  SAY "TELEPHONE PERSONNEL:"
   @ 17,37  SAY "PERSONNE A CONTACTER:"
   restore from code_cos.sps additive
   dbedit(4,1,20,31,tab,'c44',0,0,0,'³')
   if lastkey()=27  .or. lastkey()=13
      if lastkey()=13
         cdc=code
      else
         cdc=0
      endif
      select 1
      set order to 1
      *   keyboard cdc
      set key 28 to
      return
   endif
enddo
**********
function c44
parameters ch,lc
set cursor on
ls=0
l1=row()
c1=col()
* 3,54 say var
@ 22,00 to 24,78
@ 23,02 clear to 23,65
* 23,08 say nom_comm
save screen to mc17
save screen to sais1
setcolor(couleur2)
do affcos
DO CASE
   CASE lastkey()=43
   @ 2,10 say space(len(var))
   var=''
   *  c11=1
   return 1
   CASE lastkey()=27 &&or. lastkey()=13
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
      mod=0
      keyboard(chr(32))
   endif
   return 1
   case lastkey()=4  .or. lastkey()=13
*  var=''
   @ 2,54 say space(20)
   @ 2,60 say "Modification"
   save screen to mc17
   setcolor(couleur5)
   if mod=1
      @ 2,60 say "Creation    "
*     save screen to sais1
      cd=SPACE(4)
      store space(30) to adr
      store space(30) to adr2,adrp,nom,adrp2
      store space(15) to tel,tlp,fx
      store space(2) to nt1,at

      store space(17) to mfisc
      store space(15) to rc1,aimp
      keyboard (var)
 *    restscreen(3,34,19,78,ecr)
   endif
    var1=nom
      do while .t.
         @ 04,42  get nom pict '@s25!' valid(valnn1(nom))
         @ 04,72  get cd pict '!!!!' valid(vlcod3(cd))
         @ 05,52  get nt1 pict '!!' valid(valtier(nt1))
         @ 06,42  get rc1 pict '@!17'
         @ 06,62  get aimp pict '@!17'
         @ 07,55  get mfisc pict '@!17'
         @ 08,47  get at pict '!!' valid(valacti(at))
         @ 10,46  get adr pict '@!'
         @ 11,38  get adr2 pict '@!'
         @ 13,38  get adrp pict '@!'
         @ 14,38  get adrp2 pict '@!'
         @ 15,43  get tel
         @ 15,62  get fx
         @ 16,57  get tlp
         @ 18,42  get prc
         read
         select 1
******************
*****************************
         if lastkey()=27
            SEEK VAR1
            var=''
            mod=0
            keyboard chr(32)
            rest screen from mc17
            return 1
         endif
         keyboard ''
         save screen to a1
         set color to  r+*/  / /
         @ 21,60 say "Saisie correcte O/N"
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
            *  / loop
         endcase
      enddo
*****************************
   if lastkey()#27
      aa=00
      car=''
      if mod=1
         seek cd
         if  eof()
         append blank
         replace code with cd
         nf=nf+1
         endif
         mod=0
      endif
***************************************
   if mod=1
      replace code with cd
   endif
      replace raison with nom
      replace nature with nt1
*     replace lieu with li
      replace adresse with adr
      replace adresse2 with adr2
      replace telephone with tel
      replace fax with fx
      replace nature with nt1
      replace act with at
      replace adresse_p with adrp
      replace adresse_p2 with adrp2
      replace tel_p with tlp
      replace rc with rc1
      replace art_imp with aimp
      replace mat_fisc with mfisc
      replace pers_cont with prc
      keyboard(chr(27))
      set order to 2
   endif
   keyboard(chr(32))
   rest screen from sais1
   var=''
   return 2
   OTHERWISE
   return 1
endCASE


procedure affcos
Cd=code
nom=raison
li=lieu
adr=adresse
adr2=adresse2
tel=telephone
fx=fax
nt1=nature
set relation to 'J'+nt1 into ph_tables
lbnt1=substr(ph_tables->libelle,1,20)
at=act
set relation to 'K'+at into ph_tables
lbat=substr(ph_tables->libelle,1,20)
adrp=adresse_p
adrp2=adresse_p2
tlp=tel_p
rc1=rc
aimp=art_imp
mfisc=mat_fisc
prc=pers_cont

*m=remarque
 setcolor(couleur33)
@ 04,42  SAY SUBSTR(nom,1,25)
@ 04,72  SAY cd
@ 05,52  SAY nt1+' '+lbnt1
@ 06,42  SAY rc1
@ 06,62  SAY aimp
@ 07,55  SAY mfisc
@ 08,47  SAY at+' '+lbat
@ 10,46  SAY adr
@ 11,38  SAY adr2
@ 13,38  SAY adrp
@ 14,38  SAY adrp2
@ 15,43  SAY tel
@ 15,62  SAY fx
@ 16,57  SAY tlp
 @ 18,42  say prc
 setcolor(couleur2)
return

function valtier
parameters unt
select 3
use ph_tables index  ph_tables
seek 'J'+unt
if eof()
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to alp
   public nt[1]
   nt[1]='LIBELLE'
   set filter to codetb='J'
   go top
   @ 3,49 to 10,71
   setcolor(couleur5)
   set color to b/n,b/w
   keyboard chr(32)
   dbedit(4,50,9,70,nt,0,0,0,0,0)
   keyboard(code)
   setcolor(couleur2)
   restore screen from alp
   return .f.
else
   @ row(),col()+1 say substr(libelle,1,25)
   select 1
*  keyboard chr(13)
   return .t.
endif

function valacti
parameter at
select 3
use ph_tables index ph_tables
seek 'K'+at
if eof()
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to alp
   public nt[1]
   nt[1]='LIBELLE'
   set filter to codetb='K'
   go top
   keyboard(chr(32))
   @ 3,49 to 10,71
   setcolor(couleur5)
   set color to b/n,b/w
   dbedit(4,50,9,70,nt,0,0,0,0,0)
   keyboard(code)
   setcolor(couleur2)
   restore screen from alp
   return .f.
else
   @ row(),col()+1 say substr(libelle,1,25)
   select 1
   return .t.
endif

function vlcod3
parameters cod
if mod=0
*  keyboard chr(13)
   return .t.
endif
select 1
if cod=space(4)
      tone(246.90)
      tone(246.60)
      tone(246.200)
      set order to 1
      go bottom
      keyboard str(nf,4,0)
      set order to 2
    return .f.
endif
   set order to 1
   seek cod
   if  eof()
      set order to 2
      return .t.
   else
      tone(246.90)
      tone(246.60)
      tone(246.200)
      setcolor(couleur22)
      save screen to c22
      @ 23,60 say 'Code D‚j… Saisie'
      aa=00
      aa=inkey()
      do while aa=00
         aa=inkey()
      enddo
      rest screen from c22
      setcolor(couleur2)
      nf=0
      nf=val(code)+1
      keyboard str(nf,4,0)
      set order to 2
      return .f.
   endif
function valnn1
parameters nom
if mod=0 .and. len(trim(nom))>0
   keyboard chr(13)
   return .t.
elseif mod=1 .and. len(trim(nom))>0
   keyboard chr(13)
return .t.
else
return .f.
endif

procedure tota_tr
couleur66='w+/r,gr+/g,b+/b,gr+/b'
setcolor(couleur66)
set key 28 to
save screen to aaaa
@ 8,18,22,63 box "   ±   "
@ 8,17 to 22,64
@ 21,63 say ''
@ 9,63 say ''

text= MEMOEDIT(aide,9,18,21,62,.F.)
restore screen from aaaa
setcolor(couleur2)
set key 28 to tota_tr
keyboard chr(32)
return
