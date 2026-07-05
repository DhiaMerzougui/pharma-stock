
set safety off
set talk off
set date french
showtime(1,70,.f.,"w+/b",.f.)
set date format to 'dd/mm/yyyy'
store space(1) to djicl,djivnt,djqtdem,djcos,djsig,djpcnat,djvtmed
store 0 to djntb
djr=date()
restore from journee.sps additive
if UPPER(CDOW(Djr))='SATURDAY'
   var='Samedi'
elseif UPPER(CDOW(Djr))='SUNDAY'
   var='Dimanche'
elseif upper(CDOW(Djr))='MONDAY'
   var='Lundi'
elseif upper(CDOW(Djr))='TUESDAY'
   var='Mardi'
elseif upper(CDOW(Djr))='WEDNESDAY'
   var='Mercredi'
elseif upper(CDOW(Djr))='THURSDAY'
   var='Jeudi'
elseif upper(CDOW(Djr))='FRIDAY'
   var='Vendredi'
endif
jrouv=var
public jrouv,l1,c1,djivnt,vttrs,djcos
vl=0
public vl
set safety off
set epoch to 1960
set key 28 to tota
close data
public qtt,equiv,aide,ec_dem,tot1,cl2,tp_tr,mtcr,qtdem,cdfrs
sep1='ÁÄÄÄÄÄÄÄÄ'
adrs=''
equiv=0
ident=.f.
qtdem=if(djqtdem='O',1,0)
public ch,mo,fe,re,nmld,medc,adrs,cd_rb1
public las,cpt,dtf,niv,nove,cd,ident
public couleur22
public cdi
public cod_p,et,mdfac,nv2,c_dci,c_cla,tot
public virg,var
vttrs=space(4)
virg=.f.
mdfac=0
nfont := getfont()
STORE "" TO ECR,ECR1
fontselect(1)
vgapalette("g",30,01,10)
vgapalette("r",15,32,22)
vgapalette("br",25,10,30)
vgapalette("b",01,01,15)
vgapalette("l",41,01,15)
vgapalette("k",60,57,30)
vgapalette("w",11,63,31)
keyboard chr(32)
las=0
nv2=1
couleur11='w+/b,gr+/g,b+/b,gr+/b'
couleur12='g+/b,gr+/g,b+/b,gr+/b'
couleur13='gr+/b,gr+/g,b+/b,gr+/b'
couleur14='r+/b,gr+/g,b+/b,gr+/b'
couleur66='w+/r,gr+/g,b+/b,gr+/b'
couleur6='r+*/b,r+*/b+,b+/b,r+/b'
couleur5='w+/b,r+/b+,b+/b,r+/b'
couleur44='w/rg,w+/rg,b+/b,gr+/b'
couleur1='w+/br,gr+/g,b+/b,gr+/b'
couleur2='w+/b,gr+/g,b+/b,gr+/b'
couleur1='w+/r,gr+/b+,b+/b,gr+/b'
couleur7='w+/r,r/b+,b+/b,gr+/b'
couleur22='w+/g,gr+/g,b+/b,gr+/b'
couleur3='w+/r,gr+/rb,b+/b,gr+/b'
couleur33='w+/bg,gr+/g+,b+/b,gr+/b'
couleur77='w+/w,r/b+,g+/b,gr+/b'
couleur9='r+*/b,g/b+,b+/b,gr+/b'
couleur8='w+/b,r/b+,b+/b,gr+/b'
setcolor(couleur2)
clear
@ 2,0 to 23,32
@ 02,65 to 09,79
@ 21,1 to 21,31
@ 12,64 to 23,69
@ 10,33 to 23,79
@ 24,47 say 'TOTAL ORDONNANCE:'
@ 0,0 SAY '('+trim(identif)+')'
set color to GR+/b
@ 0,37 SAY " V E N T E "
@ 1,(42-int(len(trim(nom_init))/2)) say trim(nom_init)
setcolor(couleur2)
@ 3,35 say 'Recherche Nom:'
@ 5,35 say 'Recherche Prix:'
@ 0,60 say trim(jrouv)+' '+trim(dtoc(djr))
public ram[3]
ram[1]='LOT'
ram[2]='DATE_PER'
ram[3]='PRIX'
close data
select 15
use ph0 index ph0_c,ph0_n
select 16
use therap index therap
if  djntb>2
select 10

use prp0 index prp_c,prp_n
endif

select 5
use PH_tables index ph_tables
declare nov2[25]
l=0
lg=len(trim(autor))
dl=1
do while dl<lg+1
   cd=substr((crypt(autor,'AHLEM')),dl,2)
   select 5
   seek 'D'+cd
   if .not. eof()
      l=l+1
      nov2[l]=CODE+' ' +libelle
   endif
   dl=dl+2
enddo
use
nv2=l
select 11
use wr_tri
index on heure to wrtri
public hh[1]
hh[1]='MONTANT'
select 5

name=trim(netname())
if len(name)=0 .or. len(name)>8
fich_vt='poste.ph5'
else
fich_vt=name+'.ph5'
endif
   if file ("&fich_vt")
      use &fich_vt alias ph5
   else
     use ph5
         copy stru to &fich_vt
         use &fich_vt alias ph5
   endif
select 4
use ph2 index ph2_d_p &&,ph2_cd,ph2_prix,ph2_trans
select 3
use cos00 index cos_c,cos_n
set order to 2
select 6
use cos2 index cos_cd         &&n_cos
   select 9
   use ph_tables index ph_tables
select 1
use ph1 index ph1_n,ph1_c
public tab[2],cab[3],GAB[2]
public dab[3],cap[2]
public tt[2],cc[2]
tab[1]='NOM_COMM'
dab[1]='!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!'
dab[2]= '9999'
dab[3]= '99999.99'
gab[2]='Stock'
cap[1]='DESIGNATION'
cap[2]='QTTE'
tt[1]=''
cab[1]='NOM_COMM'
cab[2]='quantite'
cab[3]='PRIX'
keyboard chr(32)
setcolor(couleur2)
var=''
nb=0
ns=0
test=0
select 2
use pharm.hlp
locate for code='VENTE '
aide=texte
use wr
if .not. eof()
   keyboard(chr(4))
endif
tot=0
@ 11,34 say 'DESIGNATION'
@ 11,65 say 'QTTE PRIX'
@ 12,34 say replicate('Ä',45)
@ 12,64 say 'Â'
@ 12,69 say 'Â'
ec_dem=savescreen(10,33,24,79)
do while .t.
   select 1
   setcolor(couleur2)
   @ 3,35 say 'Recherche Nom:'
   @ 5,35 say 'Recherche Prix:'
   niv=1
   go top
   save screen to ecran1
   gab[1]='   S P E C I A L I T E '
   dbedit(3,1,20,31,tab,'c14',0,gab,0,'³')
   if lastkey()=27
      clear
      exit
   elseif lastkey()=-1
      if  djntb>1
         niv=2
         select 3
         set order to 2
         go top
         keyboard(chr(19))
         setcolor(couleur66)
         gab[1]=' C O S M E T I Q U E '
         if djcos#'O'
            set filter to stock_reel>0
         endif
         go top
         dbedit(3,1,20,31,tab,'c15',0,gab,0,0)
         set filter to
         if lastkey()=27
            select 1
         elseif lastkey()=-1
            if  djntb>2
               niv=3
               select 10
               set order to 2
               keyboard(chr(19))
               setcolor(couleur33)
               gab[1]=' P R E P A R A T I O N '
               go top
               dbedit(3,1,20,31,tab,'c15',0,gab,0,0)
               if lastkey()=27 .or. lastkey()=-1  &&.or. lastkey()=19
                  keyboard(chr(24))
                  select 1
                  go top
               ENDIF
            else
               keyboard(chr(24))
               select 1
               go top
            endif
            go top
         endif
      endif
   endif
enddo
close data
set escape on
showtime()
return
function c14
parameters ch,lc
setcolor(couleur2)
l1=row()
c1=col()
l2=row()
c2=col()
set cursor on
ls=0
@ 3,49 say space(14)
@ 3,49 say substr(var,1,14)
@ 6,35 say if(virg=.f.,'Sans Virgule','Avec Virgule')
@ 7,35 say if(qtdem=1,'Quantite=1','          ')
select 11
go top
l=3
do while .not. eof()
   @ l,66 say montant pict '99 999 999.99'
   l=l+1
   skip
