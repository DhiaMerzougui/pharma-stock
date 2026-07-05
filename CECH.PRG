
set safety off
set talk off
set date french
set key 28 to
set safety off
close data
vgapalette("g",30,01,10)
vgapalette("r",15,32,10)
vgapalette("b",01,01,15)
vgapalette("l",41,01,15)
vgapalette("k",60,57,30)
vgapalette("w",11,63,31)
keyboard chr(32)
public eta,pharm
eta=0
las=0
nv2=1
couleur6='r+*/b,r+*/b+,b+/b,r+/b'
couleur5='w+/b,w+/b+,b+/b,r+/b'
**couleur2='w+/b,g/b+,g+/b,gr+/b'
couleur44='w/bg,w+/rg,b+/b,gr+/b'
couleur2='w+/b,gr+/b+,b+/b,gr+/b'
couleur22='w+/b+,gr+/b,b+/b,gr+/b'
*couleur22='w+/l,r+/l+,gb/l,g/l'
couleur3='w+/b,gr+/rb,b+/b,gr+/b'
couleur33='w+/bg,gr+/bg,b+/b,gr+/b'
*couleur22='w+/b,r/b+,b+/b,gr+/b'
couleur7='w+/r,r/b+,g+/b,gr+/b'
couleur9='r+*/b,g/b+,b+/b,gr+/b'
couleur8='w+/b,r/b+,b+/b,gr+/b'
setcolor(couleur2)
date=''
public las,cpt,dtf,nt,date
public rst
rst=0
nfont := getfont()
STORE "" TO ECR,ECR1
las=0
SET COLOR TO gr+/b+
clear
@ 3,0 to 24,32
@ 20,1 to 20,31
@ 18,34 to 18,78
*@ 22,0 say 'Ã'
@ 05,33  TO 24,79
@ 0,18 SAY " CONSULTATION DES ECHANGES INTER OFFICINES "
select 11
use cos2
index on num_trans to cos2trs
select 10
use ph9
index on code to ph9
select 3
use ph3_f
index on fourniss to ph3_ff
select 2
use ph2 index ph2_trans
select 5
use vente index vente_trs
select 6
use wr_ech1
zap
select 7
use wr_ech2
zap
save screen to ecval
set cursor on
*setcolor(couleur44)
select 13
use cos00 index cos_c
select 12
use ph3 index ph3
set filter to nature='03'
public nt[1]
nt[1]='RAISON'
go top
keyboard(chr(32))
@ 3,49 to 16,71
setcolor(couleur22)
dbedit(4,50,15,70,nt,0,0,0,0,0)
if lastkey()=13
   cdfrs=code
   nmld=raison
endif
*medc=adresse
rms=0
rest screen from ecval
if lastkey()=27
   couleur2='w+/b,gr+/b+,b+/b,gr+/b'
   couleur22='w+/g,gr+/g,b+/b,gr+/b'
   close data
   return
endif
pharm=trim(raison)
select 3
seek cdfrs
nb=1
setcolor(couleur22)
   @ 1,25 say 'DU:              AU:'
         store date() to dtd,dtf
         SET CURSOR On
clear typeahead
         @ 1,31 get dtd
         @ 1,45 get dtf
         read

do while .not. eof() .and. fourniss=cdfrs
if ctod(date)>=dtd .and. ctod(date)<=dtf
   select 6
   append blank
   replace trans with if(ph3_f->mode='01',ph3_f->trans_ph2,ph3_f->trans_cos2)
   replace date with ph3_f->date
   replace total with if(ph3_f->mont_pp>0,ph3_f->mont_pp+ph3_f->mont_shp,ph3_f->montant)
   replace nature with ph3_f->mode
endif
   select 3
   skip
enddo
select 10
seek cdfrs
nb=1
do while .not. eof() .and. code=cdfrs
if ctod(date)>=dtd .and. ctod(date)<=dtf
   if nature='07'
      select 7
      append blank
      replace trans with ph9->trans
      replace date with ph9->date
      replace total with ph9->montant_D
endif
      select 10
   endif
   skip
enddo
close data

select 13
use cos00 index cos_c
select 11
use cos2 index cos2trs
store 0 to cet,csr
select 7
use ph1 index ph1_c
select 1
use wr_ech1
sum total to cet
select 2
use wr_ech2
sum total to csr
select 3
use ph2 index ph2_trans
select 4
use vente index vente_dt
*index on date to ventedt
public tab[3],cab[3],tb[3]
public cap[2],dab[3]
tab[1]='RECNO()'
tab[2]='DATE'
tab[3]='Total'
CAB[1]='Nø/'
sep='ÂÄÄÄÄÄÄÄÄ'

@ 21,1 say 'TOTAL ECHANGE ENTREE:'+str(cet,12,2)
@ 22,1 say 'TOTAL ECHANGE SORTIE:'+str(csr,12,2)
@ 23,1 say 'SOLDE:'+str((cet-csr),12,2)
do while .t.
   select 1
   * rest screen from sais1
   keyboard(chr(3))
   go top
   niv=1
