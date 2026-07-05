
close data
restore from journee.sps additive
couleur1='w+/br,gr+/g,b+/b,gr+/b'
couleur2='w+/b,gr+/b,b+/b,gr+/b'
couleur1='w+/r,gr+/b+,b+/b,gr+/b'
couleur7='w+/r,r/b+,b+/b,gr+/b'
couleur22='w+/r,gr+/g,b+/b,gr+/b'
setcolor(couleur2)
public frs,SEL,DL,tpe,rep,var,rep_edit
var=''
frs=space(4)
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
   v=achoice(4,01,6+i,38,exe,0,'rel2',0,0,0)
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
select 6
use ph02
zap
select 2
use wr_pinv
zap
select 5
use therap index therap
*index on crypt(nom1,'OUSSAMA') to c_therap
select 8
use ph0 index ph0_c,ph0_n
select 4
use ph3
index on code to ph3
public sel,lb
 dirchange('&rep')
select 10
use ph1
 index on code to ph1_c
select 1
use ph2
index on num_trans to p_trs
save screen to alp
public net[2]
net[1]='substr(LIBELLE,1,25)'
net[2]='ETAT'
select 6
append from ph_tables for  codetb='F'
replace all etat with 'N'
go bottom
r=recno()
index on code to ph02
go top
save screen to et2
a=' '
b=' '
@ 3,0 to 7+r,39
sel='  '
keyboard chr(200)
dbedit(4,01,6+r,38,net,'l2',0,0,0,0)
do case
   case lastkey()=27
   dirchange('&bb')
   close data
   return
endcase
****************************************************
select 3
use ph3_f
index on trans_ph2 to p_trans
select 1
go top
@ 15,15 say 'Patience Preparation en cours'
do while .not. eof()
   @ 16,35 say '/'+str(r,6,0)
   @ 16,29 say recno() pict '999999'
   trs=num_trans
   tpe=''
   select 3
   seek trs
   if .not. eof()
      tpe=type
   else
   endif
   select 1
   set relation to tpe into ph02
   if ph02->etat='O' .and. quant_stoc>0
      select 2
      append blank
      replace date_per with ph2->date_per
      replace code with ph2->code
      replace prix_achat with ph2->prix_achat
      replace prix_vente with ph2->prix_vente
      replace p_vent_pub with ph2->p_vent_pub
      replace num_trans with ph2->num_trans
      replace quantite with ph2->quant_stoc
      replace fourniss with ph2->fourniss
      replace shp with ph2->shp
      replace lot with ph2->lot
      set relation to code into ph1
      replace nom_comm with ph1->nom_comm
      replace classe with ph1->classe
      replace dci with ph1->dci
      select 1
   endif
   skip
enddo
select 2
go top
sum quantite*prix_vente to tpv
sum quantite*prix_achat to tpc
sum quantite*shp to tshp
clear
set relation to code into ph1
declare tab[6],dab[6]
index on nom_comm to inv_n
index on ctod(date_per) to inv_p
index on classe to inv_cl
index on dci to inv_dci
index on p_vent_pub to inv_pri
index on quantite to inv_qt
do while .t.
   setcolor(couleur22)
   @ 4,34 to 11,63
   @ 5,35 prompt "      NOM COMMERCIAL        "
   @ 6,35 prompt "      DATE PEREMPTION       "
   @ 7,35 prompt "   CLASSES PHARMACOTHERAP.  "
   @ 8,35 prompt "   DENOMINATION COMMUNE     "
   @ 9,35 prompt "      SUIVANT P_P_A         "
   @ 10,35 prompt "      QUANTITE EN STOCK     "
   menu to choix
   save screen to a1
   *et key 28 to rech
   do case
      case choix= 0
      * clear
      dirchange('&bb')
      return
      case choix= 1
      set index to inv_n
      lb="   NOM COMMERCIAL        "
      case choix= 2
      set index to inv_p
      lb= "   DATE PEREMPTION       "
      case choix= 3
      set index to inv_cl
      lb="CLASSES PHARMACOTHERAP.  "
      case choix= 4
      set index to inv_dci
      lb="DENOMINATION COMMUNE     "
      case choix= 5
      set index to inv_pri
      lb="SUIVANT P_P_A            "
      case choix= 6
      set index to inv_qt
      lb="  QUANTITE EN STOCK      "
   endcase
   if lastkey()=27
      dirchange('&bb')
      close data
      return
   endif
   TAB[1]='NOM_COMM'
   TAB[2]='QUANTITE'
   TAB[3]='LOT'
   TAB[4]='DATE_PER'
   TAB[5]='PRIX_ACHAT'
   TAB[6]='P_VENT_PUB'
   dab[1]='!!!!!!!!!!!!!!!!!!!!!!!!!'
   dab[2]='9999'
   dab[3]='!!!!!!!!!'
   dab[5]='99999.99'
   dab[6]='99999.99'
   setcolor(couleur2)
   *keyboard chr(32)
   go top
   store 0 to mtshp,mtpp,mtgl,mtach
   go top
   sep='ÂÄÄÄÄÄÄÄÄ'
   @ 0,25 say 'ETAT DES STOCKS EN DATE DU :'+ exer &&oc(date())
   @ 1,35 say 'SUIVANT:'
   @ 2,25 say lb
   @ 22,50 say 'Total Achat:'
   @ 23,50 say 'Total Vente:'
   @ 24,50 say 'Total Shp:'
   @ 22,63 say tpc pict '999 999 999.99'
   @ 23,63 say tpv pict '999 999 999.99'
   @ 24,63 say tshp pict '999 999 999.99'
   @3,0 to 24,79
   @21,1 to 21,78
   cHOIX =DBEDIT (04,1,20,78,TAB,'sst',dab,0,sep,'³')
