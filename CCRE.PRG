
close data
set century on
set date french
vgapalette("g",30,01,10)
vgapalette("r",15,32,10)
vgapalette("b",01,01,15)
vgapalette("l",41,01,15)
vgapalette("k",60,57,30)
vgapalette("w",11,63,31)
keyboard chr(32)
las=0
nv2=1
couleur66='w+/r,gr+/g,b+/b,gr+/b'
couleur6='r+*/b,r+*/b+,b+/b,r+/b'
couleur5='w+/b,w+/b+,b+/b,r+/b'
**couleur2='w+/b,g/b+,g+/b,gr+/b'
couleur44='w/rg,w+/rg,b+/b,gr+/b'
couleur2='w+/b,gr+/b+,b+/b,gr+/b'
couleur22='w+/b+,gr+/b,b+/b,gr+/b'
*couleur22='w+/l,r+/l+,gb/l,g/l'
couleur3='w+/rb,gr+/rb,b+/b,gr+/b'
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
@ 2,0 to 17,32
@ 18,0 to 24,79
* 18,34 to 18,78
*@ 22,0 say 'Ã'
@ 05,33  TO 17,79
@ 0,15 SAY "CONSULTATION DES CREDIT "

setcolor(couleur22)
   @ 0,40 say 'DU:            AU:'
         store date() to dtd,dtf
         SET CURSOR On
clear typeahead
         @ 0,44 get dtd
         @ 0,59 get dtf
         read
select 10
use ph9
index on code to ph9
select 8
use prp0
index on code to prp0_c
select 2
use ph2 index  ph2_trans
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
*medc=adresse
rms=0
rest screen from ecval
if lastkey()=27
   couleur2='w+/b,gr+/b+,b+/b,gr+/b'
   couleur22='w+/g,gr+/g,b+/b,gr+/b'
   close data
   return
endif
close data
select 1
use wr_ech1
select 2
use wr_ech2
do while .t.
   select 12
   use ph3
   index on raison to ph3_n
   set filter to nature='02'
   public nt[1]
   nt[1]='RAISON'
   select 12
   go top
   @ 5,49 to 17,71
   keyboard chr(200)
   var=''
   setcolor(couleur22)
   dbedit(6,50,16,70,nt,'ffc',0,0,0,0)
   if lastkey()=13
