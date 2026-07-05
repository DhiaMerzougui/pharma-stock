set talk off
set century on
set date french
clear
@ 02,15 say 'P a t i e n c e'
use ph1
copy stru exten to str_ph1
use str_ph1
append blank
replace field_name with 'CD'
replace field_type with 'N'
replace field_len with 4
replace field_dec with 0
use
@ 03,15 say 'Reconstrution des code         OK'
creat ph1.rec from str_ph1
select 1
use ph1.rec  alias p1
@ 04,15 say 'Correction Fichier produit.........'
append from ph1
replace all cd with recno()
index on code to ph_rec
select 2
use ph1
set relation to code into p1
replace all code with p1->cd
delete for nom_comm=space(40)
pack
index on code to aa
go bottom
a=code
@ 04,50 say 'OK'
save all like a to code.sps
select 2
use ph2
@ 05,15 say 'Correction Fichier Facture.........'
set relation to code into p1
replace all code with p1->cd

@ 05,50 say 'OK'
select 2
use ph5
go top
@ 06,15 say 'Correction Fichier Ventes du jour...'
do while .not. eof()
set relation to code into p1
if nature='1'
replace code with p1->cd
endif
skip
enddo
@ 06,50 say 'OK'

select 2
use vente
go top
@ 07,15 say 'Correction Fichier Ventes..........'
do while .not. eof()
set relation to code into p1
if nature='1'
replace code with p1->cd
endif
skip
enddo
@ 07,50 say 'OK'

dat1=ctod('01/01/2000')
@ 08,15 say 'Correction Fichier Ventes Journalier'
do while dat1<date()
   dat=dtoc(dat1)
   var='JR'+substr(dat,1,2)+subst(dat,4,2)+substr(dat,9,2)
   @ 09,18 say dat
   if file ("&var..dbf")
      select 2
      use &var
   @ 10,25 say dat
     go top
     do while .not. eof()
       set relation to code into p1
       if nature='1'
          replace code with p1->cd
       endif
       skip
     enddo
    endif
     dat1=dat1+1

enddo
@ 11,50 say 'OK'
      @ 18,16 say 'Patience reorganisation en cours '
use ph_fpsw
index on code to fpsw_c
index on UTILiS to fpsw_n
use ph_fpsw index fpsw_c,fpsw_n
      use ph3_f
      index on fourniss+trim(nfact) to ph3_ff
      index on trans_ph2 to t_p2
      index on trans_cos2 to t_c2
      index on fourniss to ph3_cd
      index on dtos(ctod(date)) to ph3_dt
      use ph0
      index on code to ph0_c
      index on crypt(nom_comm,'OUSSAMA') to ph0_n
      use prp0
      index on nom_comm to prp_n
      index on code to prp_c
      use ph3
      index on code to ph3_c
      index on raison to ph3_n
      use ph_table
      index on codetb+code to ph_table
      index on codetb+varia2 to ab_table
      use ph1
      index on nom_comm to ph1_n
      index on code to ph1_c
      index on classe to cl_ph1
      qtt7=0
      use ph2
      sum quant_stoc to qtt7
      index on dci to ph2_d_p
      index on code to ph2_cd
      index on p_vent_pub to ph2_prix
      index on num_trans to ph2_tran
      index on dtos(ctod(date_per)) to ph2_dper
      use ph9
      index on code to cdph9
      index on reference to rfph9
      use cos2
      index on code to cos_cd
      index on prix_vente to cos_prix
      index on num_trans to cos_tran
      index on nom_comm to n_cos
      use cos00
      index on code to cos_c
      index on nom_comm  to cos_n
      use therap
      index on crypt(nom1,'OUSSAMA') to c_therap
      index on cod0 to therap
      use journee
      index on ctod(date) to jrs_1
      use vente
      index on trans to vente_trs
      index on code to VT_cd
      index on ctod(date) to vtdt
      use ph_cais
      index on ctod(date) to phcais

