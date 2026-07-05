set safety off
set talk off
*identif=''
*autor='1'
set date french
showtime(1,70,.f.,"w+/b",.f.)
set date format to 'dd/mm/yyyy'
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
public jrouv,l1,c1,djivnt
vl=0
public vl
set safety off
set epoch to 1960
set key 28 to tota
close data
public qtt,equiv,aide,ec_dem,tot1,cl2,tp_tr,mtcr,qtdem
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
virg=.f.
mdfac=0
nfont := getfont()
STORE "" TO ECR,ECR1
fontselect(1)
vgapalette("g",30,01,10)
*vgapalette("r",15,32,10)
*gapalette("fg",30,01,10)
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
couleur5='w+/b,w+/b+,b+/b,r+/b'
**couleur2='w+/b,g/b+,g+/b,gr+/b'
couleur44='w/rg,w+/rg,b+/b,gr+/b'
couleur1='w+/br,gr+/g,b+/b,gr+/b'
couleur2='w+/b,gr+/g,b+/b,gr+/b'
couleur1='w+/r,gr+/b+,b+/b,gr+/b'
couleur7='w+/r,r/b+,b+/b,gr+/b'
couleur22='w+/g,gr+/g,b+/b,gr+/b'
*couleur22='w+/l,r+/l+,gb/l,g/l'
couleur3='w+/r,gr+/rb,b+/b,gr+/b'
couleur33='w+/bg,gr+/g+,b+/b,gr+/b'
*couleur22='w+/b,r/b+,b+/b,gr+/b'
couleur77='w+/w,r/b+,g+/b,gr+/b'
couleur9='r+*/b,g/b+,b+/b,gr+/b'
couleur8='w+/b,r/b+,b+/b,gr+/b'
setcolor(couleur2)
clear
@ 2,0 to 23,32
@ 02,66 to 09,78
@ 21,1 to 21,31
@ 12,64 to 23,69
@ 10,33 to 23,79
@ 24,50 say 'TOTAL ORDONNANCE:'
@ 0,0 SAY '('+trim(identif)+')'
set color to GR+/b
@ 0,37 SAY " V E N T E "
setcolor(couleur2)
@ 3,35 say 'Recherche Nom:'
@ 5,35 say 'Recherche Prix:'
@ 0,60 say trim(jrouv)+' '+trim(dtoc(djr))
public ram[3]
ram[1]='LOT'
ram[2]='DATE_PER'
ram[3]='PRIX'
***********
close data
select 10
use prp0 index prp_c,prp_n
select 5
use PH_tables index ph_tables
seek 'D'
declare nov2[25]
l=0
do while .not. eof() .and. codetb='D'
   if autor='1'
      l=l+1
      nov2[l]=CODE+' ' +libelle
   else
      if trim(varia3)='O'
         l=l+1
         nov2[l]=CODE+' ' +libelle
      endif
   endif
   skip
enddo
nv2=l
use
*-****************
select 11
use wr_tri
*index on descend(heure) to wrtri
index on heure to wrtri
public hh[1]
hh[1]='MONTANT'
select 5
use ph5
select 4
use ph2 index ph2_d_p &&,ph2_cd,ph2_prix,ph2_trans
select 3
use cos00 index cos_c,cos_n
set order to 2
select 6
use cos2 index cos_cd,n_cos
select 1
use ph1 index ph1_n,ph1_c
public tab[2],cab[3],GAB[2]
public dab[3],cap[2]
public tt[2],cc[2]
tab[1]='NOM_COMM'
*tab[2]='STOCK_REEL'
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
*enddo
*go top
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
*ap
tot=0
@ 11,34 say 'DESIGNATION'
@ 11,65 say 'QTTE PRIX'
@ 12,34 say replicate('Ä',45)
@ 12,64 say 'Â'
@ 12,69 say 'Â'
*save screen to ec_dem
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
      *     fontreset()
      clear
      exit
   elseif lastkey()=-1
      if  djntb>1
         niv=2
         select 3
         set order to 2
         go top
         keyboard(chr(19))
         *save screen to ecran1
         setcolor(couleur66)
         gab[1]=' C O S M E T I Q U E '
         set filter to stock_reel>0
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
               * keyboard(chr(24))
               keyboard(chr(19))
               *save screen to ecran1
               setcolor(couleur33)
               gab[1]=' P R E P A R A T I O N '
               go top
               dbedit(3,1,20,31,tab,'c15',0,gab,0,0)
               *   select 1
               if lastkey()=27 .or. lastkey()=-1  &&.or. lastkey()=19
                  keyboard(chr(24))
                  select 1
                  go top
               ENDIF
            endif
           *keyboard(chr(24))
            select 1
            go top
         endif
      endif
    * keyboard(chr(24))
   endif
