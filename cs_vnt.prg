
set date french
set escape on
set century on
set confirm on
set safety off
set cursor on
couleur2='w+/b,gr+/g,b+/b,gr+/b'
couleur22='w+/g,w+/r,B+/b,gr+/b'
setcolor(couleur2)
clear
set color to w+/v
@ 12,16 clear to 14,55
@ 12,16 to 15,55
@ 13,17 say ' Patience Recherche en cours  '

setcolor(couleur2)
close data
select 1
lm=0
public cdc,c_cla
close data
****************************************
keyboard chr(32)
las=0
public qtacht
select 7
use cos2 index cos_trans,cos_cd
set order to 1
select 5
use ph3
index on code to ph3
select 4
use ph3_f
index on trans_cos2 to ph3_cs
select 2
use VENTE
index on code to VT_cd
select 12
use ph5
index on code to ph5
select 1
use cos00 index cos_c,cos_n
set order to 2
@ 1,0 to 23,32
@ 16,34 to 16,78
*@ 22,0 say 'Ã'
@ 01,33  TO 23,79
@ 03,34  TO 03,78
@ 0,19 SAY " CONSULTAION VENTE COSMETIQUE & ACCESSOIRE "
setcolor(couleur2)
go top
public tab[2],cab[3],nm[3]
public dab[3],cap[2]
public tt[2],cc[2]
tab[1]='NOM_COMM'
nm[1]='S P E C I A L I T E '
keyboard chr(32)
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
   dbedit(2,1,22,31,tab,'q7',0,nm,0,'³')
   if lastkey()=27  &&.or. lastkey()=13
      if lastkey()=13
         cdc=code
      else
         cdc=0
      endif
      close data
      return
   endif
enddo
**********
function q7
parameters ch,lc
@ 2,34 say 'STOCK REEL :'+ltrim(str(stock_reel,10,0))+' '+ltrim(nom_comm)
@ 4,34 clear to 15,78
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
   set cursor on
   store date() to d_deb,d_fin
   @ 1,40 say 'Du:' get d_deb
   @ 1,55 say 'Au:' get d_fin
   read
   cdc=code
   select 2
   seek cdc
   select 3
   use wrph2
   zap
   select 2
   qtt=0
   fic=1
   do while cdc=code .and. .not. eof()
      if nature='2'
         if  ctod(date)>=d_deb .and. ctod(date)<=d_fin
            rc=recno()
            et=substr(etat,1,1)
            select 3
            append blank
            replace dci with vente->trans
            replace code with vente->code
            replace lot with vente->lot
            replace date_per with vente->date
            replace prix_vente with vente->prix
            replace nt with vente->mode_sort
            if et='R'
               replace QUANT_stoc with (vente->quantite)*-1
               qtt=qtt-vente->quantite
            else
               replace QUANT_stoc with (vente->quantite)
               qtt=qtt+vente->quantite
            endif
            replace num_trans with vente->num_trans
            select 7
             set order to 1
            seek vente->num_trans
            do while .not. eof() .and. num_trans=vente->num_trans
                  if code=vente->code .and. prix_vente=vente->prix
                     select 3
                     replace fourniss with cos2->fourniss
                     replace prix_achat with cos2->prix_achat
                     exit
                  endif
                  skip
             enddo
            select 2
         endif
      endif
      skip
      if eof() .and. fic=1
         select 12
         go top
         fic=2
      endif
   enddo
   qtacht=0
   select 7
   set order to 2
   seek cdc
   do while .not. eof() .and. code=cdc
      set relation to num_trans into ph3_f
      if  ctod(ph3_f->date)>=d_deb .and. ctod(ph3_f->date)<=d_fin
         qtacht=qtacht+quantite
      endif
      skip
   enddo
   set order to 2
   select 3
   go top
   sum quant_stoc*prix_vente to pvt
   sum quant_stoc*prix_achat to pac
   public tb[7] ,tc[7],td[7]
   tb[1] ="DATE_PER"
   tb[2] ="QUANT_STOC"
   tb[3] ="PRIX_vente"
   tb[4] ="LOT"
   tb[5] ="dci"
   tb[6] ="nt"
   tb[7] ="DATE_PER"
   tc[5] ="TRANS"
   tc[1] ="DATE"
   tc[2] ="QT"
   tc[3] ="VENTE"
   tc[6] ="Srt"
   sep='ÂÄÄÄÄÄÄÄÄ'
   go top
   td[1]='!!!!!!!!!!'
   td[2]= '9999'
   td[3]= '99999.99'
   td[4]='!!!!!!!!!!'
   td[7]='!!!!!!!!!!'
   td[5]='9999'
   dbedit(4,35,15,78,tb,'qh8',td,tc,sep,'³')
   select 1
   set order to 2
   keyboard chr(32)
   return 2
endcase
function qh8
parameters ch,lc
l1=row()
cc=col()
@ 17,34 clear to 21,78
set relation to num_trans into cos2
frns=cos2->fourniss
@ 17,34 say 'Quant.Vendu:'+space(8)
@ 17,55 say 'Quant.Achet‚e:'+space(8)
@ 17,47 say ltrim(str(qtt,8,0))
@ 17,70 say ltrim(str(qtacht,8,0))
set relation to fourniss into ph3
@ 18,34 say 'Fournisseur:'+substr(ph3->raison,1,25)
set relation to num_trans into ph3_f
@ 19,34 say 'Facture:'+(ph3_f->NFACT)
@ 19,54 say 'Du:'+ph3_f->date
set relation to
@ 20,34 say 'Prix Achat:'+space(10)
@ 20,45 say prix_achat  pict '999 999.99'
@ 21,34 say 'Montant Global des Ventes:'
@ 21,63 say pvt  pict '9 999 999.99'
@ 22,34 say 'Montant Global des achats:'
@ 22,63 say pac  pict '9 999 999.99'
set cursor on
l2=lc
do case
   case  lastkey()=27 &&.or. lastkey()=19
   return 0
   otherwise
   return 1
endcase
