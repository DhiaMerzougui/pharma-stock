set talk off
couleur2='w+/b,gr+/b+,b+/b,gr+/b'
clear
store 1 to x,y,z
fen1=wopen(02,25,12,35)
wselect(fen1)
clear
do while .t.
    aa=inkey()
   do while aa=00
      aa=inkey()
   enddo
   do case
      case lastkey()=49
           x=if(x>0,x-1,1)
      case lastkey()=52
           x=if(x>0,x+1,1)
      case lastkey()=50
           y=if(y>0,y-1,1)
      case lastkey()=53
           y=if(y>0,y+1,1)
      case lastkey()=51
           z=if(z>0,z-1,1)
      case lastkey()=54
           z=if(z>0,z+1,1)
      endcase

    vgapalette("l",x,y,z)
    couleur22='b/l'
    setcolor(couleur22)
    couleur2='w+/b,gr+/b+,b+/b,gr+/b'
    setcolor(couleur2)
    @ 1,3 say x pict '999'
    @ 2,3 say y pict '999'
    @ 3,3 say z pict '999'

enddo