enddo
close data
set escape on
showtime()
return
**********
function c14
parameters ch,lc
setcolor(couleur2)
l1=row()
c1=col()
l2=row()
c2=col()
set cursor on
*****
*nb=0
ls=0
@ 3,49 say space(14)
@ 3,49 say substr(var,1,14)
@ 6,35 say if(virg=.f.,'Sans Virgule','Avec Virgule')
@ 7,35 say if(qtdem=1,'Quantite=1','          ')
select 11
go top
l=3
do while .not. eof()
   @ l,67 say montant pict '999 999.99'
   l=l+1
   skip
enddo
select 1
*********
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
   * go bottom
   public cav[1]
   cav[1]='999 999.99'
   go top
   keyboard chr(3)
   ak=' '
   aj='Ä'
   if tot1>0
      @ 24,cl2 say '('+ltrim(str(tot1,9,2))+')+='+str(tot1,9,2)
      cl2=cl2+len(ltrim(str(tot1,9,2)))+3
   endif
   dbedit(1,67,8,76,hh,'ajt',cav,ak,aj)
   rest screen from ajt1
   select 1
   return 1
   case lastkey()=-4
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
   select 16
   use wr_ph9
   index on code to wr_ph9
   select 12
   go top
   do while .not. eof()
      if nature='02'
         if code=space(4) .and. len(trim(nom))=0
            select 16
            append blank
            replace nom with '(*)'+ph9->reference
            replace montant with ph9->montant_d-ph9->montant_c
            replace reference with ph9->reference
         else
            cd_cl=code
            select 16
            seek cd_cl
            if eof()
               append blank
               replace code with cd_cl
               replace nom with ph9->nom
               replace reference with ph9->reference
               replace montant with ph9->montant_d-ph9->montant_c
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
   select 16
   delete for montant=0
   pack
   public nt[2]
   nt[1]='NOM'
   nt[2]='MONTANT'
   index on nom to wr_ph9
   go top
   keyboard(chr(32))
   setcolor(couleur77)
   @ 4,20 clear to 22,73
   setcolor(couleur7)
   @ 3,19 clear to 21,71
   @ 4,19 to 21,71
   @ 3,25 say 'PAIEMENT DES CREDITS EN COURS'
   @ 18,20 to 18,70
   dbedit(5,20,17,70,nt,'pcr',0,0,0,0)
   setcolor(couleur2)
   rest screen from pcr1
   keyboard chr(32)
   select 16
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
   *  @ 13,45 say Nm_RB
   do remb
   select 2
   go top
   ecr=savescreen(10,33,21,79)
   @ 11,34 clear to 22,78
   @ 13,35 to 20,76
   @ 11,34 say 'REMBOURSEMENT CACH (ESPECE) '
   @ 12,37 say Nm_RB
   setcolor(couleur66)
   * ram[3]='PRIX'
   dbedit(14,36,19,75,ram,'rmb')
   setcolor(couleur2)
   do case
      ****************************************************
      ******************************************************************
      case lastkey()=13
      qt=0
      @ 21,40 say 'QUANTITE A REMBOURSEE:' GET  QT pict '9 999'  valid valqt(qt)
      read
      if qt>0
         do val_vt
         if lastkey()=13
            nrd=num_trans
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
   *set filter to stock_reel>0
   set order to 2
   select 4
   use ph2 index ph2_dper
   go top
   store date() to d_deb,d_fin
   @ 7,35 say 'Date de peremption avant '
   @ 8,45 say 'le:' get d_deb
   read
   * 07,40 say 'Patience Recherche en cours'
   declare sel[300]
   declare seb[300]
   sl=1
   do while .not. eof()
      set relation to code into ph1
      if quant_stoc>0  .and. if(key_stat=-18,ctod(date_per)-ph1->stock_s<=date(),ctod(date_per)<=d_deb)
         sel[sl]=substr(ph1->nom_comm,1,21)+'³'+str(quant_stoc,8,2)+'³' +date_per +'³'+lot+'³'+str(p_vent_pub,8,2)
         sl=sl+1
         if sl=299
            exit
         endif
      endif
      skip
   enddo
   select 4
   use ph2 index ph2_cd
   setcolor(couleur66)
   if sl>10
      @ 6,08 clear to 19,67
      @ 6,08 to 19,68
   else
      @ 6,08 clear to 8+sl,67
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
   setcolor(couleur66)
   vsl=achoice(9,09,17,67,sel,0,'sel2',0,0)
   clear typeahead
   keyboard chr(4)+chr(4)
   vl=2
   rest screen from sll1
   select 1
   use ph1 index ph1_n,ph1_c
   *set filter to stock_reel>0
   set order to 1
   return 1
   CASE lastkey()=-9
   select 2
   use wr
   zap
   tot=0
   *clear typeahead
   keyboard chr(19)  &&+chr(4)
   *  rest screen from ec_dem
   restscreen(10,33,23,79,ec_dem)
   *vl=2
   select 1
   return 2
   CASE lastkey()=07
   * 2,10 say space(20)
   var=''
   c11=1
   return 1
   CASE lastkey()=4
   select 2
   go top
   tot =0
   sum all prix*quantite to tot
   @ 24,68 say tot pict '9 999 999.99'
   go bottom
   skip-10
   keyboard chr(3)+chr(3)
   * keyboard chr(4)+chr(3)+chr(3)
   lc=2
   sep='ÂÄÄÄÄÄÄÄÄ'
   setcolor(couleur2)
   if vl=1
      vl=0
      keyboard chr(150)
   endif
   dbedit(11,34,22,78,cab,'alp',dab,cap,sep,'³')
   keyboard chr(32)
   nb=0
   ns=0
   test=0
   do col_der
   return 0
   case lastkey()=-40
   do therap
   select 1
   *******************
   if lastkey()=-40
      keyboard chr(19)
   else
      keyboard chr(202)
   endif
   return 2
   *case  lastkey()=-41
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
      declare sel[100]
      declare seb[100]
      * do while substr(classe,1,ld)=c_cla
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
      setcolor(couleur2)
      rest screen from sll1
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
   use ph1 index ph1_n,ph1_c
   return 1
   case lastkey()=201
   select 4
   use ph2 index ph2_d_p
   seek c_dci
   if .not. eof()
      declare sel[60]
      declare seb[60]
      select 1
      use ph1 index ph1_n,ph1_c
      *set filter to stock_reel>0
      set order to 2
      select 4
      sl=1
      set relation to code into ph1
      do while c_dci=dci
         if quant_stoc>0
            sel[sl]=str(code,4,0)+'³'+substr(ph1->nom_comm,1,30)+'³'+str(p_vent_pub,8,2)+'³'+date_per
            seb[sl]=p_vent_pub
            sl=sl+1
         endif
         skip
      enddo
      if sl>1
         save screen to sll1
         setcolor(couleur22)
         if sl>10
            @ 6,08 clear to 19,67
            @ 6,08 to 19,68
         else
            @ 6,08 clear to 7+sl,67
            @ 6,08 to 7+sl,68
         endif
         * setcolor(couleur22)
         vsl=achoice(7,09,17,65,sel,0,'sel2',0,0)
         setcolor(couleur2)
         rest screen from sll1
         *************************************************
         select 1
         use ph1 index ph1_n,ph1_c
         set order to 2
         seek cd
         nm=nom_comm
         use ph1 index ph1_n,ph1_c
         seek nm
         keyboard(chr(32))+chr(13)
         *****************
         return 1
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
   ******************************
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
      elseif malade .and. .not. medecin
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
      elseif .not. malade .and.  medecin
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
   dt_per=ctod('01/01/2010')
   do while .not. eof() .and. code=cdc
      if quant_stoc>0  .and. ctod(date_per)>date()
         if dt_per>=ctod(date_per) &&.and. ind1>0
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
      do while cdc=code
         if p_vent_pub=nb .and. quant_stoc>0
            exit
         endif
         skip
      enddo
   endif
   if ctod(date_per)<date()+ph1->stock_s
      save screen to dtpr
      set color to r+*/b
      @ 21,35 say 'Date de Peremption Tr‚s Proche'
      @ 22,45 say date_per
      setcolor(couleur2)
      wait''
      keyboard chr(32)
      rest screen from dtpr
   endif
   if code=cdc
      select 2
      go top
      locate for code=ph1->code
      if eof()
         append blank
         REPLACE code with ph2->code
         REPLACE dci with ph2->dci
        *set relation to code into ph1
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
         dbedit(11,34,22,78,cab,'alp',dab,cap,sep,'³')
         keyboard chr(32)
         select 1
         nb=0
         ns=0
         test=0
         var=''
         @ 3,49 say space(14)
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
         declare sel[60]
         select 1
         use ph1 index ph1_n,ph1_c
         *set filter to stock_reel>0
         set order to 2
         select 4
         set relation to code into ph1
         do while nb=p_vent_pub
            if quant_stoc>0
               tstqt=1
               il=1
               do while il<=sl
                  if substr(sel[il],1,4)=str(code,4,0)
                     exit
                  endif
                  il=il+1
               enddo
               if il>sl
                  sl=sl+1
                  sel[sl]=str(code,4,0)+'³'+substr(ph1->nom_comm,1,30)+'³'+str(p_vent_pub,8,2)
               endif
            endif
            skip
         enddo
         ***************
         if tstqt=0
            tone(300,3)
            tone(300,3)
            select 1
            use ph1 index ph1_n,ph1_c
            *set filter to stock_reel>0
            var=''
            nb=0
            c11=1
            keyboard(chr(32))
            return 1
         endif
         *****************
         save screen to sll1
         setcolor(couleur22)
         if sl>10
            @ 6,11 clear to 19,65
            @ 6,11 to 19,65
         elseif sl>1
            @ 6,11 clear to 7+sl,65
            @ 6,11 to 7+sl,65
         endif
         * setcolor(couleur22)
         if sl=1
            nove=substr(sel[1],1,4)
            cd=val(nove)
            *  keyboard chr(13)
         elseif sl>1
            vsl=achoice(7,12,18,64,sel,0,'sel2',0,0)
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
            *set filter to stock_reel>0
            var=''
            nb=0
            c11=1
            keyboard(chr(32))
            return 1
         endif
      endif
      select 1
      use ph1 index ph1_n,ph1_c
      *set filter to stock_reel>0
      set order to 2
      seek cd
      nm=nom_comm
      use ph1 index ph1_n,ph1_c
      *set filter to stock_reel>0
      seek nm
      if stock_reel>0
         Keyboard(chr(32))+chr(13)
      else
         nb=0
         tone(300,3)
         tone(300,3)
         keyboard chr(32)
         select 1
         **use ph1 index ph1_n,ph1_c
         go top
      endif
      return 1
   else
      tone(300,3)
      tone(300,3)
      select 1
      use ph1 index ph1_n,ph1_c
      *set filter to stock_reel>0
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
   *   keyboard(chr(32))
   return 1
