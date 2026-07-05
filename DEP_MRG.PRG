
set talk off
set safety off
set date french
set decimals to 2
set century on
close data
restore from journee.sps additive
set  fixed on
couleur2='w+/b,gr+/b+,b+/b,gr+/b'
couleur22='w+/r,gr+/g,b+/b,gr+/b'
couleur23='w+/r*,gr+/g,b+/b,gr+/b'
setcolor(couleur2)
public sel
nb_champ=0
clear
select 4
use ph3
index on code to ph3
select 2
use s_marge
copy stru exten to str_marge
use str_marge
go bottom
nb_champ=recno()
use
save screen to dpt
public net[2]
net[1]='substr(LIBELLE,1,25)'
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
@ 3,0 to 7+r,39
sel='  '
keyboard chr(200)
dbedit(4,01,6+r,38,net,'l22',0,0,0,0)

do case
   case lastkey()=27
   keyboard ''
    close data
   return
endcase
select 2
use s_marge
copy stru to wr_marge
use wr_marge
index on fourniss+fact to marge
zap
select 3
use ph3_f
index on trans_ph2 to p_trans
select 1
use ph2  index ph2_trans
go top
store date() to d_deb,d_fin
@ 12,25 say 'Du:' get d_deb
@ 13,25 say 'Au:' get d_fin
read
@ 15,15 say 'Patience depouillement en cours'
do while .not. eof()
   mrg=((prix_vente/prix_achat)-1)*100
   mrg=round(mrg,0)
   trs=num_trans
   set relation to num_trans into ph3_f
   tpe=ph3_f->type
   set relation to tpe into ph02
   if ph3_f->mode='01'.and. ctod(ph3_f->date)>=d_deb .and. ctod(ph3_f->date)<=d_fin .and. (sel='XX' .or. ph02->etat='O')
      frs=ph3_f->fourniss
      dat=ph3_f->date
      ref=ph3_f->reference
      fac=ph3_f->nfact
      mnt=ph3_f->montant
      rgl=ph3_f->regul
      mntpp=ph3_f->mont_pp
      select 2
      var0=(mrg*100)
      var=int(var0)
      *var=mrg
      vr='MRG'+ltrim(str(var))
      vr1=ltrim(vr)
      i=1
      if mrg>0
         do while i <= nb_champ
            aal=ltrim(fieldname(i))
            if trim(aal)=trim(vr1) .and. len(trim(aal))=len(trim(vr1))
               seek frs+fac
               if eof()
                  append blank
                  replace date with dat
                  replace reference with ref
                  replace fact with fac
                  replace fourniss with frs
                  replace p_achat with mnt
                  replace p_vente with mntpp
                  replace regul with rgl
                  replace &vr1 with &vr1+ (ph2->prix_achat)*ph2->quantite
                  replace tot_marge with tot_marge+(ph2->prix_achat)*ph2->quantite
               else
                  replace &vr1 with &vr1+ (ph2->prix_achat)*ph2->quantite
                  replace tot_marge with tot_marge+(ph2->prix_achat)*ph2->quantite
               endif
               exit
            endif
            i=i+1
            if i>nb_champ
               select 9
               use str_marge
               append blank
               replace field_name with vr1
               replace field_type with 'N'
               replace field_len with 12
               replace field_dec with 2
               sort on field_name to stmrg
               select 9
               use
               *se str_marge
               select 2
               use
               creat beta_mrg from stmrg
               use beta_mrg
               append from wr_marge
               use
               copy file beta_mrg.dbf to wr_marge.dbf
               use wr_marge
               copy stru exten to str_marge
               use str_marge
               go bottom
               nb_champ=recno()
               use wr_marge
               index on fourniss+fact to marge
               seek frs+fac
               if eof()
                  append blank
                  replace date with dat
                  replace fact with fac
                  replace fourniss with frs
                  replace p_achat with mnt
                  replace p_vente with mntpp
                  replace &vr1 with &vr1+(ph2->prix_achat)*ph2->quantite
                  replace tot_marge with tot_marge+(ph2->prix_achat)*ph2->quantite
               else
                  replace &vr1 with &vr1+(ph2->prix_achat)*ph2->quantite
                  replace tot_marge with tot_marge+(ph2->prix_achat)*ph2->quantite
               endif
               exit
            endif
         enddo
      endif
   endif
   select 1
   skip
enddo
select 2
use
use wr_marge
store 0 to pcht,pvnt
sum all p_achat to pcht
sum p_vente to pvnt
set relation to fourniss into ph3
*eclare mar[99],mr[99]
***************************************
do while .t.
   setcolor(couleur22)
   @ 6,34 to 12,60 double
   @ 7,35 prompt "   DATE D'ACHAT          "
   @ 8,35 prompt "   MONTANT ACHAT         "
   @ 9,35 prompt "   FOURNISSEUR           "
   @ 10,35 prompt "  NUMERO FACTURE         "
   @ 11,35 prompt "  REFERENCE              "
   menu to choix
   save screen to a1
   *et key 28 to rech
   do case
      case choix= 0
      exit
      case choix= 1
      index on ctod(date) to dt
      case choix= 2
      index on p_achat to ach
      case choix= 3
      index on fourniss to fo
      case choix= 4
      index on fact to fc
      case choix= 5
      index on reference to ref
   endcase
   select 2
   go top
   ****************************************
   DECLARE TAB[3] ,dab[3]
   if choix# 5
      TAB[1]='DATE'
      TAB[2]='FACT'
      TAB[3]='P_achat'
      dab[1]='!!!!!!!!!!'
      dab[2]='!!!!!!!!!!'
      dab[3]='99 999 999.99'
   elseif choix=5
      TAB[1]='DATE'
      TAB[2]='REFERENCE'
      TAB[3]='P_achat'
      dab[1]='!!!!!!!!!!'
      dab[2]='!!!!!!!!!!'
      dab[3]='99 999 999.99'
   endif
   setcolor(couleur2)
   clear
   @ 2,0 to 18,37
   *@ 22,0 say 'Ã'
   @ 05,38 TO 18,79
   @ 18,0 TO 24,79
   @ 0,13 SAY " CONSULTATION DEPOUILLEMENT DE MARGE "
   dbedit(3,1,17,36,tAb,'FNM',dab,0,0,'³')