enddo
select 1
set relation to code into ph2
@ 22,1 say 'QUANTITE EN STOCK:'
@ 22,20 say stock_reel  pict '99 999'
@ 22,28 say if(cumm_ent=0,'Ä','*')
DO CASE
   case lastkey()=-11
   ecr=savescreen(08,9,11,68)
   setcolor(couleur66)
   @ 08,9 clear to 11,67
   @ 8,09 to 11,68
   tmm=date()
   @ 09,15 say "La date systeme actuelle est : "+dtoc(date())
   @ 10,15 say 'Entree  La  Nouvelle  date   :' get tmm
   read
   setdate(tmm,.t.)
   keyboard chr(32)
   restscreen(08,09,11,68,ecr)
   setcolor(couleur2)
   return 2
   case lastkey()=-10
   ecr=savescreen(08,9,11,68)
   setcolor(couleur66)
   @ 08,9 clear to 11,67
   @ 8,09 to 11,68
   tmm=time()
   @ 09,15 say "L'heure systeme actuelle est : "+time()
   @ 10,15 say 'Entree  La  Nouvelle  Heure  :' get tmm pict '99:99:99'
   read
   settime(tmm,.t.)
   keyboard chr(32)
   restscreen(08,09,11,68,ecr)
   setcolor(couleur2)
   return 2
   case lastkey()=43
   cl2=1
   tot1=tot
   save screen to ajt1
   select 11
   public cav[1]
   cav[1]='99 999 999.99'
   go top
   keyboard chr(3)
   ak=' '
   aj='Ä'
   if tot1>0
      @ 24,cl2 say '('+ltrim(str(tot1,11,2))+')+='+alltrim(str(tot1,11,2))
      cl2=cl2+len(ltrim(str(tot1,11,2)))+3
   endif
   * l,66 say montant pict '99 999 999.99'
   dbedit(1,66,8,78,hh,'ajt',cav,ak,aj)
   rest screen from ajt1
   select 1
   return 1
   case (lastkey()=-4 .or. lastkey()=42)  .and. djpcnat#'S'
   vl=1
   keyboard chr(4)
   return 0
   case lastkey()=-3
   save screen to pcr1
   select 12
   use ph9
   index on reference to rfph9
   index on code to cdph9
   use ph9 index cdph9,rfph9
   set order to 1
   copy stru to wr_ph9
   select 17
   use wr_ph9
   index on code to wr_ph9
   select 12
   go top
   do while .not. eof()
      if nature='02'
         if code=space(4) .and. len(trim(nom))=0
            select 17
            append blank
            replace type_tier with '**'
            replace nom with substr(trim(ph9->reference),1,25)+' '+ph9->date +' Op:'+ltrim(str(ph9->trans,4,0))
            replace montant with ph9->montant_d-ph9->montant_c
            replace reference with ph9->reference
            replace date with ph9->date
            replace trans with ph9->trans
         else
            cd_cl=code
            select 17
            seek cd_cl
            if eof()
               append blank
               replace code with cd_cl
               replace nom with ph9->nom
               replace reference with ph9->reference
               replace montant with ph9->montant_d-ph9->montant_c
               replace type_tier with '  '
            else
               replace code with cd_cl
               replace nom with ph9->nom
               replace reference with ph9->reference
               replace montant with montant+(ph9->montant_d-ph9->montant_c)
            endif
         endif
         select 12
      endif
      skip
   enddo
   select 17
   delete for montant=0
   pack
   public nt[3],crl[3]
   crl[1]='  '
   nt[1]='TYPE_tier'
   nt[2]='NOM'
   nt[3]='MONTANT'
   index on nom to wr_ph9
   go top
   keyboard(chr(32))
   setcolor(couleur77)
   @ 4,20 clear to 22,73
   setcolor(couleur7)
   @ 3,14 clear to 21,75
   @ 4,14 to 21,75
   @ 3,25 say 'PAIEMENT DES CREDITS EN COURS'
   @ 18,15 to 18,74
   dbedit(5,15,17,74,nt,'pcr',0,crl,0,0)
   setcolor(couleur2)
   rest screen from pcr1
   keyboard chr(32)
   select 17
   use
   select 2
   return 2
   case lastkey()=-5
   cdi=dci
   equiv=1
   keyboard chr(1)
   return 1
   case  lastkey()=-22
   select 1
   set filter to stock_reel>0 .and. cumm_ent=0
   keyboard chr(32)
   return 2
   case  lastkey()=-2 .or. lastkey()=-12
   cd_rb=code
   nm_rb=NOM_COMM
   do inv
   select 2
   use wr
   keyboard chr(32)
   select 1
   return 1
   case  lastkey()=2
   cd_rb=code
   nm_rb=NOM_COMM
   do remb
   select 2
   go top
   ecr=savescreen(10,33,21,79)
   @ 11,34 clear to 22,78
   @ 13,35 to 20,76
   @ 11,34 say 'REMBOURSEMENT CACH (ESPECE) '
   @ 12,37 say Nm_RB
   setcolor(couleur66)
   go bottom
   keyboard chr(18)+chr(03)+chr(03)+chr(06)
   dbedit(14,36,19,75,ram,'rmb')
   setcolor(couleur2)
   do case
      case lastkey()=13
      qt=0
      @ 21,40 say 'QUANTITE A REMBOURSEE:' GET  QT pict '9 999'  valid valqt(qt)
      read
      clear typeahead
      keyboard ''
      if qt>0
         do val_vt
         if lastkey()=13
            nrd=num_trans
            if cod_p='02'
               select 12
               use ph9
               append blank
               replace code with cdfrs
               replace date with dtoc(djr)
               replace nom with nmld
               replace reference with medc
               replace montant_c with (wr->prix)*(qt)
               replace date_reg with dtoc(djr)
               replace trans with nrd
               replace nature with cod_p
               replace type_tier with tp_tr
               use
               setcolor(couleur2)
            endif
            select 4
            use ph2 index ph2_cd
            seek cd_rb
            do while .not. eof() .and. code=cd_rb
               if num_trans=nrd .and. p_vent_pub=wr->prix .and. trim(lot)=trim(wr->lot)
                  replace quant_stoc with quant_stoc+qt
                  replace quant_sort with quant_sort-qt
                  select 1
                  use ph1 index ph1_n,ph1_c
                  set order to 2
                  seek cd_rb
                  replace stock_reel with stock_reel+qt
                  select 5
                  go bottom
                  if eof()
                     transac=0
                  else
                     if trans=0
                        delete
                        pack
                     endif
                     go bottom
                     transac=trans
                  endif
                  select 5
                  append blank
                  replace date_reele with dtoc(date())
                  replace date with dtoc(djr)
                  REPLACE code with wr->code
                  REPLACE dci with wr->dci
                  replace prix with (wr->prix)*(-1)
                  replace quantite with qt
                  replace lot with wr->lot
                  replace time with time()
                  replace num_trans with wr->num_trans
                  replace trans with transac+1
                  replace etat with 'RB'
                  replace mode_sort with cod_p
                  replace nature with wr->nature
                  replace initiat with cd_init
                  vttrs='('+ltrim(str(trans,4,0))+')'
                  dbcommitall()
                  select 2
                  zap
                  exit
               endif
               skip
            enddo
         else
            select 2
            zap
         endif
      else
         select 2
         zap
      endif
      case lastkey()=27
      select 1
      set order to 1
      restscreen(10,33,21,79,ecr)
      keyboard chr(32)
      return 2
   endcase
   select 1
   set order to 1
   restscreen(10,33,21,79,ecr)
   keyboard chr(32)
   return 2
   CASE lastkey()=-2
   mdfac=if(mdfac=0,1,0)
   return 1
   CASE lastkey()=-17
   select 2
   use wr
   zap
   append from wr_st
   keyboard chr(4)
   use wr_st
   zap
   select 2
   use wr
   select 1
   return 2
   CASE lastkey()=-6
   do fich_tec
   keyboard chr(32)
   return 2
   CASE lastkey()=-7
   select 2
   use wr
   copy stru to wr_st
   use wr_st
   append from wr
   use wr
   zap
   restscreen(10,33,24,79,ec_dem)
   vl=2
   keyboard chr(4)
   select 1
   return 2
   CASE lastkey()=8
   lng=len(trim(var))
   var=substr(var,1,lng-1)
   @ 3,49 say space(14)
   @ 3,49 say substr(var,1,14)
   seek var
   keyboard chr(32)
   return 2
   CASE lastkey()=-8 .or. lastkey()=-18
   key_stat=lastkey()
   save screen to sll1
   use ph1 index ph1_n,ph1_c
   set order to 2
   select 4
   use ph2 index ph2_dper
   go top
   store date() to d_deb,d_fin
   @ 7,35 say 'Date de peremption avant '
   @ 8,45 say 'le:' get d_deb
   read
   if lastkey()=27
      keyboard chr(32)
      select 1
      use ph1 index ph1_n,ph1_c
      set order to 1
      return 1
   endif
   declare sel[500]
   declare seb[500]
   t_per=0
   t_per_a=0
   sl=1


   do while .not. eof()
      set relation to code into ph1
      if quant_stoc>0  .and. if(key_stat=-18,ctod(date_per)-ph1->stock_s<=date(),ctod(date_per)<=d_deb)
         sel[sl]=substr(ph1->nom_comm,1,21)+'³'+str(quant_stoc,8,2)+'³' +date_per +'³'+lot+'³'+str(p_vent_pub,8,2)
         t_per=t_per+quant_stoc*p_vent_pub
         t_per_a=t_per_a+quant_stoc*prix_achat
         sl=sl+1
         if sl=499
            exit
         endif
      endif
      skip
   enddo
   select 3
   use cos00 index cos_c,cos_n
   select 6
   go top

   do while .not. eof()
      set relation to code into cos00
      if date_per#'  /  /    '
      if quant_stoc>0  .and. ctod(date_per)<=d_deb
         sel[sl]=substr(cos00->nom_comm,1,21)+'³'+str(quant_stoc,8,2)+'³' +date_per +'³'+lot+'³'+str(prix_vente,8,2)
         t_per=t_per+quant_stoc*prix_vente
         t_per_a=t_per_a+quant_stoc*prix_achat
         sl=sl+1
         if sl=499
            exit
         endif
      endif
      endif
      skip
   enddo


   select 4
   use ph2 index ph2_cd
   setcolor(couleur66)
   if sl>10
      @ 6,08 clear to 20,67
      @ 6,08 to 19,68
   else
      @ 6,08 clear to 9+sl,68
      @ 6,08 to 8+sl,68
   endif
   set color to  gr+/r,gr+/g,b+/b,gr+/b
   if key_stat=-8
      @ 7,14 say 'LISTE DES MEDICAMENTS EN VOIE DE PEREMPTION'
      @ 8,24 say 'AVANT LE:'+dtoc(d_deb)
   elseif key_stat=-18
      @ 7,12 say 'LISTE DES MEDICAMENTS SUSCEPTIBLE A LA PEREMPTION'
      @ 8,24 say 'EN DATE DU :'+dtoc(d_deb)
   endif
   @ 20,10 say 'Total achat:'
   @ 20,24 say t_per_a pict '9 999 999.99'
   @ 20,40 say 'Total vente:'
   @ 20,54 say t_per pict '9 999 999.99'
   setcolor(couleur66)
   vsl=achoice(9,09,17,67,sel,0,'sel2',0,0)
   clear typeahead
   keyboard chr(4)+chr(4)
   vl=2
   rest screen from sll1
   select 1
   use ph1 index ph1_n,ph1_c
   set order to 1
   return 1
   CASE lastkey()=-9
   select 2
   use wr
   zap
   tot=0
   keyboard chr(19)  &&+chr(4)
   restscreen(10,33,23,79,ec_dem)
   @ 24,64 say tot pict '999 999 999.99'
   select 1
   return 2
   CASE lastkey()=07
   var=''
   c11=1
   return 1
   CASE lastkey()=4
   select 2
   go top
   tot =0
   sum all prix*quantite to tot
   @ 24,64 say tot pict '999 999 999.99'
   go bottom
   skip-10
   keyboard chr(3)+chr(3)
   lc=2
   sep='ÂÄÄÄÄÄÄÄÄ'
   setcolor(couleur2)
   if vl=1
      vl=0
      keyboard chr(150)
   endif
   dbedit(11,34,23,78,cab,'alp',dab,cap,sep,'³',sep1)
   keyboard chr(32)
   nb=0
   ns=0
   test=0
   select 2
   do col_der
   return 0
   case lastkey()=-40
   do therap
   select 1
   if lastkey()=-40
      keyboard chr(19)
   else
      keyboard chr(202)
   endif
   return 2
   case lastkey()=1 .or. lastkey()=-41
   do dci
   if lastkey()=-41
      keyboard chr(19)
   else
      select 1
      keyboard chr(201)
   endif
   return 2
   case lastkey()=202
   select 1
   use ph1 index cl_ph1
   do ventil with c_cla
   seek c_cla
   ld=len(c_cla)
   sl=1
   if .not. eof()
      declare sel[300]
      declare seb[300]
      do while classe=c_cla
         if stock_reel>0
            sel[sl]=str(code,4,0)+'³'+substr(ph1->nom_comm,1,30)+'³'+str(stock_reel,8,2)
            sl=sl+1
            if sl=99
               exit
            endif
         endif
         skip
      enddo
      save screen to sll1
      setcolor(couleur22)
      if sl>10
         @ 6,08 clear to 19,67
         @ 6,08 to 19,68
      else
         @ 6,08 clear to 7+sl,67
         @ 6,08 to 7+sl,68
      endif
      vsl=achoice(7,09,17,67,sel,0,'edcl',0,0)
      rest screen from sll1
      setcolor(couleur2)
      if lastkey()=27
         select 1
         use ph1 index ph1_n,ph1_c
         set order to 1
         keyboard chr(19)
         return 1
      else
         select 1
         use ph1 index ph1_n,ph1_c
         set order to 2
         seek cd
         nm=nom_comm
         use ph1 index ph1_n,ph1_c
         seek nm
         keyboard(chr(32))+chr(13)
         return 1
      endif
   endif
   use ph1 index ph1_n,ph1_c
   return 1
   case lastkey()=201
   select 4
   use ph2 index ph2_d_p
   seek c_dci
   if .not. eof()
      declare sel[300]
      declare seb[300]
      select 1
      use ph1 index ph1_n,ph1_c
      set order to 2
      select 4
      sl=1
      set relation to code into ph1
      do while c_dci=dci
         if quant_stoc>0
            *sel[sl]=substr(ph1->nom_comm,1,30)+'³'+str(p_vent_pub,8,2)+'³'+date_per
            sel[sl]=substr(ph1->nom_comm,1,30)+'³'+str(p_vent_pub,8,2)+'³'+str(code,4,0)+'³'+date_per
            seb[sl]=p_vent_pub
            sl=sl+1
         endif
         skip
      enddo
      asort(sel)
      if sl>0
         save screen to sll1
         setcolor(couleur22)
         if sl>10
            @ 6,08 clear to 19,67
            @ 6,08 to 19,68
         else
            @ 6,08 clear to 7+sl,67
            @ 6,08 to 7+sl,68
         endif
         vsl=achoice(7,09,17,65,sel,0,'sel2',0,0)
         setcolor(couleur2)
         rest screen from sll1
         if lastkey()=27
            select 1
            use ph1 index ph1_n,ph1_c
            set order to 1
            keyboard chr(19)
            return 1
         else
            select 1
            use ph1 index ph1_n,ph1_c
            set order to 2
            seek cd
            nm=nom_comm
            use ph1 index ph1_n,ph1_c
            seek nm
            keyboard(chr(32))+chr(13)
            return 1
         endif
      else
         select 1
         use ph1 index ph1_n,ph1_c
         set order to 1
         keyboard chr(43)
         return 1
      endif
   else
      select 1
      set order to 1
      keyboard chr(43)
      return 2
   endif
   CASE lastkey()=13
   if  stock_reel=0
      tone(100,3)
      tone(150,3)
      tone(200,3)
      tone(250,3)
      keyboard chr(32)
      return 1
   endif
   if .not. ident
      if malade  .and. medecin
         save screen to ecval
         setcolor(couleur22)
         @ 08,35 clear to 12,78
         @ 08,35 to 12,78
         nmld=space(25)
         medc=space(25)
         adrs=space(32)
         @ 09,36 say 'Nom Du Malade:' get nmld pict '@!'
         @ 10,36 say 'Adresse:' get adrs pict '@!'
         @ 11,36 say 'Nom Du Medecin:' get medc pict '@!'
         read
         ident=.t.
         rest screen from ecval
         setcolor(couleur2)
      elseif medecin .and. .not. malade
         save screen to ecval
         setcolor(couleur22)
         @ 08,35 clear to 10,78
         @ 08,35 to 10,78
         nmld=space(25)
         medc=space(25)
         @ 09,36 say 'Nom Du Medecin:' get medc pict '@!'
         read
         ident=.t.
         rest screen from ecval
         setcolor(couleur2)
      elseif  malade .and. .not. medecin
         save screen to ecval
         setcolor(couleur22)
         @ 08,35 clear to 11,78
         @ 08,35 to 11,78
         nmld=space(25)
         medc=space(25)
         adrs=space(32)
         @ 09,36 say 'Nom Du Malade :' get nmld pict '@!'
         @ 10,36 say 'Adresse:' get adrs pict '@!'
         read
         ident=.t.
         rest screen from ecval
         setcolor(couleur2)
      endif
   endif
   cdc=code
   select 4
   use ph2 index ph2_cd
   seek cdc
   if eof()
      select 1
      tone(100,3)
      tone(150,3)
      tone(200,3)
      tone(250,3)
      keyboard chr(32)
      return 1
   endif
   ind1=0
   ind0=0
   dt_per=ctod('01/01/2050')
   do while .not. eof() .and. code=cdc
      if quant_stoc>0
         if ctod(date_per)<dt_per
            dt_per=ctod(date_per)
            ind1=ind0
         endif
      endif
      skip
      ind0=ind0+1
   enddo
   go top
   seek cdc
   if ind1>0
      skip+ind1
   endif
   if nb>0
      @ 5,50 say '         '
      select 4
      use ph2 index ph2_cd
      go top
      seek cdc
      ind1=0
      ind0=0
      dt_per=ctod('01/01/2050')
      do while .not. eof() .and. code=cdc
         if p_vent_pub=nb .and. quant_stoc>0
            if ctod(date_per)<dt_per
               dt_per=ctod(date_per)
               ind1=ind0
            endif
         endif
         skip
         ind0=ind0+1
      enddo
      * do while cdc=code
      *   if p_vent_pub=nb .and. quant_stoc>0
      *     exit
      *  endif
      *  skip
      * enddo
      go top
      seek cdc
      if ind1>0
         skip+ind1
      endif
   endif
   if djsig='O'
      if ph1->stock_reel<=ph1->stock_al
         save screen to dtpr
         set color to gr+*/b
         @ 21,35 say 'Produit en voie de rupture de stock'
         setcolor(couleur2)
         wait''
         *keyboard chr(32)
         rest screen from dtpr
      endif
   endif
   if ctod(date_per)<date()+ph1->stock_s
      save screen to dtpr
      set color to r+*/b
      @ 21,35 say 'Date de Peremption Tr‚s Proche'
      @ 22,45 say date_per
      setcolor(couleur2)
      wait''
      *keyboard chr(32)
      rest screen from dtpr
   endif
   if code=cdc
      select 2
      go top
      if djvtmed='O'
         locate for code=ph1->code .and. nature='1'  .and. prix = ph2->p_vent_pub
      else
         locate for code=ph1->code .and. nature='1'
      endif
      if eof()
         if ph2->quant_stoc>0
            append blank
            REPLACE code with ph2->code
            REPLACE dci with ph2->dci
            REPLACE nom_comm with ph1->nom_comm
            replace liste with ph1->recom
            replace prix with ph2->p_vent_pub
            replace num_trans with  ph2->num_trans
            replace quant_stoc with  ph2->quant_stoc
            replace lot with ph2->lot
            replace nature with '1'
            go bottom
            skip-10
            if mdfac=0
               keyboard chr(4)+chr(3)+chr(3)+chr(200)
            else
               keyboard chr(32)
            endif
            lc=2
            sep='ÂÄÄÄÄÄÄÄÄ'
            setcolor(couleur2)
            dbedit(11,34,23,78,cab,'alp',dab,cap,sep,'³',sep1)
            keyboard chr(32)
            select 1
            nb=0
            ns=0
            test=0
            var=''
            @ 3,49 say space(14)
         else
            setcolor(couleur2)
            tone(100,3)
            tone(100,3)
            keyboard chr(32)
         endif
      elseif .not. eof()
         setcolor(couleur2)
         tone(100,3)
         tone(100,3)
         keyboard chr(32)
      endif
   else
      setcolor(couleur2)
      tone(100,3)
      tone(100,3)
      keyboard chr(32)
   endif
   select 1
   return 2
   CASE lastkey()=27
   if niv=2
      niv=1
      keyboard chr(32)
   endif
   return 0
   CASE lastkey()=-1
   return 0
   CASE lastkey()=23
   qtdem=if(qtdem=1,0,1)
   @ 7,35 say if(qtdem=1,'Quantite=1','          ')
   keyboard chr(32)
   return 2
   CASE lastkey()=403
   virg=if(virg=.t.,.f.,.t.)
   @ 6,35 say if(virg=.f.,'Sans Virgule','Avec Virgule')
   keyboard chr(32)
   return 2
   CASE (lastkey()>47 .and. lastkey()<58)
   nb=0
   vr=lastkey()
   keyboard chr(vr)
   if virg
      @ 5,50 get nb pict '99 999.99'
   else
      @ 5,50 get nb pict '9 999 999'
   endif
   read
   if virg=.f.
      nb=nb/100
   endif
   clear typeahead
   select 4
   use ph2 index ph2_prix
   seek nb
   if .not. eof()
      cd=code
      skip
      tstqt=0
      if nb=p_vent_pub
         skip-1
         sl=0
         declare sel[300]
         select 1
         use ph1 index ph1_n,ph1_c
         set order to 2
         select 4
         set relation to code into ph1
         do while nb=p_vent_pub
            if quant_stoc>0
               tstqt=1
               il=1
               do while il<=sl
                  if substr(sel[il],41,4)=str(code,4,0)
                     exit
                  endif
                  il=il+1
               enddo
               if il>sl
                  sl=sl+1
                  *      sel[sl]=str(code,4,0)+'³'+substr(ph1->nom_comm,1,30)+'³'+str(p_vent_pub,8,2)
                  sel[sl]=substr(ph1->nom_comm,1,30)+'³'+str(quant_stoc,8,0)+'³'+str(code,4,0)+'³'+date_per
               endif
            endif
            skip
         enddo
         if tstqt=0
            tone(300,3)
            tone(300,3)
            select 1
            use ph1 index ph1_n,ph1_c
            var=''
            nb=0
            c11=1
            keyboard(chr(32))
            return 1
         endif
         save screen to sll1
         setcolor(couleur22)
         if sl>10
            @ 6,11 clear to 19,67
            @ 6,11 to 19,67
         elseif sl>1
            @ 6,11 clear to 7+sl,67
            @ 6,11 to 7+sl,67
         endif
         asort(sel)
         if sl=1
            nove=substr(sel[1],41,4)
            cd=val(nove)
         elseif sl>1
            vsl=achoice(7,12,18,66,sel,0,'sel2',0,0)
            setcolor(couleur2)
            rest screen from sll1
         endif
      else
         skip-1
         if quant_stoc>0
            cd=code
         else
            tone(300,3)
            tone(300,3)
            select 1
            use ph1 index ph1_n,ph1_c
            var=''
            nb=0
            c11=1
            keyboard(chr(32))
            return 1
         endif
      endif
      select 1
      use ph1 index ph1_n,ph1_c
      set order to 2
      seek cd
      nm=nom_comm
      use ph1 index ph1_n,ph1_c
      seek nm
      if stock_reel>0
         Keyboard(chr(32))+chr(13)
      else
         nb=0
         tone(300,3)
         tone(300,3)
         keyboard chr(32)
         select 1
         go top
      endif
      return 1
   else
      tone(300,3)
      tone(300,3)
      select 1
      use ph1 index ph1_n,ph1_c
      var=''
      nb=0
      c11=1
      keyboard(chr(32))
      return 1
   endif
   CASE (lastkey()>64 .and. lastkey()<91)  .or. lastkey()=45 .or. (lastkey()>96 .and. lastkey()<123)
   if stock_reel=0
      setcolor(couleur22)
   else
      setcolor(couleur2)
   endif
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
   OTHERWISE
   return 1
