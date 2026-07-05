
set talk on
set date french
set century on
set epoch to 2000
set scoreboard off
*et key 403 to tvrg
set key 28 to tota4
readexit(.t.)
readinsert(.f.)
use pharm.hlp
locate for code='MAJFAC'
aide=texte
close data
public rs,vart,cdc,c_d1,dt,alp,rapp,md,mdo,mnt1,t_marge
public l1,c1,mtrg,msrg,AIDE,lt,enrg,ls,lblit,qtstc,ntrsph
lblit=''
mnt1=0
public virg,var
virg=.t.
rapp=.f.
mtrg=0
ls=0
lt='  '
msrg=space(30)
cdc=0
*set procedure to majst
vgapalette("1",07,15,10)
couleur2='w+/b,gr+/b+,r/b,gr+/b'
couleur6='g*/b,gr+/b+,r/b,gr+/b'
couleur22='r*+/v,gr+/b+,r/b,gr+/b'
couleur26='w+/v,gr+/b+,r/b,gr+/b'
couleur4='w+/r,gr+/b+,r/b,gr+/b'
SET COLOR TO /1
clear
lts=0
SET COLOR TO br/b
public b,val1,las,mar,a,c_dci
public sss,vari,lts
public pachat,pvente,tx
select 8
use ph0 index ph0_c,ph0_n
select 5
if file ("ph_marge.dbf")
   use ph_marge
   index on vente_b to ph_marge
endif
select 1
use ph1
index on nom_comm to ph1_n
index on code to ph1_c
use ph1 index ph1_c,ph1_n
SELECT 3
USE PH3
index on code to ph3
index on upper(raison) to ph3_n
use ph3 index ph3,ph3_n
set filter to nature#'02'
set order to 1
select 2
use wr_ph2
*index on num_trans to ph2_trs
*et color to
setcolor(couleur2)
select 3
use ph_tables index ph_tables,ab_tables
select 9
use wr_ph2id
dt=ctod(date)
frs=fourniss
fact=nfact
nt1=TYPE
rg=reglement
MNT=montant
tp=type
md=mode
nchq=reference
lt=litige
set relation to 'M'+lt into ph_tables
lblit=ph_tables->libelle
mtrg=regul
msrg=message
rapp=.f.
if rappel='O'
   zap
   select 2
   zap
   select 9
endif
@ 1,0 to 5,79
@ 6,0 to 17,79
@ 17,0 to 19,79
@ 18,1 say 'LITIGE:'
@ 18,30 say 'MONTANT:'
@ 18,50 say 'REF:'
@ 21,52 say 'TOTAL P_VENTE:'
@ 23,52 say 'TOTAL P_P_A  :'
@ 22,52 say 'TOTAL S.H.P  :'
@ 20,52 say 'TOTAL P_ACHAT:'
@ 23,25 say 'TAUX MOYEN:'
@ 24,25 say 'MONT. TVA:'
@ 24,52 say 'DIFFERENCE   :'
do while .t.
   select 9
   dt=ctod(date)
   frs=fourniss
   fact=nfact
   nt1=TYPE
   rg=reglement
   if .not. virg
      mnt=montant*100
   else
      MNT=montant
   endif
   tp=type
   md=mode
   nchq=reference
   ls=0
   @ 0,1 say if(virg=.f.,'Saisie: Sans Virgule','Saisie: Avec Virgule')
   @ 18,08 say lt+' '+lblit
   @ 18,38 say mtrg pict '9 999 999.99'
   *@ 18,54 say msrg pict '@s24!'
   @ 02,1 say 'DATE_ACHAT:' get dt &&valid(va_dt(dt))
   @ 02,30 say 'FOURNISSEUR:' get frs pict '!!!!' valid(valfrs1(frs))
   @ 03,01 say 'FORME:' get nt1 pict '!!' valid(valnt(nt1))
   @ 03,30 say 'MONTANT:' get MNT pict if(virg,'9 999 999.99','999999999999') valid(valmf(mnt))
   @ 03,56 say 'FACTURE:' get fact pict 'XXXXXXXXXXXX' valid(valfact(fact))
   @ 04,01 say 'NATURE:' get md pict '!!' valid(valmod(md))
   @ 04,30 say 'REGLEMENT' get RG pict '!!' valid(valrgl(rg))
   @ 04,64 say 'REF.:' get nchq pict '9999999'
   read
   if .not. virg
      mnt=mnt/100
   endif
   if ls=1
      ls=0
      loop
   endif
   if lastkey()=27 .and. ls=0
      select 9
      if rappel='O'
         zap
         select 2
         use wr_ph2
         zap
      endif
      close data
      return
   endif
   select 9
   use wr_ph2id
   if eof()
      append blank
   endif
   select 9
   use wr_ph2id
   replace date with dtoc(dt)
   replace fourniss with frs
   replace nfact with fact
   replace TYPE with nt1
   replace reglement with rg
   replace montant with mnt
   replace mode with md
   mdo=nt1
   replace reference with nchq
   select 2
   set relation to dci  into ph0
   set relation to code into ph1
   go top
   declare tab[12],tb[12],dab[12]
   go top
   tab[1] ="CODE"
   tAb[2] ="substr(ph1->nom_comm,1,15)"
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
   *dab[9]='!!!!!!!!!!'
   setcolor(couleur2)
   keyboard chr(32)
   go top
   store 0 to mtshp,mtpp,mtgl,mtach,mttv
   sum (quantite*prix_achat)+((quantite*prix_achat)*tva)/100 to mtgl
   sum ((quantite*prix_achat)*tva)/100 to mttv
   sum quantite*prix_achat to mtach
   sum quantite*prix_vente to mtpp
   sum quantite*shp to mtshp
   go top
   sep='ÂÄÄÄÄÄÄÄÄ'
   sep1='ÁÄÄÄÄÄÄÄÄ'


   cHOIX =DBEDIT (07,1,17,78,TAB,'bss',dab,tb,sep,'³',sep1)
   if lastkey()#27
      if lastkey()=-29
         close data
         return
      endif
   elseif lastkey()=27
      keyboard chr(32)
   endif
