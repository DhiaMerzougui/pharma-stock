set date french
set escape on
set century on
set confirm on
set safety off
set cursor on
close data
select 1
lm=0
use ph1 index ph1_c,ph1_n
public cdc,c_cla
set order to 2
go top
select 9
use therap index therap
copy stru to wr_th
select 2
use wr_th
index on cod0 to wr_th
select 1
go top
do while .not. eof()
      cd=classe
      nm=nom_comm
      select 2
      seek cd
      if eof()
         set relation to cd into therap
         append blank
         replace cod0 with cd
         replace nom1 with therap->nom1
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
   skip
enddo
select 2
use wr_th
delete for nom=space(53)
index on cod0 to wr_th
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
index on cod0 to wr_th
index on nom1 to wr_cth
close data
****************************************
vgapalette("l",07,30,20)
vgapalette("b",07,01,20)
keyboard chr(32)
las=0
SET COLOR TO   &&r/b
couleur6='r+*/b,r+*/b+,r/b,r+/b'
couleur5='w+/b,g+/gr+,g/b,r+/b'
couleur2='w+/b,gr+/b+,g/b,gr+/b'
couleur7='w+/r,r/b+,r/b,gr+/b'
couleur9='w+*/rb,r*+/b+,r/b,gr+/b'
couleur3='w+/rb,r/b+,r/b,gr+/b'
couleur8='w+/g,r+*/b+,g+/b,r+/b'
*ET COLOR TO r+/g, g+/b
SET COLOR TO GR+/b, g+/b
clear
@ 3,0 to 24,32
@ 18,34 to 18,78
*@ 22,0 say 'Ã'
@ 03,33  TO 24,79
@ 05,34  TO 05,78
@ 0,19 SAY " CONSULTAION DES ACHATS MEDICAMENT "
select 7
use ph2
index on code to ph2_c
select 5
use ph3
index on code to ph3
select 4
use ph3_f
index on trans_ph2 to ph3_ff
select 1
use ph1 index ph1_c,ph1_n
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
do while .t.
   select 1
   niv=1
   set order to 2
   setcolor(couleur2)
   ecr=savescreen(3,34,19,78)
   save screen to ecrsais
   go top
   tab[1]='NOM_COMM'
   dbedit(4,1,23,31,tab,'q217',0,0,0,'³')
   if lastkey()=27  &&.or. lastkey()=13
      if lastkey()=13
         cdc=code
      else
         cdc=0
      endif
      set color to b/n,b/w
      close data
        clear
      return
   endif
enddo
**********
function q217
parameters ch,lc
@ 4,34 say 'STOCK REEL :'+ltrim(str(stock_reel,10,0))+' '+ltrim(nom_comm)
@ 6,35 clear to 17,78
do case
   case lastkey()=-40
   do thp2
   select 1
   *******************
   if lastkey()=-40
      keyboard chr(19)
   else
     select 1
     lm=len(c_cla)
      set filter to substr(classe,1,lm)=trim(c_cla)
     keyboard chr(32)
   endif
   go top
   return 2
   case  lastkey()=27
   return 0
   CASE (lastkey()>64 .and. lastkey()<91)  .or. lastkey()=45 .or. (lastkey()>96 .and. lastkey()<123)
   var1=var
   var=var+ltrim(UPPER(chr(lastkey())))
   seek Var
   if eof()
      seek Var1
      tone(300,3)
      tone(300,3)
      var=''
   endif
   keyboard(chr(32))
   return 2
   case lastkey()=4 .or. lastkey()=13
   set cursor on
   store date() to d_deb,d_fin
   @ 2,40 say 'Du:' get d_deb
   @ 2,55 say 'Au:' get d_fin
   read
   cdc=code
   select 7
   seek cdc
   select 3
   use wrph2
   zap
   select 7
  qtst=0
   qtt=0
   fic=1
   do while cdc=code .and. .not. eof()
        set relation to num_trans into ph3_f
      if  ctod(ph3_f->date)>=d_deb .and. ctod(ph3_f->date)<=d_fin
     rc=recno()
      select 3
      append blank
      replace code with ph2->code
      replace lot with ph2->lot
      replace date_per with ph2->date_per
      replace p_vent_pub with ph2->p_vent_pub
      replace prix_vente with ph2->prix_vente
      replace prix_achat with ph2->prix_achat
      replace QUANT_stoc with ph2->quant_stoc
      replace QUANTite with ph2->quantite
      replace fourniss with ph2->fourniss
      replace taux with ph2->taux
      replace shp with ph2->shp
      replace num_trans with ph2->num_trans
      qtt=qtt+quantite
      select 7
      endif
      skip
   enddo
   select 3
   public tb[5] ,tc[5]
   tb[1] ="LOT"
   tb[2] ="QUANTITE"
   tb[3] ="PRIX_achat"
   tb[4] ="TAUX"
   tb[5] ="DATE_PER"
  *tc[1] ="DATE"
   tc[2] ="QT"
   tc[3] ="P_ACHAT"
   go top
   dbedit(6,35,17,78,tb,'qh218',0,tc,0,'³')
   select 1
   set order to 2
   keyboard chr(32)
   return 2