endCASE
function alp
parameters ch,lc
l1=row()
c1=col()
las=0
if mdfac=1
   return 0
endif
setcolor(couleur2)
@ 24,47 say 'TOTAL ORDONNANCE:'
if vl=2
   vl=0
   clear typeahead
   keyboard chr(19) &&+chr(32)
   @ 11,35 say 'DESIGNATION '
   @ 11,66 say 'QTTE PRIX'
   @ 12,64 to 23,69
   @ 12,34 say replicate('Ä',44)
   lc=1
   return 2
endif
do col_or
do case
   case lastkey()=27
   setcolor(couleur2)
   keyboard(chr(32))
   return 0
   case lastkey()=19 .and. lc=1
   setcolor(couleur2)
   return 0
   case lastkey()=32
   keyboard(chr(32))
   setcolor(couleur66)
   select 1
   return 0
   case lastkey()=-5  .and. nature='1'
   cdc=code
   select 1
   use ph1 index ph1_n,ph1_c
   set order to 2
   seek cdc
   nm=nom_comm
   dc_i=dci
   dcc2=dci_2
   dcc3=dci_3
   ds1=dosage
   ds2=dos_2
   ds3=dos_3
   unt=unite
   unt2=unite_2
   unt3=unite_3
   select 2
   p_v=prix
   select 4
   use ph2 index ph2_d_p
   seek dc_i
   if .not. eof()
      declare let[360]
      declare sel[360]
      declare seb[360]
      declare sec[360]
      declare lec[360]
      select 4
      sl=0
      set relation to code into ph1
      do while dc_i=dci
         if ph1->dosage=ds1 .and. ph1->dci_2=dcc2 .and. ph1->dci_3=dcc3 .and. ph1->unite=unt .and. ph1->stock_reel>0 .and. quant_stoc>0
            sl=sl+1
            sel[sl]=substr(ph1->nom_comm,1,30)+'³'+str(p_vent_pub,8,2)+'³'+str(code,4,0)+'³'+date_per+'³'+str(quant_stoc,8,2)
            seb[sl]=p_vent_pub
            sec[sl]=num_trans
            lec[sl]=quant_stoc
            let[sl]=lot
         endif
         skip
      enddo
      if sl=0  .or. lastkey()=27
         select 1
         use ph1 index ph1_n,ph1_c
         set order to 1
         keyboard chr(19)
         select 2
         return 2
      endif
      save screen to sll1
      setcolor(couleur22)
      if sl>10
         @ 6,08 clear to 19,77
         @ 6,08 to 19,78
      else
         @ 6,08 clear to 7+sl,77
         @ 6,08 to 7+sl,78
      endif
      vsl=achoice(7,09,17,77,sel,0,'sel2',0,0)
      setcolor(couleur2)
      rest screen from sll1
      if lastkey()=27
         select 1
         use ph1 index ph1_n,ph1_c
         set order to 1
         keyboard chr(32)
         select 2
         return 2
      endif
      select 4
      use ph2 index ph2_cd
      seek cd
      p_v=seb[re]
      trs=sec[re]
      cdc=code
      lt=let[re]
      qts=lec[re]
      select 2
      cd11=code
      locate for code=cdc
      if eof()
         go top
         locate for code=cd11
         replace code with cdc
         replace num_trans with trs
         replace prix with p_v
         replace quant_stoc with qts
         replace lot with lt
      else
         replace code with cdc
         replace prix with p_v
         replace num_trans with trs
         replace quant_stoc with qts
         replace lot with lt
      endif
      select 1
      set order to 2
      seek cdc
      nc=nom_comm
      set order to 1
      seek nc
      select 2
      replace nom_comm with nc
      sum all prix*quantite to tot
      @ 24,64 say tot pict '999 999 999.99'
      keyboard ''
      go top
      return 2
   else
      keyboard chr(65)
      select 2
      return 2
   endif
   case (lastkey()=-4 .or. lastkey()=150) .and. tot#0
   ec_val=savescreen(06,17,07+nv2,45)
   setcolor(couleur22)
   @ 08,19 clear to 07+nv2,45
   @ 06,17 to 07+nv2,45
   @ 07,18 clear to 06+nv2,44
   rang=1
   fen=1
   set escape off
   cod_p=''
   var=achoice(7,18,18,44,nov2,0,'ss2',rang,fen)
   setcolor(couleur2)
   restscreen(06,17,07+nv2,45,ec_val)
   if cod_p='02'
      save screen to ecval
      set cursor on
      setcolor(couleur44)
      @ 08,25 clear to 14,78
      @ 12,26 to 12,77
      @ 08,25 to 14,78
      @ 13,26 say 'TAB (Client Passage) Entree (Code Client)'
      cdfrs=space(4)
      nmld=space(25)
      medc=space(30)
      rms=0
      readexit=.t.
      set escape on
      @ 09,26 say 'Code Client:' get cdfrs pict '@!' valid(valmld(cdfrs))
      @ 10,26 say 'Client de passage Ou Reference:' get medc pict '@s20!' valid(valfr(medc))
      read
      select 2
      set escape off
      rms=if(virg=.f.,rms/100,rms)
      rest screen from ecval
      las=lastkey()
   elseif cod_p='07'
      tp_tr='03'
      save screen to ecval
      set cursor on
      setcolor(couleur44)
      select 12
      use ph3 index ph3_n
      set filter to nature='03'
      public nt[1]
      nt[1]='RAISON'
      go top
      keyboard(chr(32))
      @ 3,49 to 16,71
      dbedit(4,50,15,70,nt,0,0,0,0,0)
      if lastkey()=13
         cdfrs=code
         nmld=raison
         medc=space(30)
      endif
      select 2
      rms=0
      rest screen from ecval
      las=lastkey()
   endif
   do case
      case las=13
      select 5
      go bottom
      if eof()
         transac=0
      else
         if trans=0
            delete
            pack
         endif
         go bottom
         transac=trans
      endif
      if cod_p='02' .or. cod_p='07'
         select 12
         use ph9
         append blank
         replace code with cdfrs
         replace date with dtoc(djr)
         replace nom with nmld
         replace reference with medc
         replace montant_c with rms
         replace date_reg with dtoc(djr)
         replace trans with transac+1
         replace montant_d with tot
         replace nature with cod_p
         replace type_tier with tp_tr
         use
         rest screen from ecval
         setcolor(couleur2)
      endif
      select 9
      use ph_tables index ph_tables
      select 2
      go top
      tt1=0
      do while .not. eof()
         select 5
         append blank
         replace date_reele with dtoc(date())
         replace date with dtoc(djr)
         REPLACE code with wr->code
         REPLACE dci with wr->dci
         replace prix with wr->prix
         replace quantite with wr->quantite
         replace lot with wr->lot
         replace time with time()
         replace num_trans with wr->num_trans
         replace trans with transac+1
         replace mode_sort with cod_p
         set relation to 'D'+cod_p into ph_tables
         replace etat with ph_tables->varia1
         replace nature with wr->nature
         replace initiat with cd_init
         tt1=tt1+quantite*prix
         select 2
         skip
      enddo
      go top
      do while .not. eof()
         trs=num_trans
         qt=wr->quantite
         cd9=code
         if nature='1'
            select 4
            use ph2 index ph2_trans
            seek trs
            if .not. eof()
               do while trs=num_trans
                  if code=wr->code .and. p_vent_pub=wr->prix  .and. quant_stoc>=wr->quantite   .and. trim(lot)=trim(wr->lot)
                     replace quant_sort with quant_sort+qt
                     replace quant_stoc with quant_stoc-qt
                     select 1
                     set order to 2
                     seek cd9
                     replace stock_reel with stock_reel-wr->quantite
                     select 1
                     exit
                  endif
                  skip
               enddo
            endif
         elseif nature='2'              && pas de gestion stock preparation
            select 6
            use cos2 index cos_trans
            seek trs
            if .not. eof()
               do while trs=num_trans
                  if code=wr->code  .and. prix_vente=wr->prix  .and. quant_stoc>=wr->quantite
                     replace quant_sort with quant_sort+qt
                     replace quant_stoc with quant_stoc-qt
                     select 3
                     set order to 1
                     seek cd9
                     replace stock_reel with stock_reel-wr->quantite
                     set order to 2
                     exit
                  endif
                  skip
               enddo
            endif
         endif
         select 2
         skip
      enddo
      select 1
      var=''
      set order to 1
      select 4
      use ph2 index ph2_cd
      restscreen(10,33,23,79,ec_dem)
      if ident
         select 12
         use ph7
         append blank
         replace date with dtoc(djr)
         replace n_malade with nmld
         replace n_medecin  with medc
         replace adresse with adrs
         replace num_trans with transac+1
         ident=.f.
         use
      endif
      select 11
      index on heure to wrtri
      go bottom
      do while recno()>5
         go top
         delete
         pack
         go bottom
      enddo
      append blank
      replace heure with transac+1
      replace montant with tot
      select 2
      zap
      ident=.f.
      tot=0
      @ 24,64 say tot pict '999 999 999.99'
      vl=2
      keyboard chr(4)
      dbcommitall()
      return 1
      otherwise
      restscreen(06,17,07+nv2,45,ec_val)
      vl=2
      var=''
      return 1
   endcase
   case lastkey()=200 .and. lc=2 .and.  nature='3'
   champ=field(07)
   vari=&champ
   tot=tot-(quantite*prix)
   @ 24,64 say tot pict '999 999 999.99'
   setcolor(couleur8)
   vari=if(vari=0,qtdem,vari)
   if qtdem=1
      keyboard chr(13)
   endif
   setcursor(3)
   @ l1,c1 get vari pict '9999' &&valid(valqt3(vari))
   setcolor(couleur2)
   read
   setcursor(0)
   replace quantite with vari
   tot=tot+(vari*prix)
   @ 24,64 say tot pict '999 999 999.99'
   keyboard chr(27)
   return 2
   case lastkey()=200 .and. lc=2 .and.  nature='2'
   champ=field(07)
   vari=&champ
   tot=tot-(quantite*prix)
   @ 24,64 say tot pict '999 999 999.99'
   setcolor(couleur8)
   vari=if(vari=0,qtdem,vari)
   if qtdem=1
      keyboard chr(13)
   endif
   setcursor(3)
   readexit=.t.
   set escape on
   @ l1,c1 get vari pict '9999' valid(valqt3(vari))
   setcolor(couleur2)
   read
   setcursor(0)
   if lastkey()=27
      delete
      pack
   else
      replace quantite with vari
      tot=tot+(vari*prix)
      @ 24,64 say tot pict '999 999 999.99'
   endif
   keyboard chr(27)
   return 2
   case lastkey()=200 .and. lc=2  .and. nature='1'
   clear typeahead
   set escape off
   champ=field(07)
   vari=&champ
   tot=tot-(quantite*prix)
   @ 24,64 say tot pict '999 999 999.99'
   setcolor(couleur8)
   vari=if(vari=0,qtdem,vari)
   if qtdem=1
      keyboard chr(13)
   endif
   setcursor(3)
   readexit=.t.
   set escape on
   @ l1,c1 get vari pict '9999' valid(valqt1(vari))
   setcolor(couleur2)
   read
   setcursor(0)
   if lastkey()=27
      delete
      pack
   else
      replace quantite with vari
      tot=tot+(vari*prix)
      @ 24,64 say tot pict '999 999 999.99'
   endif
   keyboard chr(27)
   return 2
   case lastkey()=13 .and. lc=2  .and. nature='3'
   set escape off
   niv=3
   champ=field(07)
   vari=&champ
   tot=tot-(quantite*prix)
   @ 24,64 say tot pict '999 999 999.99'
   setcolor(couleur8)
   cdc=code
   vari=if(vari=0,qtdem,vari)
   setcursor(3)
   @ l1,c1 get vari pict '9999'
   setcolor(couleur2)
   read
   setcursor(0)
   set escape on
   replace quantite with vari
   tot=tot+(vari*prix)
   if .not. eof()
      keyboard chr(24)
      skip
      if eof()
         keyboard chr(19)+chr(19)
      endif
      skip-1
   else
      keyboard chr(19)+chr(19)
   endif
   @ 24,64 say tot pict '999 999 999.99'
   return 2
   case lastkey()=13 .and. lc=2  .and. nature='2'
   set escape off
   niv=2
   champ=field(07)
   vari=&champ
   tot=tot-(quantite*prix)
   @ 24,64 say tot pict '999 999 999.99'
   setcolor(couleur8)
   cdc=code
   vari=if(vari=0,qtdem,vari)
   setcursor(3)
   @ l1,c1 get vari pict '9999' valid(valqt4(vari))
   setcolor(couleur2)
   read
   setcursor(0)
   set escape on
   replace quantite with vari
   tot=tot+(vari*prix)
   if .not. eof() &&.and. lastkey()=13
      keyboard chr(24) &&+chr(13)
      skip
      if eof()
         keyboard chr(19)
      endif
      skip-1
   else
      keyboard chr(19)
   endif
   @ 24,64 say tot pict '999 999 999.99'
   return 2
   case lastkey()=13 .and. lc=2  .and. nature='1'
   clear typeahead
   set escape off
   niv=1
   champ=field(07)
   vari=&champ
   tot=tot-(quantite*prix)
   @ 24,64 say tot pict '999 999 999.99'
   setcolor(couleur8)
   cdc=code
   vari=if(vari=0,qtdem,vari)
   setcursor(3)
   @ l1,c1 get vari pict '9999' valid(valqt2(vari))
   setcolor(couleur2)
   read
   setcursor(0)
   set escape on
   replace quantite with vari
   tot=tot+(vari*prix)
   if .not. eof() &&.and. lastkey()=13
      keyboard chr(24) &&+chr(13)
      skip
      if eof()
         keyboard chr(19)
      endif
      skip-1
   else
      keyboard chr(19)
   endif
   @ 24,64 say tot pict '999 999 999.99'
   return 2
   case  lastkey()=07
   save screen to a1
   setcolor(couleur9)
   @ 22,50 say "Veuillez Confirmer S.V.P"
   a=00
   a=inkey()
   do while a=00
      a=inkey()
   enddo
   do case
      case a=07
      delete
      pack
   endcase
   keyboard(chr(19))
   rest screen from a1
   setcolor(couleur2)
   sum quantite*prix to tot
   go top
   @ 24,64 say tot pict '999 999 999.99'
   return 2
