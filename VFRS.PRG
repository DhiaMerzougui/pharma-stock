keyboard chr(32)
close data
*entif=''
restore from journee.sps additive
set key 28 to TOTA_dt
use ph3_f
copy stru to wredi
copy stru to wredi_p
use pharm.hlp
if obj_et=1
locate for code='VFRS  '
aide=texte
elseif obj_et=2
locate for code='DETTE '
aide=texte
endif
close data
vgapalette("l",15,15,15)
*vgapalette("l",30,15,20)
SET CURSOR On
*bj_et=1
if obj_et=1
   couleur2='w+/b,gr+/b+,b+/b,gr+/b'
   couleur22='w+/g,w+/r,B+/b,gr+/b'
elseif obj_et=2
   couleur2='w+/l,gr+/r,b+/b,gr+/b'
   couleur22='w+/g,w+/r,b+/b,gr+/b'
endif
couleur25='br/bg,w+/r,B+/b,gr+/b'
couleur23='w+/bg,w+/r,B+/b,gr+/b'
couleur24='GR+/bg,w+/r,B+/b,gr+/b'
public cs,et1,et2,libfrs,libprd,choix,mont_rg,mtap
set date format to 'dd/mm/yyyy'
las=0
public frs,nfac
nv2=1
setcolor(couleur2)
setcolor(couleur2)
clear typeahead
clear
*  @ 0,1 say identif
if obj_et=1
   @ 0,20 say 'ETAT DES ACHATS DU:              AU:'
elseif obj_et=2
   @ 0,10 say 'ETAT DES ACHATS NON PAYES DU:              AU:'
endif
@ 1,25 say 'FOURNISSEUR:'
@ 2,25 say 'NATURE:'
@ 3,25 say 'FORME:'
setcolor(couleur22)
ecr=savescreen(22,12,22,75)
@ 22,12 say "Entree ÄÙ /Pour choisir     F10/Pour selection de l'ensemble"
setcolor(couleur2)
ntp=''
ntr=''
frss=''
var=''
public frs,frss,ntr,ntp,libfrs,libnt,var
do while .t.
   select 1
   use ph3
   index on raison to ph3
   index on code to ph3_c
   use ph3 index ph3,ph3_c
   set order to 1
   public nt[1]
   nt[1]='RAISON'
   go top
   a=''
   b=''
   c=''
   save screen to et1
   setcolor(couleur2)
   @ 4,24 to 13,61
   keyboard chr(5)
   set filter to nature#'02'
   dbedit(5,25,12,60,nt,'fn1',0,a,b,0)
   if lastkey()=27
      close data
set key 28 to
      return
   endif
   save screen to ecr_frs
   do while .t.
      rest screen from ecr_frs
      select 3
      use ph_tables index ph_tables,ab_tables
      seek 'H'
      save screen to alp
      public net[1]
      net[1]='LIBELLE'
      set filter to codetb='H'
      go top
      keyboard(chr(32))
      * @ 2,49 to 05,71
      save screen to et2
      @ 5,24 to 09,51
      dbedit(6,25,08,50,net,'f2',0,a,b,0)
      if lastkey()=27
         keyboard(chr(32))
         exit
      endif
      @ 2,33 say libprd
   save screen to ecr_frm
   do while .t.
      rest screen from ecr_frm
         select 3
         go top
         keyboard(chr(32))
         * @ 2,49 to 05,71
         save screen to et2
         seek 'F'
         set filter to codetb='F'
         go top
         @ 5,24 to 09,51
         dbedit(6,25,08,50,net,'f3',0,a,b,0)
         if lastkey()=27
            keyboard(chr(32))
            exit
         endif
         keyboard(code)
         select 8
         use ph1 index ph1_c,ph1_n
         select 6
         use cos2 index cos_trans
         select 4
         use ph2 index ph2_trans
         select 11
         use ph_cais
         select 12
         use ph_bq0
         index on reference to ref
         store date() to dtd,dtf
         SET CURSOR On
