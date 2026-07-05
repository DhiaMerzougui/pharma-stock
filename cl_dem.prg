
set talk off
set date french
set safety off
set century on
couleur1='r+*/b,gr+/b+,b+/b,gr+/b'
couleur2='w+/b,gr+/b+,b+/b,gr+/b'
couleur23='w*+/b,gr+/b+,b+/b,gr+/b'
couleur22='w+/g,gr+/g,b+/b,gr+/b'
setcolor(couleur2)
restore from journee.sps additive
clear
close data
*lear
   clear typeahead
readexit(.t.)
alp=space(30)
mtp=space(6)
@ 10,1 say "Veuillez Vous Identifier SVP." get alp pict '@!30' valid(vac(alp))
read
if lastkey()=27
   return
endif
@ 10,1 say space(60)
@ 10,1 say "Votre Mot de Passe :"
acce=.f.
*o while .not. acce
mtp=getsecret(space(6),10,20)
if lastkey()=27
   return
endif
do vcc
if acce=.f.
   return
   close data
endif
alp=space(30)
mtp=space(6)
clear
an_clt=str((year(djr)-1),4,0)
dn_clt=('31/12/'+an_clt+"'")
dt_clt=ctod(dn_clt)
@ 03,01 say "DATE DE CLOTURE: " get dt_clt
read
save screen to alp
public net[2],lib[2]
net[1]='substr(LIBELLE,1,25)'
lib[1]="SORTIES A INCLURE A PARTIR DU "+dn_clt
net[2]='ETAT'
select 6
use ph02
zap
append from ph_tables for  codetb='D'
replace all etat with 'N'
go bottom
r=recno()
index on code to ph02
go top
save screen to et2
a=' '
b=' '
@ 3,0 to 7+r,49
sel='  '
keyboard chr(200)
dbedit(4,01,6+r,48,net,'cl2',0,LIB,0,0)
do case
   case lastkey()=27
   close data
   return
endcase
@ 10,28 clear to  16,73
@ 09,27 to  16,74
restore from journee.sps additive
@ 09,29 say "  C l ” t u r e   E x e r c i c e   "
@ 10,39 say (year(djr)-1)
setcolor(couleur1)
@ 11,29 say " ! Operation a lancer une seule fois  "
setcolor(couleur2)
@ 12,29 say "   en cas de problŠme contacter       "
@ 13,29 say "   MR. MERZOUGUI Au 0 33 86 68 77      "
@ 14,29 say " Taper sur une touche pour continuer  "
@ 15,29 say "    Ou  Echap pour Abondonner         "
wait ''
if lastkey()=27
   clear
   return
else
   alp=space(30)
   mtp=space(6)
   clear
   @ 10,1 say "Veuillez Vous Identifier SVP." get alp pict '@!30' valid(vac(alp))
   read
   if lastkey()=27
      return
   endif
   @ 10,1 say space(60)
   @ 10,1 say "Votre Mot de Passe :"
   acce=.f.
   *o while .not. acce
   mtp=getsecret(space(6),10,20)
   if lastkey()=27
      return
   endif
   do vcc
   if acce=.f.
      return
      close data
   endif
   fich='clot'+str((year(djr)-1),4,0)
   rep='EXER'+str((year(djr)-1),4,0)
   if file ("&fich..dbf")
      @ 11,29 clear to  15,72
      setcolor(couleur23)
      @ 12,33 say 'Op‚ration  d‚j… lancer '
      wait ''
      setcolor(couleur2)
      clear
      return
   else
      bb=dirname()
      if dirchange('&rep')=-3
         cre=dirmake('&rep')
         if cre=0
            @ 11,29 clear to  15,72
            setcolor(couleur23)
            @ 12,33 say 'Patience Cloture En Cours'
            setcolor(couleur2)
            copy file ph1.dbf to &rep\ph1.dbf
            copy file ph2_av.dbf to &rep\ph2_av.dbf
            copy file ph2.dbf to &rep\ph2.dbf
            copy file ph3.dbf to &rep\ph3.dbf
            copy file ph3_f.dbf to &rep\ph3_f.dbf
            copy file ph5.dbf to &rep\ph5.dbf
            copy file ph7.dbf to &rep\ph7.dbf
            copy file ph9.dbf to &rep\ph9.dbf
            copy file cos00.dbf to &rep\cos00.dbf
            copy file cos2.dbf to &rep\cos2.dbf
            copy file vente.dbf to &rep\vente.dbf
            copy file tables.dbf to &rep\tables.dbf
            copy file ph_table.dbf to &rep\ph_table.dbf
            copy file Ph_cais.dbf to &rep\ph_cais.dbf
            copy file ph_bq0.dbf to &rep\ph_bq0.dbf
            copy file ph_bq1.dbf to &rep\ph_bq1.dbf
            copy file stru_inv.dbf to &rep\stru_inv.dbf
            copy file journee.dbf to &rep\journee.dbf
            copy file Invent.dbf to &rep\invent.dbf
            copy file ph0.dbf to &rep\ph0.dbf
            copy file THERAP.dbf to &rep\therap.dbf
            dt=ctod('01/01/'+str((year(djr)-1),4,0))
            do while dt<djr
               dt1=substr(dtoc(dt),1,2)+substr(dtoc(dt),4,2)+substr(dtoc(dt),9,2)
               fich='JR'+ltrim(dt1)
               if file ("&fich..dbf")
                  copy file "&fich..dbf" to &rep\&fich..dbf
                  @ 13,25 say 'Transfert de la journee du:'+dtoc(dt)
               endif
                  @ 14,30 say dt

               dt=dt+1
            enddo
            dirchange('&rep')
            select 1
            use vente
            set relation to mode_sort into ph02
            do while .not. eof()

                  @ 14,60 say recno()
               if ctod(date)>dt_clt
                  if ph02->etat='N'
                     delete
                  endif
               endif
               skip
            enddo
            pack
            select 2
            use ph2
            index on num_trans to pht
            select 3
            use cos2
            index on num_trans  to cst
            select 5
            use ph3_f
            go top
            do while .not. eof()
               @ 15,30 say recno()
               if ctod(date)>dt_clt
                  if trans_ph2>0
                     trs=trans_ph2
                     select 2
                     seek trs
                     do while .not. eof() .and. num_trans=trs
                        delete
                        skip
                     enddo
                     select 5
                     delete
                  elseif trans_cos2>0
                     trs=trans_ph2
                     select 3
                     seek trs
                     do while .not. eof() .and. num_trans=trs
                        delete
                        skip
                     enddo
                     select 5
                     delete
                  endif
               endif
               skip
            enddo
            select 3
            pack
            select 2
            pack
            select 5
            pack
            dirchange('&bb')
            select 1
            use vente
            set relation to mode_sort into ph02
            do while .not. eof()
               @ 15,60 say recno()
               if ctod(date)<=dt_clt
                  delete
               else
                  if ph02->etat='O'
                     delete
                  endif
               endif
               skip
            enddo
            pack
            close data
            copy file vente.dbf to &rep\decompt.dbf
            *   delete file jr0*.dbf
            *  delete file jr1*.dbf
            * delete file jr2*.dbf
            *delete file jr3*.dbf
            *use ph2
            *delete for quant_stoc=0
            *use cos2
            *delete for quant_stoc=0
            @ 20,25 say 'Operation Termin‚e '
            dirchange('&rep')
            do decom
            wait  'Taper sur une touche '
            dirchange('&bb')
            close data
            return
         else
            wait ''
            setcolor(couleur2)
            clear
            return
         endif
      else
         dirchange('&bb')
      endif
   endif