enddo
if lastkey()=27
   keyboard ''
   close data
   return
endif
setcolor(couleur2)

function fnm
parameters lc,ch
@ 19,1 say 'Date:'+date
mrp=P_vente-p_achat
@ 19,1 say 'T.Marge:'+str(tot_marge,12,2)
@ 19,47 say if(p_vente>0,'Remise:'+str(mrp,12,2),space(25))
@ 20,47 say 'Regul:'+str(regul,12,2)
@ 20,1 say 'Total Achat:'+str(p_achat,12,2)
@ 21,1 say 'Total Vente:'+str(p_vente,12,2)
@ 22,1 say 'Facture NR:'+fact
set relation to fourniss into ph3
@ 23,1 say 'Fourn.:'+substr(ph3->raison,1,25)
@ 21,48 say 'T.Achat:'+str(pcht,12,2)+space(10)
@ 22,48 say 'T.Vente:'+str(pvnt,12,2)+space(10)
@ 23,47 say if(pvnt>0,'T.Remise:'+str((pvnt-pcht),12,2),space(25))
**************
k=1
ll=8
@ 06,39 clear TO 17,78
do while k <= nb_champ
   if substr(fieldname(k),1,3)='MRG'
      if &(fieldname(k))>0
         alpp=substr(fieldname(k),4,4)
         tx=(val(alpp)/100)
         @ ll,39 say 'MARGE'
         @ ll,45 say int(tx) pict '99'
         @ ll,47 say '%'
         @ ll,54 say &(fieldname(k) ) pict '99 999 999.99'
         ll=ll+1
      endif
   endif
   k=k+1
enddo
@ ll,54 say  '-----------'
ll=ll+1
@ ll,39 say 'TOTAL MARGE:'
@ ll,52 say  TOT_marge pict '99 999 999.99'
*********
do case
   case lastkey()=7
   setcolor(couleur23)
   save screen to a1
   @ 24,50 say "Veuillez Confirmer S.V.P"
   a=inkey()
   do while a=00
      a=inkey()
   enddo
   do case
      case a=7
      delete
      pack
   endcase
   setcolor(couleur2)
   keyboard chr(32)
   restore screen from a1
   return 2
   case lastkey()=-8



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
   fich=dirname()+'\'+djrep+'\'+'Dep_Acht'+'.txt'
   set printer to &fich  &&etat_med.txt
   else
   fich='dep_ACht'+'.txt'
   set printer to a:&fich  &&etat_med.txt
   endif
   save screen to dep1
   go top
   ll=1
   test=0
   page=1
   do while .not. eof()
      if test=0
         @ 0,2 say identif
         @ 1,70 say date()
         @ 2,70 say time()
         @ 3,25 say "DEPOUILLEMENT MARGES ACHAT"
       @ 3,72 say "PAGE:"+str(page,2,0)
         page=page+1
         @ 4,25 say 'DU:'+dtoc(d_deb)+ " AU:"+dtoc(d_fin)
         @ 6,0 say '.----------.----------.------------------.---------.---------------------------.'
         @7,0 say '³  DATE    |NR.FACTURE| FOURNISSEUR      |  ACHAT  |   M A R G E S             ³'
         @ 8,0 say '³----------+----------+------------------+---------+---------------------------³'
         ll=09
         test=1
      endif


      @ ll,0 say '|'
      @ ll,1 say date
      @ ll,11 say '|'
      @ ll,12 say fact pict '!!!!!!!!!'
      @ ll,22 say '|'
      set relation to fourniss into ph3
      @ ll,23 say substr(ph3->raison,1,18)
      @ ll,41 say '|'
      @ ll,42 say p_achat pict '999999.99'
      @ ll,51 say '|'
      k=1
      st=1
      do while k <= nb_champ
         if substr(fieldname(k),1,3)='MRG'
            if &(fieldname(k))>0
               alpp=substr(fieldname(k),4,4)
               avl=&(fieldname(k))
               tx=(val(alpp)/100)
               var=str(int(tx),2,0)+'%:'
               @ ll,if(st=1,52,66) say var+str(avl,9,2)
               st=st*-1
               if st=1
                  @ ll,79 say '|'
                  ll=ll+1
                  @ ll,0 say '|'
                  @ ll,11 say '|'
                  @ ll,22 say '|'
                  @ ll,41 say '|'
                  @ ll,51 say '|'
               endif
            endif
         endif
         k=k+1
      enddo

      if k > nb_champ
         @ ll,79 say '|'
      endif
      ll=ll+1
      if st=-1
         @ ll,0 say '|'
         @ ll,11 say '|'
         @ ll,22 say '|'
         @ ll,41 say '|'
         @ ll,51 say '|'

      if k > nb_champ
         @ ll,79 say '|'
      endif
         ll=ll+1
      endif
      skip
      if eof() .or. ll>54
         test=0
         @ ll,0 say "'----------'----------'------------------'---------'---------------------------'"
         eject
      endif
   enddo
   set device to screen
   keyboard chr(32)
   return 2
   case lastkey()=27
   keyboard chr(32)
   return 0
   otherwise
   return 1
endcase
return 1
function l22
parameters a,b
do case
   case lastkey()=32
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
endcase
