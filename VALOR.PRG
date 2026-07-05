
set talk off
set safety off
close data
couleur2='w+/b,gr+/b+,b+/b,gr+/b'
couleur22='w+/r,gr+/g,b+/b,gr+/b'
couleur24='g+/r,gr+/g,b+/b,gr+/b'
couleur23='w+/r*,gr+/g,b+/b,gr+/b'
setcolor(couleur2)
select 1
use ph_tables index ph_tables
select 2
use ph_val
zap
select 3
use ph2
go top
select 1
seek 'F'
do while .not. eof() .and. codetb='F'
     select 2
      append blank
      replace type with '01'
      replace code with ph_tables->code
      replace libelle with ph_tables->libelle
     select 1
     skip
enddo
select 2
append blank
      replace type with '01'
      replace code with '99'
      replace libelle with upper('Forme inconnue  ')
append blank
      replace type with '01'
      replace code with 'XX'
      replace libelle with ' Total Medicament'
select 1
seek 'F'
do while .not. eof() .and. codetb='F'
     select 2
      append blank
      replace type with '02'
      replace code with ph_tables->code
      replace libelle with ph_tables->libelle
     select 1
     skip
enddo
select 2
append blank
      replace type with '02'
      replace code with '99'
      replace libelle with upper('Forme inconnue  ')
select 2
append blank
      replace type with '02'
      replace code with 'XX'
      replace libelle with ' Total Cosmetique'

select 1
use ph3_f
index on trans_ph2 to ph3_trs
select 2
index on type+code to ph_val
select 3
do while .not. eof()
   if quant_stoc>0
      select 1
      seek ph2->num_trans

      if eof()
      tp='99'
      else
      tp=ph3_f->type
      endif
      select 2
      seek '01'+tp
      replace  prix_achat with prix_achat+(ph2->quant_stoc*ph2->prix_achat)
      replace  prix_vente with prix_vente+(ph2->quant_stoc*ph2->prix_vente)
      replace  shp with shp+(ph2->quant_stoc*ph2->shp)
      seek '01'+'XX'
      if .not. eof()
      replace  prix_achat with prix_achat+(ph2->quant_stoc*ph2->prix_achat)
      replace  prix_vente with prix_vente+(ph2->quant_stoc*ph2->prix_vente)
      replace  shp with shp+(ph2->quant_stoc*ph2->shp)
      endif
      select 3

    endif
      skip

enddo
select 1
use ph3_f
index on trans_cos2 to ph3_trs
select 3
use cos2
go top
do while .not. eof()
   if quant_stoc>0
      select 1
      seek cos2->num_trans

      if eof()
      tp='99'
      else
      tp=ph3_f->type
      endif
      select 2
      seek '01'+tp
      select 2
      seek '02'+tp
      replace  prix_achat with prix_achat+(cos2->quant_stoc*cos2->prix_achat)
      replace  prix_vente with prix_vente+(cos2->quant_stoc*cos2->prix_vente)
      replace  shp with shp+(cos2->quant_stoc*cos2->shp)
      seek '02'+'XX'
      if .not. eof()
      replace  prix_achat with prix_achat+(cos2->quant_stoc*cos2->prix_achat)
      replace  prix_vente with prix_vente+(cos2->quant_stoc*cos2->prix_vente)
      replace  shp with shp+(cos2->quant_stoc*cos2->shp)
      endif
      select 3

    endif
      skip
enddo
select 2
delete for prix_achat+prix_vente+shp=0
pack

store 0 to tacht,tvnt,tshp
sum prix_achat to tacht for code#'XX'
sum prix_vente to tvnt for code#'XX'
sum shp to tshp for code#'XX'
go bottom
ab=recno()
go top

clear
declare vl1[4]
 VL1[1]='LIBELLE'
 VL1[2]='PRIX_ACHAT'
 VL1[3]='PRIX_VENTE'
 VL1[4]='SHP'
@ 2,15 say "VALORISATION DES STOCKS SELON FORMES D'ACHAT"
@ 3,15 say " EN DATE DU:"+dtoc(date())+ ' HEURE :'+time()
@4,3 to 7+ab,77
@ 8+ab,5 say 'TOTAL GENERAL'
@ 9+ab,15 say "TOTAL PRIX D'ACHAT :" +ltrim(str(tacht,12,2))
@10+ab,15 say 'TOTAL PRIX DE VENTE :' +ltrim(str(tvnt,12,2))
@ 11+ab,15 say 'TOTAL SHP :' +ltrim(str(tshp,12,2))
  dbedit(5,4,6+ab,76,vl1)

