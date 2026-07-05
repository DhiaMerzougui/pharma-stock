
set talk off
set safety off
vgapalette("g",30,01,10)
vgapalette("r",15,32,22)
vgapalette("br",25,10,30)
vgapalette("b",01,01,15)
vgapalette("l",41,01,15)
vgapalette("k",60,57,30)
vgapalette("w",11,63,31)
keyboard chr(32)
las=0
nv2=1
couleur11='w+/b,gr+/g,b+/b,gr+/b'
couleur12='g+/b,gr+/g,b+/b,gr+/b'
couleur13='gr+/b,gr+/g,b+/b,gr+/b'
couleur14='r+/b,gr+/g,b+/b,gr+/b'
couleur66='w+/r,gr+/g,b+/b,gr+/b'
couleur6='r+*/b,r+*/b+,b+/b,r+/b'
couleur5='w+/b,r+/b+,b+/b,r+/b'
couleur44='w/rg,w+/rg,b+/b,gr+/b'
couleur1='w+/br,gr+/g,b+/b,gr+/b'
couleur2='w+/b,gr+/g,b+/b,gr+/b'
couleur1='w+/r,gr+/b+,b+/b,gr+/b'
couleur7='w+/r,r/b+,b+/b,gr+/b'
couleur22='w+/g,gr+/g,b+/b,gr+/b'
couleur3='w+/r,gr+/rb,b+/b,gr+/b'
couleur33='w+/bg,gr+/g+,b+/b,gr+/b'
couleur77='w+/w,r/b+,g+/b,gr+/b'
couleur9='r+*/b,g/b+,b+/b,gr+/b'
couleur8='w+/b,r/b+,b+/b,gr+/b'
setcolor(couleur2)
clear
@ 10,12 prompt 'Validation avec remise … z‚ro des stocks'
@ 11,12 prompt '        Validation sans remise          '
@ 12,12 prompt '              Quitter                   '
menu to choix
if choix=3 .or. lastkey()=27
   return
endif
select 7
use vente
if eof()
select 1
use invent
select 2
use ph2
index on code to ph2_tr
select 4
use ph3
index on code to ph3
select 3
use ph1
index on code to ph1_c
st=0
if choix=1
   select 3
   replace all stock_reel with 0
   select 1
   replace all et with 0
   select 2
   replace all quant_stoc with 0
   replace all quant_sort with 0
endif
select 1
go top
do while .not. eof()
   if et=0
      cinv=code
      st_inv=stock_reel
      shpinv=shp
      pvp=p_vent_pub
      ltinv=lot
      dpinv=date_per
      trs=num_trans
      select 2
      seek cinv
      if  eof()
         ? erreur,sinv
      else
         do while code=cinv
            if trs=num_trans .and. quant_stoc=0
               set relation to code into ph3
               if substr(ph3->raison,1,5)='STOCK'
                  replace quantite with st_inv
               endif
               @ 15,12 say invent->nom_comm
               @ 16,17 say st_inv
               replace p_vent_pub with pvp
               replace prix_vente with pvp-shpinv
               replace shp with shpinv
               replace lot with ltinv
               replace quant_stoc with st_inv
               replace date_per with dpinv
               exit
            endif
            skip
         enddo
      endif
      select 3
      seek cinv
      if .not. eof()
         replace stock_reel with stock_reel+st_inv
      else
      endif
      select 1
      replace et with 1
   endif
   skip
enddo
select 2
replace all quantite with quant_stoc for fourniss='0000'
else
@ 16,20 say 'Validation Impossible'
wait ''
endif
close data