enddo
return
function bss
parameters ch,lc
set cursor on
readinsert(.f.)
ls=0
*ts=0
l1=row()
c1=col()
q_t=0
cod_t=space(3)
@ 20,1 clear to 23,45
set relation to code into ph1
tvmt=(tva*prix_vente)/100
@ 20,1 say 'SPECIALITE:'+ph1->nom_comm
set relation to dci  into ph0
@ 21,1 say 'DCI:'+ if(dci=0,' ',substr(crypt(ph0->nom_comm,'OUSSAMA'),1,35))
@ 23,1 say 'P_P_A : '+ltrim(str(prix_vente+shp+tvmt,9,2))
@ 23,23 say 'MARGE MOYENNE:'
set relation to code into ph1
champ=field(lc)
@ 21,66 say mtpp pict '9 999 999.99'
@ 23,66 say mtpp+mtshp pict '9 999 999.99'
@ 22,66 say mtshp  pict '9 999 999.99'
@ 23,38 say if(mtach=0,((mtpp-mtach)/1),((mtpp-mtach)/mtach)*100) pict '999.99'
@ 24,38 say if(mttv=0,space(10),mttv) pict '999 999.99'
@ 20,66 say mtach pict '9 999 999.99'
@ 24,66 say mnt-(mtgl+mtrg)  pict '9 999 999.99'
do case
   case lastkey()=403
   virg=if(virg=.t.,.f.,.t.)
   @ 0,1 say if(virg=.f.,'Saisie: Sans Virgule','Saisie: Avec Virgule')
   case lastkey()=09
   @ 18,08 get lt pict '!!' valid(vallit(lt))
   @ 18,38 get mtrg pict '9 999 999.99'
   @ 18,54 get msrg pict '@s24!'
   read
   select 9
   replace litige with lt
   replace regul  with mtrg
   replace message with msrg
   keyboard chr(32)
   select 2
   return 2
   case lastkey()=24 .and. lc=1 .and. code#0  .and. .not. rapp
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
   case lastkey()=-4
   do calmrg
   select 2
   keyboard chr(18)+chr(3)
   return 2
   case lastkey()=13 .and. lc=12 .and. .not. rapp
   vv=0
   champ=field(18)
   vv=&champ
   @ l1,c1 get vv pict '99.99'
   read
   replace tva with vv
   tvmt=(tva*prix_vente)/100

      pp=prix_vente+shp+tvmt
      replace p_vent_pub with pp

   t_d1=(((prix_vente)/prix_achat)-1) &&*100
   t_d1=val(str(t_d1,5,2))*100
   replace taux with t_d1
   sum (quantite*prix_achat)+((quantite*prix_achat)*tva)/100 to mtach
   sum ((quantite*prix_achat)*tva)/100 to mttv
   sum (quantite*prix_achat)+((quantite*prix_achat)*tva)/100 to mtgl
   keyboard chr(4)
   return 2
   case lastkey()=13 .and. lc=1   && .and. .not. rapp
   clear typeahead
   if code=0
      vart='0'
   else
      vart='1'
   endif
   c_d1=code
   c_d2=code
   l_d1=lot
   d_d1=date_per
   q_d1=quantite
   pa=if(virg,prix_achat,prix_achat*100)
   pv=if(virg,prix_vente,prix_vente*100)
   sp=shp
   t_d1=taux
   dt_d1=date_per
   set color to w+/b,gr+/br+,r/b,gr+/b
   adr=l1
   do while .t.
      @ l1,c1 get c_d1 pict '9999' valid(valcds(c_d1))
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
   set color to w+/b,gr+/b+,r/b,gr+/b
   if mdo='07'
      do avoir
      select 7
      go top
      if eof()
         vlcre=savescreen(10,25,13,65)
         setcolor(couleur26)
         @ 10,25 clear to 13,65
         @ 10,25 to 13,65
         @ 11,35 say "Aucun achat n'a ‚t‚  "
         @ 12,30 say 'enregistr‚ sur ce fournisseur    '
         wait ''
         set color to w+/b,gr+/b+,r/b,gr+/b
         restscreen(10,25,13,65,vlcre)
         keyboard chr(32)
         select 2
         return 2
      endif
      select 2
      if lastkey()=27
         keyboard chr(32)
         return 2
      endif
   endif
   if .not. rapp
      @ l1,c1+08 get l_d1 pict '!!!!!!!!'
      @ l1,c1+17 get q_d1 pict '9999' valid(valqqt(q_d1))
      @ l1,c1+23 get pa pict if(virg,'99999.99','99999999') valid(valph(pa))
      @ l1,c1+32 get pv pict if(virg,'99999.99','99999999') valid(valvt(pv))
      @ l1,c1+42 get sp pict '9.99'valid(valshp(sp))
      @ l1,c1+47 get t_d1 pict '999.99' valid(valtx1(t_d1))
      @ l1,c1+54 get dt_d1 valid(valper(dt_d1))
      read
   endif
   clear typeahead
   if .not. virg
      pa=pa/100
      pv=pv/100
   endif
   if bof() .and. eof()
      append blank
   endif
   if c_d1#0
      replace code with c_d1
      replace lot with l_d1
      replace fourniss with frs
      replace quantite with q_d1
      replace prix_achat with pa
      replace shp with sp
      replace prix_vente with pv
      tvmt=(tva*prix_vente)/100
      pp=pv+sp+tvmt
      replace p_vent_pub with pp
      replace taux with t_d1
      replace date_per with dt_d1
      replace dci with c_dci
      if mdo='07'
         replace num_trans with ntrsph
      endif
      sum (quantite*prix_achat)+((quantite*prix_achat)*tva)/100 to mtgl
      sum ((quantite*prix_achat)*tva)/100 to mttv
      sum quantite*prix_vente to mtpp
      sum quantite*shp to mtshp
      sum (quantite*prix_achat)+((quantite*prix_achat)*tva)/100 to mtach

      keyboard chr(18)+chr(3)
   endif
   if vart='0'
      append blank
   endif
   return 2
   case lastkey()=-29  .and. mdo='07'
   do validfac
   select 2
   return 0
   case lastkey()=-29
   if str((mtgl+mtrg),10,2)=str(mnt,10,2)
      SAVE SCREEN TO FL1
      set color to w+/v
      @ 12,16 clear to 14,55
      @ 12,16 to 15,55
      @ 13,17 say '   Enregistrement  en cours   '
      restore from code.trs additive
      select 10
      use ph2
      select 2
      go top
      a=a+1
      if .not. rapp
         do while .not. eof()
            if code#0
               select 10
               append blank
               replace code with wr_ph2->code
               replace lot with  wr_ph2->lot
               replace fourniss with  wr_ph2->fourniss
               replace quantite with  wr_ph2->quantite
               replace quant_stoc with  wr_ph2->quantite
               replace prix_achat with wr_ph2->prix_achat
               replace prix_vente with wr_ph2->prix_vente
               replace p_vent_pub with wr_ph2->p_vent_pub
               replace shp with wr_ph2->shp
               replace tva with wr_ph2->tva
               replace num_trans with a
               replace taux with wr_ph2->taux
               replace date_per with dtoc(wr_ph2->date_per)
               replace dci with wr_ph2->dci
               cods=code
               replace nt with nt1
               replace date_entre with date()
               est=quantite
               select 1
               set order to 1
               seek cods
               if .not. eof()
                  replace stock_reel with stock_reel +est
                  set order to 1
               endif
               select 2
            endif
            skip
         enddo
         select 10
         index on dci to ph2_d_p
         index on code to ph2_cd
         index on p_vent_pub to ph2_prix
         index on num_trans to ph2_trans
         save all like a to code.trs
         select 1
         use
         select 3
         use
      else
         select 2
         go top
         trs=num_trans
         select 10
         use ph2 index ph2_trans
         seek trs
         do while .not. eof() .and. trs=num_trans
            if code=wr_ph2->code
               skip
               select 2
               skip
               select 10
            else
               if lot=wr_ph2->lot .and. quantite=wr_ph2->quantite .and. prix_achat=wr_ph2->prix_achat .and. p_vent_pub=wr_ph2->p_vent_pub
                  cd_m=code
                  replace code with wr_ph2->code
                  if quantite>quant_stoc
                            && a devlopper recherche dans vente et journee
                  endif
                  cd_n=code
                  est=quant_stoc
                  select 1
                  set order to 1
                  seek cd_m
                  if .not. eof()
                  replace stock_reel with stock_reel -est
                  endif
                  seek cd_n
                  if .not. eof()
                  replace stock_reel with stock_reel +est
                  endif
                  select 10
                  skip
                  select 2
                  skip
                  select 10
               endif
            endif
         enddo
         select 10
         index on dci to ph2_d_p
         index on code to ph2_cd
         index on p_vent_pub to ph2_prix
         index on num_trans to ph2_trans
      endif
      select 9
      use wr_ph2id
      select 6
      use ph3_f
      if rapp
         locate for recno()=enrg
      else
         append blank
         replace trans_ph2 with a
      endif
      replace date with (wr_ph2id->date)
      replace fourniss with wr_ph2id->fourniss
      replace nfact with wr_ph2id->nfact
      replace TYPE with wr_ph2id->type
      replace reglement with wr_ph2id->reglement
      replace montant with wr_ph2id->montant
      replace mode  with wr_ph2id->mode
      replace reference with wr_ph2id->reference
      replace message  with msrg
      replace mont_pp with mtpp
      replace mont_shp with mtshp
      replace litige with lt
      replace regul  with mtrg
      select 3
      use ph_tables index ph_tables,ab_tables
      select 6
      set relation to 'G'+reglement into ph_tables
      if ph_tables->varia1='B'
         select 4
         use ph_bq0
         go bottom
         cle=num_trans
         append blank
         sld=solde
         replace montant with wr_ph2id->montant*-1
         replace solde with sld+montant
         replace libelle with 'RG.FACT.'+ltrim(wr_ph2id->nfact) +'  '+ltrim(rs)
         replace num_trans with cle+1
         select 6
         replace trans_bq with cle+1
         replace valid with 'P'
         select 4
      elseif ph_tables->varia1='C'
         select 4
         use ph_cais
         go bottom
         append blank
         sld=solde
         replace montant_d with  wr_ph2id->montant
         replace solde with sld-montant_d+montant_c
         replace libelle with 'RG.FACT.'+ltrim(wr_ph2id->nfact) +'  '+ltrim(rs)
         cle=recno()
         select 6
         replace trans_bq with cle
         replace valid with 'P'
         select 4
      endif
      replace date with  wr_ph2id->date
      replace reference with  wr_ph2id->reference
      select 3
      use
      select 9
      zap
      select 2
      zap
      rest SCREEN from fL1
   else
      setcolor(couleur4)
      tone(246.90)
      tone(246.60)
      tone(246.200)
      SAVE SCREEN TO FL1
      set color to w+/v
      @ 12,12 clear to 17,68
      @ 12,12 to 18,68
      @ 13,13 say '              Facture Non ‚quilibre‚ '
      @ 14,13 say 'Le montant de la facture ou du chŠque est de:'+str(mnt,10,2)
      @ 15,13 say "La somme des (quantitesxprix d'achat) est de:"+str(mtgl,10,2)
      @ 16,13 say ' Si cette difference perciste Veuillez Renseinger  '
      @ 17,13 say ' L I T I G E    en appuyant sur la touche TAB         '
      wait ''
      rest SCREEN from fL1
   endif
   return 0
   case lastkey()=27
   return 0
   case lastkey()=07 .and. lc=1 .and. .not. rapp
   setcolor(couleur6)
   save screen to a1
   * set color to  r+*/  / /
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
      sum (quantite*prix_achat)+((quantite*prix_achat)*tva)/100 to mtgl
      sum ((quantite*prix_achat)*tva)/100 to mttv
      sum quantite*prix_vente to mtpp
      sum quantite*shp to mtshp
      sum quantite*prix_achat to mtach
      locate for recno()=rcn
   endcase
   setcolor(couleur2)
   restore screen from a1
   keyboard chr(32)
   return 2
   otherwise
   return 1
