set date french
set escape on
set century on
set confirm on
set safety off
set cursor on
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
use cos2
index on code to cos2_c
select 5
use ph3
index on code to ph3
select 4
use ph3_f
index on trans_cos2 to ph3_ff
select 1

use cos00 index cos_c,cos_n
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
   dbedit(4,1,23,31,tab,'q27',0,0,0,'³')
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
function q27
parameters ch,lc
@ 4,34 say 'STOCK REEL :'+ltrim(str(stock_reel,10,0))+' '+ltrim(nom_comm)
@ 6,35 clear to 17,78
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
   use wr_inv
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
      replace code with cos2->code
      replace lot with cos2->lot
      replace date_per with cos2->date_per
      replace prix_vente with cos2->prix_vente
      replace prix_achat with cos2->prix_achat
      replace QUANT_stoc with cos2->quant_stoc
      replace QUANTite with cos2->quantite
      replace fourniss with cos2->fourniss
      replace num_trans with cos2->num_trans
      qtt=qtt+quantite
      select 7
      endif
      skip
   enddo
   select 3
   public tb[5] ,tc[5]
   tb[1] ="DATE_PER"
   tb[2] ="QUANTITE"
   tb[3] ="PRIX_achat"
   tb[4] ="LOT"
  *ýb[5] ="DATE_PER"
  *tc[1] ="DATE"
   tc[2] ="QUANTITE"
   tc[3] ="P_ACHAT"
   go top
   dbedit(6,35,17,78,tb,'qh28',0,tc,0,'³')
   select 1
   set order to 2
   keyboard chr(32)
   return 2
endcase
function qh28
parameters ch,lc
l1=row()
cc=col()

@ 19,34 clear to 23,78
set relation to fourniss into ph3
@ 19,34 say 'QUANTITE '+ ltrim(str(QTT,10,0))
@ 20,34 say 'FOURNISSEUR:'+substr(ph3->raison,1,25)
set relation to num_trans into ph3_f
@ 21,34 say 'FACTURE:'+(ph3_f->NFACT)
@ 21,54 say 'DU:'+ph3_f->date
set relation to
@ 22,34 say 'VENTE:'+space(10)
@ 22,41 say pRIX_VENTE pict '99 999.99'
set cursor on
l2=lc
do case
   case  lastkey()=27 .or. lastkey()=19
           return 0
   otherwise
   return 1
endcase