endcase
function tcli
parameters ch,lc
set cursor on
ls=0
l1=row()
c1=col()
do case
   case lastkey()=13
   cdc=code
   keyboard(chr(32))
   return 0
   read
   case lastkey()=22
   vari=space(30)
   @ 2,50 get vari pict '!!!!!!!!!!!!!!!!!!!!!!!!!!'
   read
   append blank
   replace code with str(recno(),3,0)
   replace nom with vari
   cdc=code
   keyboard(chr(32))
   return 2
   otherwise
   return 1
endcase
return 1
function ss2
parameters mo,ch,fe
set cursor on
eta=0
do case
   case lastkey()=13 .or. lastkey()=-4
   cod_p=substr(nov2[ch],1,2)
   et=substr(nov2[ch],29,1)
   las=13
   return 0
   case lastkey()=27
   las=27
   return 0
   otherwise
   return 2
endcase
function sel2
parameters mo,ch,fe
set cursor on
eta=0
do case
   CASE (lastkey()>64 .and. lastkey()<91)   .or. (lastkey()>96 .and. lastkey()<123)
   keyboard chr(4)
   return 3
   case lastkey()=13 .or. sl=1
   nove=substr(sel[ch],41,4)
   *ait nove
   cd=val(nove)
   re=ch
   return 0
   case lastkey()=27
   *  nove=substr(sel[ch],41,4)
   * cd=val(nove)
   las=27
   *re=ch
   return 0
   otherwise
   return 2