endif
function vac
parameters alp
select 5
use fpsw
SELECT 2
USE PH_fpsw
a=00
index on utilis to ph_fpsw
seek alp
if eof()
   return .f.
else
   return .t.
endif
procedure vcc
set cursor on
if mtp='040364'
   do user
endif
if upper(mtp)=upper(crypt(password,'OUSSAMA'))
   if niveau='5'
      acce=.t.
   else
      ecce=.f.
      return
   endif
else
   acce=.f.
   return
endif
function cl2
parameters a,b
do case
   case lastkey()=32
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

procedure decom

close data

las=0
nv2=1
select 2
use ph2
index on code to aa
select 1
use ph1
index on code to a
select 3
use decompt
go bottom
nbr=recno()
index on code to vt
go top
l=1
mtc=0
mtd=0
nb=0
do while .not. eof()
   nb=nb+1
   @ 12,43 say ltrim(str(nb,6,0))+'/'+ltrim(str(nbr,6,0))
   if nature='1'
      cd=code
      qt=quantite
      trs=num_trans
      lt=lot
      pr=prix
      select 2
      seek cd
      if .not. eof()
         ss=0
         bb=0
         do while code=cd
            if pr>0
               if p_vent_pub=pr  .and. trs=num_trans
                  replace quant_stoc with quant_stoc+qt
                  replace quant_sort with quant_sort-qt
                  select 1
                  seek cd
                  replace stock_reel with stock_reel+qt
                  bb=1
                  exit
               endif
            elseif pr<0
               if p_vent_pub=pr*-1  .and. trs=num_trans
                  bb=1
                  replace quant_stoc with quant_stoc-qt
                  replace quant_sort with quant_sort+qt
                  select 1
                  seek cd
                  replace stock_reel with stock_reel-qt
                  exit
               endif
            endif
            skip
         enddo
         if bb=0
            select 2
            seek cd
            do while code=cd
               if p_vent_pub=abs(pr) .or. (ltrim(lt)=ltrim(lot) .and. trs=num_trans )
                  if pr>0
                     replace quant_stoc with quant_stoc+qt
                     replace quant_sort with quant_sort-qt
                     select 1
                     seek cd
                     replace stock_reel with stock_reel+qt
                     bb=1
                     exit
                  elseif pr<0
                     bb=1
                     replace quant_stoc with quant_stoc-qt
                     replace quant_sort with quant_sort+qt
                     select 1
                     seek cd
                     replace stock_reel with stock_reel-qt
                     exit
                  endif
               endif
               skip
            enddo
          endif
            if bb=0
               if pr>0
               mtc=mtc+(qt*pr)
               else
               mtd=mtd+(qt*pr)
               endif
               *set device to sc  t
               set relation to cd into ph1
               @ l,1 say str(cd,4,0)+lt+ph1->nom_comm+str(pr,9,2)+str(qt,4,0)
               if l>23
                  wait
                  clear
                  l=0
               endif
               l=l+1
            endif
      else
         set relation to cd into ph1
         *set device to sc  t
         @ l,1 say 'erreur'+str(cd,4,0)+ph1->nom_comm+str(pr,9,2)+str(qt,4,0)
         l=l+1
         set device to screen
      endif
      select 3
   endif
   skip
enddo

clear all
clear
return
return


