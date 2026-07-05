set talk off
couleur2='w+/b,gr+/b+,r/b,gr+/b'
couleur6='g*/b,gr+/b+,r/b,gr+/b'
couleur22='r*+/v,gr+/b+,r/b,gr+/b'
couleur4='w+/r,gr+/b+,r/b,gr+/b'
setcolor(couleur2)
clear
setcolor(couleur4)
@ 19,1 clear to 24,79
@ 19,1 to 24,79
@ 20,12 say '                Initialisation Inventaire                    '
@ 21,10 say "Op‚ration a lancer avant chaque inventaire de fin d'annee    "
@ 22,10 say "ou un inventaire exceptionnel , elle permet de supprimer toutes"
@ 23,10 say "les ‚toiles a droite du medicament dans le programme vente"
close data
dj_inv=0
restore from journee.sps additive
if dj_inv=1
a1='NON'
@ 10,12 say 'Initialisation Inventaire D‚j… Lancer'
@ 12,12 say 'Voulez Vous reprendre a z‚ro:'
@ 12,44 say ' OUI/NON ' get a1  valid(vals1(a1)) pict '!!!'
read

   if a1='OUI'
        clear
      dj_inv=0
   else
   close data
   return
   endif
endif
select 2
use ph2
index on code to aaa
select 1
use ph1
@ 10,12 say 'Debut Initialisation Inventaire'
do while .not. eof()
cd=code
qts=0
select 2
seek cd
do while .not. eof() .and. cd=code
   qts=qts+quant_stoc
   skip
enddo
select 1
replace cumm_ent with 0
if qts#stock_reel
@ 14,15 say nom_comm
@ 15,15 say qts
@ 15,25 say stock_reel
wait ''
if lastkey()=-9
replace stock_reel with qts
endif
@ 11,32 say recno()
endif
skip
enddo
select 2
use cos2
index on code to ccc
select 1
use cos00
go top
do while .not. eof()
cd=code
qts=0
select 2
seek cd
do while .not. eof() .and. cd=code
   qts=qts+quant_stoc
   skip
enddo
select 1
replace stock_al with 0
if qts#stock_reel
@ 14,15 say nom_comm
@ 15,15 say qts
@ 15,25 say stock_reel
wait ''
if lastkey()=-9
replace stock_reel with qts
endif
endif
@ 12,32 say recno()
skip
enddo


@ 12,12 say 'Fin Initialisation Inventaire '
dj_inv=1


save all like dj* to journee.sps

return
function vals1
parameters a1
    do case
      case upper(A1)='OUI'
           return .t.
      case upper(a1)='NON'
           return .t.
      otherwise
            return .f.
     endcase