endcase
function valmf
parameters mnt
mnt1=if(virg,mnt,mnt/100)
return .t.
function valqqt
parameters q_d1
if mdo='07'
   if q_d1>qtstc
      return .f.
   endif
endif
return .t.
function valph
parameters pa
pachat=if(virg,pa,pa/100)
return .t.
function valshp
t_marge=0
if pa>0
   tvmt=(tva*pvente)/100
   t_d1=(((pvente)/pachat)-1) &&*100
   t_d1=val(str(t_d1,6,3))*100
   keyboard t_d1
   if lastkey()#5
      keyboard chr(13)
   endif
elseif pa=0 .and. mdo='04'
   t_d1=1
   t_d1=val(str(t_d1,5,2))*100
   keyboard t_d1
elseif pa=0 .and. mdo#'04'
   if file ("ph_marge.dbf")
      select 5
      go top
      do while .not. eof()
         if pv>= vente_b .and. pv<=vente_m
            t_marge=marge
            exit
         else
            skip
         endif
      enddo
   endif
   select 2
   keyboard str(t_marge,4,0) +chr(19)+chr(19)
endif
@ 23,1 say 'P_P_A : '+ltrim(str(pvente+sp,9,2))
return .t.
function valvt
parameters pv
pvente=if(virg,pv,pv/100)
if pachat>0
   if pvente>pachat .and. pvente<pachat*11
      return .t.
   else
      tone(246.90)
      tone(246.60)
      tone(246.200)
      return .f.
   endif
