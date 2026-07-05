
set talk off
vgapalette("r",15,32,22)
vgapalette("br",25,10,30)
vgapalette("b",01,01,15)
vgapalette("l",41,01,15)
vgapalette("k",60,57,30)
vgapalette("w",11,63,31)

las=0
nv2=1
couleur11='w+/b,gr+/g,b+/b,gr+/b'
couleur12='g+/b,gr+/g,b+/b,gr+/b'
couleur13='gr+/b,gr+/g,b+/b,gr+/b'
couleur14='r+/b,gr+/g,b+/b,gr+/b'
couleur66='w+/r,gr+/g,b+/b,gr+/b'
couleur6='r+*/b,r+*/b+,b+/b,r+/b'
couleur5='w+/b,w+/b+,b+/b,r+/b'
**couleur2='w+/b,g/b+,g+/b,gr+/b'
couleur44='w/rg,w+/rg,b+/b,gr+/b'
couleur1='w+/br,gr+/g,b+/b,gr+/b'
couleur2='w+/b,gr+/g,b+/b,gr+/b'
couleur1='w+/r,gr+/b+,b+/b,gr+/b'
couleur7='w+/r,r/b+,b+/b,gr+/b'
couleur22='w+/g,gr+/g,b+/b,gr+/b'
*couleur22='w+/l,r+/l+,gb/l,g/l'
couleur3='w+/r,gr+/rb,b+/b,gr+/b'
couleur33='w+/bg,gr+/g+,b+/b,gr+/b'
*couleur22='w+/b,r/b+,b+/b,gr+/b'
couleur77='w+/w,r/b+,g+/b,gr+/b'
couleur9='r+*/b,g/b+,b+/b,gr+/b'
couleur8='w+/b,r/b+,b+/b,gr+/b'
setcolor(couleur2)
clear
set safety off
select 2
use ph2
index on code to aa
select 1
use ph1
index on code to a
select 2
select 3
use decompt
go bottom
nbr=recno()
index on code to vt
go top
l=1
mtc=0
mtd=0
@ 4,25 say 'PROGRAMME  DECOMPTABILISATION  VENTE'
@ 5,30 say 'R‚ference Fichier Decompt.dbf'
@ 10,15 to 13,60
@ 11,30 say 'Taper F10 Pour Demarrer'
@ 12,30 say '      ECHAP Pour Annuler'

   a=00
   a=inkey()
   do while a=00
      a=inkey()
   enddo
   do case
      case lastkey()=27
        close data
        clear all
        return
     case lastkey()=-9
@ 11,26 clear to 12,49
@ 11,33 say 'P a t i e n c e'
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
endcase
clear all
clear
return
