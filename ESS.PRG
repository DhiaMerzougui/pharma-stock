set talk off
select 1
use tables
declare tab[20]
i=1

do while .not. eof()
   tab[i]=libelle
   i=i+1
   skip
enddo
clear
asort(tab)
clear
var=achoice(5,10,20,50,tab)

