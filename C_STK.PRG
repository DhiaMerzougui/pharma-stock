
set date french
set escape on
set century on
set confirm on
set safety off
set cursor on
restore from journee.sps additive
couleur2='w+/b,gr+/g,b+/b,gr+/b'
couleur22='w+/g,w+/r,B+/b,gr+/b'
setcolor(couleur2)
nb_champ=0
rep=''
if nb_champ=0
   public exe[10]
   e=1
   i=1
   rep_edit=dirname()
   bb=dirname()
   exe[i]='ENCOURS'
   exer=''
   i=2
   do while e<=10
      rep='EXER'+str((year(djr)-e),4,0)
      if dirchange('&rep')#-3
         if file ("ph2.dbf")
            exe[i]=rep
            i=i+1
         endif
      endif
      dirchange('&bb')
      e=e+1
   enddo
   @ 3,00 to 4+i,39
   rep=''
   v=achoice(4,01,6+i,38,exe,0,'rell2',0,0,0)
   rp=trim(rep)
clear
   do case
      case rp=' '
      dirchange('&bb')
      return
   case rp='ENCOURS'
      dirchange('&bb')
      exer='EN COURS'
   otherwise
      exer=substr(rep,5,4)
   endcase
endif
clear
set color to w+/v
@ 12,16 clear to 14,55
@ 12,16 to 15,55
@ 13,17 say ' Patience Recherche en cours  '

setcolor(couleur2)
close data
select 1
lm=0
use ph1 index ph1_c,ph1_n
public cdc,c_cla
copy stru to wr_ph1
select 8
use wr_ph1
index on code to wr_ph1
select 2
dirchange('&rep')
use vente
go top
do while .not. eof()
   if nature='1'
      cc=code
      select 8
      seek cc
      if eof()
         append blank
         replace code with cc
         set relation to cc into ph1
         replace nom_comm with ph1->nom_comm
         replace stock_reel with ph1->stock_reel
         replace classe with ph1->classe
      endif
      select 2
   endif
   skip
enddo
close data
dirchange('&bb')
select 8
use wr_ph1
go top
select 9
use therap index therap
copy stru to wr_th
select 2
use wr_th
index on cod0 to wr_th
select 8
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
      select 8
   endif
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
keyboard chr(32)
las=0
public qtacht
select 7
use ph2 index ph2_trans,ph2_cd
set order to 1
select 5
use ph3
index on code to ph3
select 4
use ph3_f
index on trans_ph2 to ph3_ff
select 2

if rp='ENCOURS'
fich='vente'
else
fich=trim(bb)+'\'+trim(rep)+'\vente'
endif
use &fich   &&&VENTE
index on code to VT_cd
select 12
use ph5
index on code to ph5
select 1
use wr_ph1
index on nom_comm to wph1_n
index on code to wph1_c
use wr_ph1 index wph1_c,wph1_n
set order to 2
@ 1,0 to 23,32
@ 16,34 to 16,78
*@ 22,0 say 'Ã'
@ 01,33  TO 23,79
@ 03,34  TO 03,78
@ 0,19 SAY " CONSULTAION VENTE MEDICAMENT "
setcolor(couleur22)
@ 24,22 say "TAB/Recherche Par Classes Pharmaco-therapeutiques"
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
   dbedit(2,1,22,31,tab,'q17',0,nm,0,'³')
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
function q17
parameters ch,lc
@ 2,34 say 'STOCK REEL :'+ltrim(str(stock_reel,10,0))+' '+ltrim(nom_comm)
@ 4,34 clear to 15,78
do case
   case lastkey()=9
   do thp
   select 1
   *******************
   if lastkey()=9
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
      if nature='1'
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
            seek vente->num_trans
            do while .not. eof() .and. num_trans=vente->num_trans
                  if code=vente->code .and. p_vent_pub=vente->prix
                     select 3
                     replace fourniss with ph2->fourniss
                     replace prix_achat with ph2->prix_achat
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
   dbedit(4,35,15,78,tb,'qh18',td,tc,sep,'³')
   select 1
   set order to 2
   keyboard chr(32)
   return 2
endcase
function qh18
parameters ch,lc
l1=row()
cc=col()
@ 17,34 clear to 21,78
set relation to num_trans into ph2
frns=ph2->fourniss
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
procedure  thp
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
   dbedit(4,1,22,31,dci,'c9thp',0,dc,0,'³')
   if lastkey()=9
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
do vtil
*set filter to stock_reel>0
keyboard ''
*estore screen from mc18
return
function c9thp (MAT2,famm,class, name3 ,mess4)
*parameters ch,lc
set cursor on
ls=0
l1=row()
c1=col()
@ 1,49 say space(14)
@ 1,49 say substr(car,1,14)
set order to 2
DO CASE
   CASE lastkey()=9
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
   @ 1,49 say space(14)
   @ 1,49 say substr(car,1,14)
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
procedure vtil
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

function rell2
parameters mo,ch,fe
set cursor on
eta=0
do case
   case lastkey()=13
   rep=substr(exe[ch],1,8)
   re=ch
   return 0
   case lastkey()=27
   rep=''
   las=27
   re=ch
   return 0
   otherwise
   return 2
endcase
