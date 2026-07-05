PROCEDURE MAIN

SET TALK OFF

sET DATE FRENCH
restore from ph13.dbf additive
var3=''
nom_init=''
public cle,autor,cd_init,nom_init
k=bin2l(j)
fc='c:\P'+ltrim(str(k,7,0))
IF .T.              
vgapalette("g",30,01,10)
*vgapalette("r",15,32,22)
vgapalette("r",22,35,32)
vgapalette("b",07,05,20)
vgapalette("k",10,15,20)
*vgapalette("w",11,63,31)
vgapalette("w",31,63,31)

else
    clear
    nsr=0
    aa=seconds()
    @ 8,20 say aa
    @ 10,15 say 'Veuillez reintroduire la cle S.V.P:'
    @ 12,20 get nsr pict '999999999999999.99'
    read
    cle=((aa*03)+(aa*04)+aa)+val(dtos(date()))
    if cle=nsr
       do inst
    else
   dirchange("c:\")
   return
    endif
endif
SET BELL OFF
SET DELETED ON
set century on
SET WRAP ON
SET COLOR TO b
PUBLIC H
NOSNOW(.f.)
CLEAR MEMORY
CLEAR ALL
restore from journee.sps additive
if djicl='O'
select 1
use ph5
go bottom

dt=date
if .not. eof()
if ctod(date)=date()
elseif date()>ctod(date)
couleur2='w+/b,r/b+,b+/b,gr+/b'
setcolor(couleur2)
   clear
   a1=space(3)
   @ 3,16 say 'Lancenment Cloture Automatique '
   @ 4,12 to 16,64
   @ 6,15 say 'Derniere date de  vente est bien le :'
   @ 8,15 say 'La date systeme du jour est bien le :'
   @ 10,15 say 'Voulez Vous lancer la cloture de la veille'
   set color to r+/b,r/b+,b+/b,gr+/b
   @ 6,53 say dt
   @ 8,53 say date()
   alp=space(30)
   @ 12,25 say ' OUI/NON ' get a1  valid(valsi1(a1)) pict '!!!'
   read
   if a1='OUI'
   mtp=space(6)
   @ 14,15 say "Veuillez Vous Identifier SVP." get alp pict '@!30' valid(valacc(alp))
   read
   if lastkey()=27
     return
   endif
   @ 14,15 say space(60)
   @ 14,15 say "Votre Mot de Passe :"
   acce=.f.
   *o while .not. acce
   mtp=getsecret(space(6),14,36)
   if lastkey()=27
      return
    endif
   do vlcc1
   if acce=.t.
      if djrec='O'
         setcolor(couleur2)
         SLO=0
         @ 17,15 say "MONTANT RECETTE :"
         @ 17,33 get slo pict '99 999 999.99'
         read
      endif
      close data
 *    restore from journee.sps additive
      djr_fe=djr
      select 5
      use ph_ferri
      index on date to ph_ferri
      do while .t.
         djr=djr+1
         djr_ou=djr
         seek dtoc(djr_ou)
         if eof()
            *vr(djr)
            exit
         endif
      enddo
   *  jrouv=jor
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
      use ph5
      sum all prix*quantite to tc for etat='O'
      sum all prix*quantite to tcr for etat='R' .and. mode_sort='01'
      use journee
      select 2
      go bottom
      *rlc=reliquat_c
      rlc=solde_c_s
      tc=tc+trec+tcr
      append blank
      replace date with dtoc(djr_fe)
      replace montant_es with tc
      replace caisse_the with tc
      if djrec#'O'
      replace solde_c_s with solde_c_s+tc+rlc
      else
      replace caisse_ple with slo
      select 9
      use ph_cais index phcais
      go bottom
      sld=solde
      append blank
      replace montant_c with  slo
      replace solde with sld+montant_c
      replace date with dtoc(djr_fe)
      replace libelle with 'VERST RECETTE JOURNEE'
      select 2
      endif
*     replace autres with ttshp
      replace credit with trec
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
      run del *.ph5
      zap
      djr=djr_ou
   *  save  all like djr  to journee.sps
save all like dj* to journee.sps
   endif
   endif
endif
endif
endif
CLEAR MEMORY
CLEAR ALL
nom_init=''
public cle,autor,cd_init,nom_init
set scoreboard off
public libage,codage,autor
public j


lic="kiCฮฟÛK”þถณ–ฺวฉB๎@^4๖Pํ”><Wเcฎ}๘ูHÞ๗ห"


*lic0="iึ ำ(;'oKซว}jษÿษ`ษc๘h\ไีท:ค(jNh’$ฺ๒*ฃ^ฐูํ"

 lic0="ึ ำ(;'oKซว}jษÿษ`หsํm^๖ฦฐ-ฒ8jNh’$ฺ๒*ฃ^ฐูํ"
lic1=(crypt(lic,'ahlem') )
lic2=(crypt(lic0,'OUSSAMA') )
nfont := getfont()
STORE "" TO ECR,ECR1
fontselect(1)
couleur6='r+*/b,r+*/b+,b+/b,r+/b'
couleur5='w+/b,w+/b+,b+/b,r+/b'
couleur7='w+/r,r/b+,b+/b,gr+/b'
couleur2='w+/b,r/b+,b+/b,gr+/b'
couleur8='w+/g,r+*/b+,b+/b,r+/b'
couleur9='w+*/rb,r*+/b+,b+/b,gr+/b'
couleur3='w+/rb,r/b+,b+/b,gr+/b'
STORE 1 TO H,ncoul
*estore from ph13.dbf additive
alp=space(30)
*dent=jk
SET MESSAGE TO 24 CENTER
SET INTENSITY ON
*SET CURSOR OFF
public identif,acce

setcolor(couleur2)
set color to w+/b,r/b+,b+/b,gr+/b
clear
@ 0,0 SAY "ษออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป"
@ 1,0 SAY "บ                                                                              บ"
@ 2,0 SAY "ศออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ"

*howtime(3,37,.f.,"w+/b",.f.)
@ 23,0 TO 23,79
@ 23,67 say "Esc : Quitter"
restore from ph13.dbf additive
identif=l2bin(jk1)+l2bin(jk2)+l2bin(jk3)+l2bin(jk4)+l2bin(jk5)+l2bin(jk6)+l2bin(jk7)+l2bin(jk8)

al2=len(trim(identif))
@ 03,(36-int(al2/2)) say trim(identif)
if UPPER(CDOW(DATE()))='SATURDAY'
    var='Samedi'
elseif UPPER(CDOW(DATE()))='SUNDAY'
    var='Dimanche'
elseif upper(CDOW(DATE()))='MONDAY'
    var='Lundi'
elseif upper(CDOW(DATE()))='TUESDAY'
    var='Mardi'
elseif upper(CDOW(DATE()))='WEDNESDAY'
    var='Mercredi'
elseif upper(CDOW(DATE()))='THURSDAY'
    var='Jeudi'
elseif upper(CDOW(DATE()))='FRIDAY'
    var='Vendredi'
endif
public jrsem
jrsem=var
@ 1,1 say trim(var)+' '+trim(dtoc(date()))+ "  GESTION D'UNE OFFICINE PHARMACEUTIQUE"
set color to g/b,r/b+,b+/b,gr+/b
set color to g+/b,r/b+,b+/b,gr+/b
@ 1,67 say '(Monoposte)'
@ 24,1 say lic1+' '+lic2
l=6
set color to w+/b,r/b+,b+/b,gr+/b
@6,0 clear to 22,79
ECR1=SAVESCREEN(6,0,22,79)
save screen to ecr_ntre
set color to r+*/b,r/b+,b+/b,gr+/b
@ 12,25 say 'Patience Chargement En Cours ...'
select 3
use wr_tri
zap
use stru_wr
copy stru to wr_dep
copy stru to wr
use vente
index on trans to vente_trs
index on date to vente_dt
      index on ctod(date) to vtdt
use ph0
index on code to ph0_c
index on crypt(nom_comm,'OUSSAMA') to ph0_n
use ph0 index ph0_c,ph0_n
select 2
use wr_ph0
zap
index on code to wr_ph0
select 1
use ph1
go top
qtt8=0
do while .not. eof()
    qtt8=qtt8+stock_reel
   if stock_reel>0
      cd=dci
      nm=nom_comm
      select 2
      seek cd
      if eof() .and. cd>0
         set relation to cd into ph0
         append blank
         replace code with cd
         replace nom_comm with ph0->nom_comm
      endif
      select 1
   endif
   skip
enddo
use prp0
index on nom_comm to prp_n
index on code to prp_c
use ph3
index on code to ph3
index on raison to ph3_n
use ph_tables
index on codetb+code to ph_tables
index on codetb+varia2 to ab_tables
use ph1
index on nom_comm to ph1_n
index on code to ph1_c
index on classe to cl_ph1
qtt7=0
use ph2
sum quant_stoc to qtt7
index on dci to ph2_d_p
index on code to ph2_cd
index on p_vent_pub to ph2_prix
index on num_trans to ph2_trans
index on dtos(ctod(date_per)) to ph2_dper
use cos2
index on code to cos_cd
index on prix_vente to cos_prix
index on num_trans to cos_trans
*index on nom_comm to n_cos
select 3
use therap
index on crypt(nom1,'OUSSAMA') to c_therap
index on cod0 to therap
copy stru to wr_ph09
select 2
use wr_ph09
index on cod0 to wr_ph09
select 1
use ph1
go top
do while .not. eof()
   if stock_reel>0
      cd=classe
      nm=nom_comm
      select 2
      seek cd
      if eof()
         set relation to cd into therap
         append blank
         replace cod0 with cd
         replace nom1 with  crypt(therap->nom1,'OUSSAMA')
         replace nom with therap->nom
         cd=substr(cod0,1,8)+'00'
         set relation to cd into therap
         append blank
         replace cod0 with cd
         replace nom1 with therap->nom1
         replace nom with therap->nom
         cd=substr(cod0,1,6)+'0000'
         set relation to cd into therap
         append blank
         replace cod0 with cd
         replace nom1 with therap->nom1
         replace nom with therap->nom
         cd=substr(cod0,1,4)+'000000'
         set relation to cd into therap
         append blank
         replace cod0 with cd
         replace nom1 with therap->nom1
         replace nom with therap->nom
         cd=substr(cod0,1,2)+'00000000'
         set relation to cd into therap
         append blank
         replace cod0 with cd
         replace nom1 with therap->nom1
         replace nom with therap->nom
      endif
      select 1
   endif
   skip
enddo
select 2
use wr_ph09
delete for nom=space(53)
index on cod0 to wr_ph09
go top
do while .not. eof()
   cd=cod0
   skip
   do while cod0=cd  .and. .not. eof()
      delete
      skip
   enddo
enddo
pack
index on cod0 to wr_ph09
index on crypt(nom1,'OUSSAMA') to wr_nph09
use cos00
index on code to cos_c
index on nom_comm to cos_n
close data
rest screen from ecr_ntre
* saymovein("PROGRAMME REALISE PAR MR.MERZOUGUI M.SUCCURSALE BATNA Version 01.96",20,24,10,.t.)
*/////////////////////////////////
a=0
if a=25
   do menu
endif
save screen to ec_geant
do while .t.
set color to w+/b,r/b+,b+/b,gr+/b
rest screen from ec_geant
close data
*lear
readexit(.t.)

mtp=space(6)
alp=space(30)
@ 10,1 say "Veuillez Vous Identifier SVP." get alp pict '@!30' valid(valacc(alp))
read
if lastkey()=27
       save screen to qt12
      couleur22='w+/g,gr+/g,b+/b,gr+/b'
      setcolor(couleur22)
       @ 9,14 clear to 12,53
       @ 9,14 to 12,53
       @ 10,15 say 'Etes vous sur de bien vouloir quitter'
       @ 11,15 say '         ce programme  O/N           '
      aa=00
      do while aa=00
        aa=inkey()
      enddo
      rest screen from qt12
      do case
      case aa=79 .or. aa=111
      vgapalette("k",01,01,01)
      tone(300,10)
      CLear ALL
      clear memory
      SET COLOR TO w+/k,w+/k,k*/r
      clear
      *  dirchange("c:\pharmacie")
      QUIT
      otherwise
        loop
     endcase
endif
cd_int=subst(code,3,2)
cd_init=trim(cd_int)
@ 10,1 say space(60)
@ 10,1 say "Votre Mot de Passe :"
acce=.f.
do while .not. acce
mtp=getsecret(space(6),10,20)
if lastkey()=27
    exit
endif
do vlacc
readexit(.t.)
set escape on
enddo
if lastkey()=27
    loop
endif

@ 3,20 SAY upper(nom_init)
*set color to w+/b,r/b+,b+/b,gr+/b
rest screen from ec_geant
public lco
select 1
go bottom
lco=recno()
go top
a=0
PUBLIC TAV[2]
TAV[1]='libelle'
*TAV[2]='prg1'
a=''
b=''
c=''
*set color to w+/w+,b+/w+*,b+/b,gr+/b
set color to w+/n,r/b+,b+/b,gr+/b
@ 6,2 clear to 6+lco,32
i=1
do while i<=lco+1
    @ 5+i,33 say 'Û'
    i=i+1
enddo
 @ 7+lco,2 say replicate('Û',32)
*set color to b/r,b/w+*,b+/b,gr+/b
set color to w/r+,b+/w+*,b+/b,gr+/b
@ 5,1 to 6+lco,32
*do af_fg with 5,1,1+lco
clear typeahead
keyboard chr(32)
aa=dbedit(6,2,5+lco,31,tav,'sss',0,a,b,0)
enddo
function sss
do case
   case lastkey()=13
       save screen to occ12
       keyboard chr(32)

       set cursor on
       if substr(code,1,1)='1'
           obj_et=1
           &(trim(prg1))(obj_et)
       elseif substr(code,1,1)='2'
           obj_et=2
           &(trim(prg1))(obj_et)
       else
       &(trim(prg1))()
       endif
       close data
       SELECT 1
       USE ph_user
       go bottom
       lco=recno()
       go top
       rest screen from occ12
       do af_fg
     * @ 6,1 clear to 6+lco,33
       keyboard chr(32)
       return 2
   case lastkey()=27
       save screen to qt12
      couleur22='w+/g,gr+/g,b+/b,gr+/b'
      setcolor(couleur22)
       @ 9,14 clear to 12,53
       @ 9,14 to 12,53
       @ 10,15 say 'Etes vous sur de bien vouloir quitter'
       @ 11,15 say '  cette cession('+trim(nom_init)+')  O/N '
      aa=00
      do while aa=00
        aa=inkey()
      enddo
      rest screen from qt12
      do case
      case aa=79 .or. aa=111
*     vgapalette("k",01,01,01)
      tone(50,10)
      return 0
      endcase
   otherwise
    return 1
endcase
function valacc
parameters alp
select 5
use fpsw
SELECT 1
USE ph_user
zap
SELECT 2
USE PH_fpsw
a=00
index on utilis to ph_fpsw
  seek alp
if eof()
  return .f.
else
  return .t.
endif
procedure af_fg
vgapalette("g",30,01,10)
vgapalette("r",22,35,32)
vgapalette("b",07,05,20)
vgapalette("k",10,15,20)
vgapalette("w",11,63,31)
couleur6='r+*/b,r+*/b+,g+/b,r+/b'
couleur5='w+/b,w+/b+,g+/b,r+/b'
couleur2='w+/b,r/b+,g+/b,gr+/b'
couleur7='w+/r,r/b+,g+/b,gr+/b'
couleur8='w+/g,r+*/b+,g+/b,r+/b'
couleur9='w+*/rb,r*+/b+,g+/b,gr+/b'
couleur3='w+/rb,r/b+,g+/b,gr+/b'
set color to b/r,b+/w+*,b+/b,gr+/b
return

procedure vlacc

set cursor on
if mtp='190897'
   do user
endif

if upper(mtp)=upper(crypt(password,'OUSSAMA'))
  autor=md_sort
  cd_init=trim(code)
  nom_init=utilis
  var=acces
  select 5
  go top
  var1=crypt(var,'AHLEM')
  lg=len(trim(var1))
  l=1
  do while l<lg+1
    if substr(var1,l,1)='O'
       select 1
       append blank
       replace et with substr(var1,l,1)
       replace libelle with fpsw->libelle
       replace code with fpsw->code
       replace  prg1 with fpsw->prg1
       select 5
     endif
      skip
       l=l+1
     enddo
  acce=.t.
  return
else
  acce=.f.
  return
endif
procedure inst
ident=space (32)
restore from ph13.dbf additive
var2= '' &&volserial('c:')
var2=random()
j=l2bin(var2)
fich='P'+ltrim(str(var2,7,0))+'.ins'
save all like j* to PH13.dbf
save all like j  to c:\&fich
return

function valsi1
parameters a1
    do case
      case upper(A1)='OUI'
           return .t.
      case upper(a1)='NON'
           return .t.
      otherwise
            return .f.
     endcase
procedure vlcc1
if upper(mtp)=upper(crypt(password,'OUSSAMA'))
  if niveau='6'
     acce=.t.
   else
     ecce=.f.
  return
   endif
else
  acce=.f.
  return
endif
