
set talk off
set safety off
set date french
*set decimals to
set century on
set cursor on
close data
set  fixed on
couleur2='w+/b,gr+/b+,b+/b,gr+/b'
couleur22='w+/r,gr+/g,b+/b,gr+/b'
couleur24='g+/r,gr+/g,b+/b,gr+/b'
couleur23='w+/r*,gr+/g,b+/b,gr+/b'
setcolor(couleur2)
restore from journee.sps additive
public frs,SEL,DL,rc,lab,fich,rep_edit
rc=0
frs=space(4)
nb_champ=0
clear
   rep_edit=dirname()
select 10
use ph1 index ph1_c
public sel,lb
select 2
use s_vente
@ 0,15 say "DEPOUILLEMENT DES VENTES SELON PERIODE ET MARGES "
@ 1,15 say "           M E D I C A M E N T S                 "
*ave screen to alp10
public net[2],lib[2]
net[1]='substr(LIBELLE,1,25)'
lib[1]="FORMES D'APPROVISIONNEMENTS"
net[2]='ETAT'
select 6
use ph02
zap
append from ph_tables for  codetb='F'
replace all etat with 'N'
go bottom
r=recno()
index on code to ph02
go top
save screen to et2
a=' '
b=' '
@ 3,0 to 9+r,39
@ 8+r,2 say "Barre d'espace Pour Saisir O/N "
@ 7+r,1 to 7+r,38
sel='  '
keyboard chr(200)
dbedit(4,01,6+r,38,net,'fl2',0,lib,0,0)
do case
   case lastkey()=27
   return
endcase
    fich=''
   go top
   do while .not. eof()
      if etat='O'
         fich=fich+substr(libelle,1,1)
      endif
      skip
   enddo

select 8
use ph02cop
zap
append from ph_tables for  codetb='D'
replace all etat with 'N'
go bottom
r=recno()
index on code to ph02COP
go top
save screen to et2
a=' '
b=' '
@ 4,41 to 9+r,79
@ 8+r,43 say "Barre d'espace Pour Saisir O/N "
@ 7+r,42 to 7+r,78
sel='  '
keyboard chr(200)
lib[1]="FORMES DE SORTIES"
dbedit(5,42,6+r,78,net,'fl22',0,LIB,0,0)
do case
   case lastkey()=27
   return
endcase
   fich=substr(fich,1,3)+'_'
   go top
   do while .not. eof()
      if etat='O'
         fich=fich+code
      endif
      skip
   enddo

****************************************************
select 2
use s_vente
index on taux to svt
zap
store date() to d_deb,d_fin
setcolor(couleur22)
@ 11,14 clear to 17,60
@ 11,14 to 17,60
@ 12,25 say 'Du:' get d_deb
@ 13,25 say 'Au:' get d_fin valid(vldt(d_fin))
read
   rep='EXER'+ltrim(str(year(d_fin),4,0))
   bb=dirname()
   if dirchange('&rep')=0
   else
      dirchange('&bb')
   endif
   select 1
   use ph2
   index on str(num_trans,4,0)+str(code,4,0) to p_trs
   select 4
   use ph3
   index on code to ph3
   select 3
   use ph3_f
   index on trans_ph2 to p_trans
   select 5
   use vente
   index on ctod(date) to vtdt
go bottom
r=recno()
go top
@ 15,20 say 'Patience depouillement en cours'
seek d_deb
al=d_deb
do while eof()  .and. al<=d_fin
   al=al+1
   seek al
