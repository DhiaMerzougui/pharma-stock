set talk off
set safety off
chaine=space(50)
@ 10,1 get chaine
read
set device to print
set printer to chaine.txt
set device to print
@ 1,1 say '"'+trim((crypt(chaine,'OUSSAMA') )) +'"'


