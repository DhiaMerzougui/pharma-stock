set date french
set escape on
set century on
set confirm on
set safety off
use pharm.hlp
locate for code='REA_M '
aide=texte

set key 28 to tota_rea
close data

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
couleur66='w+/r,gr+/g,b+/b,gr+/b'
couleur8='w+/g,r+*/b+,g+/b,r+/b'
*ET COLOR TO r+/g, g+/b
SET COLOR TO GR+/b, g+/b
clear

@ 3,0 to 24,32
@ 18,34 to 18,78
*@ 22,0 say 'Ã'
@ 03,33  TO 24,79
@ 05,45 say 'L O T S '
@ 05,34  TO 05,78
@ 0,19 SAY " REAJUSTEMENT DES STOCKS"

select 5
use ph3
index on code to ph3
select 4
use ph3_f
index on trans_ph2 to ph3_ff
select 2
use ph2
index on code to ph2_cd
use ph2 index ph2_cd
select 1
use ph1 index ph1_c,ph1_n
index on nom_comm to ph1_n
index on code to ph1_c
use ph1 index ph1_c,ph1_n
set order to 2
go top
public tab[2],cab[3]
public dab[3],cap[2]
public tt[2],cc[2]
tab[1]='NOM_COMM'
cab[1]='S P E C I A L I T E'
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
   * rest screen from sais1
   @ 2,40 say 'Recherche Nom:'
   keyboard(chr(3))
   niv=1
   *set order to 2
   setcolor(couleur2)
   ecr=savescreen(3,34,19,78)
   save screen to ecrsais
   dbedit(4,1,23,31,tab,'h17',0,CAB,0,'³')
   if lastkey()=27  .or. lastkey()=13
      if lastkey()=13
         cdc=code
      else
         cdc=0
      endif
      set color to b/n,b/w
select 2
use ph2
index on p_vent_pub to ph2_prix
close data
        clear
set key 28 to
      return
   endif
enddo
**********
function h17
parameters ch,lc
@ 4,34 say 'STOCK REEL :'+space(33)
@ 4,46 say ltrim(str(stock_reel,5,0))
@ 4,52 say substr(nom_comm,1,25)
do case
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
   case lastkey()=4  .or. lastkey()=13
   cdc=code
   select 2
   seek cdc
   select 3
   use wrph2
   zap
   select 2
   do while cdc=code .and. .not. eof()
       rc=recno()
      select 3
      append blank
      replace code with ph2->code
      replace fourniss with ph2->fourniss
      replace lot with ph2->lot
      replace date_per with ph2->date_per
      replace prix_achat with ph2->prix_achat
      replace prix_vente with ph2->prix_vente
      replace quant_stoc with ph2->quant_stoc
      replace p_vent_pub with ph2->p_vent_pub
      replace dci with rc
      replace num_trans with ph2->num_trans
      replace shp with ph2->shp
      select 2
      skip
   enddo
   select 3
   public tb[5] ,tc[5]
   tb[1] ="LOT"
   tb[2] ="QUANT_STOC"
   tb[4] ="SHP"
   tb[5] ="DATE_PER"
   tb[3] ="PRIX_VENTE"
   tc[2] ="QT_STOCK"
   tc[3] ="P_V(-SHP)"
   keyboard chr(18)+chr(3)
   dbedit(6,35,17,78,tb,'h18',0,tc,0,'³')
*  keyboard(chr(19))
*  case lastkey()=19  .or. lastkey()=27
   select 1
   return 2
 * otherwise
 * return 1
endcase
function h18
parameters ch,lc
l1=row()
cc=col()

@ 19,34 clear to 23,78
set relation to fourniss into ph3
@ 19,34 say 'FOURNISSEUR:'+substr(ph3->raison,1,25)
set relation to num_trans into ph3_f
@ 20,34 say 'FACTURE:'+(ph3_f->NFACT)
@ 20,54 say 'DU:'+ph3_f->date
set relation to
@ 22,34 say 'QUANTITE EN STOCK:'+space(10)
@ 22,52 say ltrim(str(QUANT_STOC,10,0))
@ 23,34 say 'P.P.A:'+space(10)
@ 23,41 say p_vent_pub  pict '999 999.99'
set cursor on
l2=lc
do case
   case lastkey()=13  .and. lc#2
      if lc=1
         l2=3
      elseif lc=5
         l2=5
      elseif lc=3
         l2=8
*     elseif lc=2
 *        l2=11
      elseif lc=4
         l2=12
      endif
      champ=field(l2)
       vari=&champ
     if l2=5
        vari=ctod(&champ)
      endif
      setcolor(couleur5)
      @ l1,cc  get vari
      read
      replace &champ with if(l2=5,dtoc(vari),vari)
      replace p_vent_pub with prix_vente+shp
      setcolor(couleur2)
      keyboard chr(4)
   return 2
   case  lastkey()=-9
   select 3
   ccd=code
   go top
   qtst=0
   sum quant_stoc to qtst
   go top
   rc1=0000
   do while .not. eof()
       rc1=dci
       select 2
        use ph2 index ph2_cd
       seek  ccd
        do while code=ccd
          if str(recno(),5,0)=str(rc1,5,0)
             replace lot with wrph2->lot
             replace date_per with wrph2->date_per
             replace prix_vente with wrph2->prix_vente
             replace shp with wrph2->shp
             replace quant_stoc with wrph2->quant_stoc
             replace p_vent_pub with prix_vente+shp
             exit
          endif
          skip
        enddo
          select 3
          skip
        enddo
        select 1
        set order to 1
        seek cdc
         replace stock_reel with qtst
        set order to 2
       select 3
   keyboard chr(32)
   return 0
   case  lastkey()=27
   keyboard chr(32)
   return 0
   otherwise
   return 1
endcase

procedure tota_rea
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
set key 28 to tota_rea
keyboard chr(32)
return