endcase
function c15
parameters ch,lc
set cursor on
ls=0
l1=row()
c1=col()
@ 3,49 say space(14)
@ 3,49 say substr(var,1,14)
set relation to code into ph2
@ 22,20 say stock_reel  pict '99 999'
@ 22,28 say if(stock_al=0,'Ä','*')
DO CASE
   case  (lastkey()=-2 .or. lastkey()=-12) .and. niv=2
   cd_rb=code
   nm_rb=NOM_COMM
   do inv_cos
   select 2
   use wr
   keyboard chr(32)
   select 3
   set order to 2
   return 1
   case  lastkey()=2  .and. niv=2
   cd_rb1=code
   nm_rb=NOM_COMM
   do remb1
   select 2
   go top
   ecr=savescreen(10,33,22,79)
   @ 11,34 clear to 22,78
   @ 13,35 to 20,76
   @ 11,34 say 'REMBOURSEMENT CACH (ESPECE) '
   @ 12,37 say Nm_RB
   setcolor(couleur66)
   go bottom
   keyboard chr(18)+chr(03)+chr(03)+chr(6)
   dbedit(14,36,20,75,ram,'rmb')
   setcolor(couleur2)
   do case
      case lastkey()=13
      qt=0
      @ 21,40 say 'QUANTITE A REMBOURSEE:' GET  QT pict '9 999'  valid valqt(qt)
      read
      if qt>0
         do val_vt
         if lastkey()=13
            nrd=num_trans
            if cod_p='02'
               select 12
               use ph9
               append blank
               replace code with cdfrs
               replace date with dtoc(djr)
               replace nom with nmld
               replace reference with medc
               replace montant_c with rms
               replace date_reg with dtoc(djr)
               replace trans with nrd
               replace montant_d with tot
               replace nature with cod_p
               replace type_tier with tp_tr
               use
               rest screen from ecval
               setcolor(couleur2)
            endif
            select 6
            use cos2 index cos_cd  &&,n_cos
            seek cd_rb1
            do while .not. eof() .and. code=cd_rb1
               if num_trans=nrd
                  replace quant_stoc with quant_stoc+qt
                  replace quant_sort with quant_sort-qt
                  select 3
                  use cos00 index cos_c,cos_n
                  if djcos#'O'
                     set filter to stock_reel>0
                  endif
                  set order to 1
                  seek cd_rb1
                  replace stock_reel with stock_reel+qt
                  select 5
                  go bottom
                  if eof()
                     transac=0
                  else
                     if trans=0
                        delete
                        pack
                     endif
                     go bottom
                     transac=trans
                  endif
                  select 5
                  append blank
                  replace date_reele with dtoc(date())
                  replace date with dtoc(djr)
                  REPLACE code with wr->code
                  REPLACE dci with wr->dci
                  replace prix with (wr->prix)*(-1)
                  replace quantite with qt
                  replace lot with wr->lot
                  replace time with time()
                  replace num_trans with wr->num_trans
                  replace trans with transac+1
                  replace etat with 'RB'
                  replace mode_sort with cod_p
                  replace nature with wr->nature
                  replace initiat with cd_init
                  dbcommitall()
                  select 2
                  zap
                  exit
               endif
               skip
            enddo
         else
            select 2
            zap
         endif
      else
         select 2
         zap
      endif
   endcase
   select 3
   use cos00 index cos_c,cos_n
   if djcos#'O'
      set filter to stock_reel>0
   endif
   set order to 2
   restscreen(10,33,22,79,ecr)
   keyboard chr(32)
   return 1
   case lastkey()=-4
   vl=1
   keyboard chr(4)
   return 0
   CASE lastkey()=-1
   return 0
   CASE lastkey()=-17
   select 2
   use wr
   zap
   append from wr_st
   keyboard chr(4)
   select 3
   return 2
   CASE lastkey()=-7
   select 2
   use wr
   use wr_st
   append from wr
   use wr
   zap
   *clear typehead
   clear typeahead
   select 3
   return 2
   CASE lastkey()=-9
   select 2
   use wr
   zap
   tot=0
   restscreen(10,33,23,79,ec_dem)
   @ 24,64 say tot pict '999 999 999.99'
   select 3
   return 1
   CASE lastkey()=07
   var=''
   c11=1
   return 1
   CASE lastkey()=4
   select 2
   go top
   tot =0
   sum all prix*quantite to tot
   @ 24,64 say tot pict '999 999 999.99'
   go bottom
   skip-10
   keyboard  chr(3)+chr(3) &&chr(200)
   lc=2
   sep='ÂÄÄÄÄÄÄÄÄ'
   setcolor(couleur2)
   dbedit(11,34,23,78,cab,'alp',dab,cap,sep,'³',sep1)
   select 3
   keyboard chr(32)
   if niv=3
      select 10
   elseif niv=2
      select 3
   endif
   nb=0
   ns=0
   test=0
   return 2
   CASE lastkey()=13
   if niv=2
      if stock_reel=0
         tone(100,3)
         tone(150,3)
         tone(200,3)
         tone(250,3)
         keyboard chr(32)
         return 1
      endif
      cdc=0
      cdc=code
      select 6
      use cos2 index cos_cd   &&,n_cos
      seek cdc
      if eof()
         select 3
         tone(100,3)
         tone(150,3)
         tone(200,3)
         tone(250,3)
         keyboard chr(32)
         return 1
      endif
      do while cdc=code
         if  quant_stoc>0 .and. if(nb=0,nb=0,nb=prix_vente)
            exit
         endif
         skip
      enddo
      select 2
      go top
      locate for code=cos2->code .and. nature='2'
   elseif niv=3
      select 2
      go top
      locate for code=prp0->code .and. nature='3'
   endif
   if eof()
      append blank
      if niv=2
         REPLACE code with cos2->code
         REPLACE nom_comm with cos00->nom_comm
         replace prix with cos2->prix_vente
         replace num_trans with  cos2->num_trans
         replace lot with cos2->lot
         replace nature with '2'
      elseif niv=3
         REPLACE code with prp0->code
         REPLACE nom_comm with prp0->nom_comm
         replace prix with prp0->prix_vente
         replace nature with '3'
      endif
      go bottom
      skip-10
      keyboard chr(4)+chr(3)+chr(3)+chr(200)
      lc=2
      sep='ÂÄÄÄÄÄÄÄÄ'
      setcolor(couleur2)
      dbedit(11,34,23,78,cab,'alp',dab,cap,sep,'³',sep1)
      keyboard chr(32)
      if niv=2
         select 3
      elseif niv=3
         select 10
      endif
      nb=0
      ns=0
      test=0
      var=''
      @ 3,49 say space(14)
   elseif .not. eof()
      tone(100,3)
      tone(100,3)
      keyboard chr(32)
   endif
   if niv=1
      select 3
   elseif niv=2
      select 3
   elseif niv=3
      select 10
   endif
   return 2
   CASE lastkey()=27
   if niv=2
      niv=1
      keyboard chr(32)
   endif
   return 0
   CASE lastkey()=-1
   return 0
   CASE (lastkey()>47 .and. lastkey()<58)  .and. niv=2
   nb=0
   vr=lastkey()
   keyboard chr(vr)
   if virg
      @ 5,50 get nb pict '99 999.99'
   else
      @ 5,50 get nb pict '9 999 999'
   endif
   read
   if virg=.f.
      nb=nb/100
   endif
   select 6
   use cos2 index cos_prix
   seek nb
   if .not. eof()
      skip
      if nb=prix_vente
         skip-1
         sl=0
         declare sel[360]
         select 3
         use cos00 index cos_c,cos_n
         *set filter to stock_reel>0
         if djcos#'O'
            set filter to stock_reel>0
         endif
         set order to 1
         select 6
         set relation to code into cos00
         do while nb=prix_vente
            if quant_stoc>0
               il=1
               do while il<=sl
                  if substr(sel[il],41,4)=str(code,4,0)
                     exit
                  endif
                  il=il+1
               enddo
               if il>sl
                  sl=sl+1
                  *    sel[sl]=str(code,4,0)+'³'+substr(nom_comm,1,30)+'³'+str(prix_vente,8,2)
                  set relation to code into cos00
                  sel[sl]=substr(cos00->nom_comm,1,30)+'³'+str(quant_stoc,8,2)+'³'+str(code,4,0)
               endif
            endif
            skip
         enddo
         save screen to sll1
         setcolor(couleur22)
         asort(sel)
         if sl>10
            @ 6,11 clear to 19,65
            @ 6,11 to 19,65
         elseif sl>1
            @ 6,11 clear to 7+sl,65
            @ 6,11 to 7+sl,65
         endif
         if sl=0
            tone(300,3)
            tone(300,3)
            nb=0
            select 6
            use cos2 index cos_cd &&,n_cos
            select 3
            use cos00 index cos_c,cos_n
            if djcos#'O'
               set filter to stock_reel>0
            endif
            set order to 2
            var=''
            c11=1
            keyboard(chr(32))
            return 1
         elseif sl=1
            keyboard(chr(13))
         endif
         vsl=achoice(7,12,18,64,sel,0,'sel2',0,0)
         setcolor(couleur2)
         rest screen from sll1
      else
         skip-1
         if quant_stoc>0
            cd=code
         else
            tone(300,3)
            tone(300,3)
            select 3
            use cos00 index cos_c,cos_n
            set filter to stock_reel>0
            if djcos#'O'
               set filter to stock_reel>0
            endif
            set order to 2
            var=''
            nb=0
            c11=1
            keyboard(chr(32))
            return 1
         endif
      endif
      select 3
      use cos00 index cos_c,cos_n
      if djcos#'O'
         set filter to stock_reel>0
      endif
      seek cd
      nm=nom_comm
      set order to 2
      seek nm
      if stock_reel>0
         Keyboard(chr(32))+chr(13)
      else
         keyboard chr(32)
      endif
      return 1
   else
      tone(300,3)
      tone(300,3)
      nb=0
      use cos2 index cos_cd,n_cos
      select 3
      use cos00 index cos_c,cos_n
      if djcos#'O'
         set filter to stock_reel>0
      endif
      set order to 2
      var=''
      c11=1
      keyboard(chr(32))
      return 1
   endif
   CASE (lastkey()>64 .and. lastkey()<91)  .or. lastkey()=45 .or. (lastkey()>96 .and. lastkey()<123)
   var1=var
   var=var+ltrim(UPPER(chr(lastkey())))
   seek Var
   if eof()
      seek Var1
      tone(300,3)
      tone(300,3)
      var=var1
      keyboard chr(07)
   else
      keyboard(chr(32))
   endif
   return 2
   OTHERWISE
   return 1
endCASE
procedure dci
save screen to mc18
public dci[2],dc[2]
dci[1]="CRYPT(NOM_COMM,'OUSSAMA')"
dc[1]='DENOMINATION COMMUNE (DCI)'
keyboard chr(32)
setcolor(couleur2)
car=''
select 7
if equiv=1
   use wr_ph0 index wr_ph0
   index on code to wr_ph0
   c_dci=cdi
   keyboard chr(13)
   equiv=0
   select 1
   return
else
   use wr_ph0 index wr_ph0
   index on crypt(nom_comm,'OUSSAMA') to wr_ph0
endif
go top
do while .t.
   keyboard(chr(19))
   setcolor(couleur5)
   niv=1
   dbedit(3,1,22,31,dci,'c8',0,dc,0,'³')
   if lastkey()=-41
      select 1
      restore screen from mc18
      return
   elseif lastkey()=4
      exit
   elseif lastkey()=13
      c_dci=code
      keyboard chr(32)
      exit
   endif