enddo
function sst
parameters a,b
set relation to substr(classe,1,2) into therap
@ 22,1 say 'CLASSE:'+substr(crypt(therap->nom,'OUSSAMA'),1,35)
set relation to dci into ph0
@ 23,1 say 'DCI:'+substr(crypt(ph0->nom_comm,'OUSSAMA'),1,35)
do case

   CASE lastkey()=8
   lng=len(trim(var))
   var=substr(var,1,lng-1)
   @ 2,54 say space(20)
   @ 2,54 say var
   seek var
   keyboard chr(32)
   return 2

   CASE (lastkey()>64 .and. lastkey()<91)  .or. lastkey()=45 .or. (lastkey()>96 .and. lastkey()<123) &&.or. lastkey()=(32)
   var1=var
   var=var+ltrim(UPPER(chr(lastkey())))
   seek Var
   if eof()
      seek Var1
      mod=1
      keyboard chr(4)
   else
      keyboard(chr(32))
   endif
   return 1
   CASE lastkey()=07
   *@ 2,10 say space(len(var))
   var=''
   @ 2,54 say space(20)
   keyboard chr(32)
   *  c11=1
   return 1



   case lastkey()=-9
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
   pg_deb=0
   setcolor(couleur22)
   @ 10,17 clear to  12,58
   @ 11,22 say 'Page Debut :' get pg_deb
   read
   lin='|                         |     |         |          |         |         |    |'
   lin_f="'-------------------------'-----'---------'---------'----------'--------'----'"
   setcolor(couleur2)
   *rintinit()
   set console off
   *set device to print
   *set printer to recap.txt
   store 0 to ap,vp,apg,vpg
   do while .not. eof()
      if test=0
         store 0 to ap,vp
         page=page+1
         if page>pg_deb-1
            set device to screen
            setcolor(couleur22)
            @ 10,17 clear to  12,58
            @ 11,18 say "Inserez page:"+str(page,2,0)+ " et Taper sur une touche"
            wait ''
            @ 11,19 say 'Patience edition en cours'
            set device to print
            setcolor(couleur2)
         else
            set device to print
            set printer to recap.txt
         endif
         save screen to aa1
         restore screen from aa1
         set device to print
         @ 0,2 say identif
         @ 1,70 say date()
         @ 2,70 say time()
         if rp='ENCOURS'
         @ 3,25 say "ETAT  DES STOCKS ARRETE AU:"+dtoc(date())
         else
         @ 3,25 say "ETAT  DES STOCKS ARRETE AU:31/12/"+substr(rp,5,4)
         endif
         @ 3,72 say "PAGE:"+str(page,2,0)
         @ 5,0 say  ".-------------------------.-----.---------.----------.---------.---------.----."
         @ 06,0 say '|      NOM                |  QT |   LOT   | DATE_PER.| P_ACHAT | P_VENTE |SHP |'
         @ 07,0 say "|-------------------------+-----+---------+----------+---------+---------|----|"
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
      @ l,1 say substr(nom_comm,1,25)
      @ l,26 say '|'
      @ l,27 say quantite pict '9999'
      @ l,32 say '|'
      @ l,33 say lot
      @ l,42 say '|'
      @ l,43 say date_per
      @ l,53 say '|'
      @ l,54 say prix_achat
      @ l,63 say '|'
      @ l,65 say prix_Vente
      @ l,73 say '|'
      @ l,74 say shp pict '9.99'
      @ l,78 say '|'
      st=st+1
      l=l+1
      ap=ap+(quantite*prix_achat)
      apg=apg+(quantite*prix_achat)
      vp=vp+(quantite*prix_vente)
      vpg=vpg+(quantite*prix_vente)
      skip
      if (l>49 .and. st=5) .or. eof()
         @l,1 say lin_f
         l=l+1
         @ l,45 say 'Total Page  Achat:'
         @ l,64 say ap pict '9 999 999.99'
         l=l+1
         @ l,45 say 'Total Page  Vente:'
         @ l,64 say vp pict '9 999 999.99'
         if eof()
            l=l+1
            @ l,45 say 'Total Global Achat:'
            @ l,64 say apg pict '99999 999.99'
            l=l+1
            @ l,45 say 'Total Global Vente:'
            @ l,64 say vpg pict '99999 999.99'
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
   case lastkey()=-8 .or. lastkey()=-18
     touche=lastkey()
   select 6
   go top
   fich=''
   do while .not. eof()
      if etat='O'
         fich=fich+substr(libelle,1,1)
      endif
      skip
   enddo
   select 2
   ECR1=SAVESCREEN(6,0,22,79)
   setcolor(couleur22)
   @ 11,12 clear to 14,68
   @ 11,12 to 14,68
   if lastkey()=-18
   @ 12,13 say "Demarrage de l'editions sur disque dur "+rep_edit+'\'+djrep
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
   if rp='ENCOURS'
   fich=rep_edit+'\'+djrep+'\'+'M'+trim(fich)+'_'+substr(dtoc(date()),1,2)+substr(dtoc(date()),4,2)+substr(dtoc(date()),7,4)+'.txt'
   else
   fich=rep_edit+'\'+djrep+'\'+'M'+trim(fich)+'_'+substr(rp,5,4)+'.txt'
   endif
   set printer to &fich  &&etat_med.txt
   else
   if rp='ENCOURS'
   fich='M'+trim(fich)+'_'+substr(dtoc(date()),1,2)+substr(dtoc(date()),4,2)+substr(dtoc(date()),7,4)+'.txt'
   else
   fich='M'+trim(fich)+'_'+substr(rp,5,4)+'.txt'
   endif
   *fich='M'+trim(fich)+'.txt'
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
   lin='|                         |     |         |          |         |         |    |'
   lin_f="'-------------------------'-----'---------'---------'----------'--------'----'"
   store 0 to ap,vp,apg,vpg
   do while .not. eof()
      if test=0
         store 0 to ap,vp
         page=page+1
         @ 0,2 say identif
         @ 1,70 say date()
         @ 2,70 say time()
         if rp='ENCOURS'
         @ 3,25 say "ETAT  DES STOCKS ARRETE AU:"+dtoc(date())
         else
         @ 3,25 say "ETAT  DES STOCKS ARRETE AU:31/12/"+substr(rp,5,4)
         endif
         @ 3,72 say "PAGE:"+str(page,2,0)
         @ 5,0 say  ".-------------------------.-----.---------.----------.---------.---------.----."
         @ 06,0 say '|      NOM                |  QT |   LOT   | DATE_PER.| P_ACHAT | P_VENTE |SHP |'
         @ 07,0 say "|-------------------------+-----+---------+----------+---------+---------|----|"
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
      @ l,1 say substr(nom_comm,1,25)
      @ l,26 say '|'
      @ l,27 say quantite pict '9999'
      @ l,32 say '|'
      @ l,33 say lot
      @ l,42 say '|'
      @ l,43 say date_per
      @ l,53 say '|'
      @ l,54 say prix_achat
      @ l,63 say '|'
      @ l,65 say prix_Vente
      @ l,73 say '|'
      @ l,74 say shp pict '9.99'
      @ l,78 say '|'
      st=st+1
      l=l+1
      ap=ap+(quantite*prix_achat)
      apg=apg+(quantite*prix_achat)
      vp=vp+(quantite*prix_vente)
      vpg=vpg+(quantite*prix_vente)
      skip
      if (l>49 .and. st=5) .or. eof()
         @l,1 say lin_f
         l=l+1
         @ l,45 say 'Total Page  Achat:'
         @ l,64 say ap pict '9 999 999.99'
         l=l+1
         @ l,45 say 'Total Page  Vente:'
         @ l,64 say vp pict '9 999 999.99'
         if eof()
            l=l+1
            @ l,45 say 'Total Global Achat:'
            @ l,64 say apg pict '99999 999.99'
            l=l+1
            @ l,45 say 'Total Global Vente:'
            @ l,64 say vpg pict '99999 999.99'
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
   case lastkey()=27
   return 0
   otherwise
   *   keyboard chr(32)
   return 1
endcase
function l2
parameters a,b
do case

   case lastkey()=32  .or. lastkey()=79 .or.  lastkey()=111  .or. lastkey()=78 .or.  lastkey()=110
   replace ETAT with  if (etat='N','O','N')
   keyboard "w"
   return 2
   case lastkey()=13
   lb=libelle
   sel=code
   return 0
   case lastkey()=-9
   sel='XX'
   lb="TOUTES FORMES D'ACHAT"
   return 0
   case lastkey()=27
   return 0
   otherwise
   return 1
endcase
function rel2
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