else
   tone(246.90)
   tone(246.60)
   tone(246.200)
   return .t.
endif
function valtx1
parameters t_d1
if pa=0 .and. mdo#'04'
   pvt=pvente-((tva*pvente)/100)
   pachat=pvt/(1+(t_d1/100))
   pachat=if(virg,pachat,pachat*100)
   @ l1,c1+23 say pachat pict if(virg,'99999.99','99999999')
   pa=pachat
   keyboard '01'
   return .t.
elseif pa=0  .and. mdo='04'
   pvt=pvente
   pachat=0
   pa=pachat
   keyboard '01'
   return .t.
elseif lastkey()=5
   return .t.
else
   keyboard '01'
   return .t.
endif
function valcds
parameters c_d1
l11=l1
c11=c1
*if c_d1=0
*  cdc=0
*  return .f.
*endif
select 1
seek c_d1
if eof() .or. c_d1=0
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to beta
   * set order to 1
   select 4
   use
   select 2
   arb=recno()
   use
   txt1=aide
   do majp
   aide=txt1
   ***vgapalette("1",07,20,20)
   vgapalette("1",07,15,10)
   setcolor(couleur2)
   select 2
   use wr_ph2 &&index ph2_trs
   locate for recno()=arb
   c_d1=cdc
   rest screen from beta
   select 1
   use ph1 index ph1_c,ph1_n
   set relation to dci  into ph0
   select 2
   set relation to code into ph1
   * select 1
   keyboard chr(13)
   l1=l11
   c1=c11
   return .t.