tb[1]='999'
tb[2]='!!!!!!!!!!'
tb[3]='9 999 999.99'
   *set order to 2
   setcolor(couleur2)
   ecr=savescreen(3,34,19,78)
   save screen to ecrsais
   ccl=40-((len(trim(pharm))+len(identif)+12)/2)
   @ 2,ccl say trim(pharm)+'úúúúúúúúúúú>'+identif
   dbedit(4,1,19,31,tab,'s17',tb,cab,sep,'³')
   if lastkey()=27  .or. lastkey()=13
      if lastkey()=13
         cdc=code
      else
         cdc=0
         couleur2='w+/b,gr+/b+,b+/b,gr+/b'
         couleur22='w+/g,gr+/g,b+/b,gr+/b'
         close data
         clear
         return
      endif
      set color to b/n,b/w
   elseif lastkey()=-1
      niv=2
      select 2
       go top
      cab[1]='RECNO()'
      cab[2]='DATE'
      cab[3]='Total'
sep='ÂÄÄÄÄÄÄÄÄ'
tb[1]='999'
tb[2]='!!!!!!!!!!'
tb[3]='9 999 999.99'
      go top
      keyboard(chr(19))
      *save screen to ecran1
    ccl=40-((len(trim(pharm))+len(identif)+12)/2)
      @ 2,ccl say identif+'úúúúúúúúúúú>'+trim(pharm)
      setcolor(couleur3)
      @ 6,35 clear to 17,78
      dbedit(4,1,19,31,cab,'s15',tb,cab,sep,'³')
      if lastkey()=27
         cdc=0
         couleur2='w+/b,gr+/b+,b+/b,gr+/b'
         couleur22='w+/g,gr+/g,b+/b,gr+/b'
         close data
         clear
         return
      endif
   endif
enddo
**********
function s17
parameters ch,lc
if lastkey()=32
   return 1
elseif lastkey()=27
   return 0
elseif lastkey()=-1
   return 0
endif
if cet=0
   return 1
endif
cdc=trans
select 5
use wrph2n
zap
if wr_ech1->nature='01'

select 3
seek cdc
elseif wr_ech1->nature='02'
select 11
seek cdc
 endif
do while cdc=num_trans .and. .not. eof()
   rc=recno()
   select 5
   append blank
   if wr_ech1->nature='01'
   replace code with ph2->code
   set relation to code into ph1
   replace nom with ph1->nom_comm
   replace lot with ph2->lot
   replace date_per with ph2->date_per
   replace quantite with ph2->quantite
   replace quant_stoc with ph2->quant_stoc
   replace p_vent_pub with ph2->p_vent_pub
   replace num_trans with ph2->num_trans
   replace shp with ph2->shp
   select 3
   elseif wr_ech1->nature='02'
   replace code with cos2->code
   set relation to code into cos00
   replace nom with cos00->nom_comm
   replace lot with cos2->lot
   replace date_per with cos2->date_per
   replace quantite with cos2->quantite
   replace quant_stoc with cos2->quant_stoc
   replace p_vent_pub with cos2->prix_vente
   replace num_trans with cos2->num_trans
   *replace shp with ph2->shp
   select 11
   endif
   skip
enddo
select 5
public tb[3] ,tc[3]
tb[1] ="substr(NOM,1,22)"
tb[2] ="QUANTITE"
tb[3] ="P_VENT_PUB"
*keyboard chr(18)+chr(3)
go top
eta=0
dbedit(6,35,17,78,tb,'s18',0,0,0,'³')
select 1
keyboard(chr(32))
return 2

function s15
parameters ch,lc
if lastkey()=32
   return 1
elseif lastkey()=27
   return 0
elseif lastkey()=-1
   return 0
endif
cdc=trans
dt=date
select 4
seek dt
select 5
use wrph2n
zap
select 4
do while .not. eof() .and. date=dt
   if trans=cdc
      rc=recno()
      select 5
      append blank
      if vente->nature='1'
         set relation to vente->code into ph1
         replace nom with ph1->nom_comm
         set relation to cdc into ph2
         replace lot with ph2->lot
         replace date_per with ph2->date_per
      elseif vente->nature='2'
         set relation to vente->code into cos00
         replace nom with cos00->nom_comm
         set relation to cdc into ph2
         replace lot with cos2->lot
         replace date_per with cos2->date_per
      endif
        replace code with vente->code
        replace quantite with vente->quantite
        replace p_vent_pub with vente->prix
        replace num_trans with vente->trans
      * replace shp with ph2->shp
      select 4

   endif
   skip
enddo
select 5
public tb[3] ,tc[3]
tb[1] ="substr(NOM,1,22)"
tb[2] ="QUANTITE"
tb[3] ="P_VENT_PUB"
*keyboard chr(18)+chr(3)
go top
dbedit(6,35,17,78,tb,'s18',0,0,0,'³')
select 2
keyboard(chr(32))
return 2
function s18
parameters ch,lc
*keyboard(chr(32))
@ 19,34 clear to 23,78
@ 19,34 say 'LOT:'+LOT
@ 20,34 say 'PRIXT_VENTE:'+str(PRIx_vente,8,2)
@ 21,34 say 'SHP:'+str(SHP,4,2)
@ 22,34 say 'QUANT_STOC:'+str(quant_stoc,8,0)
@ 23,34 say  NOM
set cursor on
if lastkey()=4
    eta=1
   return 1
elseif lastkey()=27
    eta=0
endif
if eta=0
   return 0
endif