enddo
do while .not. eof()
   @ 16,35 say '/'+str(r,6,0)
   @ 16,29 say recno() pict '999999'
   if  ctod(date)>=d_deb .and. ctod(date)<=d_fin  .and. nature='1' && .and. quantite>0
      trs=num_trans
      cds=code
      select 1
      seek str(trs,4,0)+str(cds,4,0)
      do while trs=num_trans  .and. code=cds
         set relation to trs into ph3_f
         tpe=ph3_f->type
         set relation to tpe into ph02
         if sel='XX'
            set relation to vente->mode_sort into ph02cop
            if  vente->prix=p_vent_pub .and. (dl='YY' .or. ph02cop->etat='O')
               set relation to trs into ph3_f
               rc=recno()
               tpe=ph3_f->type
               select 2
               seek rc
               if eof()
                  append blank
                  replace date with vente->date
                  replace code with ph2->code
                  replace p_achat with ph2->prix_achat
                  replace p_vente with ph2->prix_vente
                  replace num_trans with ph2->num_trans
                  replace taux with rc
                  replace quantite with vente->quantite
                  set relation to trs into ph3_f
                  replace shp with ph2->shp
                  replace forme_sort with vente->mode_sort
                  replace forme with ph3_f->type
                  replace montant with quantite*(p_vente) &&+shp)
                  mrg=((p_vente/p_achat)-1)*100
                  mrg=round(mrg,0)
                  replace taux_marge with mrg
                  replace marge with p_vente-p_achat
               else
                  replace quantite with quantite+vente->quantite
                  replace montant with quantite*(p_vente) &&+shp)
               endif
               exit
            endif
         elseif  ph02->etat='O'
            set relation to vente->mode_sort into ph02cop
            if  vente->prix=p_vent_pub .and. (dl='YY' .or. ph02cop->etat='O')
               rc=recno()
               select 2
               seek rc
               if eof()
                  append blank
                  replace date with vente->date
                  replace code with ph2->code
                  replace p_achat with ph2->prix_achat
                  replace p_vente with ph2->prix_vente
                  replace num_trans with ph2->num_trans
                  replace taux with rc
                  replace quantite with vente->quantite
                  set relation to trs into ph3_f
                  replace shp with ph2->shp
                  replace forme_sort with vente->mode_sort
                  replace forme with ph3_f->type
                  replace montant with quantite*(p_vente) &&+shp)
                  mrg=((p_vente/p_achat)-1)*100
                  mrg=round(mrg,0)
                  replace taux_marge with mrg
                  replace marge with p_vente-p_achat
               else
                  replace quantite with quantite+vente->quantite
                  replace montant with quantite*(p_vente) &&+shp)
               endif
               exit
            endif
         endif
         skip
      enddo
      select 5
   endif
   skip
enddo
setcolor(couleur2)
select 2
go top
store 0 to tvt,tacht,tshp
do while .not. eof()
   tshp=tshp+(quantite*shp)
   tacht=tacht+(quantite*p_achat)
   tvt=tvt+(quantite*p_vente)
   skip
enddo
mrg=((tvt/tacht)-1)*100
mrg=round(mrg,2)
select 2
index on taux_marge to tmrg
go top
clear
@ 0,23 say 'DEPOUILLEMENT DES VENTES SELON MARGES'
@ 1,23 say 'Periode du:'+dtoc(d_deb)+' Au:'+dtoc(d_fin)
@ 2,2 say "Formes d'achats :"
l=3
select 6
if sel#'XX'
   go top
   do while .not. eof()
      if etat='O'
         @ l,4 say trim(libelle)
         l=l+1
      endif
      skip
   enddo
else
   @ l,40-((len(trim(lb))/2)) say trim(lb)
endif
j=l
*  use ph02
zap
index on libelle to ph02
@ 2,42 say "Formes de Sorties:"
l=3
lab=''
select 8
if dl#'YY'
   go top
   do while .not. eof()
      if etat='O'
         lab=lab+if(len(trim(lab))=0,trim(libelle),","+trim(libelle))
         @ l,40 say trim(libelle)
         l=l+1
      endif
      skip
   enddo
else
   @ l,40-((len(trim(lb))/2)) say trim(lb)
endif
j=if(j>l,j,l)
select 2
do while .not. eof()
   k=1
   ll=8
   *@ 06,38 clear TO 17,78
   var='MARGE '+str((taux_marge),8,2)+'%'
   select 6
   seek var
   if eof()
      append blank
      replace libelle with var
      replace taux with s_vente->taux_marge
      replace montant with montant+s_vente->montant
      replace mont_acht with mont_acht+(s_vente->p_achat*s_vente->quantite)
   else
      replace montant with montant+s_vente->montant
      replace mont_acht with mont_acht+(s_vente->p_achat*s_vente->quantite)
   endif
   select 2
   skip