enddo
select 7
use
select 1
select 1
use ph1 index ph1_n,ph1_c
keyboard ''
restore screen from mc18
return
procedure  therap
save screen to mc18
public dci[2],dc[2]
dci[1]="CRYPt(NOM,'OUSSAMA')"
dc[1]='CLASSES PHARMACOTHERAPEUTIQUES'
setcolor(couleur2)
car=''
select 7
use wr_ph09 index wr_ph09,wr_nph09
set order to 1
go top
do while .t.
   keyboard(chr(19))
   setcolor(couleur5)
   niv=1
   set order to 1
   dbedit(3,1,22,31,dci,'c9',0,dc,0,'³')
   if lastkey()=-40
      select 1
      restore screen from mc18
      return
   elseif lastkey()=4
      exit
   elseif lastkey()=13
      c_cla=cod0
      keyboard chr(32)
      exit
   endif
enddo
select 7
use
select 1
use ph1 index ph1_n,ph1_c
keyboard ''
restore screen from mc18
return
function c9 &&(MAT2,famm,class, name3 ,mess4)
set cursor on
ls=0
l1=row()
c1=col()
@ 3,49 say space(14)
@ 3,49 say substr(car,1,14)
set order to 1
DO CASE
   CASE lastkey()=-40
   return 0
   CASE lastkey()=43
   car=''
   return 1
   CASE lastkey()=13
   cdc=cod0
   return 0
   CASE lastkey()=8
   lng=len(trim(car))
   car=substr(car,1,lng-1)
   @ 3,49 say space(14)
   @ 3,49 say substr(car,1,14)
   seek car
   keyboard chr(19)
   return 2
   CASE (lastkey()>64 .and. lastkey()<91)  .or. lastkey()=45 .or. (lastkey()>96 .and. lastkey()<123) .or. lastkey()=32
   set order to 2
   car1=car
   car=car+if(lastkey()=32,' ',ltrim(UPPER(chr(lastkey()))))
   seek car
   if eof()
      tone(300,3)
      tone(300,3)
      car=car1
   endif
   keyboard ''
   return 0
   otherwise
   return 1
endcase
function c8 (MAT2,famm,class, name3 ,mess4)
set cursor on
ls=0
l1=row()
c1=col()
@ 3,49 say space(14)
@ 3,49 say substr(car,1,14)
DO CASE
   CASE lastkey()=-41
   return 0
   CASE lastkey()=43
   car=''
   return 1
   CASE lastkey()=13
   cdc=code
   return 0
   CASE lastkey()=8
   lng=len(trim(car))
   car=substr(car,1,lng-1)
   @ 3,49 say space(14)
   @ 3,49 say substr(car,1,14)
   seek car
   keyboard chr(19)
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
   return 0
   otherwise
   return 1
endcase
procedure remb1
select 6
use cos2 index cos_cd &&,n_cos
seek cd_rb1
if eof()
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to beta
   return .f.
else
   select 2
   use wr
   zap
   select 6
   if .not. eof()
      do while code=cd_rb1 .and. .not. eof()
         select 2
         append blank
         replace code with cd_rb1
         replace lot with cos2->lot
         replace quantite with cos2->quantite
         replace pRIX with cos2->prix_vente
         replace nature with '2'
         replace num_trans with cos2->num_trans
         select 6
         skip
      enddo
      select 2
      return .t.
   endif
endif
procedure remb
parameters c_rb
select 1
set order to 2
seek cd_rb
if eof()
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to beta
   return .f.
else
   select 2
   use wr
   zap
   select 4
   use ph2 index ph2_cd
   seek cd_rb
   if .not. eof()
      do while code=cd_rb .and. .not. eof()
         select 2
         append blank
         replace code with cd_rb
         replace lot with ph2->lot
         replace dci with wr->dci
         replace date_per with ctod(ph2->date_per)
         replace quantite with ph2->quantite
         replace pRIX with ph2->p_vent_pub
         replace nature with '1'
         replace num_trans with ph2->num_trans
         select 4
         skip
      enddo
      return .t.
   endif
endif
function valqt
parameters qt
if qt>qtt
   return .f.
else
   return .t.
endif
function rmb
do case
   case lastkey()=27
   zap
   return 0
   case lastkey()=13
   set color to gr+/g,gr+/g,b+/b,gr+/b
   @ row(),38 say lot
   @ row(),51 say date_per
   @ row(),64 say prix
   setcolor(couleur66)
   qtt=quantite
   return 0
   otherwise
   return 1
endcase
procedure ventil
parameters c_cla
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
function valqt3
parameters vari
if vari<=cos2->quant_stoc  .and. vari>0
   return .t.
elseif vari=0
   tone(246.90)
   tone(246.60)
   save screen to a1
   @ 15,49 to 17,69
   setcolor(couleur1)
   @ 16,50 say 'Quantite Obigatoire'
   wait ''
   setcolor(couleur2)
   rest screen from a1
   return .f.
else
   tone(246.90)
   tone(246.60)
   keyboard str(cos2->quant_stoc,4,0)
   return .f.
endif
function valqt1
parameters vari
if vari<=ph1->stock_reel
   if vari<=quant_stoc .and. vari>0
      return .t.
   elseif vari=0
      tone(246.90)
      tone(246.60)
      save screen to a1
      @ 15,49 to 17,69
      setcolor(couleur1)
      @ 16,50 say 'Quantite Obigatoire'
      wait ''
      setcolor(couleur2)
      rest screen from a1
      return .f.
   else
      select 4
      do while code=wr->code  .and. p_vent_pub=wr->prix
         if vari<=quant_stoc
            select 2
            replace quant_stoc with ph2->quant_stoc
            replace num_trans with ph2->num_trans
            replace lot with ph2->lot
            return .t.
         else
            skip
         endif
      enddo
      select 2
      tone(246.90)
      tone(246.60)
      keyboard str(quant_stoc,4,0)
      return .f.
   endif
else
   tone(246.90)
   tone(246.60)
   keyboard str(ph1->stock_reel,4,0)
   return .f.
endif
function valqt4
parameters vari
select 2
acc=code
pv=prix
select 6
set order to 1
seek acc
do while acc=code
   if pv=prix_vente
      if vari<=quant_stoc  .and. vari>0
         select 6
         set order to 2
         select 2
         replace num_trans with cos2->num_trans
         return .t.
      elseif vari=0
         tone(246.90)
         tone(246.60)
         save screen to a1
         @ 15,49 to 17,69
         setcolor(couleur1)
         @ 16,50 say 'Quantite Obigatoire'
         wait ''
         setcolor(couleur2)
         rest screen from a1
         return .f.
      endif
   endif
   skip
enddo
select 6
set order to 2
select 2
tone(246.90)
tone(246.60)
return .f.
function valqt2
parameters vari
acc=code
select 1
set order to 2
select 2
set relation to code into ph1
if vari<=ph1->stock_reel
   select 1
   seek acc
   set order to 1
   select 2
   if vari<=quant_stoc  .and. vari>0
      return .t.
   elseif vari=0
      tone(246.90)
      tone(246.60)
      save screen to a1
      @ 15,49 to 17,69
      setcolor(couleur1)
      @ 16,50 say 'Quantite Obigatoire'
      wait ''
      setcolor(couleur2)
      rest screen from a1
      return .f.
   else
      tone(246.90)
      tone(246.60)
      keyboard str(quant_stoc,4,0)
      return .f.
   endif
else
   tone(246.90)
   tone(246.60)
   keyboard str(ph1->stock_reel,4,0)
   return .f.
endif
procedure tota
setcolor(couleur66)
set key 28 to
save screen to aaaa
@ 8,17 to 22,63
text= MEMOEDIT(aide,9,18,21,62,.F.)
restore screen from aaaa
setcolor(couleur2)
set key 28 to tota
keyboard chr(32)
return
function ajt
do case
   case lastkey()=45
   mt11=0
   @ 24,0 say space(50)
   mt2=ltrim(str(tot1,12,2))
   @ 24,12 say '-'+mt2+')'
   if virg
      @ 24,1 get mt11 valid valrb(mt11) pict '999 999.99'
   else
      @ 24,1 get mt11 valid valrb(mt11) pict '99 999 999'
   endif
   read
   if virg=.f.
      mt11=mt11/100
   endif
   tot2=0
   tot2=mt11-tot1
   @ 24,1 say space(40)
   setcolor(couleur9)
   @ 24,1 say '('+trim(str(mt11,8,2))+')'+'-'
   setcolor(couleur2)
   @ 24,12 say '('+ltrim(str(tot1,7,2))+')+='+str(tot2,9,2)
   keyboard chr(32)
   return 1
   case lastkey()=13
   tot1=tot1+montant
   mtcr=trim(str(montant,9,2))
   @ 24,cl2 say '('+ltrim(mtcr)+')+='+ alltrim(str(tot1,9,2))
   cl2=cl2+len(ltrim(mtcr))+3
   keyboard chr(32)
   return 1
   CASE (lastkey()>47 .and. lastkey()<58)
   vr=lastkey()
   keyboard chr(vr)
   return 0
   CASE (lastkey()>64 .and. lastkey()<91)  .or. lastkey()=45 .or. (lastkey()>96 .and. lastkey()<123)
   vr=lastkey()
   keyboard chr(vr)
   return 0
   case lastkey()=27
   keyboard chr(32)
   return 0
   otherwise
   return 1
endcase
function valmld
parameters cdmld
save screen to ecval1
set cursor on
setcolor(couleur44)
if lastkey()=9
   tp_tr='04'
   rest screen from ecval1
   return .t.
elseif lastkey()=27
   keyboard chr(27)
   return .t.
endif
select 12
use ph3 index ph3_n
*ndex on raison to ph3
set filter to nature='02'
public nt[1]
nt[1]='RAISON'
go top
@ 3,49 to 16,71
keyboard chr(200)
var=''
dbedit(4,50,15,70,nt,'rff',0,0,0,0)
if lastkey()=13
   cdfrs=code
   nmld=raison
   medc=space(30)
   if cdfrs='0000'
      @ 09,36 say 'Nom Malade:' get nmld pict '@!'
      read
   endif
   rest screen from ecval1
   keyboard trim(raison)+chr(1)
   tp_tr='02'
   return .t.
elseif lastkey()=27
   rms=0
   rest screen from ecval1
   return .t.
endif
procedure val_vt
save screen to ecval
setcolor(couleur22)
@ 08,19 clear to 07+nv2,45
@ 06,17 to 07+nv2,45
@ 07,18 clear to 06+nv2,44
rang=1
fen=1
clear typeahead
var9=achoice(7,18,18,44,nov2,0,'ss2',rang,fen)
if lastkey()=13
   if cod_p='02'
      save screen to ecval2
      set cursor on
      setcolor(couleur44)
      @ 08,25 clear to 14,78
      @ 12,26 to 12,77
      @ 08,25 to 14,78
      @ 13,26 say 'TAB (Client Passage) Entree (Code Client)'
      cdfrs=space(4)
      nmld=space(25)
      medc=space(30)
      rms=0
      @ 09,26 say 'Code Client:' get cdfrs pict '@!' valid(valmld(cdfrs))
      @ 10,26 say 'Client de passage Ou Reference:' get medc pict '@s20!' valid(valfr(medc))
      read
      select 2
   endif
endif
setcolor(couleur2)
rest screen from ecval
return
function valrb
parameters mt11
mtt=0
mtt=if(virg,mt11,mt11/100)
if mtt>=tot1
   return .t.
else
   tone(100,2)
   tone(150,4)
   tone(200,6)
   tone(250,8)
   return .f.
