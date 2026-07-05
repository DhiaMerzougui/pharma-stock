
set talk on
set date french
set century on
set epoch to 1950
clear typeahead
readexit(.f.)
close data
public rs,vart,cdc,c_d1,dt,mec_trs,pa
public l1,c1,mtrg,msrg,marg,enrg,rapp
vgapalette("l",07,30,20)
vgapalette("b",07,01,20)
keyboard chr(32)
las=0
couleur6='r+*/b,r+*/b+,b+/b,r+/b'
couleur5='w+/b,w+/b+,b+/b,r+/b'
couleur2='w+/b,gr+/b+,b+/b,gr+/b'
couleur7='w+/r,r/b+,b+/b,gr+/b'
couleur9='w+*/rb,r*+/b+,g+/b,gr+/b'
couleur3='w+/rb,r/b+,b+/b,gr+/b'
couleur8='w+/g,r+*/b+,b+/b,r+/b'
mtrg=0
msrg=space(30)
rapp=.f.
cdc=0
ls=0
*set procedure to majst
setcolor(couleur2)
clear
lts=0
public b,val1,las,mar,a,c_dci
public sss,vari,lts,mec_trs
public pachat,pvente,tx
select 1
use cos00 index cos_c,cos_n
SELECT 3
use ph3
index on code to ph3
index on upper(raison) to ph3_n
use ph3 index ph3,ph3_n
set filter to nature#'02'
go top
set order to 1
select 2
use wr_cos
index on num_trans to ph2_trs
*et color to
setcolor(couleur5)
select 9
use wr_cosid
if rappel='O'
   zap
   select 2
   zap
   select 9
endif
do while .t.
   select 9
   dt=ctod(date)
   frs=fourniss
   fact=nfact
   nt1=TYPE
   rg=reglement
   MNT=montant
   tp=type
   md=mode
   nchq=reference
   *set procedure to majfac
   setcolor(couleur2)
   ls=0
   @ 1,0 to 5,79
   @ 02,1 say 'DATE_ACHAT:' get dt
   @ 02,30 say 'FOURNISSEUR:' get frs pict '!!!!' valid(val1frs1(frs))
   @ 03,01 say 'NATURE:' get md pict '!!' valid(valmod(md))
   @ 03,30 say 'MONTANT:' get MNT pict '9 999 999.99'
   @ 03,56 say 'FACTURE:' get fact pict 'XXXXXXXXXXXX' valid(vlfct(fact))
   @ 04,01 say 'FORME:' get nt1 pict '!!' valid(valnt(nt1))
   @ 04,30 say 'REGLEMENT' get RG pict '!!' valid(valrgl(rg))
   @ 04,64 say 'REF.:' get nchq pict '9999999'
   read
   if ls=1
      ls=0
      loop
   endif
   if lastkey()=27 .and. ls=0
      select 9
      if rappel='O'
         zap
         use wr_cosid
         zap
      endif
      close data
      return
   endif
   select 9
   if eof()
      append blank
   endif
   replace date with dtoc(dt)
   replace fourniss with frs
   replace nfact with fact
   replace TYPE with nt1
   replace reglement with rg
   replace montant with mnt
   replace mode with md
   replace reference with nchq
   *@ 23,35 say mnt pict '9 999 999.99'
   select 2
   set relation to code into cos00
   go top
   declare tab[11],tb[11],dab[11]
   go top
   marg=0
   tab[1] ="CODE"
   tAb[2] ="substr(cos00->nom_comm,1,16)"
   tab[3] ="LOT"
   tab[4] ="QUANTITE"
   tAb[5] ="PRIX_ACHAT"
   tAb[6] ="TAUX_tva"
   tAb[7] ="(((prix_vente/(1+(taux_tva/100)))-prix_achat)/prix_achat)*100"
   tAb[8] ="PRIX_VENTE"
   tAb[9] ="DATE_PER"
   tab[10] ="prix_achat*quantite" &&+((taux_tva*prix_achat)/100)"
   tb[4] ="QUANT"
   tb[2] ="NOM"
   tb[5] ="P_ACHAT"
   tb[8] ="P_VENTE"
   tb[6] ="TVA"
   tb[7] ="MARGE"
   tb[9] ="DATE_PER"
   tb[10] ="MONTANT"
   dab[1]='9999'
   dab[3]='!!!!!'
   dab[4]='999999'
   dab[5]='999999.99'
   dab[6]='99.99'
   dab[7]='999.99'
   dab[8]='999999.99'
   *dab[9]='9999999.99'
   setcolor(couleur2)
   keyboard chr(32)
   go top
   mtgl=0
   mtva=0
   mtvt=0
   sum quantite*prix_achat to mtgl
   sum ((quantite*prix_achat)*taux_tva)/100 to mtva
   sum (quantite*prix_vente) to mtvt
   go top
   @ 6,0 to 18,79
   @ 18,0 to 20,79
   @ 19,1 say 'REGULARISATION :'
   sep='ÂÄÄÄÄÄÄÄÄ'
   cHOIX =DBEDIT (07,1,17,78,TAB,'btt',dab,tb,sep,'³')
   if lastkey()#27
      if lastkey()=-29
         close data
         return
      endif
   elseif lastkey()=27
      keyboard chr(32)
   endif
