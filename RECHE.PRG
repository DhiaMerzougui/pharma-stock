
set talk off
set safety off
set century on
set date french
clear
public trs
store date() to d_deb,d_fin
exer=space(4)
* 11,14 clear to 17,60
@ 10,15 say "           RECHERCHE "
@ 11,15 say "DE LA PERIODE DU:             AU:           "
@ 11,32  get d_deb
@ 11,48  get d_fin &&valid(vldt(d_fin))
@ 12,48  get exer &&valid(vldt(d_fin))
read
select 2
use s_vente
zap
select 1
use ph2
index on str(num_trans,4,0)+str(code,4,0) to p_trs
select 3
use ph3_f
index on trans_ph2 to p_trans
select 5
repacc='C:EXER'+trim(exer)+'\vente.dbf'
if file ("&repacc..dbf")
   use &repacc
   do impor
endif
select 5
use vente
do impor
select 2
go top
do while .not. eof()
   if ctod(date)>(d_fin) .or. ctod(date)<(d_deb)
      delete
   endif
   skip
enddo
go top
pack

clear all
select 1
use s_vente
select 2
use ph1
select 3
use resul
zap
index on code to aa
select 1
go top
do while .not. eof()
   @ 10,30 say recno()
   cds=code
   pa=p_achat
   pv=p_vente
   set relation to code into ph1
   select 3
   seek cds
   if eof()
      append blank
      replace date with s_vente->date
      replace code with s_vente->code
      replace specialite with ph1->nom_comm
      replace p_achat with s_vente->p_achat
      replace p_vente with s_vente->p_vente
      replace quantite with s_vente->quantite
      replace shp with s_vente->shp
      replace montant with quantite*(p_vente) &&+shp)
      replace taux_marge with s_vente->taux_marge
   elseif .not. eof()
      l=0
      do while cds=code .and. .not. eof()
         if pa=p_achat .and. pv=p_vente
            replace quantite with quantite+s_vente->quantite
            l=1
            exit
         endif
         skip
      enddo
      if l=0
         append blank
         replace date with s_vente->date
         replace code with s_vente->code
         replace specialite with ph1->nom_comm
         replace p_achat with s_vente->p_achat
         replace p_vente with s_vente->p_vente
         replace quantite with s_vente->quantite
         replace shp with s_vente->shp
         replace montant with quantite*(p_vente) &&+shp)
         replace taux_marge with s_vente->taux_marge
      endif
   endif
   select 1
   skip
enddo

close data
select 4
use ph1
index on code to aaa
clear
select 2
use resul
select 1
use ph2
index on code to p_trs
select 2
go top
do while .not. eof()
   mrr=00.00
   mrr=str(taux_marge,5,2)
   if mrr#'33.00' .and. mrr#'50.00' .and. mrr#'20.00'  .and. mrr#'25.00'
      cds=code
      select 1
      seek cds
      do while cds=code .and. .not. eof()
         skip
      enddo
      skip-1
      do while cds=code .and. .not. bof()
         mrg=prix_vente/prix_achat
         mrg1=str(mrg,4,2)
         mrg2=substr(mrg1,3,2)
         if mrg2='33' .or. mrg2='50' .or. mrg2='20'  .or. mrg2='25'
            select 2
            set relation to code into ph1
            lt=val(('1.'+mrg2))
            replace p_achat with p_vente/lt
            mrg=((p_vente/p_achat)-1)*100
            mrg=round(mrg,0)
            replace taux_marge with mrg
            exit
         endif
         skip-1
      enddo
      select 2
   endif
   skip
enddo
quit

procedure impor
select 5
do while .not. eof()
   @ 16,35 say '/'+str(recno(),6,0)
   @ 16,29 say recno() pict '999999'
   trs=num_trans
   cds=code
   if nature='1'
      select 1
      seek str(trs,4,0)+str(cds,4,0)
      do while trs=num_trans  .and. code=cds
         set relation to trs into ph3_f
         tpe=ph3_f->type
         if vente->prix=p_vent_pub
            set relation to trs into ph3_f
            tpe=ph3_f->type
            select 2
            append blank
            replace date with vente->date
            replace code with ph2->code
            replace p_achat with ph2->prix_achat
            replace p_vente with ph2->prix_vente
            replace num_trans with ph2->num_trans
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
            exit
         endif
         skip
      enddo
      select 5
   endif
   skip
enddo
set relation to