endif
function pcr
do case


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

 ************************************
   case lastkey()=-8 .or. lastkey()=-18
     touche=lastkey()
   ECR1=SAVESCREEN(6,0,22,79)
   setcolor(couleur22)
   @ 11,12 clear to 14,68
   @ 11,12 to 14,68
   if lastkey()=-18
   @ 12,13 say "Demarrage de l'editions sur disque dur "+dirname()+'\'+djrep
   @ 13,20 say "        Taper sur une touche   "
   else
   @ 12,20 say "Inserer Une disquette viŠrge dans le lecteur A:"
   @ 13,20 say "       et Taper sur une touche   "
   endif
   wait ''
   restscreen(6,0,22,79,ecr1)
   setcolor(couleur2)
   go top
   set console off
   set device to print
   if touche=-18
   fich=dirname()+'\'+djrep+'\'+'credit'+'.txt'
   set printer to &fich  &&etat_med.txt
   else
   fich='Credit'+'.txt'
   set printer to a:&fich  &&etat_med.txt
   endif
   l=0
   set device to print
   go top
   l=1
   mt=0
   test=0
   mt=0
   md=0
   mt1=0
   md1=0
   page=0
   date1=date()
     lin='|                               |              |'
   lin_f="'-------------------------------'--------------'"
   store 0 to ap,vp,apg,vpg
   do while .not. eof()
      if test=0
         store 0 to ap,vp
         page=page+1
         @ 0,2 say identif
         @ 1,60 say date()
         @ 2,60 say time()
         @ 3,10 say "ETAT DES CREDITS NON PAYES AU:"+dtoc(date())
         @ 3,60 say "PAGE:"+str(page,2,0)
         @ 5,0 say  ".-------------------------------.--------------."
         @ 06,0 say '|      NOM                      | Montant      |'
         @ 07,0 say "|-------------------------------+--------------|"
         *       1                         28    34        44          56        66
         *     |-------------------------+-----+---------+-----------+---------+---------|"
         mt1=0
         md1=0
         l=08
         st=0
         test=1
      endif
      if st=5
         @ l,0 say lin
         l=l+1
         st=0
      endif
      @ l,0 say '|'
      @ l,1 say substr(nom,1,30)
      @ l,32 say '|'
      @ l,35 say Montant pict '999 999.99'
      @ l,47 say '|'
      st=st+1
      l=l+1
      apg=apg+(montant)
      vpg=vpg+(montant)
      skip
      if (l>49 .and. st=5) .or. eof()
         @l,1 say lin_f
         l=l+1
         @ l,15 say 'Total Page:'
         @ l,34 say apg pict '9 999 999.99'
         if eof()
            l=l+1
            @ l,15 say 'Total Global'
            @ l,34 say vpg pict '9 999 999.99'
            l=l+1
         endif
         eject
         test=0
      endif
   enddo
   keyboard(chr(24))
   setcolor(couleur2)
   set device to screen
   *estore screen from alp1
   return 1










**********************************************
   case lastkey()=27
   return 0
   case lastkey()=13
   vrs=0
   set cursor on
   readexit=.t.
   @ 19,20 say 'Reglement de :'+trim(substr(nom,1,30))+str(montant,10,2)
   @ 20,22 say if(virg=.f.,'Versement (Sans Virgule)','Versement (Avec Virgule)') get vrs pict if(virg=.f.,'999 999 999','9 999 999.99') valid valvrs(vrs)
   read
   if lastkey()#27
      vrs=if(virg=.f.,vrs/100,vrs)
      mtdet=montant_c
      if vrs>0
         if code=space(4)
            rf=reference
            dt_cr=date
            trans_cr=trans
            select 12
            set order to 2
            seek rf
            do while rf=reference
                if code=space(4)
               if date=dt_cr .and. trans=trans_cr .and. montant_d=vrs
                  replace ph9->montant_c with vrs
                  replace ph9->date_reg with dtoc(djr)
                  exit
               endif
               endif
               skip
            enddo
            set order to 1
            select 17
            replace montant with montant-(vrs)
            set order to 2
         else
            cd_cl=code
            select 12
            append blank
            replace code with cd_cl
            replace nom with wr_ph9->nom
            replace reference with wr_ph9->reference
            replace montant_c with vrs
            replace date_reg with dtoc(djr)
            replace  nature with '02'
            select 17
            replace montant with montant-(vrs)
         endif
      endif
   endif
   keyboard chr(32)
   return 2
   otherwise
   return 1
endcase
function valvrs1
parameters rms
rms=if(virg=.f.,rms/100,rms)
if rms>tot  .or. rms<0
   tone(100,2)
   tone(150,4)
   return .f.
else
   return .t.
endif
function valvrs
parameters vrs
vrs=if(virg=.f.,vrs/100,vrs)
if vrs>montant  .or. vrs<0
   tone(100,2)
   tone(150,4)
   return .f.
else
   if type_tier='**'
      if vrs<montant
         setcolor(couleur22)
         vlcre=savescreen(10,25,14,65)
         @ 10,25 clear to 14,65
         @ 10,25 to 14,65
         @ 11,30 say '         R e j e t    '
         @ 12,30 say 'Le client doit regl‚ la totatlit‚'
         @ 13,26 say '         du credit'
         wait ''
         setcolor(couleur7)
         restscreen(10,25,14,65,vlcre)
         return .f.
      else
         return .t.
      endif
   else
      return .t.
   endif
endif
function valfr
parameters mdec
if len(trim(mdec))=0 .and. cdfrs=space(4)
   tone(100,2)
   tone(150,4)
   return .f.
else
   tp_tr='04'
   return .t.
endif
procedure inv_cos
select 3
use cos00 index cos_c,cos_n
if djcos#'O'
   set filter to stock_reel>0
endif
set order to 1
sep='ÂÄÄÄÄÄÄÄÄ'
seek cd_rb
if eof()
   tone(246.90)
   tone(246.60)
   tone(246.200)
   replace stock_al with 1
   save screen to beta
   set order to 2
   return .f.
else
   select 2
   use wr_inv
   zap
   select 6
   use cos2 index cos_cd &&,n_cos
   seek cd_rb
   if .not. eof()
      do while code=cd_rb .and. .not. eof()
         if if(lastkey()=-12,quant_stoc>=0 .or. quant_stoc<0,quant_stoc>0)
            rc=recno()
            select 2
            append blank
            replace code with cd_rb
            replace lot with cos2->lot
            replace quantite with cos2->quantite
            replace p_vent_pub with cos2->prix_vente
            replace quant_stoc with cos2->quant_stoc
            replace num_trans with cos2->num_trans
            replace quant_sort with cos2->quant_stoc
            replace dci with rc
            select 6
         endif
         skip
      enddo
      select 2
      sum quant_sort to qtss
   endif
endif
declare inv[11],iv[11],ivn[11]
go top
inv[1]='LOT'
inv[2]='DATE_PER'
inv[3]='P_VENT_PUB'
inv[4]='QUANTITE'
inv[5]='QUANT_STOC'
inv[6]='QUANT_SORT'
iv[3] ="P_PUBLIC"
iv[4] ="Qt_Achat"
iv[5] ="Qt_Theor."
iv[6] ="Qt_Reel"
ivn[4]='9999'
ivn[5]='9999'
ivn[6]='9999'
if eof()
   tone(100,3)
   tone(150,3)
   select 3
   replace stock_al with 1
   set order to 2
   return
endif
go bottom
if recno()<16
   lg=recno()+2
else
   lg=16
endif
go top
setcolor(couleur1)
ecr=savescreen(4,04,8+lg,74)
@ 04,04 clear to 8+lg,74
@ 05,04 to 8+lg,74
@ 6+lg,5 say replicate('Ä',69)
@ 04,06 say Nm_RB
@ 04,40 say 'Stock_Th.:'+ltrim(str(qtss,8,0))
@ 04,55 say 'Stock_Nv.:'+ltrim(str(qtss,8,0))
setcolor(couleur22)
@ 7+lg,15 say " FIN/Modification.   F10/Enregist.  ECHAP/Quitter"
setcolor(couleur1)
cHOIX=DBEDIT(06,5,5+lg,73,inv,'bcc',ivn,iv,sep,'³')
select 13
use
select 3
set order to 2
setcolor(couleur2)
restscreen(04,04,8+lg,74,ecr)
keyboard chr(32)
return
procedure inv
select 1
set order to 2
sep='ÂÄÄÄÄÄÄÄÄ'
seek cd_rb
if eof()
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to beta
   return .f.
