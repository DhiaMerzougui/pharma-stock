set talk off
couleur2='W+/b,gr+/b+,b+/b,gr+/b'
setcolor(couleur2)
clear
clr=1
do while .t.
   wait ''
   if clr=16
      clr=1
   elseif clr=0
      clr=15
   endif
   do case
      case lastkey()= 32
           @  10,15 say 'COULEUR'
           couleur2=trim(str(clr,2,0))+'/b,gr+/b+,b+/b,gr+/b'
           setcolor(couleur2)
      case lastkey()= 4
      clr=clr-1
           @  10,15 say 'COULEUR'
           couleur2=trim(str(clr,2,0))+'/b,gr+/b+,b+/b,gr+/b'
           setcolor(couleur2)
      case lastkey()= 19
      clr=clr+1
           @  10,15 say 'COULEUR'
           couleur2=trim(str(clr,2,0))+'/b,gr+/b+,b+/b,gr+/b'
           setcolor(couleur2)
   endcase

enddo