enddo
function btt
parameters ch,lc
set cursor on
ls=0
*ts=0
l1=row()
c1=col()
q_t=0
cod_t=space(3)
set relation to code into cos00
@ 22,1 say substr(cos00->nom_comm,1,30)
champ=field(lc)
@ 21,30 say 'Total TVA:'
@ 21,40 say  mtva pict '99 999.99'
@ 21,50 say 'Total Achat :'
@ 21,63 say  mtgl+mtva pict '9 999 999.99'
@ 22,50 say 'Total Vente :'
@ 22,63 say  mtvt pict '9 999 999.99'
@ 23,50 say 'Difference :'
@ 23,63 say mnt-(mtgl+mtrg+mtva)  pict '9 999 999.99'
do case
   case lastkey()=09
   @ 19,23 get mtrg pict '999 999.99'
   @ 19,50 get msrg pict '@s25!'
   read
   keyboard chr(32)
   return 2
   case lastkey()=24 .and. lc=1 .and. code#0
   skip
   if  eof()
      append blank
      keyboard chr(32)
      *  skip-1
      return 2
   else
      skip-1
      keyboard chr(32)
      return 1
   endif
   case lastkey()=13 .and. lc=9 .and. .not. rapp
   vv=0
   setcolor(couleur5)
   champ=field(06)
   vv=ctod(&champ)
   @ l1,c1 get vv
   read
   replace date_per with dtoc(vv)
      keyboard chr(32)
      return 1
   setcolor(couleur2)
   case lastkey()=13 .and. (lc=4 .or. lc=5 .or. lc=8) .and. rappel#'O'
   if lc=4
      champ=field(7)
   elseif lc=5
      champ=field(8)
   elseif lc=8
      champ=field(9)
   endif
   @ l1,c1 get &champ  pict if(lc=4,'999999','999999.99')
   read
   keyboard chr(24)
   rc=recno()
   sum quantite*prix_achat to mtgl
   sum ((quantite*prix_achat)*taux_tva)/100 to mtva
   sum quantite*prix_vente to mtvt
   locate for recno()=rc
   return 2
   case lastkey()=13 .and. lc=1 .and. rappel#'O'
   * champ=field(lc)
   if code=0
      vart='0'
   else
      vart='1'
   endif
   c_d1=code
   l_d1=lot
   d_d1=ctod(date_per)
   q_d1=quantite
   txtva=taux_tva
   * marg=(prix_vente-((taux_tva*prix_vente)/100))/prix_achat
   marg=(((prix_vente/(1+(taux_tva/100)))-prix_achat)/prix_achat)*100
   pa=prix_achat
   pv=prix_vente
   t_d1=taux
   dt_d1=stod(date_per)
   adr=l1
   do while .t.
      @ l1,c1 get c_d1  valid(val1cds(c_d1))
      read
      if lastkey()=27
         keyboard chr(32)
         return 2
      endif
      if cdc#0
         c_d1=cdc
      else
         exit
      endif
   enddo
   l1=adr
   c1=c1+13
   @ l1,c1+09 get l_d1 pict '!!!!!'
   @ l1,c1+15 get q_d1 pict '999999'
   @ l1,c1+22 get pa pict '999999.99' valid(val1ph(pa))
   @ l1,c1+32 get txtva pict '99.99' &&valid(val1tx(txtva))
   @ l1,c1+38 get marg pict '999.99' valid(val1mg(marg))
   @ l1,c1+45 get pv pict '999999.99' valid(val1vt(pv))
   @ l1,c1+55 get dt_d1 &&valid(val1per(dt_d1))
   read
   if bof() .and. eof()
      append blank
   endif
   if c_d1#0
      replace code with c_d1
      replace lot with l_d1
      replace fourniss with frs
      replace quantite with q_d1
      replace quant_stoc with q_d1
      replace prix_achat with pa
      replace taux_tva with txtva
      replace prix_vente with pv
      replace taux with if(t_d1<100,t_d1,0)
      replace date_per with dtoc(dt_d1)
      sum all quantite*prix_achat to mtgl
      sum ((quantite*prix_achat)*taux_tva)/100 to mtva
      sum all quantite*prix_vente to mtvt
      set relation to code into cos00
      keyboard chr(18)+chr(3)
   endif
   if vart='0'
      append blank
   endif
   return 2
   case lastkey()=-29
   a_p=mtgl+mtva+mtrg
   if str(a_p,12,2)=str(mnt,12,2)
      SAVE SCREEN TO FL1
      set color to w+/v
      @ 12,16 clear to 14,55
      @ 12,16 to 15,55
      @ 13,17 say '   Enregistrement  en cours   '
      select 8
      use cos2
      select 2
      go top
      restore from code_cos.sps additive
      mec_trs=mec_trs+1
      a=mec_trs
      if .not. rapp
         do while .not. eof()
            if code#0
               select 8
               append blank
               set relation to wr_cos->code into cos00
               replace code with wr_cos->code
               replace nom_comm with cos00->nom_comm
               replace lot with  wr_cos->lot
               replace fourniss with  wr_cos->fourniss
               replace quantite with  wr_cos->quantite
               replace quant_stoc with  wr_cos->quantite
               replace prix_achat with wr_cos->prix_achat
               replace prix_vente with wr_cos->prix_vente
               replace num_trans with mec_trs
               replace taux with wr_cos->taux
               replace date_per with wr_cos->date_per
               cods=code
               est=quantite
               select 1
               set index to cos_c
               seek cods
               if .not. eof()
                  replace stock_reel with stock_reel +est
               endif
               select 2
            endif
            skip
         enddo
         select 8
         index on code to cos_cd
         index on prix_vente to cos_prix
         index on num_trans to cos_trans
         index on nom_comm to n_cos
         select 1
         use cos00
         index on code to cos_c
         index on nom_comm to cos_n
         save  all like mec*  to code_cos.sps
         use
         select 3
         use
         select 8
      endif
      select 8
      use ph3_f
      if rapp
         locate for recno()=enrg
      else
         append blank
         replace trans_cos2 with a
      endif
      replace date with wr_cosid->date
      replace fourniss with wr_cosid->fourniss
      replace nfact with wr_cosid->nfact
      replace TYPE with wr_cosid->type
      replace reglement with wr_cosid->reglement
      replace montant with wr_cosid->montant
      replace mode  with wr_cosid->mode
      replace reference with wr_cosid->reference
      replace message  with msrg
      replace mont_pp with mtvt
      replace regul  with mtrg
      *****************************************
      select 5
      use ph_tables index ph_tables,ab_tables
      select 8
      set relation to 'G'+reglement into ph_tables
      if ph_tables->varia1='B'
         select 4
         use ph_bq0
         go bottom
         cle=num_trans
         append blank
         sld=solde
         replace date with wr_cosid->date
         replace montant with wr_cosid->montant*-1
         replace solde with sld+montant
         replace libelle with 'RG.FACT.'+ltrim(wr_cosid->nfact) +'  '+ltrim(rs)
         replace num_trans with cle+1
         select 8
         replace trans_bq with cle+1
         replace valid with 'P'
      elseif ph_tables->varia1='C'
         select 4
         use ph_cais
         go bottom
         cle=num_trans
         append blank
         sld=solde
         replace date with wr_cosid->date
         replace montant_d with  wr_cosid->montant
         replace solde with sld-montant_d+montant_c
         replace libelle with 'RG.FACT.'+ltrim(wr_cosid->nfact) +'  '+ltrim(rs)
         replace num_trans with cle+1
         select 8
         replace trans_bq with cle+1
         replace valid with 'P'
      endif
      *******************************************************
      select 9
      zap
      select 2
      use wr_cos
      zap
   else
      setcolor(couleur2)
      tone(246.90)
      tone(246.60)
      tone(246.200)
      SAVE SCREEN TO FL1
      @ 12,12 clear to 15,60
      @ 12,12 to 15,60
      @ 13,13 say 'Facture Non ‚quilibre‚ Veuillez Renseinger SVP'
      @ 14,15  say '     Ligne (REGULARISATION )             '
      wait ''
      rest SCREEN from fL1
   endif
   keyboard chr(32)
   return 0
   case lastkey()=27
   return 0
   case lastkey()=07 .and. lc=1
   setcolor(couleur6)
   save screen to a1
   @ 24,50 say "Veuillez Confirmer S.V.P"
   *  @ l1,c1 say nom
   a=00
   a=inkey()
   do while a=00
      a=inkey()
   enddo
   do case
      case a=7
      delete
      rcn=recno()
      pack
      sum quantite*prix_achat to mtgl
      sum ((quantite*prix_achat)*taux_tva)/100 to mtva
      sum (quantite*prix_vente) to mtvt
      locate for recno()=rcn
   endcase
   setcolor(couleur2)
   restore screen from a1
   keyboard chr(32)
   return 2
   otherwise
   return 1