SET COLOR TO gr+/b+
@ 05,33  TO 17,79
      select 1
      use wr_ech1
      zap
      select 2
      use wr_ech2
      zap
      select 12
      cdfrs=code
      nmld=raison
   elseif lastkey()=27
               cdc=0
              couleur2='w+/b,gr+/b+,b+/b,gr+/b'
             couleur22='w+/g,gr+/g,b+/b,gr+/b'
            close data
             clear
             return
   endif
   @ 1,2 say space(30)
   @ 1,2 say trim(raison)
   select 10
   use ph9 index ph9
   seek cdfrs
   nb=1
   tcsr=0
   tcrecli=0
   ttcrecli=0
   ttrmbcli=0
   do while .not. eof() .and. code=cdfrs
      if nature='02'
        if ctod(date)>=dtd .and. ctod(date)<=dtf  .or. ctod(date_reg)>=dtd .and. ctod(date_reg)<=dtf
         select 1
         append blank
         replace trans with ph9->trans
         replace date with if(ph9->montant_d>0,ph9->date,ph9->date_reg)
         replace total with if(ph9->montant_d>0,ph9->montant_d,(ph9->montant_c*-1))

         if ph9->montant_d>0 .and. ph9->montant_c>0
            append blank
            replace trans with ph9->trans
            replace date with if(ph9->montant_d>0,ph9->date,ph9->date_reg)
            replace total with ph9->montant_c*-1
         endif
         select 10
         tcsr=tcsr+montant_c
         endif
         tcrecli=tcrecli+(montant_d-montant_c)
      endif

         ttcrecli=ttcrecli+montant_d
         ttrmbcli=ttrmbcli+montant_c

      skip
   enddo
   select 10
   cre_pass=0
   cre_cli=0
   go top
   do while .not. eof()
      if nature='02'
         if code=space(4)
            cre_pass=cre_pass+(montant_d-montant_c)
         else
            cre_cli=cre_cli+(montant_d-montant_c)
         endif
      endif
      skip
   enddo

   select 10
   cre_cli_per=0
   pai_cli_per=0
   go top
   do while .not. eof()
      if nature='02'  .and. ctod(date)>=dtd .and. ctod(date)<=dtf
            cre_cli_per=cre_cli_per+(montant_d)
      endif
      if nature='02'  .and. ctod(date_reg)>=dtd .and. ctod(date_reg)<=dtf
            pai_cli_per=pai_cli_per+(montant_c)
      endif
      skip
   enddo


   select 8
   use prp0 index prp0_c
   select 13
   use cos00 index cos_c
   select 11
   use cos2 index  cos_trans
   store 0 to cet,csr
   select 7
   use ph1 index ph1_c
   select 1
   use wr_ech1
   sum total to cet for total>0
   select 3
   use ph2 index  ph2_trans
   select 4
   use vente index vente_dt
   public tab[3],cab[3]
   public cap[2],dab[3]
   tab[1]='RECNO()'
   tab[2]='DATE'
   tab[3]='Total'
   cap[1]='ORDRE'
   sep='ÂÄÄÄÄÄÄÄÄ'
   cab[1]='9999'
   cab[2]='!!!!!!!!!!'
   cab[3]='9 999 999.99'
   @ 21,1 say 'T.CREDIT CLIENT :'
   @ 22,1 say 'T.PAIEMENT CLIENT :'
   @ 19,1 say 'T.CREDIT PERIODE :'
   @ 20,1 say 'T.PAIEMENT PERIODE:'

   @ 21,38 say 'T.CREDIT CLIENT DE PASSAGE :'
   @ 22,38 say 'T.CREDIT CLIENTELE:'

   @ 23,38 say 'T.CREDIT :'

   @ 19,38 say 'T.CREDIT PERIODE:'
   @ 20,38 say 'T.PAIEMENT PERIODE:'

   @ 21,64 say cre_pass pict '99 999 999.99'
   @ 22,65 say cre_cli pict '99 999 999.99'

   @ 23,65 say cre_cli+cre_pass pict '99 999 999.99'

   @ 19,64 say cre_cli_per pict '99 999 999.99'
   @ 20,64 say pai_cli_per pict '99 999 999.99'


   @ 19,20 say cet pict '99 999 999.99'
   @ 20,20 say tcsr pict '99 999 999.99'
   @ 21,20 say ttcrecli pict '99 999 999.99'
   @ 22,20 say ttrmbcli pict '99 999 999.99'
   RST=tcrecli &&cet-tcsr

   @ 23,1 say 'RESTE A PAYER :'
   @ 23,20 say rst pict '99 999 999.99'
   do while .t.
      select 1
      * rest screen from sais1
      keyboard(chr(3))
      go top
      niv=1
      *set order to 2
      setcolor(couleur2)
      ecr=savescreen(3,34,19,78)
      save screen to ecrsais
      dbedit(3,1,16,31,tab,'s177',cab,cap,sep,'³')
      if lastkey()=27  .or. lastkey()=13
         if lastkey()=13
            cdc=code
         else
            *  cdc=0
            * couleur2='w+/b,gr+/b+,b+/b,gr+/b'
            *couleur22='w+/g,gr+/g,b+/b,gr+/b'
            *lose data
            *clear
            exit
         endif
         set color to b/n,b/w
      endif
   enddo
enddo
**********
function s177
parameters ch,lc
if lastkey()=32
   return 1
elseif lastkey()=27
   return 0
elseif lastkey()=-1
   return 0
endif
if total<0
   @ 16,37 say 'R E G L E M E N T '
else
   * 21,40 say '                  '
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
      elseif vente->nature='3'
         set relation to vente->code into prp0
         replace nom with prp0->nom_comm
      endif
      replace code with vente->code
      replace quantite with vente->quantite
      replace p_vent_pub with vente->prix
      replace num_trans with vente->trans
      select 4
   endif
   skip
enddo
select 5
public tb[3] ,tc[3],nm[3]
nm[1] ="L I B E L L E   "
nm[2] ="QUANT"
nm[3] ="PRIX"
tb[1] ="substr(NOM,1,25)"
tb[2] ="QUANTITE"
tb[3] ="P_VENT_PUB"
      tc[2]='99999'
      tc[3]='999 999.99'
*eyboard chr(18)+chr(3)
go top

dbedit(6,35,16,78,tb,'s188',tc,nm,sep,'³')
select 1
do  case
case lastkey()=9
select 5
go top
dbedit(6,35,17,78,tb,'s88',0,0,sep,'³')
select 1
keyboard chr(32)
otherwise
keyboard(chr(32))
return 2
endcase
function s88
parameters ch,lc
do case
case lastkey()=27
keyboard chr(32)
return 0
otherwise
return 1
endcase
function s188
parameters ch,lc
*eyboard(chr(32))
return 0
function ffc
DO CASE
CASE lastkey()=27
keyboard chr(27)
return 0
CASE lastkey()=13
keyboard(code)
return 0
CASE (lastkey()>64 .and. lastkey()<91)  .or. lastkey()=45 .or. (lastkey()>96 .and. lastkey()<123)
var1=var
var=var+ltrim(UPPER(chr(lastkey())))
seek ltrim(var)
if eof()
   keyboard chr(4)
   keyboard(chr(32))
   tone(246.90)
   tone(246.60)
   tone(246.200)
   var=''
else
   keyboard(chr(32))
endif
return 1
otherwise
return 1
endcase
