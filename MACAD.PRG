set talk off
clear
bar2=volserial('c:')
var2=str(bar2,10,0)
j=l2bin(bar2)
@ 08,1 say var2
tar=charxor('9999999999','abcdef')
car=charxor(charxor(var2,'abcdef'),'abcdef')
@ 10,1 say tar
@ 12,1 say car
@ 14,1 say j