endCASE
function alp
parameters ch,lc
*vl=0
l1=row()
c1=col()
las=0
if mdfac=1
   return 0
endif

setcolor(couleur2)
@ 24,50 say 'TOTAL ORDONNANCE:'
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
   keyboard(chr(32))
   *   restore screen from a11
   setcolor(couleur2)
   keyboard(chr(32))
   *select 1
   return 0
   case lastkey()=19 .and. lc=1
   *keyboard(chr(-1))
   setcolor(couleur2)
   * rest screen from a1
   *go top
   return 0
   case lastkey()=32
   keyboard(chr(32))
   setcolor(couleur66)
   * rest screen from a1
   select 1
   return 0
   **********************
   case lastkey()=-5  .and. nature='1'
   cdc=code
   select 1
   use ph1 index ph1_n,ph1_c
   set order to 2
   seek cdc
   nm=nom_comm
   ds1=dosage
   ds2=dos_2
   ds3=dos_3
   unt=unite
   unt2=unite_2
   unt3=unite_3
   select 2
   dc_i=dci
   p_v=prix
   select 4
   use ph2 index ph2_d_p
   seek dc_i
   if .not. eof()
      declare sel[60]
      declare seb[60]
      declare sec[60]
      declare lec[60]
      * declare bec[60]
      select 4
      sl=0
      set relation to code into ph1
      do while dc_i=dci
         if ph1->dosage=ds1 .and. ph1->unite=unt .and. ph1->stock_reel>0 .and. quant_stoc>0
            sl=sl+1
            sel[sl]=str(code,4,0)+'³'+substr(ph1->nom_comm,1,25)+'³'+str(p_vent_pub,8,2)+'³'+date_per+'³'+str(quant_stoc,8,2)
            seb[sl]=p_vent_pub
            sec[sl]=num_trans
            lec[sl]=quant_stoc
            *      bec[sl]=code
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
         @ 6,08 clear to 19,67
         @ 6,08 to 19,68
      else
         @ 6,08 clear to 7+sl,67
         @ 6,08 to 7+sl,68
      endif
      * setcolor(couleur22)
      vsl=achoice(7,09,17,67,sel,0,'sel2',0,0)
      setcolor(couleur2)
      rest screen from sll1
      *************************************************
      *keyboard chr(13)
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
      *trs=num_trans
      cdc=code
      lt=lot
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
      *set filter to stock_reel>0
      select 2
      replace nom_comm with nc
      sum all prix*quantite to tot
      @ 24,68 say tot pict '9 999 999.99'
      keyboard ''
      go top
      return 2
   else
      keyboard chr(65)
      select 2
      return 2
   endif
   case (lastkey()=-4 .or. lastkey()=150) .and. tot#0
   * save screen to ecval
   ec_val=savescreen(06,17,07+nv2,45)
   setcolor(couleur22)
   @ 08,19 clear to 07+nv2,45
   @ 06,17 to 07+nv2,45
   @ 07,18 clear to 06+nv2,44
   rang=1
   fen=1
   var=achoice(7,18,18,44,nov2,0,'ss2',rang,fen)
   setcolor(couleur2)
   restscreen(06,17,07+nv2,45,ec_val)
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
      if cod_p='02'
         save screen to ecval
         set cursor on
         setcolor(couleur44)
         @ 08,25 clear to 12,78
         @ 08,25 to 12,78
         cdfrs=space(4)
         nmld=space(25)
         medc=space(30)
         rms=0
         @ 09,26 say 'Code Client:' get cdfrs pict '@!' valid(valmld(cdfrs))
         @ 10,26 say 'Client de passage Ou Reference:' get medc valid(valfr(medc)) pict '@!'
        * @ 11,26 say 'Versement:' get rms pict '999 999.99' valid valvrs1(rms)
         @ 11,26 say if(virg=.f.,'Versement (Sans Virgule)','Versement (Avec Virgule)') get rms pict if(virg=.f.,'999 999 999','9 999 999.99') valid valvrs1(rms)
         read
         rms=if(virg=.f.,rms/100,rms)
         rest screen from ecval
      elseif cod_p='07'
         tp_tr='03'
         save screen to ecval
         set cursor on
         setcolor(couleur44)
         select 12
         use ph3 index ph3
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
         *medc=adresse
         rms=0
         rest screen from ecval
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
                  if code=wr->code .and. p_vent_pub=wr->prix  .and. quant_stoc>=wr->quantite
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
      * rest screen from ec_dem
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
      @ 24,68 say tot pict '9 999 999.99'
      *select 1
      vl=2
      keyboard chr(4)
      dbcommitall()
      return 1
      otherwise
      restscreen(06,17,07+nv2,45,ec_val)
      * @11,34 clear to 22,78
      vl=2
      var=''
      *lear typeahead
      *    keyboard chr(4)
      return 1
   endcase
   case lastkey()=200 .and. lc=2 .and.  nature='3'
   champ=field(07)
   vari=&champ
   tot=tot-(quantite*prix)
   @ 24,68 say tot pict '9 999 999.99'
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
   @ 24,68 say tot pict '9 999 999.99'
   keyboard chr(27)
   return 2
   case lastkey()=200 .and. lc=2 .and.  nature='2'
   champ=field(07)
   vari=&champ
   tot=tot-(quantite*prix)
   @ 24,68 say tot pict '9 999 999.99'
   setcolor(couleur8)
   vari=if(vari=0,qtdem,vari)
   * keyboard chr(13)
   if qtdem=1
      keyboard chr(13)
   endif
   setcursor(3)
   @ l1,c1 get vari pict '9999' valid(valqt3(vari))
   setcolor(couleur2)
   read
   setcursor(0)
   replace quantite with vari
   tot=tot+(vari*prix)
   @ 24,68 say tot pict '9 999 999.99'
   keyboard chr(27)
   return 2
   case lastkey()=200 .and. lc=2  .and. nature='1'
   clear typeahead
   set escape off
   champ=field(07)
   vari=&champ
   tot=tot-(quantite*prix)
   @ 24,68 say tot pict '9 999 999.99'
   setcolor(couleur8)
   vari=if(vari=0,qtdem,vari)
   *keyboard chr(13)
   if qtdem=1
      keyboard chr(13)
   endif

   setcursor(3)
   @ l1,c1 get vari pict '9999' valid(valqt1(vari))
   setcolor(couleur2)
   read
   setcursor(0)
   replace quantite with vari
   tot=tot+(vari*prix)
   @ 24,68 say tot pict '9 999 999.99'
   keyboard chr(27)
   return 2
   case lastkey()=13 .and. lc=2  .and. nature='3'
   set escape off
   niv=3
   champ=field(07)
   vari=&champ
   tot=tot-(quantite*prix)
   @ 24,68 say tot pict '9 999 999.99'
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
   @ 24,68 say tot pict '9 999 999.99'
   return 2
   case lastkey()=13 .and. lc=2  .and. nature='2'
   set escape off
   niv=2
   champ=field(07)
   vari=&champ
   tot=tot-(quantite*prix)
   @ 24,68 say tot pict '9 999 999.99'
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
   @ 24,68 say tot pict '9 999 999.99'
   return 2
   **********************
   case lastkey()=13 .and. lc=2  .and. nature='1'
   clear typeahead
   set escape off
   niv=1
   champ=field(07)
   vari=&champ
   tot=tot-(quantite*prix)
   @ 24,68 say tot pict '9 999 999.99'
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
   @ 24,68 say tot pict '9 999 999.99'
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
   keyboard(chr(32))
   rest screen from a1
   setcolor(couleur2)
   sum quantite*prix to tot
   go top
   @ 24,68 say tot pict '9 999 999.99'
   keyboard(chr(5))
   return 2