else
   cdc=0
   c_dci=dci
   setcolor(couleur2)
   @ 20,1 say 'SPECIALITE:'+nom_comm
   @ l1,c1+5 say substr(nom_comm,1,15)
   set relation to dci  into ph0
   @ 21,1 say 'DCI:'+substr(crypt(ph0->nom_comm,'OUSSAMA'),1,35)
   select 2
   return .t.
endif
return .f.
function valmod
parameter md
select 3
use ph_tables index ph_tables,ab_tables
seek 'H'+md
if eof()
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to alp
   public nt[2]
   * nt[1]='CODE'
   nt[1]='LIBELLE'
   set filter to codetb='H'
   go top
   keyboard(chr(32))
   @ 3,45 to 16,71
   dbedit(4,46,15,70,nt,0,0,0,0,0)
   keyboard(code)
   restore screen from alp
   select 3
   use
   select 2
   return .f.
else
   @ row(),col() say trim(LIBELLE)
   select 3
   use
   select 2
   return .t.
endif
********************************************
function va_dt
parameter dt
if dt<(date()+360  .and. dt>date()-2000) .or. dtoc(dt)='  /  /    '
   return .t.
else
   return .f.
endif
return .t.
function valper
parameter dt_d1
if lastkey()=5
   *     keyboard chr(7)+chr(7)+chr(5)
   return .t.