endcase
function qh218
parameters ch,lc
l1=row()
cc=col()

@ 19,34 clear to 23,78
*set relation to num_trans into ph2
*frns=ph2->fourniss
set relation to fourniss into ph3
@ 19,34 say 'QUANTITE '+ ltrim(str(QTT,10,0))
@ 20,34 say 'FOURNISSEUR:'+substr(ph3->raison,1,25)
set relation to num_trans into ph3_f
@ 21,34 say 'FACTURE:'+(ph3_f->NFACT)
@ 21,54 say 'DU:'+ph3_f->date
set relation to
@ 22,34 say 'MARGE:'+space(10)
@ 22,41 say ((pRIX_VENTE/prix_achat)-1)*100 pict '999.99'
@ 22,48 say 'VENTE:'+space(10)
@ 22,55 say pRIX_VENTE pict '99 999.99'
@ 22,65 say 'SHP:'+space(10)
@ 22,70 say SHP pict '9.99'
@ 23,34 say 'P.P.A:'+space(10)
@ 23,41 say p_vent_pub  pict '999 999.99'
set cursor on
l2=lc
do case
   case  lastkey()=27 .or. lastkey()=19
           return 0
   otherwise
   return 1
endcase



procedure  thp2
save screen to mc18
public dci[2],dc[2]
dci[1]="CRYPt(NOM,'OUSSAMA')"
dc[1]='CLASSES PHARMACOTHERAPEUTIQUES'
keyboard chr(32)
setcolor(couleur2)
car=''
select 10
use wr_th

use wr_th index wr_th,wr_cth
go top
do while .t.
   * @ 3,40 say 'Recherche Nom:'
   keyboard(chr(19))
   setcolor(couleur5)
   niv=1
   dbedit(4,1,23,31,dci,'c8thp',0,dc,0,'³')
   if lastkey()=-40
      select 1
      restore screen from mc18
      return
   elseif lastkey()=4
      *clear
      exit
   elseif lastkey()=13
      keyboard chr(32)
      exit
   endif
enddo

select 1
use wr_ph1 index wph1_c,wph1_n
set order to 2
do vtil2


*set filter to stock_reel>0
keyboard ''
*estore screen from mc18
return
function c8thp (MAT2,famm,class, name3 ,mess4)
*parameters ch,lc
set cursor on
ls=0
l1=row()
c1=col()
@ 3,49 say space(14)
@ 3,49 say substr(car,1,14)
set order to 2
DO CASE
   CASE lastkey()=-40
   return 0
   CASE lastkey()=43
   car=''
   return 1
   CASE lastkey()=13
   c_cla=cod0
   return 0
   CASE lastkey()=8
   lng=len(trim(car))
   car=substr(car,1,lng-1)
   @ 3,49 say space(14)
   @ 3,49 say substr(car,1,14)
   seek car
   keyboard chr(19)
   set order to 1
   return 2
   CASE (lastkey()>64 .and. lastkey()<91)  .or. lastkey()=45 .or. (lastkey()>96 .and. lastkey()<123) .or. lastkey()=32
   car1=car
   car=car+if(lastkey()=32,' ',ltrim(UPPER(chr(lastkey()))))
   seek car
   if eof()
      tone(300,3)
      tone(300,3)
      car=car1
   endif
   keyboard ''
   set order to 1
   return 0
   otherwise
   set order to 1
   return 1
endcase

procedure vtil2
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
return
