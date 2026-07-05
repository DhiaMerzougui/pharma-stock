set color to
clear
store 0 to a,b,c
store 0 to a1,b1,c1
a=22
b=37
c=31
a1=22
b1=35
c1=32
do while .t.
@ 0,1 get a
@ 0,30 get b
@ 0,50 get c
@ 1,1 get a1
@ 1,30 get b1
@ 1,50 get c1
read
vgapalette("w",a,b,c)
vgapalette("o",a1,b1,c1)
couleur77='w+/o,r/b+,b+/b,gr+/b'
couleur7='w+/o+,r/b+,g+/b,gr+/b'
setcolor(couleur77)
@ 13,40 clear to 20,79
   setcolor(couleur7)
@ 12,39 clear to 19,78
@ 13,40 say 'TOTAL VENTES ESPECES-->:'
@ 14,40 say 'RELIQUAT VEILLE------->:'
@ 15,40 say 'TOTAL----------------->:'
@ 16,40 say 'NOUVEAU RELIQUAT------>:'
@ 17,40 say 'MONTANT A PRELEVER---->:'
enddo