endcase
function val1ph
parameters pa
pachat=pa
return .t.
function val1vt
parameters pv
pvente=pv
if pachat>0
   if pvente>pachat
      t_d1=((pvente-pachat)/pachat) *100
      keyboard t_d1
      keyboard chr(32)
      return .t.
   else
      tone(246.90)
      tone(246.60)
      tone(246.200)
      return .f.
   endif
else
   pvt=pvente
   pachat=pvt/(1+(marg/100))
   @ l1,c1+22 say pachat pict '99999.99'
   *   t_d1=marg
   t_d1=((pvente-pachat)/pachat) *100
   pa=pachat
   keyboard t_d1
   keyboard chr(32)
   return .t.
endif
function val1mg
parameters marg
if pa>0
   val=pa+((pa*marg)/100)
   val1=val+((val*txtva)/100)
   set confirm on
   keyboard str(val1,8,2)+chr(1)
endif
return .t.
function val1cds
parameters c_d1
l11=l1
c11=c1
*if c_d1=0
*  cdc=0
*  return .f.
*endif
select 1
use cos00 index cos_c,cos_n
set order to 1
seek c_d1
if eof() .or. c_d1=0
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to beta
   * set order to 1
   do cosm
   set index to cos_c
   reindex
   c_d1=cdc
   setcolor(couleur2)
   rest screen from beta
   select 2
   set relation to code into cos00
   l1=l11
   c1=c11
   return .f.
