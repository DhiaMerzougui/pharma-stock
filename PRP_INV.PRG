set talk off
set safety off
close data
select 1
use ph1 index ph1_c
replace all cumm_ent with 0
select 2
use ph2
select 3
use invent
index on dci to invt
*ap
select 4
use ph3_f
index on trans_ph2 to ph3_ft
select 5
use ph3
index on code to ph3
select 6
use ph_table index ph_table
select 2
do while .not. eof()
    trs=num_trans
    rc=recno()
    select 4
    seek  trs
    select 2
    set relation to fourniss into ph3
    select 3
    seek rc
    if eof()
    append blank
    replace CODE with  ph2->code
    replace dci with  rc
    replace fourniss with substr(ph3->raison,1,25)
    set relation to code into ph1
    replace NOM_COMM with ph1->nom_comm
    replace lot with ph2->lot
    replace date_per with ph2->date_per
    replace quantite with ph2->QUANTITE
    replace prix_achat with ph2->PRIX_ACHAT
    replace prix_vente with ph2->PRIX_VENTE
    replace P_VENT_PUB with ph2->p_vent_pub
    replace quant_sort with ph2->QUANT_SORT
    replace quant_stoc with ph2->QUANT_STOC
    replace shp with ph2->SHP
    replace num_trans with ph2->NUM_TRANS
    replace date_entre with ph2->DATE_ENTRE
    replace nt with ph2->nt
    replace nfact with ph3_f->nfact
    replace date with ctod(ph3_f->date)
    replace montant with ph3_f->montant
    set relation to 'F'+ph3_f->type into ph_table
    replace type with ph_table->libelle
    replace et with 0
    endif
    select 2
    skip
enddo