clear typeahead
         @ 0,40 get dtd
         @ 0,60 get dtf
         read
         select 1
         set order to 2
         select 14
         use ph2_av
         index on num_trans to ph2av_tr
         select 2
         use ph3_f
         index on trans_ph2 to t_p2
         index on trans_cos2 to t_c2
         index on fourniss to ph3_cd
         index on dtos(ctod(date)) to ph3_dt
         use ph3_f index t_p2,t_c2,ph3_cd,ph3_dt
         select 7
         use wredi_p
         zap
         select 5
         use wredi
         zap
         select 2
         if frss#'XX'
            set order to 3
            seek frs
         else
            set order to 4
            go top
         endif
         i=1
         store 0 to mont_achat,mont_vt,mont_sp,mont_rg
         alpha=0
         do while .not. eof()  .and. if(frss#'XX',fourniss=frs,alpha=0)
            if  ctod(date)>=dtd .and. ctod(date)<=dtf
               if  if(ntr#'XX',type=ntr,alpha=0)
                  if if(ntp#'XX',mode=ntp,alpha=0)
                     if valid#if(obj_et=2,'P','alpha')
                        mont_achat=mont_achat+if(type='07',montant*-1,montant)
                        mont_vt=mont_vt+mont_pp
                        mont_sp=mont_sp+mont_shp
                        mont_rg=if(valid='P',mont_rg+montant,mont_rg)
                        mrg=0
                        if montant>0
                           mrg=((mont_pp/montant)-1)*100
                        else
                           mrg=0
                        endif
                        select 5
                        append blank
                        replace date with (ph3_f->date)
                        replace fourniss with ph3_f->fourniss
                        replace nfact with ph3_f->nfact
                        replace TYPE with ph3_f->type
                        replace reglement with ph3_f->reglement
                        if ph3_f->type='07'
                           replace montant with ph3_f->montant*-1
                        else
                           replace montant with ph3_f->montant
                        endif
                        replace mode  with ph3_f->mode
                        replace reference with ph3_f->reference
                        replace mont_pp with ph3_f->mont_pp
                        replace trans_ph2 with ph3_f->trans_ph2
                        replace trans_cos2 with ph3_f->trans_cos2
                        replace mont_shp with ph3_f->mont_shp
                        replace litige with ph3_f->litige
                        replace regul  with ph3_f->regul
                        replace message  with ph3_f->message
                        replace valid  with ph3_f->valid
                        select 2
                     endif
                  endif
               endif
            endif
            skip
         enddo
         select 5
         index on ctod(date) to wrdt
         index on fourniss+nfact  to wrfr
         index on montant to wrmt
         index on reference to wrref
         index on valid to wrval
         do while .t.
            restscreen(22,12,22,75,ecr)
            setcolor(couleur22)
            @ 4,34 to 10,63
            @ 5,35 prompt "       D A T E              "
            @ 6,35 prompt " FOURNISSEURS+NUMERO FACTURE"
            @ 7,35 prompt "     M O N T A N T          "
            @ 8,35 prompt " REFERENCE DE PAIEMENT      "
            @ 9,35 prompt "   R E G L E M E N T        "
            menu to choix
            save screen to a1
            *et key 28 to rech
            do case
               case choix= 1
               set index to wrdt
               lb="       D A T E              "
               case choix= 2
               set index to wrfr
               lb= " FOURNISSEURS+NUMERO FACTURE"
               case choix= 3
               set index to wrmt
               lb= "     M O N T A N T          "
               case choix= 4
               set index to wrref
               lb= " REFERENCE DE PAIEMENT      "
               case choix= 5
               set index to wrval
               lb= " REFERENCE DE PAIEMENT      "
               case CHOIX=0
               keyboard chr(32)
               exit
            endcase
            if lastkey()=27
               keyboard chr(32)
               exit
            endif
            select 5
            declare tab[7],dab[7],tbb[7]
            tbb[2]='NUMERO FACT.'
            tbb[4]='MONT_PPA'
            tbb[6]='P'
            TAB[1]='DATE'
            TAB[2]='NFACT'
            TAB[3]='MONTANT'
            TAB[4]='MONT_PP'
            TAB[5]='REFERENCE'
            TAB[6]='VALID'
            if frss='XX'
               set relation to fourniss into ph3
               TAB[7]='substr(PH3->raison,1,15)'
               tbb[7]='FOURNISSEUR'
            else
               TAB[7]='((mont_pp/montant)-1)*100'
               tbb[7]='MARGE'
               dab[7]='999.99'
            endif
            setcolor(couleur2)
            *keyboard chr(32)
            @ 3,0 to 19,79
            sep='ÂÄÄÄÄÄÄÄÄ'
            @ 21,2 say 'LITIGE:'
            @ 22,2 say 'MONTANT:'
            @ 23,2 say 'REFERENCE:'
            @ 20,49 say 'TOTAL ACHAT     :'+str(mont_achat,12,2)
            @ 21,49 say 'TOTAL P_VENTE   :'+str(mont_vt,12,2)
            @ 22,49 say 'TOTAL S.H.P     :'+str(mont_sp,12,2)
            *seek 'M'+lt
            mrgt=((mont_vt/mont_achat)-1)*100
            setcolor(couleur2)
            @ 24,25 say 'MARGE MOYENNE:'+str(mrgt,7,2)
            cHOIX =DBEDIT (04,1,18,78,TAB,'frr',dab,tbb,sep,'³')
         enddo
      enddo
   enddo
   **********************
   rest screen from et2
   @ 3,33 say libnt
enddo
function frr
SET CURSOR On
parameters ch,lc
l1=row()
c1=col()
set relation to 'M'+litige into ph_tables
@ 21,9 say  ph_tables->libelle
@ 22,10 say if(regul#0,regul,space(12))
@ 23,13 say message
@ 23,49 say 'MONTANT REGLE   :'+str(mont_RG,12,2)
@ 24,49 say 'MONTANT A REGLER:'+str((mont_achat-mont_rg),12,2)
set relation to fourniss into ph3
cs=0
*o cl_or
do case
   case lastkey()=-1 .and. obj_et=2
   save screen to mem1
   cle=recno()
   select 7
   index on trans_bq to p7ind
   if .not. eof()
      if fourniss # wredi->fourniss
         wait 'ERREUR'
      endif
   endif
   seek cle
   if  eof()  &&.and. cle>0
      append blank
      replace montant with wredi->montant
      replace fourniss with wredi->fourniss
      replace date with wredi->date
      replace nfact with wredi->nfact
      replace trans_ph2 with wredi->trans_ph2
      replace trans_cos2 with wredi->trans_cos2
      replace mode with wredi->mode
      replace type with wredi->type
      replace trans_bq with cle
   else
      tone(246.90)
      tone(246.60)
      tone(246.200)
   endif
   declare aab[3]
   aAB[1]='DATE'
   aAB[2]='NFACT'
   aAB[3]='MONTANT'
   setcolor(couleur23)
   @ 04,9 clear to 20,60
   @ 06,10 to 14,59
   mtap=0
   sum montant to mtap
   go top
   setcolor(couleur25)
   @ 4,25 say 'M E M O I R E'
   @ 20,10 say 'F5/'
   @ 20,25 say 'Suppr/'
   @ 20,42 say 'Echap/'
   setcolor(couleur23)
   @ 20,14 say 'Valider'
   @ 20,32 say 'Supprimer'
   @ 20,48 say 'Sortir'
   cHOIX =DBEDIT (07,11,13,58,aAB,'pfac',dab,0,sep,'³')
   rest screen from mem1
   setcolor(couleur2)
   select 5
   keyboard chr(32)
   return 2
   case lastkey()=27
   keyboard chr(32)
   return 0
   case lastkey()=13 .and. lc=5
   frs=fourniss
   nfac=nfact
   champ=field(9)
   champ1=field(14)
   setcolor(couleur22)
   @ l1,c1 get &champ
   @ l1,c1+10 get &champ1 valid(valpaie(&champ1))  pict '!'
   read
   setcolor(couleur2)
   if trans_ph2>0
      select 2
      set order to 1
      trs=wredi->trans_ph2
      seek trs
      if .not. eof()
         replace reference with wredi->reference
         if valid='P' .and. wredi->valid=' '
            mont_rg=mont_rg-montant
         elseif valid=' ' .and. wredi->valid='P'
            mont_rg=mont_rg+montant
         endif
         replace valid with wredi->valid
      endif
      do r_index
   elseif trans_cos2>0
      select 2
      set order to 2
      trs=wredi->trans_cos2
      seek trs
      if .not. eof()
         replace reference with wredi->reference
         if valid='P' .and. wredi->valid=' '
            mont_rg=mont_rg-montant
         elseif valid=' ' .and. wredi->valid='P'
            mont_rg=mont_rg+montant
         endif
         replace valid with wredi->valid
      endif
      do r_index
   endif
   keyboard chr(32)
   select 5
   return 2
   case lastkey()=-5
   do cal_mrg
   select 5
   keyboard chr(18)+chr(3)
   return 2
   case lastkey()=-4
   if trans_ph2>0
      cs=1
      trs=trans_ph2
      select 4
      copy stru to wr_ph2cs
      seek trs
      select 10
      use wr_ph2cs
      if wredi->type='07'
         select 14
      else
         select 4
      endif
      do while .not. eof() .and. num_trans=trs
         select 10
         append blank
         if wredi_p->type#'07'
            replace code with ph2->code
            replace lot with  ph2->lot
            replace fourniss with  ph2->fourniss
            replace quantite with  ph2->quantite
            replace quant_stoc with ph2->quantite
            replace prix_achat with ph2->prix_achat
            replace prix_vente with ph2->prix_vente
            replace p_vent_pub with ph2->p_vent_pub
            replace shp with ph2->shp
            replace tva with ph2->tva
            replace num_trans with trs
            replace taux with ph2->taux
            replace date_per with (ph2->date_per)
            replace dci with ph2->dci
            select 4
            skip
         elseif wredi->type='07'
            replace code with ph2_av->code
            replace lot with  ph2_av->lot
            replace fourniss with  ph2_av->fourniss
            replace quantite with  ph2_av->quantite
            replace quant_stoc with ph2_av->quantite
            replace prix_achat with ph2_av->prix_achat
            replace prix_vente with ph2_av->prix_vente
            replace p_vent_pub with ph2_av->p_vent_pub
            replace shp with ph2_av->shp
            replace tva with ph2_av->tva
            replace num_trans with trs
            replace taux with ph2_av->taux
            replace date_per with (ph2_av->date_per)
            replace dci with ph2_av->dci
            select 14
            skip
         endif
      enddo
   elseif trans_cos2>0
      cs=2
      trs=trans_cos2
      select 4
      copy stru to wr_ph2cs
      select 6
      use cos2 index cos_trans
      seek trs
      select 10
      use wr_ph2cs
      select 6
      do while .not. eof() .and. num_trans=trs
         select 10
         append blank
         replace code with cos2->code
         replace lot with  cos2->lot
         replace fourniss with  cos2->fourniss
         replace quantite with  cos2->quantite
         replace quant_stoc with cos2->quantite
         replace prix_achat with cos2->prix_achat
         replace prix_vente with cos2->prix_vente
         replace tva with cos2->taux_tva
         replace num_trans with trs
         replace taux with cos2->taux
         replace date_per with (cos2->date_per)
         select 6
         skip
      enddo
   endif
   select 6
   use cos2 index cos_cd
   select 10
   go bottom
   rcc=recno()
   if rcc>8
      rcc=8
   endif
   go top
   declare tab[12],tb[12],dab[12]
   tab[1] ="CODE"
   if cs=2
      set relation to code into cos2
      tAb[2] ="substr(cos2->nom_comm,1,15)"
   elseif cs=1
      set relation to code into ph1
      tAb[2] ="substr(ph1->nom_comm,1,15)"
   endif
   tab[3] ="LOT"
   tab[4] ="QUANTITE"
   tAb[5] ="PRIX_ACHAT"
   tAb[6] ="PRIX_VENTE"
   tAb[7] ="SHP"
   tAb[8] ="TAUX"
   tAb[9] ="DATE_PER"
   tab[10] ="prix_vente+shp"
   tab[11] ="prix_achat*quantite"
   tAb[12] ="TVA"
   tb[4] ="QUANT"
   tb[2] ="NOM"
   tb[5] ="P_ACHAT"
   tb[6] ="Vt-shp"
   tb[8] ="MARGE"
   */tb[09] ="DATE_PER"
   tb[10] ="P_P_A"
   tb[11] ="MONTANT"
   dab[1]='9999'
   *dab[3]='!!!!!'
   dab[4]='9999'
   dab[5]='99999.99'
   dab[6]='99999.99'
   dab[8]='999.99'
   setcolor(couleur22)
   @ 06,1 to rcc+09,78
   cHOIX =DBEDIT(07,2,rcc+08,77,TAB,0,dab,tb,sep,'³')
   use
   select 5
   setcolor(couleur2)
   keyboard chr(32)
   return 2
   case lastkey()=-8
   go top
   test=0
   ECR1=SAVESCREEN(6,0,22,79)
   setcolor(couleur22)
   @ 11,12 clear to 14,68
   @ 11,12 to 14,68
   @ 12,20 say "Inserer Une disquette viŠrge dans le lecteur A:"
   @ 13,20 say "       et Taper sur une touche   "
   wait ''
   restscreen(6,0,22,79,ecr1)
   setcolor(couleur2)
   go top
   set console off
   set device to print
   set printer to a:etfrs.txt
   l=0
   set device to print
   page=1
   do while .not. eof()
      if test=0
         @ 1,1 say identif
         @ 1,70 say date()
         @ 2,70 say time()
         @ 3,20 say 'ETAT DES ACHATS DU: '+dtoc(dtf)+' AU: '+dtoc(dtf)
         @ 4,25 say 'Selon Ordre:'+ltrim(lb)
         @ 5,25 say 'FOURNISSEUR:'
         @ 5,37 say libfrs
         @ 5,72 say "PAGE:"+str(page,2,0)
         @ 6,25 say 'NATURE:'
         @ 6,37 say libprd
         @ 7,25 say 'FORME:'
         @ 7,37 say libnt
         page=page+1
         @ 8,1 say '.----------.------------.------------.------------.--------.----------------.'
         @ 9,1 say '³  DATE    | NR. FACTURE|   MONTANT  | VENTE PPA  |   MARGE|REFERENCE PAIEM.³'
         @ 10,1 say '³----------+------------+------------+------------+--------+----------------³'
         st=0
         ll=11
         test=1
      endif
      @ ll,1 say '|'
      @ ll,2 say date
      @ ll,12 say '|'
      @ ll,13 say nfact
      @ ll,25  say '|'
      @ ll,26 say montant pict '9 999 999.99'
      @ ll,38 say '|'
      @ ll,39 say mont_pp pict '9 999 999.99'
      @ ll,51 say '|'
      @ ll,52 say ((mont_pp/montant)-1)*100 pict '999.99'
      @ ll,60 say '|'
      @ ll,61 say reference
      @ ll,77 say '|'
      st=st+1
      if st=5
         ll=ll+1
         @ ll,1 say '|          |            |            |            |        |                |'
         st=0
      endif
      ll=ll+1
      skip
      if (ll>55 .and. st=0) .or. eof()
         @ ll,1 say "'----------'-------------'------------'------------'-----------'------------'"
         ll=ll+1
         if eof()
            @ ll,52 say 'TOTAL P_ACHAT:'+str(mont_achat,12,2)
            @ ll+1,52 say 'TOTAL P_VENTE:'+str(mont_vt,12,2)
            @ ll+2,52 say 'TOTAL S.H.P  :'+str(mont_sp,12,2)
            mrgt=((mont_vt/mont_achat)-1)*100
            @ ll+3,52 say 'MARGE MOYENNE:'+str(mrgt,7,2)
            *eject
         endif
         eject
         test=0
      endif
   enddo
   set device to screen
   keyboard chr(32)
   return 2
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
   fich=dirname()+'\'+djrep+'\'+'Achat'+'.txt'
   set printer to &fich  &&etat_med.txt
   else
   fich='AChat'+'.txt'
   set printer to a:&fich  &&etat_med.txt
   endif
   test=0
   page=1
   frs=''



   store 0 to tact,tvt,tshp,treg
   do while .not. eof()
      if test=0
         @ 0,1 say identif
         @ 0,70 say date()
         @ 1,70 say time()
         @ 2,20 say 'ETAT DES ACHATS DU:'
         @ 2,40 say dtd
         @ 2,52 say 'AU:'
         @ 2,55 say dtf
         @ 3,25 say 'SELON ORDRE:'+ltrim(lb)
         @ 4,25 say 'FOURNISSEUR:'
         @ 4,37 say libfrs
         @ 4,72 say "PAGE:"+str(page,2,0)
         @ 5,25 say 'NATURE     :'
         @ 5,37 say libprd
         @ 6,25 say 'FORME      :'
         @ 6,37 say libnt
         page=page+1
         @ 7,1 say '.----------.------------.------------.------------.--------.----------------.'
         @ 8,1 say '³  DATE    | NR. FACTURE|   MONTANT  | VENTE PPA  |   MARGE|REFERENCE PAIEM.³'
         @ 9,1 say '³----------+------------+------------+------------+--------+----------------³'
         st=0
         ll=10
         test=1
         if tact+treg+tvt+tshp>0
            set relation to frs into ph3
            @ ll,1 say '|'
            @ ll,2 say trim(ph3->raison)+' Suite'
            @ ll,77 say '|'
            ll=ll+1
         endif
      endif
      if frs#fourniss
         frs=fourniss
         if tact+treg+tvt+tshp>0
            @ ll,1 say "|----------'------------'------------'------------'--------'----------------|"
            ll=ll+1

            @ ll,1 say '|'
            @ ll,20 say 'TOTAL P_ACHAT:'+str(tact,12,2)
            @ ll,50 say 'TOTAL P_VENTE :'+str(tvt,12,2)
            @ ll,77 say '|'
            ll=ll+1
            @ ll,1 say '|'
            @ ll,20 say 'TOTAL S.H.P  :'+str(tshp,12,2)
            mrgt=((tvt/tact)-1)*100
            @ ll,50 say 'MARGE MOYENNE :'+str(mrgt,12,2)
            @ ll,77 say '|'
            ll=ll+1
            @ ll,1 say '|'
            @ ll,20 say 'TOTAL REGLER :'+str(treg,12,2)
            @ ll,50 say 'TOTAL A REGLER:'+str(tact-treg,12,2)
            @ ll,77 say '|'
            ll=ll+1
            @ ll,1 say '|'
            @ ll,77 say '|'
            ll=ll+1
         endif
         store 0 to tact,tvt,tshp,treg
         set relation to fourniss into ph3
         @ ll,1 say '|'
         @ ll,2 say ph3->raison
            @ ll,77 say '|'
         st=0
         ll=ll+1
         @ ll,1 say "|----------.------------.------------.------------.--------.----------------|"
         ll=ll+1
      endif

      @ ll,1 say '|'
      @ ll,2 say date
      @ ll,12 say '|'
      @ ll,13 say nfact
      @ ll,25 say '|'
      @ ll,26 say montant pict '9 999 999.99'
      @ ll,38 say '|'
      @ ll,39 say mont_pp pict '9 999 999.99'
      @ ll,51 say '|'
      @ ll,52 say ((mont_pp/montant)-1)*100 pict '999.99'
      @ ll,60 say '|'
      @ ll,61 say reference
      @ ll,77 say '|'
      tact=tact+montant
      tvt=tvt+mont_pp
      tshp=tshp+mont_shp
      treg=treg+if(valid='P',montant,0)
      st=st+1
      if st=5
         ll=ll+1
         @ ll,1 say '|          |            |            |            |        |                |'
         st=0
      endif
      ll=ll+1
      skip
      if (ll>50 .and. st=0 ) .or. eof()
         if .not. eof()
            @ ll,1 say "'----------'------------'------------'------------'--------'----------------'"
            ll=ll+1
         endif
         if eof()
            if tact+treg+tvt+tshp>0
               @ ll,1 say "|----------'------------'------------'------------'--------'----------------|"
               ll=ll+1
               @ ll,1 say '|'
               @ ll,20 say 'TOTAL P_ACHAT:'+str(tact,12,2)
               @ ll,50 say 'TOTAL P_VENTE :'+str(tvt,12,2)
            @ ll,77 say '|'
               ll=ll+1
               @ ll,1 say '|'
               @ ll,20 say 'TOTAL S.H.P  :'+str(tshp,12,2)
               mrgt=((tvt/tact)-1)*100
               @ ll,50 say 'MARGE MOYENNE :'+str(mrgt,12,2)
            @ ll,77 say '|'
               ll=ll+1
               @ ll,1 say '|'
               @ ll,20 say 'TOTAL REGLER :'+str(treg,12,2)
               @ ll,50 say 'TOTAL A REGLER:'+str(tact-treg,12,2)
            @ ll,77 say '|'
               ll=ll+1
               @ ll,1 say "'----------'-------------'------------'------------'-----------'------------'"
               ll=ll+1
               @ ll,52 say 'TOTAL P_ACHAT:'+str(mont_achat,12,2)
               @ ll+1,52 say 'TOTAL P_VENTE:'+str(mont_vt,12,2)
               @ ll+2,52 say 'TOTAL S.H.P  :'+str(mont_sp,12,2)
               mrgt=((mont_vt/mont_achat)-1)*100
               @ ll+3,52 say 'MARGE MOYENNE:'+str(mrgt,12,2)
               eject
            endif
         endif
         test=0
      endif
   enddo
   set device to screen
   keyboard chr(32)
   case lastkey()=-9
   go top
   test=0
   set device to print
   page=1
   do while .not. eof()
      if test=0
         @ 0,1 say identif
         @ 0,70 say date()
         @ 1,70 say time()
         @ 2,20 say 'ETAT DES ACHATS DU:            AU:'
         @ 2,40 say dtd
         @ 2,55 say dtf
         @ 3,25 say 'Selon Ordre:'+ltrim(lb)
         @ 4,25 say 'FOURNISSEUR:'
         @ 4,37 say libfrs
         @ 4,72 say "PAGE:"+str(page,2,0)
         @ 5,25 say 'NATURE:'
         @ 5,37 say libprd
         @ 6,25 say 'FORME:'
         @ 6,37 say libnt
         page=page+1
         @ 7,1 say '.----------.------------.------------.------------.--------.----------------.'
         @ 8,1 say '³  DATE    | NR. FACTURE|   MONTANT  | VENTE PPA  |   MARGE|REFERENCE PAIEM.³'
         @ 9,1 say '³----------+------------+------------+------------+--------+----------------³'
         st=0
         ll=10
         test=1
      endif
      @ ll,1 say '|          |            |            |            |        |                |'
      @ ll,2 say date
      @ ll,13 say nfact
      @ ll,26 say montant pict '9 999 999.99'
      @ ll,39 say mont_pp pict '9 999 999.99'
      @ ll,52 say ((mont_pp/montant)-1)*100 pict '999.99'
      @ ll,61 say reference
      st=st+1
      if st=5
         ll=ll+1
         @ ll,1 say '|          |            |            |            |        |                |'
         st=0
      endif
      ll=ll+1
      skip
      if (ll>50 .and. st=0) .or. eof()
         @ ll,1 say "'----------'-------------'------------'------------'-----------'------------'"
         ll=ll+1
         if eof()
            @ ll,52 say 'TOTAL P_ACHAT:'+str(mont_achat,12,2)
            @ ll+1,52 say 'TOTAL P_VENTE:'+str(mont_vt,12,2)
            @ ll+2,52 say 'TOTAL S.H.P  :'+str(mont_sp,12,2)
            mrgt=((mont_vt/mont_achat)-1)*100
            @ ll+3,52 say 'MARGE MOYENNE:'+str(mrgt,7,2)
            eject
         endif
         test=0
      endif
   enddo
   set device to screen
   keyboard chr(32)
   return 2
   otherwise
   *   keyboard chr(32)
   return 1
endcase
function fn1
parameters lc,ch
do case
   case lastkey()=-9
   frss='XX'
   keyboard chr(13)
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
   return 2
   case lastkey()=13
   rest screen from et1
   if frss#'XX'
      frs=code
      libfrs=raison
   else
      libfrs='TOUS LES FOURNISSEURS'
   endif
   @ 1,38 say libfrs
   return 0
   case lastkey()=27
   return 0
   otherwise
   return 1
endcase
function f2
parameters lc,ch
do case
   case lastkey()=-9
   ntp='XX'
   libprd="TOUS LES PRODUITS"
   libnt="TOUS LES PRODUITS"
   keyboard chr(32)
   return 0
   case lastkey()=27
   return 0
   case lastkey()=13
   ntp=code
   *libnt=libelle
   libprd=libelle
   keyboard chr(32)
   return 0
endcase
function f3
parameters lc,ch
do case
   case lastkey()=-9
   ntr='XX'
   libnt="TOUTES LES FORMES D'ACHAT"
   keyboard chr(32)
   return 0
   case lastkey()=13
   ntr=code
   libnt=libelle
   * libprd=libelle
   return 0
   case lastkey()=27
   return 0
   otherwise
   return 1
endcase
procedure r_index
select 5
index on reference to wrref
do case
   case choix= 1
   set index to wrdt
   lb="       D A T E              "
   case choix= 2
   set index to wrfr
   lb= " FOURNISSEURS+NUMERO FACTURE"
   case choix= 3
   set index to wrmt
   lb= "     M O N T A N T          "
   case choix= 4
   set index to wrref
   lb= " REFERENCE DE PAIEMENT      "
   case choix= 5
   set index to wrval
   lb= "   R E F E R E N C E        "
endcase
locate for fourniss=frs .and. nfact=nfac
return
procedure valpaie
if &champ1='P' .or. &champ1=space(1)
   return .t.
else
   return .f.
endif
procedure cl_or
* 13,34 clear to 22,63
setcolor(couleur22)
lr=recno()
do while .not. bof()
   clr='r/b,gr+/g,b+/b,gr+/b'
   setcolor(clr)
   if 12+recno()<23
      if type='07'
         @ 5+recno(),1 say ''
      endif
      skip-1
   else
      exit
   endif
enddo
locate for recno()=lr
do while .not. eof()
   clr='r/b,gr+/g,b+/b,gr+/b'
   setcolor(clr)
   if 12+recno()<23
      if valid='P'
         @ 5+recno(),1 say ''
      endif
      skip+1
   else
      exit
   endif
enddo
locate for recno()=lr
setcolor(couleur2)
return
function pfac
SET CURSOR On
parameters ch,lc
l1=row()
c1=col()
set relation to fourniss into ph3
@ 5,10 say 'Reglement :'
@ 15,10 say 'Montant Global:'
@ 16,10 say 'Canal de reglement:               (Banque/Caisse)'
@ 17,10 say 'Mode Reglement:'
@ 18,10 say 'Date:'
@ 19,10 say 'Reference:'
setcolor(couleur24)
@ 5,23 say trim(ph3->raison)
@ 15,25 say mtap pict '999 999 999.99'
setcolor(couleur23)
do case
   case  lastkey()=-4
   save screen to memv
   creg=' '
   rg='  '
   dtrg=date()
   rfpai=space(7)
   @ 16,30 get creg pict '!' valid(valcr(creg))
   @ 17,30 get RG pict '!!' valid(valrgl1(rg))
   @ 18,30 get dtrg
   @ 19,30 get rfpai valid(valRFP(rfpai))
   read
   if lastkey()=27
      rest screen from memv
      keyboard chr(32)
      return 2
   endif
   if creg='B'
      select 12
      set index to
      go bottom
      trs=num_trans
      sld=solde
      append blank
      replace montant with mtap *-1
      replace solde with sld+montant
      replace libelle with 'RG.FACT.' && a develloper +ltrim(wr_ph2id->nfact) +'  '+ltrim(rs)
      replace num_trans with trs+1
      replace date with dtoc(dtrg)
      replace reference with rfpai
      replace vl with 'V'
   elseif creg='C'
      select 11
      set index to
      go bottom
      trs=num_trans
      sld=solde
      append blank
      replace montant_d with mtap
      replace solde with sld-montant_d
      replace libelle with 'RG.FACT.' && a develloper +ltrim(wr_ph2id->nfact) +'  '+ltrim(rs)
      replace num_trans with trs+1
      replace date with dtoc(dtrg)
      replace reference with rfpai
      replace valid with 'V'
   endif
   select 7
   go top
   do while .not. eof()
      if trans_ph2>0
         select 2
         set index to t_p2
         seek wredi_p->trans_ph2
      elseif trans_cos2>0
         select 2
         set index to t_c2
         seek wredi_p->trans_cos2
      endif

      if creg='B'
         replace trans_bq with trs+1
      elseif creg='C'
         replace trans_cs with trs+1
      endif

      replace reglement with rg
      replace reference with rfpai
      replace valid with 'P'
      select 5
      set index to wrfr

      seek wredi->fourniss+wredi->nfact

      replace valid with 'P'
      replace reference with rfpai
      select 7
      skip
   enddo

   select 7
   zap
   keyboard chr(27)
   return 0
   case  lastkey()=27
   return 0
   case  lastkey()=-9
   mtap=0
   zap
   keyboard chr(32)
   return 2
   case lastkey()=07
   setcolor(couleur25)
   save screen to delp7
   @ 18,50 say "Veuillez Confirmer S.V.P"
   setcolor(couleur23)
   a=00
   a=inkey()
   do while a=00
      a=inkey()
   enddo
   rest screen from delp7
   do case
      case a=7
      mtap=mtap-montant
      delete
      pack
   endcase
   keyboard chr(32)
   return 2
endcase
function valcr
parameter creg
if creg='B' .or. Creg='C'
   @ row(),col() say if(creg='B','anque','aisse')
   return .t.
else
   return .f.
endif
function valrfp
parameter rfpai
select 12
seek rfpai
if eof()
   return .t.
else
   return .f.
endif
function valrgl1
parameter rg
select 3
use ph_tables index ph_tables,ab_tables
seek 'G'+rg
if eof()
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to alp
   public nt[2]
   * nt[1]='CODE'
   nt[1]='LIBELLE'
   set filter to codetb='G' .and. varia1=creg
   go top
   keyboard(chr(32))
   @ 3,45 to 16,71
   dbedit(4,46,15,70,nt,0,0,0,0,0)
   keyboard(code)
   restore screen from alp
   select 7
   return .f.
else
   @ row(),col() say trim(LIBELLE)
   select 7
   return .t.
endif
procedure cal_mrg
select 9
use tri_marge
index on taux to tri_marge
zap
select 5
go top
do while .not. eof()
   trs=trans_ph2
   select 4
   seek trs
   do while .not. eof() .and. num_trans=trs
      mrg=((prix_vente/prix_achat)-1)*100
      mt=prix_achat*quantite
      mrg=round(mrg,0)
      select 9
      seek mrg
      if eof() .and. mrg#0
         append blank
         replace taux with mrg
         replace montant with montant+mt
      else
         replace montant with montant+mt
      endif
      select 4
      skip
   enddo
   select 5
   skip
enddo
select 9
declare tri[2]
tri[1]='TAUX'
tri[2]='MONTANT'
sum montant to tot
set color to w+/v
@ 08,24 clear to 17,51
@ 08,24  to 16,51
go top
@ 17,32 say tot pict '999 999 999.99'
dbedit(09,25,15,50,tri)
setcolor(couleur2)
select 5
keyboard chr(32)
return
procedure tota_dt
couleur66='w+/r,gr+/g,b+/b,gr+/b'
setcolor(couleur66)
set key 28 to
save screen to aaaa
@ 8,18,22,63 box "   ±   "
@ 8,17 to 22,64
@ 21,63 say ''
@ 9,63 say ''
text= MEMOEDIT(aide,9,18,21,62,.F.)
restore screen from aaaa
setcolor(couleur2)
set key 28 to tota_dt
keyboard chr(32)
return