else
   cdc=0
   setcolor(couleur2)
   @ 22,1 say substr(nom_comm,1,30)
   @ l1,c1+5 say substr(nom_comm,1,16)
   select 2
   return .t.
endif
return .f.
********************************************
function val1per
parameter dt_d1
if dt_d1<dt+30
   setcolor(couleur2)
   tone(246.90)
   tone(246.60)
   tone(246.200)
   SAVE SCREEN TO FL1
   @ l1-1,c1-1 clear to l1+2,c1+50
   @ l1-1,c1-1 to l1+2,c1+50
   @ l1,c1 say 'Date de peremption tr‚s proche ou Produit Perim‚'
   @ l1+1,c1 say 'Taper sur  (V) pour Valider  Autre pour Corriger'
   aa=00
   aa=inkey()
   do while aa=00
      aa=inkey()
   enddo
   REST SCREEN FROM FL1
   if uPper(chr(aa))='V'
      keyboard chr(4)
      return .t.
   else
      return .f.
   endif
endif
return .t.
********************************************
function val1frs1
parameter frs
select 3
use ph3
use ph3 index ph3,ph3_n
set filter to nature#'02'
set order to 1
seek frs
if eof()
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to alp
   public nt[1]
   nt[1]='RAISON'
   go top
   set order to 2
   keyboard(chr(32))
   @ 3,49 to 16,71
   go top
   dbedit(4,50,15,70,nt,'fff',0,0,0,0)
   set order to 1
   keyboard(code)
   restore screen from alp
   select 3
   use
   select 2
   return .f.