enddo
select 6
declare pop[3],tal[3],tl[3]
pop[1]='substr(LIBELLE,1,20)'
pop[2]='MONT_ACHT'
pop[3]='MONTANT'
tl[1]='M A R G E S '
tl[2]='A C H A T   '
tl[3]='V E N T E   '
tal[1]='!!!!!!!!!!!!!!!!!!!'
tal[2]='9 999 999.99'
l=l+1
*set color to w+/r,k/b,k+/b,gr+/k
setcolor(couleur22)
@ l,15 to 19,70
@ 19,15 clear to 23,70
@ 19,15 to 23,70
@ 20,16 say 'TOTAL VENTE:'+str(tvt,12,2)
@ 21,16 say 'TOTAL ACHAT:'+str(tACHT,12,2)
@ 21,50 say 'MARGE MOYENNE:'+str(mrg,6,2)
@ 22,16 say 'TOTAL SHP:'+str(tshp,12,2)
go top
set cursor on
dbedit(l+1,16,18,69,pop,'dep0',tal,tl)
setcolor(couleur2)
keyboard chr(32)
select 2
close data
dirchange('&bb')
return
function fl22
parameters a,b
do case
   case lastkey()=32  .or. lastkey()=79 .or.  lastkey()=111  .or. lastkey()=78 .or.  lastkey()=110
   replace ETAT with if (etat='N','O','N')
   keyboard "w"
   return 2
   case lastkey()=13
   lb=libelle
   dl=''
   return 0
   case lastkey()=-9
   dl='YY'
   lb="TOUTES FORMES D'ACHAT"
   return 0
   case lastkey()=27
   return 0
   otherwise
   return 1
endcase
function fl2
parameters a,b
do case
   case lastkey()=32  .or. lastkey()=79 .or.  lastkey()=111  .or. lastkey()=78 .or.  lastkey()=110
   replace ETAT with  if (etat='N','O','N')
   keyboard "w"
   return 2
   case lastkey()=13
   lb=libelle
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
function dep0
parameters a,b
do case
   case lastkey()=-9
   do imprime2
   case lastkey()=-19 .or. lastkey()=-18
     touche=lastkey()
   do imprime
   case lastkey()=-4
   save screen to dp11
   select 2
   seek ph02->taux
   declare sel[300]
   declare seb[300]
   sl=1
   frs=space(4)
   do while .not. eof()
      if taux_marge=ph02->taux
         set relation to code into ph1
         sel[sl]=substr(ph1->nom_comm,1,21)+' '+str(P_achat,8,2)+str(p_vente,8,2) +str(quantite,6,0)
         set relation to num_trans into ph3_f
         sel[sl]=trim(sel[sl])+' '+(ph3_f->nfact)+' '+(Ph3_f->date)
         frs=ph3_f->fourniss
         set relation to frs into ph3
         sel[sl]=trim(sel[sl])+' '+(ph3->raison)
         sl=sl+1
         if sl=299
            exit
         endif
      else
         exit
      endif
      skip
   enddo
   asort(sel)
   if sl>10
      @ 6,04 clear to 19,75
      @ 17,06 say replicate('Ä',70)
      @ 6,04 to 19,76
   else
      @ 6,04 clear to 10+sl,75
      @ 8+sl,06 say replicate('Ä',70)
      @ 6,04 to 10+sl,76
   endif
   @ 7,14 say 'DETAIL VENTE SELON MARGE:'+str(ph02->taux,8,2)+'%'
   keyboard chr(5)
   vsl=achoice(9,05,16,75,sel,0,'sel21',0,0)
   keyboard chr(4)+chr(4)
   rest screen from dp11
   select 6
   return 1
   case lastkey()=27
   return 0
   otherwise
   return 1
endcase
function sel21
parameters ch,fe
setcolor(couleur24)
if sl>10
   @ 18,06 say substr(sel[fe],64,40)
else
   @ 9+sl,06 say substr(sel[fe],64,40)
endif
setcolor(couleur22)
do case
   case lastkey()=27
   return 0
   otherwise
   return 2
endcase
function vldt
parameters d_fin
if lastkey()=5
   return .t.
endif
if d_fin>=d_deb
   if year(d_fin)=year(d_deb)
      return .t.
   else
      return .f.
   endif
else
   return .f.
endif

procedure imprime
   ECR1=SAVESCREEN(6,0,22,79)
   setcolor(couleur22)
   @ 11,12 clear to 14,68
   @ 11,12 to 14,68
   if lastkey()=-18
   @ 12,13 say "Demarrage de l'editions sur disque dur "+rep_edit+'\'+djrep
   @ 13,20 say "        Taper sur une touche   "
   endif
   wait ''
   restscreen(6,0,22,79,ecr1)
   setcolor(couleur2)
   go top
   set console off
   set device to print
   if touche=-18
   fich=rep_edit+'\'+djrep+'\'+'d_'+trim(fich)+'.txt'
   set printer to &fich  &&etat_med.txt
   else
   set printer to
   endif
   l=0
   set device to print