else
   select 4
   use ph2 index ph2_cd
   select 2
   use wr_inv
   zap
   select 4
   seek cd_rb
   if .not. eof()
      do while code=cd_rb .and. .not. eof()
         if if(lastkey()=-12,quant_stoc>=0 .or. quant_stoc<0,quant_stoc#0)
            rc=recno()
            select 2
            append blank
            replace code with cd_rb
            replace lot with ph2->lot
            replace date_per with ph2->date_per
            replace quantite with ph2->quantite
            replace p_vent_pub with ph2->p_vent_pub
            replace quant_stoc with ph2->quant_stoc
            replace num_trans with ph2->num_trans
            replace shp with ph2->shp
            replace quant_sort with quant_stoc
            replace dci with rc
            select 4
         endif
         skip
      enddo
      select 2
      sum quant_sort to qtss
      select 4
   endif
endif
select 2
declare inv[11],iv[11],ivn[11]
go top
inv[1]='LOT'
inv[2]='DATE_PER'
inv[3]='P_VENT_PUB'
inv[4]='SHP'
inv[5]='QUANTITE'
inv[6]='QUANT_STOC'
inv[7]='QUANT_SORT'
iv[3] ="P_PUBLIC"
iv[5] ="Qt_Achat"
iv[6] ="Qt_Theor."
iv[7] ="Qt_Reel"
ivn[4]='9.99'
ivn[5]='9999'
ivn[6]='9999'
ivn[7]='9999'
if eof()
   tone(100,3)
   tone(150,3)
   select 1
   replace cumm_ent with 1
   set order to 1
   return
endif
go bottom
if recno()<16
   lg=recno()+2
else
   lg=16
endif
go top
setcolor(couleur1)
ecr=savescreen(4,04,10+lg,74)
@ 04,04 clear to 10+lg,74
@ 05,04 to 10+lg,74
@ 6+lg,5 say replicate('Ä',69)
@ 8+lg,5 say replicate('Ä',69)
@ 04,06 say Nm_RB
@ 04,40 say 'Stock_Th.:'+ltrim(str(ph1->stock_reel,8,0))
@ 04,55 say 'Stock_Nv.:'+ltrim(str(qtss,8,0))
@ 7+lg,05 say "Fact.Nrø:"
@ 7+lg,29 say "Du:"
@ 7+lg,45 say "Fourniss.:"
setcolor(couleur22)
@ 9+lg,15 say "FIN/Modification.   F10/Enregist.  ECHAP/Quitter"
setcolor(couleur1)
cHOIX=DBEDIT(06,5,5+lg,73,inv,'bll',ivn,iv,sep,'³')
select 1
set order to 1
setcolor(couleur2)
restscreen(04,04,10+lg,74,ecr)
keyboard chr(32)
return
function bll
parameters ch,lc
l1=row()
c1=col()
q_t=0
select 12
fich='ph3'
ind0='ph3_c'
use &fich index &ind0
select 7
fich ='ph3_f'
ind0 ='t_p2'
use &fich index &ind0
select 2
set relation to num_trans into ph3_f
frs_acht=ph3_f->fourniss
set relation to frs_acht into ph3

@ 7+lg,15 say ph3_f->nfact
@ 7+lg,33 say ph3_f->date
@ 7+lg,55 say substr(ph3->raison,1,20)
do case
   case lastkey()=06
   keyboard chr(6)+chr(13)
   return 2
   *case lastkey()=09 &&.and. lc=1
   *replace quant_sort with quant_stoc
   *go top
   *@ 04,55 say 'Stock_Nv.:'+ltrim(str(qtss,8,0))
   *keyboard chr(32)
   *return 2
   case lastkey()=13 .and. lc=7  .and. djivnt='O'
   champ=field(10)
   vari=&champ
   setcursor(3)
   @ l1,c1 get vari pict '9999'
   read
   setcursor(0)
   var=''
   if vari>quantite
      tone(100,3)
      tone(150,3)
      keyboard chr(32)
      return 2
   endif
   replace quant_sort with vari
   sum quant_sort to qtss
   go top
   @ 04,55 say 'Stock_Nv.:'+ltrim(str(qtss,8,0))
   keyboard chr(1)
   return 2
   case lastkey()=-9  .and. djivnt='O'
   select 13
   use stru_inv
   qts=0
   select 2
   sum quant_sort to qts
   go top
   do while .not. eof()
      select 4
      seek cd_rb
      do while .not. eof()
         if recno()=wr_inv->dci .and. code=Wr_inv->code .and. p_vent_pub=wr_inv->p_vent_pub
            replace quant_stoc with wr_inv->quant_sort
            replace quant_sort with quantite-quant_stoc
            select 13
            append blank
            replace code with ph2->code
            replace quant_stoc with wr_inv->quant_stoc
            replace stock_reel with wr_inv->quant_sort
            replace NOM_COMM with ph1->nom_comm
            replace lot with ph2->lot
            replace date_per with ph2->date_per
            replace quantite with ph2->QUANTITE
            replace prix_achat with ph2->PRIX_ACHAT
            replace prix_vente with ph2->PRIX_VENTE
            replace P_VENT_PUB with ph2->p_vent_pub
            replace shp with ph2->SHP
            replace num_trans with ph2->NUM_TRANS
            replace date_trait with dtoc(djr)
            if quant_stoc#stock_reel
               dff=quant_stoc-stock_reel
               select 5
               go bottom
               if eof()
                  transac=0
               else
                  if trans=0
                     delete
                     pack
                  endif
                  go bottom
                  transac=trans
               endif
               append blank
               replace date_reele with dtoc(date())
               replace date with dtoc(djr)
               REPLACE code with wr_inv->code
               REPLACE dci with ph2->dci
               replace prix with wr_inv->p_vent_pub
               replace quantite with dff
               replace lot with ph2->lot
               replace time with time()
               replace num_trans with ph2->num_trans
               replace trans with transac+1
               replace etat with 'N'
               replace mode_sort with '15'
               replace nature with '1'
               replace initiat with cd_init
               dbcommitall()
            endif
            select 4
            exit
         endif
         skip
      enddo
      select 2
      skip
   enddo
   select 1
   replace stock_reel with qts
   replace cumm_ent with 1
   set order to 1
   var=''
   keyboard chr(27)
   select 2
   return 2
   case lastkey()=27
   return 0
   otherwise
   return 1
endcase
function bcc
parameters ch,lc
l1=row()
c1=col()
q_t=0
do case
   case lastkey()=06
   keyboard chr(6)+chr(13)
   return 2
   case lastkey()=09 &&.and. lc=1
   replace quant_sort with quant_stoc
   go top
   @ 04,55 say 'Stock_Nv.:'+ltrim(str(qtss,8,0))
   keyboard chr(32)
   return 2
   case lastkey()=13 .and. lc=6  .and. djivnt='O'
   champ=field(10)
   vari=&champ
   vari=if(vari=0,qtdem,vari)
   setcursor(3)
   @ l1,c1 get vari pict '9999'
   read
   setcursor(0)
   var=''
   if vari>quantite
      tone(100,3)
      tone(150,3)
      keyboard chr(32)
      return 2
   endif
   replace quant_sort with vari
   sum quant_sort to qtss
   go top
   @ 04,55 say 'Stock_Nv.:'+ltrim(str(qtss,8,0))
   keyboard chr(1)
   return 2
   case lastkey()=-9
   select 13
   use stru_inv
   qts=0
   select 2
   sum quant_sort to qts
   go top
   do while .not. eof()
      select 6
      seek cd_rb
      do while .not. eof()
         if recno()=wr_inv->dci .and. code=Wr_inv->code .and. prix_vente=wr_inv->p_vent_pub
            replace quant_stoc with wr_inv->quant_sort
            replace quant_sort with quantite-quant_stoc
            select 13
            append blank
            replace code with cos2->code
            replace quant_stoc with wr_inv->quant_stoc
            replace stock_reel with wr_inv->quant_sort
            replace NOM_COMM with cos00->nom_comm
            replace lot with cos2->lot
            replace quantite with cos2->QUANTITE
            replace prix_achat with cos2->PRIX_ACHAT
            replace prix_vente with cos2->PRIX_VENTE
            replace num_trans with cos2->NUM_TRANS
            replace date_trait with dtoc(djr)
            if quant_stoc#stock_reel
               dff=quant_stoc-stock_reel
               select 5
               go bottom
               if eof()
                  transac=0
               else
                  if trans=0
                     delete
                     pack
                  endif
                  go bottom
                  transac=trans
               endif
               append blank
               replace date_reele with dtoc(date())
               replace date with dtoc(djr)
               REPLACE code with wr_inv->code
               replace prix with wr_inv->p_vent_pub
               replace quantite with dff
               replace lot with cos2->lot
               replace time with time()
               replace num_trans with cos2->num_trans
               replace trans with transac+1
               replace etat with 'N'
               replace mode_sort with '15'
               replace nature with '2'
               replace initiat with cd_init
               dbcommitall()
            endif
            select 6
            exit
         endif
         skip
      enddo
      select 2
      skip
   enddo
   select 3
   replace stock_reel with qts
   replace stock_al with 1
   set order to 2
   keyboard chr(27)
   select 2
   return 2
   case lastkey()=27
   return 0
   otherwise
   return 1
endcase
function edcl
parameters mo,ch,fe
set cursor on
eta=0
do case
   case lastkey()=13 .or. sl=1
   nove=substr(sel[ch],1,4)
   cd=val(nove)
   re=ch
   return 0
   case lastkey()=27
   nove=substr(sel[ch],1,4)
   cd=val(nove)
   las=27
   re=ch
   return 0
   case lastkey()=-9
   i_cl=1
   page=0
   do while i_cl<sl
      cdo=val(substr(sel[i_cl],1,4))
      select 7
      use wr_ph0 index wr_ph0
      select 1
      use ph1 index ph1_n,ph1_c
      set order to 2
      select 4
      use ph2 index ph2_cd
      seek cdo
      do while .not. eof() .and. code=cdo
         if quant_stoc>0
            if test=0
               store 0 to ap,vp
               page=page+1
               set device to screen
               save screen to aa1
               setcolor(couleur22)
               @ 10,17 clear to  12,58
               @ 11,22 say "Inserez page:"+str(page,2,0)+ " et Taper sur une touche"
               wait ''
               setcolor(couleur2)
               restore screen from aa1
               set device to print
               set printer to lpt1
               @ 0,2 say identif
               @ 1,70 say date()
               @ 2,70 say time()
               @ 3,25 say "LISTE DES MEDICAMENTS DISPONIBLES"
               @ 3,72 say "PAGE:"+str(page,2,0)
               select 14
               use wr_ph09 index wr_ph09,wr_nph09
               select 4
               nbs=len(trim(c_cla))/2
               abs=1
               nbss=2
               do while abs<nbs
                  set relation to substr(c_cla,1,nbss) into wr_ph09
                  CL=len(trim(substr(crypt(wr_ph09->nom1,'OUSSAMA'),1,60)))
                  @ 3+abs,(40-CL/2) say substr(crypt(wr_ph09->nom1,'OUSSAMA'),1,60)
                  abs=abs+1
                  nbss=nbss+2
               enddo
               select 14
               use
               select 4
               l=4+abs
               @ l,0 say  ".-----------------------------.--------------------------.----------.---------."
               l=l+1
               @ l,0 say '|      NOM  COMMERCIAL        | NOM CHIMIQUE             |DATE PER. | P_VENTE  |'
               l=l+1
               @ l,0 say "|-----------------------------+--------------------------+----------+----------|"
               l=l+1
               mt1=0
               md1=0
               st=0
               test=1
            endif
            set relation to code into ph1
            @ l,0 say '|'
            @ l,1 say substr(ph1->nom_comm,1,29)
            @ l,30 say '|'
            set relation to ph1->dci into wr_ph0
            nn=wr_ph0->nom_comm
            @ l,31 say substr(crypt(nn,'OUSSAMA'),1,25)
            @ l,57 say '|'
            @ l,58 say date_per
            @ l,68 say '|'
            @ l,69 say p_vent_pub pict '99 999.99'
            @ l,79 say '|'
            l=l+1
         endif
         skip
      enddo
      i_cl=i_cl+1
   enddo
   @ l,0 say "'-----------------------------'--------------------------'----------'----------'"
   set device to screen
   setcolor(couleur22)
   return 2
   otherwise
   return 2
endcase
procedure col_or
setcolor(couleur22)
lr=recno()
do while .not. bof()
   set relation to 'I'+liste into ph_tables
   clr=trim(ph_tables->varia2)+'/b,gr+/g,b+/b,gr+/b'
   setcolor(clr)
   if 12+recno()<23
      if nature='1'
         @ 12+recno(),34 say upper(nom_comm)
      endif
      skip-1
   else
      exit
   endif
enddo
locate for recno()=lr
do while .not. eof()
   set relation to 'I'+liste into ph_tables
   clr=trim(ph_tables->varia2)+'/b,gr+/g,b+/b,gr+/b'
   setcolor(clr)
   if 12+recno()<23
      if nature='1'
         @ 12+recno(),34 say substr(upper(nom_comm),1,30)
      endif
      skip+1
   else
      exit
   endif
enddo
locate for recno()=lr
setcolor(couleur2)
return
procedure col_der
set relation to 'I'+liste into ph_tables
clr=trim(ph_tables->varia2)+'/b,gr+/g,b+/b,gr+/b'
setcolor(clr)
if nature='1'
   @ row(),34 say substr(upper(nom_comm),1,30)
endif
setcolor(couleur2)
return
procedure fich_tec
set color to w+/bg,gr+/g,b+/b,gr+/b
save screen to ecf7
@ 03,13 clear to 22,60
@ 02,12 to 23,61
@ 04,14  SAY "NOM:"
@ 05,14  SAY "    COMPOSITION  (DCI)       DOSAGE    UNITE"
@ 06,14  SAY "-"
@ 07,14  SAY "-"
@ 08,14  SAY "-"
@ 09,31 say '----------'
@ 10,14  SAY "CLASSES PHARMACOTHERAPEUTIQUES:"
@ 16,31 say '----------'
@ 17,14  SAY 'CLASSEMENT:'
@ 18,14  SAY "FORME:"
@ 19,14  SAY "CONDITIONNEMENT:"
@ 20,14  SAY "NOM MEDECIN:"
@ 20,35  SAY "NOM MALADE:"
@ 21,14  SAY "NB/JRS AVANT PREMP.:"
@ 21,40  SAY "STOCK ALERTE:"
set color to gr+/bg,gr+/g,b+/b,gr+/b
@ 04,20 say NOM_comm
set relation to dci into ph0
@ 06,15 say substr(crypt(ph0->nom_comm,'OUSSAMA'),1,28)+str(dosage,10,2)+' '+unite
set relation to dci_2 into ph0
@ 07,15 say if(dci_2=9999,'',substr(crypt(ph0->nom_comm,'OUSSAMA'),1,28)+str(dos_2,10,2)+' '+unite_2)
set relation to dci_3 into ph0
@ 08,15 say if(dci_3=9999 ,'',substr(crypt(ph0->nom_comm,'OUSSAMA'),1,28)+str(dos_3,10,2)+' '+unite_3)
clte=2
lclt=11
do while clte<=10
   set relation to substr(classe,1,clte) into therap
   @ lclt,12+clte say substr(crypt(therap->nom1,'OUSSAMA'),1,35)
   clte=clte+2
   lclt=lclt+1
   if substr(classe,clte-2,2)='00'
      exit
   endif
enddo
set relation to 'I'+recom into ph_tables
@ 17,25 say ph_tables->libelle
set relation to 'A'+posologie into ph_tables
@ 18,20 say ph_tables->libelle
set relation to 'C'+condit into ph_tables
@ 19,30 say ph_tables->libelle
@ 20,27  say malade
@ 20,49  say medecin
@ 21,34  say stock_s  pict "9999"
@ 21,53  say stock_al  pict '9999'
wait ''
rest screen from ecf7
return 2
return

function rff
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
endcase