else
   @ row(),col() say trim(raison)
   rs=raison
   select 3
   use
   select 2
   return .t.
endif
function vlfct
parameters fact
select 9
if rappel#'O'
   select 3
   use ph3_f
   index on fourniss+trim(nfact) to ph3_ff
   seek frs
   if .not. eof()
      do while frs=fourniss  .and. .not. eof()
         if nfact=fact
            exit
         endif
         skip
      enddo
   endif
   if  frs=fourniss .and. nfact=fact  .and. fact#space(12)
      SAVE SCREEN TO FL1
      @ 12,16 clear to 16,55
      @ 12,16 to 16,55
      setcolor(couleur6)
      @ 13,17 say '       Facture d‚j… saisie          '
      set color to w+/v,gr+/b+,g+/b,gr+/b
      @ 14,17 say '! Le Rappel supprime celle en cours '
      @ 15,17 say ' ALT/F10 P/Rappel Autres P/Continuer'
      wait ''
      setcolor(couleur2)
      do case
         case lastkey()=-39
         rapp=.t.
         enrg=recno()
         alp=trans_cos2
         select 9
         if eof()
            append blank
         endif
         replace date with (ph3_f->date)
         replace fourniss with ph3_f->fourniss
         replace nfact with ph3_f->nfact
         replace type with ph3_f->type
         replace reglement with ph3_f->reglement
         replace reference with ph3_f->reference
         replace mode with ph3_f->mode
         replace montant with ph3_f->montant
         replace rappel with 'O'
         select 2
         zap
         select 10
         use cos2 index cos_trans
         seek alp
         do while .not. eof() .and. alp=num_trans
            select 2
            append blank
            replace code with cos2->code
            replace lot with  cos2->lot
            replace fourniss with  cos2->fourniss
            replace taux with cos2->taux
            replace quantite with  cos2->quantite
            replace prix_achat with cos2->prix_achat
            replace prix_vente with cos2->prix_vente
            replace taux_tva with cos2->taux_tva
            replace date_per with cos2->date_per
            replace rappel with 'O'
            select 10
            skip
         enddo
         select 10
         use
         select 9
         rest SCREEN from FL1
         setcolor(couleur2)
         *keyboard chr(27)+'01'+chr(13)+chr(13)
         keyboard chr(27) &&+chr(27)+chr(27)
         ls=1
         return .t.
      endcase
   endif
endif
if fact=space(12)
   return .f.
else
   setcolor(couleur2)
   return .t.
endif
function fff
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
