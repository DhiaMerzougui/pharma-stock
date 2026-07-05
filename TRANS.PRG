
set talk off
set safety off
close data
clear
vgapalette("r",15,32,22)
vgapalette("br",25,10,30)
vgapalette("b",01,01,15)
vgapalette("l",41,01,15)
vgapalette("k",60,57,30)
vgapalette("w",11,63,31)
las=0
nv2=1
couleur5='w+/b,w+/b+,b+/b,r+/b'
couleur1='w+/br,gr+/g,b+/b,gr+/b'
couleur2='w+/b,gr+/g,b+/b,gr+/b'
couleur9='r+*/b,g/b+,b+/b,gr+/b'
couleur8='w+/b,r/b+,b+/b,gr+/b'
setcolor(couleur2)
clear
store space(1) to djicl,djivnt,djqtdem,djcos,djsig,djpcnat,djrec,djvtmed,djtrsf
restore from journee.sps additive
if djtrsf=djpcnat='P'
select 1
use ph1
select 2
use ph2 index ph2_trans
select 8
use cos2 index cos_trans
select 3
use ph3_f
select 5
use journee
index on ctod(date) to jour_dt
go top
set color to g/r
@ 09,15 to 13,60
@ 10,16 say '      Inserez la disquette transaction      '
@ 11,16 say '              dans le lecteur               '
@ 12,16 say '                                            '
save screen to sc1
@ 12,16 say '           puis tapez sur une touche        '
wait ''
restore screen from sc1
*************************
do while .not. eof()
   if trans_fert#'1'
      set defa to a
      fich="journee"
      if .not. file ("a:\journee.dbf")
         set defa to c
         select 5
         copy stru to a:journee
         select 6
         use a:journee alias ajournee
         select 5
      else
         select 6
         use a:journee alias ajournee
         select 5
      endif
      set defa to c
      select 6
      append blank
      replace date with journee->date
      replace montant_es  with journee->montant_es
      replace caisse_the with journee->caisse_the
      replace caisse_ple with journee->caisse_ple
      replace autres  with journee->autres
      replace credit  with journee->credit
      select 5
      replace trans_fert with '1'
   endif
   skip
enddo
select 6
use
select 5
use
select 3
go top
do while .not. eof()
   if trans_fert#'1'
      set defa to a
      fich="ph3_f"
      if .not. file ("a:\ph3_f.dbf")
         set defa to c
         select 3
         copy stru to a:ph3_f
         select 6
         use a:ph3_f alias aph3_f
         select 3
      else
         select 6
         use a:ph3_f alias aph3_f
         select 3
      endif
      set defa to c
      select 6
      append blank
      replace date with (ph3_f->date)
      replace fourniss with ph3_f->fourniss
      replace nfact with ph3_f->nfact
      replace TYPE with ph3_f->type
      replace reglement with ph3_f->reglement
      replace montant with ph3_f->montant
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
      if trans_ph2>0
      select 2
      seek ph3_f->trans_ph2
      do while .not. eof() .and. ph3_f->trans_ph2=num_trans
         set defa to a
         fich="ph2"
         if .not. file ("a:\ph2.dbf")
            set defa to c
            select 2
            copy stru to a:ph2
            select 6
            use a:ph2 alias aph2
            select 2
         else
            select 6
            use a:ph2 alias aph2
            select 2
         endif
         set defa to c
         select 6
         append blank
         replace code with ph2->code
         replace lot with  ph2->lot
         replace fourniss with  ph2->fourniss
         replace quantite with  ph2->quantite
         *eplace quant_stoc with ph2->quantite
         replace prix_achat with ph2->prix_achat
         replace prix_vente with ph2->prix_vente
         replace p_vent_pub with ph2->p_vent_pub
         replace shp with ph2->shp
         replace tva with ph2->tva
         replace num_trans with ph2->num_trans
         replace taux with ph2->taux
         replace date_per with ph2->date_per
         replace dci with ph2->dci
         select 2
         skip
      enddo
      elseif trans_cos2>0
      select 8
      seek ph3_f->trans_cos2
      do while .not. eof() .and. ph3_f->trans_cos2=num_trans
         set defa to a
         fich="cos2"
         if .not. file ("a:\cos2.dbf")
            set defa to c
            select 8
            copy stru to a:cos2
            select 6
            use a:cos2 alias acos2
            select 8
         else
            select 6
            use a:cos2 alias acos2
            select 8
         endif
         set defa to c
         select 6
         append blank
         replace code with cos2->code
         replace nom_comm  with cos2->nom_comm
         replace lot with  cos2->lot
         replace fourniss with  cos2->fourniss
         replace quantite with  cos2->quantite
         *eplace quant_stoc with cos2->quantite
         replace prix_achat with cos2->prix_achat
         replace prix_vente with cos2->prix_vente
         replace p_vent_pub with cos2->p_vent_pub
         replace tva with cos2->tva
         replace num_trans with cos2->num_trans
         replace taux with cos2->taux
         replace date_per with cos2->date_per
         select 8
         skip
      enddo
      endif
      select 3
      replace trans_fert with '1'

   endif
   skip
enddo
elseif djpcnat='S'
endif