endif
if dt_d1<dt+30
   setcolor(couleur2)
   tone(246.90)
   tone(246.60)
   tone(246.200)
   SAVE SCREEN TO FL1
   set color to r/g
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
      *  set color to w+/b+/r/w+,w+/k
      setcolor(couleur4)
      keyboard chr(4)
      return .t.
   else
      *  set color to w+/b+/r/w+,w+/k
      setcolor(couleur4)
      return .f.
   endif
endif
return .t.
********************************************
function valrgl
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
   set filter to codetb='G'
   go top
   keyboard(chr(32))
   @ 3,45 to 16,71
   dbedit(4,46,15,70,nt,0,0,0,0,0)
   keyboard(code)
   restore screen from alp
   select 3
   use
   select 2
   return .f.
else
   @ row(),col() say trim(LIBELLE)
   select 3
   use
   select 2
   return .t.
endif
function valfrs1
parameter frs
select 3
use ph3 index ph3,ph3_n
set filter to nature#'02'
set order to 1
seek frs
if eof()
   set order to 2
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to alp
   public nt[1],mt[1]
   nt[1]='RAISON'
   mt[1]='FOURNISSEURS'
   set order to 2
   go top
   keyboard chr(200)
   var=''
   *clear typeahead
   @ 3,49 to 16,71
   dbedit(4,50,15,70,nt,'ff',0,mt,0,0)
   keyboard(code)
   set order to 1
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
function vallit
parameter lt
if lt=space(2)
   return .t.
endif
select 3
use ph_tables index ph_tables,ab_tables
seek 'M'+lt
if eof()
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to alp
   public nt[1]
   nt[1]='LIBELLE'
   set filter to codetb='M'
   go top
   keyboard(chr(32))
   @ 17,10 to 24,31
   dbedit(18,11,23,30,nt,0,0,0,0,0)
   keyboard(code)
   restore screen from alp
   select 3
   use
   select 2
   return .f.
else
   @ row(),col() say trim(libelle)
   select 3
   use
   select 2
   return .t.
endif
function valnt
parameter nt
ls=0
select 3
use ph_tables index ph_tables,ab_tables
seek 'F'+nt1
if eof()
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to alp
   public nt[1]
   nt[1]='LIBELLE'
   set filter to codetb='F'
   go top
   keyboard(chr(32))
   @ 3,49 to 10,71
   dbedit(4,50,9,70,nt,0,0,0,0,0)
   keyboard(code)
   restore screen from alp
   select 3
   use
   select 2
   return .f.
else
   @ row(),col() say substr(Libelle,1,20)
   select 3
   use
   select 2
   return .t.
endif
procedure tota4
set key 28 to
setcolor(couleur3)
save screen to aaaa
text= MEMOEDIT(aide,9,18,21,62,.F.)
restore screen from aaaa
setcolor(couleur2)
set key 28 to tota4
keyboard chr(32)
return
function valfact
parameters f_act
if .not. virg
   @ 03,39 say mnt1 pict '9 999 999.99'
