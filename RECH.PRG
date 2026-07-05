set talk off
set safety off
clear
select 1
use THERAP
go top
var=space(10)
@ 1,20 get var
read
mot=''
do while .not. eof()
     ln=len(trim(nom1))
     i=1
     do while i<=ln
      @ 14,1 say mot
      @ 15,1 say crypt(nom1,'OUSSAMA')

      mot=mot+substr((crypt(nom1,'OUSSAMA')),i,1)
      if upper(mot) =upper(trim(var))
      ? mot
      ? var
      ? nom1

            wait ''
      else
      endif
      if substr(crypt(nom1,'OUSSAMA'),i,1)=' '
       mot=''
      endif
      i=i+1
     enddo
     i=1
     mot=''
     skip
enddo