endcase


function valbdc
parameter cdc
select 8
use ph8
index on code to ph8
seek cdc
sss=0
if eof()
   sss=1
   return .t.
else
   select 8
   use
   select 2
   return .t.
endif
function tcli
parameters ch,lc
set cursor on
ls=0
l1=row()
c1=col()
*hamp=field(lc)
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
*elect 3
set cursor on
eta=0
do case
   case lastkey()=13
   cod_p=substr(nov2[ch],1,2)
   et=substr(nov2[ch],29,1)
   las=13
   return 0
   case lastkey()=27
   *eyboard chr(4)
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
   case lastkey()=13 .or. sl=1
   nove=substr(sel[ch],1,4)
   * cd=bec[ch]
   cd=val(nove)
   re=ch
   return 0
   case lastkey()=27
   nove=substr(sel[ch],1,4)
   cd=val(nove)
   * cd=bec[ch]
   las=27
   re=ch
   return 0
   otherwise
   return 2
endcase
*/*******************************************************************
function c15
parameters ch,lc
set cursor on
*****
ls=0
l1=row()
c1=col()
@ 3,49 say space(14)
@ 3,49 say substr(var,1,14)
set relation to code into ph2
*@ 22,1 say 'QUANTITE EN STOCK:'
@ 22,20 say stock_reel  pict '99 999'
@ 22,28 say if(stock_al=0,'Ä','*')
DO CASE
   case  (lastkey()=-2 .or. lastkey()=-12) .and. niv=2
   cd_rb=code
   nm_rb=NOM_COMM
   do inv_cos
   select 2
   use wr
   zap
   keyboard chr(32)
   select 3
   set order to 2
   return 1
   case  lastkey()=2  .and. niv=2
   cd_rb1=code
   nm_rb=NOM_COMM
   *  @ 13,45 say Nm_RB
   do remb1
   select 2
   go top
   ecr=savescreen(10,33,21,79)
   @ 11,34 clear to 22,78
   @ 13,35 to 20,76
   @ 11,34 say 'REMBOURSEMENT CACH (ESPECE) '
   @ 12,37 say Nm_RB
   setcolor(couleur66)
   *ram[3]='PRIX_Vente'
   dbedit(14,36,19,75,ram,'rmb')
   setcolor(couleur2)
   do case
      ****************************************************
      ******************************************************************
      case lastkey()=13
      qt=0
      @ 21,40 say 'QUANTITE A REMBOURSEE:' GET  QT pict '9 999'  valid valqt(qt)
      read
      if qt>0
         do val_vt
         if lastkey()=13
            nrd=num_trans
            select 6
            use cos2 index cos_cd,n_cos
            seek cd_rb1
            do while .not. eof() .and. code=cd_rb1
               if num_trans=nrd
                  replace quant_stoc with quant_stoc+qt
                  replace quant_sort with quant_sort-qt
                  select 3
                  use cos00 index cos_c,cos_n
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
   set order to 2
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
   *keyboard chr(4)+chr(4)
   *clear typehead
   clear typeahead
   select 3
   return 2
   CASE lastkey()=-9
   select 2
   use wr
   zap
   tot=0
   select 3
   return 1
   CASE lastkey()=07
   *@ 2,10 say space(len(var))
   var=''
   c11=1
   return 1
   CASE lastkey()=4
   select 2
   go top
   tot =0
   sum all prix*quantite to tot
   @ 24,68 say tot pict '9 999 999.99'
   go bottom
   skip-10
   keyboard  chr(3)+chr(3) &&chr(200)
   lc=2
   sep='ÂÄÄÄÄÄÄÄÄ'
   setcolor(couleur2)
   dbedit(11,34,22,78,cab,'alp',dab,cap,sep,'³')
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
      if  stock_reel=0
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
      use cos2 index cos_cd,n_cos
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
      do while cdc=code
         if  quant_stoc>0 .and. if(nb=0,nb=0,nb=prix_vente)
            exit
         endif
         skip
      enddo
      select 2
      go top
      locate for code=cos2->code
   elseif niv=3
      select 2
      go top
      locate for code=prp0->code
   endif
   if eof()
      append blank
      if niv=2
         REPLACE code with cos2->code
         REPLACE nom_comm with cos2->nom_comm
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
      dbedit(11,34,22,78,cab,'alp',dab,cap,sep,'³')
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
         declare sel[60]
         select 3
         use cos00 index cos_c,cos_n
         set order to 2
         select 6
         set relation to code into cos00
         do while nb=prix_vente
            if quant_stoc>0
               il=1
               do while il<=sl
                  if substr(sel[il],1,4)=str(code,4,0)
                     exit
                  endif
                  il=il+1
               enddo
               if il>sl
               sl=sl+1
               sel[sl]=str(code,4,0)+'³'+substr(nom_comm,1,30)+'³'+str(prix_vente,8,2)
               endif
            endif
            skip
         enddo
         save screen to sll1
         setcolor(couleur22)
         if sl>10
            @ 6,11 clear to 19,65
            @ 6,11 to 19,65
         else
            @ 6,11 clear to 7+sl,65
            @ 6,11 to 7+sl,65
         endif
         * setcolor(couleur22)
         if sl=1
            keyboard chr(13)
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
      select 3
      use cos00 index cos_c,cos_n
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
   endif
   keyboard(chr(32))
   return 2
   OTHERWISE
   *   keyboard(chr(32))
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
   * @ 3,40 say 'Recherche Nom:'
   keyboard(chr(19))
   setcolor(couleur5)
   niv=1
   dbedit(3,1,22,31,dci,'c8',0,dc,0,'³')
   if lastkey()=-41
      select 1
      restore screen from mc18
      return
   elseif lastkey()=4
      *clear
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
*set filter to stock_reel>0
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
   * @ 3,40 say 'Recherche Nom:'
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
      *clear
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
*set filter to stock_reel>0
keyboard ''
restore screen from mc18
return
function c9 &&(MAT2,famm,class, name3 ,mess4)
*parameters ch,lc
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
*parameters ch,lc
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
********************
procedure remb1
*parameters cd_rb1
select 6
use cos2 index cos_cd,n_cos
seek cd_rb1
if eof()
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to beta
   return .f.
   * set order to 1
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
   * set order to 1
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
      return .f.
   else
      select 4
      do while code=wr->code  .and. p_vent_pub=wr->prix
         if vari<=quant_stoc
            select 2
            replace quant_stoc with ph2->quant_stoc
            replace num_trans with ph2->num_trans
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
         return .t.
      elseif vari=0
         tone(246.90)
         tone(246.60)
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
select 1
acc=code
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
   *ECR1=SAVESCREEN(24,1,24,40)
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
   * restscreen(24,1,24,40,ecr1)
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
   mtcr=str(montant,9,2)
   @ 24,cl2 say '('+ltrim(mtcr)+')+='+str(tot1,9,2)
   cl2=cl2+len(ltrim(mtcr))+3
   keyboard chr(32)
   return 1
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
endif
select 12
use ph3
index on raison to ph3
set filter to nature='02'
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
   if cdfrs='0000'
      @ 09,36 say 'Nom Malade:' get nmld pict '@!'
      read
   endif
   rest screen from ecval1
   keyboard raison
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
var9=achoice(7,18,18,44,nov2,0,'ss2',rang,fen)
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
   case lastkey()=27
   return 0
   case lastkey()=13
   vrs=0
   set cursor on
   @ 19,20 say 'Reglement de :'+trim(substr(nom,1,30))+str(montant,10,2)
   @ 20,22 say if(virg=.f.,'Versement (Sans Virgule)','Versement (Avec Virgule)') get vrs pict if(virg=.f.,'999 999 999','9 999 999.99') valid valvrs(vrs)

   read
   vrs=if(virg=.f.,vrs/100,vrs)
   mtdet=montant
   if vrs>0
      if code=space(4)
         rf=reference
         select 12
         set order to 2
         seek rf
         do while rf=reference
            if montant_d=mtdet+montant_c .and. montant_d-montant_c>=vrs
               replace ph9->montant_c with montant_c+vrs
               replace ph9->date_reg with dtoc(djr)
               exit
            endif
            skip
         enddo
         set order to 1
         select 16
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
         select 16
         replace montant with montant-(vrs)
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
   return .t.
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
   seek cd_rb
   if .not. eof()
      do while code=cd_rb .and. .not. eof()
         if if(lastkey()=-12,quant_stoc>=0,quant_stoc>0)
            rc=recno()
            select 2
            append blank
            replace code with cd_rb
            replace lot with cos2->lot
            * replace date_per with cos2->date_per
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
*inv[1]='substr(NOM_COMM,1,30)'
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
*qtss=0
setcolor(couleur1)
ecr=savescreen(4,04,8+lg,74)
@ 04,04 clear to 8+lg,74
@ 05,04 to 8+lg,74
@ 6+lg,5 say replicate('Ä',69)
@ 04,06 say Nm_RB
@ 04,40 say 'Stock_Th.:'+ltrim(str(qtss,8,0))
@ 04,55 say 'Stock_Nv.:'+ltrim(str(qtss,8,0))
setcolor(couleur22)
@ 7+lg,5 say "TAB/Saisie Directe   FIN/Modification.   F10/Enregist.  ECHAP/Quitter"
setcolor(couleur1)
cHOIX=DBEDIT(06,5,5+lg,73,inv,'bcc',ivn,iv,sep,'³')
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
   * set order to 1
else
   select 4
   use ph2 index ph2_cd
   copy stru to wr_inv
   select 2
   use wr_inv
   select 4
   seek cd_rb
   if .not. eof()
      do while code=cd_rb .and. .not. eof()
         if if(lastkey()=-12,quant_stoc>=0,quant_stoc#0)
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
            replace quant_sort with quant_stoc
            replace dci with rc
            select 4
         endif
         skip
      enddo
      select 2
      sum quant_sort to qtss
      select 4
      *   return
   endif
endif
select 2
declare inv[11],iv[11],ivn[11]
go top
*inv[1]='substr(NOM_COMM,1,30)'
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
*qtss=0
setcolor(couleur1)
ecr=savescreen(4,04,8+lg,74)
@ 04,04 clear to 8+lg,74
@ 05,04 to 8+lg,74
@ 6+lg,5 say replicate('Ä',69)
@ 04,06 say Nm_RB
@ 04,40 say 'Stock_Th.:'+ltrim(str(ph1->stock_reel,8,0))
@ 04,55 say 'Stock_Nv.:'+ltrim(str(qtss,8,0))
setcolor(couleur22)
@ 7+lg,5 say "TAB/Saisie Directe   FIN/Modification.   F10/Enregist.  ECHAP/Quitter"
setcolor(couleur1)
cHOIX=DBEDIT(06,5,5+lg,73,inv,'bll',ivn,iv,sep,'³')
select 1
set order to 1
setcolor(couleur2)
restscreen(04,04,8+lg,74,ecr)
keyboard chr(32)
return
function bll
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
   * setcolor(couleur2)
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
   case lastkey()=13 .and. lc=6
   champ=field(10)
   vari=&champ
   *  setcolor(couleur22)
   vari=if(vari=0,qtdem,vari)
   keyboard chr(13)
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
   * setcolor(couleur2)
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
            replace NOM_COMM with cos2->nom_comm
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
            * set order to 2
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
   * cd=bec[ch]
   cd=val(nove)
   re=ch
   return 0
   case lastkey()=27
   nove=substr(sel[ch],1,4)
   cd=val(nove)
   * cd=bec[ch]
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
* 13,34 clear to 22,63
setcolor(couleur22)
lr=recno()
do while .not. bof()
if liste='01'
setcolor(couleur11)
elseif liste='02'
setcolor(couleur12)
elseif liste='03'
setcolor(couleur13)
elseif liste='04'
setcolor(couleur14)
endif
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
if liste='01'
setcolor(couleur11)
elseif liste='02'
setcolor(couleur12)
elseif liste='03'
setcolor(couleur13)
elseif liste='04'
setcolor(couleur14)
endif
if 12+recno()<23
  if nature='1'
  @ 12+recno(),34 say upper(nom_comm)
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
*rowse()
if liste='01'
setcolor(couleur11)
elseif liste='02'
setcolor(couleur12)
elseif liste='03'
setcolor(couleur13)
elseif liste='04'
setcolor(couleur14)
endif
  if nature='1'
  @ row(),col() say upper(nom_comm)
  endif
setcolor(couleur2)
return