endif
select 9
if rappel#'O'
   select 6
   use ph3_f
   index on fourniss+trim(nfact) to ph3_ff
   seek frs
   if .not. eof()
      do while frs=fourniss  .and. .not. eof()
         if nfact=f_act  .and. TYPE=nt1
            exit
         endif
         skip
      enddo
   endif
   if  frs=fourniss .and. nfact=f_act  .and. f_act#space(12)
      SAVE SCREEN TO FL1
      @ 12,16 clear to 16,55
      @ 12,16 to 16,55
      setcolor(couleur22)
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
         alp=trans_ph2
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
         replace litige with ph3_f->litige
         replace regul with ph3_f->regul
         replace message with ph3_f->message
         replace rappel with 'O'
         select 2
         zap
         select 10
         use ph2 index ph2_trans
         seek alp
         do while .not. eof() .and. alp=num_trans
            select 2
            append blank
            replace code with ph2->code
            replace lot with  ph2->lot
            replace fourniss with  ph2->fourniss
            replace quantite with  ph2->quantite
            replace prix_achat with ph2->prix_achat
            replace prix_vente with ph2->prix_vente
            replace p_vent_pub with ph2->p_vent_pub
            replace num_trans with ph2->num_trans
            replace shp with ph2->shp
            replace tva with ph2->tva
            replace taux with ph2->taux
            replace date_per with ctod(ph2->date_per)
            replace dci with ph2->dci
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
if f_act=space(12)
   return .f.
else
   setcolor(couleur2)
   return .t.
endif
function ff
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
procedure calmrg
select 2
go top
select 11
use tri_marge
zap
index on taux to tri_marge
select 2
go top
do while .not. eof()
   select 11
   seek wr_ph2->taux
   if eof() .and. wr_ph2->taux#0
      append blank
      replace taux with wr_ph2->taux
      replace montant with montant+wr_ph2->prix_achat*wr_ph2->quantite
   else
      replace montant with montant+wr_ph2->prix_achat*wr_ph2->quantite
   endif
   select 2
   skip
enddo
select 11
declare tri[2]
tri[1]='TAUX'
tri[2]='MONTANT'
set color to w+/v
@ 08,24 clear to 16,51
@ 08,24  to 16,51
go top
dbedit(09,25,15,50,tri)
setcolor(couleur2)
return
procedure avoir
select 7
use wrph2
zap
select 6
use ph3_f index t_p2
select 10
use ph2 index ph2_cd
seek c_d1
do while .not. eof()  .and. code=c_d1
   if fourniss=frs
      select 7
      append blank
      replace lot with ph2->lot
      replace date_per with ph2->date_per
      replace prix_achat with ph2->prix_achat
      replace prix_vente with ph2->prix_vente
      replace quant_stoc with ph2->quant_stoc
      replace p_vent_pub with ph2->p_vent_pub
      replace quantite with ph2->quantite
      replace num_trans with ph2->num_trans
      replace shp with ph2->shp
      set relation to num_trans into ph3_f
      replace message with (ph3_f->nfact)+'Du'+(ph3_f->date)
      select 10
   endif
   skip
enddo
select 7
if eof()
   select 2
   *eyboard chr(27)+chr(27)
   return
else
   declare inv[11],iv[11],ivn[11]
   go top
   inv[1]='LOT'
   inv[2]='QUANTITE'
   inv[3]='PRIX_ACHAT'
   inv[4]='QUANT_STOC'
   inv[5]='PRIX_VENTE'
   inv[6]='SHP'
   inv[7]='DATE_PER'
   inv[8]='MESSAGE'
   iv[2] ="Qt_Achat"
   iv[8] ="R‚ference"
   ivn[6]='9.99'
   ivn[2]='9999'
   ivn[4]='9999'
endif
go bottom
if recno()<16
   lg=recno()+2
else
   lg=16