select 2
index on code to svt_c
   go top
   page=0
   test=0
tact=0
tvnt=0
   do while .not. eof()
      if test=0
         page=page+1
         if touche#-18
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
         set console off
         set device to print
         endif
         @ 0,2 say identif
         @ 1,70 say date()
         @ 2,70 say time()
         @ 3,25 say "LISTE DES MEDICAMENTS SORTIES"
         @ 3,72 say "PAGE:"+str(page,2,0)
         @ 4,25 say lab
         l=4
         @ l+1,0 say ".-----------------------------.-----.----------.-------.--------.---------."
         @ l+2,0 say '|      SPECIALITE             |QUANT| DATE_PER.| LOT   |P_Achat |  P_Vente|'
         @ l+3,0 say "|-----------------------------+-----+----------+-------+--------+---------|"
         l=l+4
l_sep="|                             |     |          |       |        |         |"
         test=1
         p=0
    *    vr=substr(nom_comm,1,1)
      endif
*1                             31    37         48      56       65        75
         set relation to code into ph1
@ l,0 say '|'
         @ l,1 say substr(ph1->nom_comm,1,29)
@ l,30 say '|'
         @ l,31 say Quantite pict '9999'
          qt=quantite
         cds=code
         trs=num_trans
         tx=taux
         select 1
         seek str(trs,4,0)+str(cds,4,0)
         do while .not. eof()   .and. cds=code
               if recno()=tx
@ l,36 say '|'
         @ l,37 say date_per
@ l,47 say '|'
         @ l,48 say substr(trim(lot),1,7)
@ l,55 say '|'
         @ l,56 say prix_achat
@ l,64 say '|'
         @ l,66 say p_vent_pub pict '99999.99'
@ l,74 say '|'
         tact=tact+(qt*prix_achat)
         tvnt=tvnt+(qt*prix_vente)
              exit
               endif
         skip
         enddo
         select 2
         skip
         p=p+1
         l=l+1
         if p=5
            p=0
            @ l,0 say l_sep
            l=l+1
            p=0
         endif
      if l>55 .and. p=0
            l=l+1
           @ l,0 say "'-----------------------------'-----'----------'-------'--------'---------'"
         eject
         test=0
      endif
   enddo
   if eof()
            l=l+1
           @ l,0 say "'-----------------------------'-----'----------'-------'--------'---------'"
      l=l+1

         @ l,40 say 'Total Achat:'
         @ l,60 say tact pict '99 999 999.99'
l=l+1
         @ l,40 say 'Total Vente:'
         @ l,60 say tvnt pict '99 999 999.99'
   endif
   eject
   set device to screen
   keyboard chr(32)
   select 6
   ****************
   return 2

procedure imprime2
  select 6
   go top
   page=0
   test=0
   MTTOT=0
   do while .not. eof()
      if test=0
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
         set console off
         set device to print
         @ 0,2 say identif
         @ 1,70 say date()
         @ 2,70 say time()
         @ 3,20 say "ETAT DE VENTE SELON MARGES "
         @ 3,72 say "PAGE:"+str(page,2,0)
@ 4,19 say 'Periode du:'+dtoc(d_deb)+' Au:'+dtoc(d_fin)
         l=4
              l_sep= "|                             |                 |"
         @ l+1,10 say ".-----------------------------.-----------------."
         @ l+2,10 say "|      M A R G E S            |MONTANT P_ACHAT  |"
         @ l+3,10 say "|-----------------------------+-----------------|"
         l=l+4
         @ l,10 say l_sep
         test=1
         p=0
    *    vr=substr(nom_comm,1,1)
      endif
         @ l,11 say substr(libelle,1,20)
         @ l,42 say mont_acht pict '9 999 999 999.99'
         l=l+1
         mttot=mttot+mont_acht
         @ l,10 say l_sep
         l=l+1
         @ l,10 say l_sep
         skip
      if l>55 .and. p=0
            l=l+1
           @ l,10 say "'-----------------------------'-----------------'"
         eject
         test=0
      endif
   enddo
   if eof()
            l=l+1
           @ l,10 say "'-----------------------------'-----------------'"
            l=l+1
           @ l,10 say "                  T O T A L"
           @ l,42 say mttot pict '9 999 999 999.99'

   endif
   eject
   set device to screen
   keyboard chr(32)
   select 6
   ****************
   return 2

