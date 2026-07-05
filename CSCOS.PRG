set date french
set escape on
set century on
set confirm on
set safety off
use pharm.hlp
locate for code='REA_M '
aide=texte

set key 28 to tota_ra
close data
vgapalette("l",07,30,20)
vgapalette("b",07,01,20)
keyboard chr(32)
las=0
SET COLOR TO   &&r/b
couleur6='r+*/b,r+*/b+,r/b,r+/b'
couleur5='w+/b,g+/gr+,g/b,r+/b'
couleur2='w+/b,gr+/g,b+/b,gr+/b'
couleur7='w+/r,r/b+,r/b,gr+/b'
couleur9='w+*/rb,r*+/b+,r/b,gr+/b'
couleur3='w+/rb,r/b+,r/b,gr+/b'
couleur8='w+/g,r+*/b+,g+/b,r+/b'
setcolor(couleur2)
clear
@ 3,0 to 24,32
@ 18,34 to 18,78
*@ 22,0 say 'Ã'
@ 03,33  TO 24,79
@ 05,34  TO 05,78
@ 0,19 SAY " REAJUSTEMENT DES STOCKS"
@ 1,20 SAY  "C O S M E T I Q U E S"

select 5
use ph3
index on code to ph3
select 4
use ph3_f
index on trans_ph2 to ph3_ff
select 2
use COS2
index on code to COS_cd
use COS2 index COS_cd
copy stru to wr_rcos
select 1
use cos00
index on nom_comm to cos_n
index on code to cos_c
use cos00 index cos_c,cos_n
set order to 2
go top
public tab[2],cab[3]
public dab[3],cap[2]
public tt[2],cc[2]
tab[1]='NOM_COMM'
keyboard chr(32)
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
   dbedit(4,1,23,31,tab,'o17',0,0,0,'³')
   if lastkey()=27  .or. lastkey()=13
      if lastkey()=13
         cdc=code
      else
         cdc=0
      endif
      set color to b/n,b/w
       select 2
      index on prix_vente to cos_prix
close data
        clear
      return
   endif
enddo
**********
function o17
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
   use wr_rcos
   zap
   select 2
   do while cdc=code .and. .not. eof()
       rc=recno()
      select 3
      append blank
      replace code with cos2->code
      replace fourniss with cos2->fourniss
      replace lot with cos2->lot
      replace date_per with cos2->date_per
      replace prix_achat with cos2->prix_achat
      replace prix_vente with cos2->prix_vente
      replace quant_stoc with cos2->quant_stoc
      replace dci with rc
      replace num_trans with cos2->num_trans
      select 2
      skip
   enddo
   select 3
   public tb[5] ,tc[5]
   tb[1] ="LOT"
   tb[2] ="QUANT_STOC"
   tb[3] ="PRIX_VENTE"
   tb[4] ="DATE_PER"
   tc[2] ="QT_STOCK"
   tc[3] ="P_V(-SHP)"
   keyboard chr(18)+chr(3)
   dbedit(6,35,17,78,tb,'o18',0,tc,0,'³')
*  keyboard(chr(19))
*  case lastkey()=19  .or. lastkey()=27
   select 1
   return 2
 * otherwise
 * return 1
endcase
function o18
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
@ 22,34 say 'QUATITE EN STOCK:'+space(10)
@ 22,52 say ltrim(str(QUANT_STOC,10,0))
set cursor on
l2=lc
do case
   case lastkey()=13  .and. lc#2
      if lc=1
         l2=4
      elseif lc=2
         l2=11
      elseif lc=3
         l2=9
      elseif lc=4
          l2=6
      endif
      champ=field(l2)
       vari=&champ
     if l2=6
        vari=ctod(&champ)
      endif
      setcolor(couleur5)
      @ l1,cc  get vari
      read
      replace &champ with if(l2=6,dtoc(vari),vari)
      *replace prix_vente with prix_vente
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
        use cos2 index cos_cd
       seek  ccd
        do while code=ccd
          if str(recno(),4,0)=str(rc1,4,0)
             replace lot with wr_rcos->lot
             replace date_per with wr_rcos->date_per
             replace prix_vente with wr_rcos->prix_vente
             replace quant_stoc with wr_rcos->quant_stoc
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


procedure tota_ra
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
set key 28 to tota_ra
keyboard chr(32)
return