endif
go top
*qtss=0
setcolor(couleur4)
ecr=savescreen(4,04,8+lg,74)
@ 04,04 clear to 8+lg,74
@ 05,04 to 8+lg,74
@ 6+lg,5 say replicate('Ä',69)
keyboard chr(32)
cHOIX=DBEDIT(06,5,5+lg,73,inv,'avr',ivn,iv,sep,'³')
setcolor(couleur2)
restscreen(04,04,8+lg,74,ecr)
return
function avr
parameters ch,lc
@ 7+lg,5 say 'R‚f‚rence:'+' '+message
do case
   case lastkey()=13 .and. quant_stoc>0
   ntrsph=num_trans
   qtstc=quant_stoc
   l_d1=wrph2->lot
   dt_d1=ctod(wrph2->date_per)
   pa=prix_achat
   pv= prix_vente
   sp=wrph2->shp
   keyboard chr(13)+str(quant_stoc,4,0)
   return 0
   case lastkey()=27
   return 0
   otherwise
   return 1
endcase
procedure validfac
if str((mtgl+mtrg),10,2)=str(mnt,10,2)
   SAVE SCREEN TO FL1
   set color to w+/v
   @ 12,16 clear to 14,55
   @ 12,16 to 15,55
   @ 13,17 say '   Enregistrement  en cours   '
   restore from code.trs additive
   select 10
   use ph2 index ph2_cd
   select 2
   go top
   a=a+1
   if .not. rapp
      do while .not. eof()
         if code#0
            select 10
            seek wr_ph2->code
            do while .not. eof() .and. wr_ph2->code=code
               if wr_ph2->lot=lot .and. wr_ph2->prix_achat =prix_achat .and. wr_ph2->quantite<=quant_stoc   .and. wr_ph2->num_trans=num_trans
                  replace quant_stoc with quant_stoc-wr_ph2->quantite
                  replace quant_sort with quant_sort+wr_ph2->quantite
                  select 1
                  set order to 1
                  seek wr_ph2->code
                  if .not. eof()
                     replace stock_reel with stock_reel -wr_ph2->quantite
                  endif
                  select 10
                  exit
               endif
               skip
            enddo
            select 2
         endif
         skip
      enddo
   endif
   select 9
   use wr_ph2id
   select 6
   use ph3_f
   if rapp
      locate for recno()=enrg
   else
      append blank
      replace trans_ph2 with a
   endif
   a=a+1
   save all like a to code.trs
   replace date with (wr_ph2id->date)
   replace fourniss with wr_ph2id->fourniss
   replace nfact with wr_ph2id->nfact
   replace TYPE with wr_ph2id->type
   replace reglement with wr_ph2id->reglement
   replace montant with wr_ph2id->montant
   replace mode  with wr_ph2id->mode
   replace reference with wr_ph2id->reference
   replace message  with msrg
   replace mont_pp with mtpp
   replace mont_shp with mtshp
   replace litige with lt
   replace regul  with mtrg
endif
select 5
use ph5
go bottom
if eof()
   transac=0
else
   transac=trans
endif
select 2
go top
restore from journee.sps additive
do while .not. eof()
   select 5
   if wr_ph2->quantite>0
      append blank
      replace date_reele with dtoc(date())
      replace date with dtoc(djr)
      REPLACE code with wr_ph2->code
      replace prix with wr_ph2->prix_achat
      replace quantite with wr_ph2->quantite
      replace lot with wr_ph2->lot
      replace time with time()
      replace num_trans with wr_ph2->num_trans
      replace trans with transac+1
      replace mode_sort with '08'
      *  set relation to 'D'+cod_p into ph_tables
      replace etat with 'N'
      replace nature with '1'
   endif
   select 2
   skip
enddo
select 15
use ph2_av
select 2
go top
if .not. rapp
   do while .not. eof()
      if code#0
         select 15
         append blank
         replace code with wr_ph2->code
         replace lot with  wr_ph2->lot
         replace fourniss with  wr_ph2->fourniss
         replace quantite with  wr_ph2->quantite
         replace quant_sort with  wr_ph2->quantite
         replace prix_achat with wr_ph2->prix_achat
         replace prix_vente with wr_ph2->prix_vente
         replace p_vent_pub with wr_ph2->p_vent_pub
         replace shp with wr_ph2->shp
         replace tva with wr_ph2->tva
         replace num_trans with a-1
         replace taux with wr_ph2->taux
         replace date_per with dtoc(wr_ph2->date_per)
         replace dci with wr_ph2->dci
         cods=code
         replace nt with nt1
         replace date_entre with date()
         est=quantite
         select 2
      endif
      skip
   enddo
endif
select 2
zap
select 9
zap
return
