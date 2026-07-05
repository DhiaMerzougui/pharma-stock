set talk off
clear
var2=random()
j=l2bin(var2)
fich='P'+ltrim(str(var2,7,0))+'.ins'
ident=space (32)
@ 10,11 get ident pict '@!'
read

jk1=bin2l(substr(ident,1,4))
jk2=bin2l(substr(ident,5,4))
jk3=bin2l(substr(ident,9,4))
jk4=bin2l(substr(ident,13,4))
jk5=bin2l(substr(ident,17,4))
jk6=bin2l(substr(ident,21,4))
jk7=bin2l(substr(ident,25,4))
jk8=bin2l(substr(ident,29,4))
save all like j* to PH13.dbf
save all like j  to c:\&fich
? j
wait
clear all
a=1
select 1
use ph1
index on code to ph1_c
go bottom
a=code+1
save all like a to code.sps
select 1
use ph2
index on num_trans to ph2_trs
go bottom
a=num_trans+1
save all like a to code.trs
use cos00
index on code to cos00
go bottom
mec_trs=code
mec_trs=mec_trs+1
mecos_nb=code
save  all like mec*  to code_cos.sps
clear all
restore from ph13.dbf additive
ident=l2bin(jk1)+l2bin(jk2)+l2bin(jk3)+l2bin(jk4)+l2bin(jk5)+l2bin(jk6)+l2bin(jk7)+l2bin(jk8)
    
