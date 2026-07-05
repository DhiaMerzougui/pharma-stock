
set safety off
set talk on
use pharm.hlp
locate for code='FPSW  '
aide=texte

set key 28 to tota_fp
close data
set date french
set century on
set escape on
set confirm on
set safety off
public nom,cd,nt1,rc1,aimp,mfisc,at,adr,adr2,adrp,adrp2,tel,fx,tlp
public unt,lib,clt,nt1,eta,dtl,mtp,lar,c_d
vgapalette("l",07,30,20)
vgapalette("b",07,01,20)
keyboard chr(32)
couleur2='w+/b,gr+/b,b+/b,gr+/b'
couleur22='r+*/b,gr+/b,b+/b,gr+/b'
las=0
mod=0
public mod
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
@ 1,0 to 23,32
unt=space(2)
@ 0,27 SAY " MISE A JOUR DES UTILISATEURS "
select 3
use ph_tables index  ph_tables
select 5
use ph02
zap
select 3
go top
do while .not. eof()
   if codetb='D'
      select 5
      append blank
      replace libelle with ph_tables->libelle
      replace code with ph_tables->code
   endif
   select 3
   skip
enddo
SELECT 4
USE FPSW
select 1
use ph_fpsw
index on code to fpsw_c
index on UTILiS to fpsw_n
use ph_fpsw index fpsw_c,fpsw_n
set order to 2
go top
public tab[2],cab[3]
public dab[3],cap[2]
public tt[2],cc[2]
tab[1]='UTILIS'
keyboard chr(32)
var=''
lar=''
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
   niv=1
   *set order to 2
   @ 03,34  TO 23,79
   @ 04,35  SAY "NOM:"
   @ 04,64  SAY "CODE:"
   @ 05,35  SAY "DATE LIMITE:"
   @ 05,60  SAY "ETAT:"
   @ 06,35  SAY "NIVEAU:"
   @ 06,58  SAY "MOT DE PASSE:"
   restore from code_cos.sps additive
   dbedit(2,1,21,31,tab,'c11',0,0,0,'³')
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
function c11
parameters ch,lc
set cursor on
ls=0
l1=row()
c1=col()
save screen to mc17
save screen to sais1
do affcos2
DO CASE
   CASE lastkey()=43
   @ 2,10 say space(len(var))
   var=''
   return 1
   CASE lastkey()=27  && . lastkey()=13
   if niv=2
      niv=1
      keyboard chr(32)
   endif
   return 0
   CASE lastkey()=-1
   return 0
   CASE (lastkey()>64 .and. lastkey()<91)  .or. lastkey()=45 .or. (lastkey()>96 .and. lastkey()<123) &&.or. lastkey()=(32)
   var1=lar
   lar=lar+ltrim(UPPER(chr(lastkey())))
   seek lar
   if eof()
      seek Var1
      mod=1
      keyboard chr(4)
   else
      mod=0
      keyboard(chr(32))
   endif
   return 1
   case lastkey()=07
   save screen to a1
   @ 24,50 say "Veuillez Confirmer S.V.P"
   *  @ l1,c1 say nom
   a=00
   a=inkey()
   do while a=00
      a=inkey()
   enddo
   do case
      case a=7
      delete
      pack
   endcase
   keyboard chr(32)
   restore screen from a1
   * KEYBOARd chr(200)
   return 2
   case lastkey()=4  .or. lastkey()=13
   *  var=''
   @ 2,54 say space(20)
   save screen to mc17
   if mod=1
      c_d=SPACE(4)
      store space(6) to mtp
      store space(30) to adr2,adrp,nom,adrp2
      store date() to dtl
      store space(1) to nt1,eta
      keyboard (lar)
   endif
   var1=nom
   do while .t.
      mtp1=if(mod#1,crypt(mtp,'OUSSAMA'),'      ')
      @ 4,39 get nom pict '@s25!' &&valid(valnn1(nom))
      @ 4,70  get c_d pict '!!!!' valid(vlcod5(c_d))
      @ 5,48 get dtl
      @ 5,66  get eta
      @ 6,42 get nt1 pict '!' && valid(valtier(nt1))
      @ 6,71 get mtp1 pict '@!6'
      read
       cod_ut=cd
      select 1
      ******************
      *****************************
      if lastkey()=27
         SEEK VAR1
         mod=0
         var=''
         keyboard chr(32)
         rest screen from mc17
         return 1
      endif
   keyboard(chr(32))
   select 4
   go top
   declare aaa[2],bbb[2],ppp[2]
   ppp[1]='!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!'
   ppp[2]='!'
   AAA[1]='LIBELLE'
   AAA[2]='ET'
   bbb[1]='PROGRAMMES A AUTORISES'
   bbb[2]='ETAT'
   keyboard "w"
   sep3='ÄÁÄÄÄÄÄÄ'
   sep='ÄÂÄÄÄÄÄÄ'
   dbedit(8,35,16,78,aaa,'MX',ppp,bbb,sep,0,sep3,1,1)
   *dbedit(08,34,13,77,aaa,'MX',0,0,0,'³')
   go top
   var=''
   do while .not. eof()
      var=var+et
      skip
   enddo
   var_ac=var
   *******************************
    select 1
   var=md_sort
   select 5
   go top
   declare aaa[2]
   AAA[1]='LIBELLE'
   AAA[2]='ETat'
   keyboard "w"
   *@ 09,36  TO 21,78
   bbb[1]='MODE DE SORTIES'
   bbb[2]='ETAT'
   dbedit(17,35,23,78,aaa,'MX1',ppp,bbb,sep,0,sep3,1,1)
   go top
   var=''
   do while .not. eof()
      var=var+if(etat='O',code,'')
      skip
   enddo
  var_vt=var
  select 1
      keyboard ''
      save screen to a1
      setcolor(couleur22)
      @ 24,60 say "Saisie correcte O/N"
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
   cd=cod_ut
   if lastkey()#27
      aa=00
      car=''
      if mod=1
         seek cd
         if  eof()
            append blank
            replace code with cd
            replace date with dtoc(date())
         endif
      endif
      ***************************************
      replace code with c_d
      replace utilis with nom
      replace niveau with nt1
      replace etat with eta
      replace date_limit with dtoc(dtl)
      replace password with crypt(mtp1,'OUSSAMA')
      replace md_sort with crypt(var_vt,'AHLEM')
      replace acces with crypt(var_AC,'AHLEM')
      keyboard(chr(27))
   endif
   *****************************************
   rest screen from sais1
   return 2
   OTHERWISE
   return 1
endCASE
procedure affcos2
C_d=code
nom=utilis
nt1=niveau
dtl=ctod(date_limit)
eta=etat
mtp=password
@ 4,39 SAY SUBSTR(nom,1,25)
@ 4,70  SAY c_d
@ 5,48  SAY dtl
@ 5,66  SAY eta
@ 6,42  SAY nt1
@ 6,71  SAY crypt(mtp,'OUSSAMA')
var=acces
select 4
declare aaa[2],bbb[2]
AAA[1]='LIBELLE'
AAA[2]='ET'
   bbb[1]='PROGRAMMES A AUTORISES'
   bbb[2]='ETAT'
replace all et with 'N'
go top
lg=len(trim(var))
l=1
do while l<lg+1
   replace et with substr((crypt(var,'AHLEM')),recno(),1)
   skip
   l=l+1
enddo
@ 7,35 say replicate('Ä',44)
@ 8,37 say 'PROGRAMMES A AUTORISES'
@ 8,70 say 'ETAT'
@ 9,35 say replicate('Ä',44)
@ 16,35 say replicate('Ä',44)
@ 16,68 say 'Á'
@ 09,68 say 'Â'
l=10
go top
do while l<=15 .and. .not. eof()
   @ l,37 say libelle
   @ l,68 say '³'
   @ l,70 say et
   l=l+1
   skip
enddo
select 1
var=md_sort
select 5
replace all etat with 'N'
index on code to ph02
go top
lg=len(trim(var))
l=1
do while l<lg+1
   cd=substr((crypt(var,'AHLEM')),l,2)
   select 5
   seek cd
   if .not. eof()
      replace etat with 'O'
   endif
   l=l+2
enddo
go top
@ 17,40 say 'MODE DE SORTIES'
@ 17,68 say 'ETAT'
@ 18,35 say replicate('Ä',44)
@ 23,35 say replicate('Ä',44)
@ 23,65 say 'Á'
@ 18,65 say 'Â'
l=19
go top
do while l<=22 .and. .not. eof()
   @ l,40 say libelle
   @ l,65 say '³'
   @ l,68 say etat
   l=l+1
   skip
enddo
select 1
return
function MX1
parameters a,b
do case
   case lastkey()=111 .or. lastkey()=110 .or. lastkey()=79     .or. lastkey()=78
   replace ETAT with  if (etat='N','O','N')
   keyboard "w"
   return 2
   case lastkey()=32
   replace ETAT with  if (etat='N','O','N')
   keyboard "w"
   return 2
   case lastkey()=27
   return 0
   otherwise
   return 1
endcase
function MX
parameters a,b
do case
   case lastkey()=111 .or. lastkey()=110 .or. lastkey()=79     .or. lastkey()=78
   replace ET with  if (et='N','O','N')
   keyboard "w"
   return 2
   case lastkey()=32
   replace ET with  if (et='N','O','N')
   keyboard "w"
   return 2
   case lastkey()=27
   return 0
   otherwise
   return 1
endcase
function vlcod5
parameters cd
if mod=0
   return .t.
   keyboard chr(13)
endif
select 1
if c_d=space(4)
   tone(246.90)
   tone(246.60)
   tone(246.200)
   set order to 1
   go bottom
   cod1= str((val(code)+1),4,0)
   cod1=if(len(cod1)>2,'0'+ltrim(cod1),'000'+ltrim(cod1))
   cod1=if(len(cod1)>2,'0'+ltrim(cod1),'000'+ltrim(cod1))
   keyboard cod1
*  keyboard code
   set order to 2
   return .f.
endif
set order to 1
seek c_d
if  eof()
   set order to 2
   return .t.
else
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to c22
   @ 23,60 say 'Code D‚j… Saisie'
   aa=00
   aa=inkey()
   do while aa=00
      aa=inkey()
   enddo
   rest screen from c22
   cod1= str((val(code)+1),4,0)
   cod1=if(len(cod1)>2,'0'+ltrim(cod1),'000'+ltrim(cod1))
   cod1=if(len(cod1)>2,'0'+ltrim(cod1),'000'+ltrim(cod1))
   keyboard cod1
   set order to 2
   return .f.
endif
procedure tota_fp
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
set key 28 to tota_fp
keyboard chr(32)
return
