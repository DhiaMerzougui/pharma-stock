
set talk off
   clear typeahead
setcolor(couleur2)
clear
@ 1,30 say ' A I D E '
select 2
use pharm.hlp
index on ordre to aide_or
index on libelle to aide_lib
use pharm.hlp index aide_lib,aide_or
declare tab[1]
tab[1]='LIBELLE'
@ 3,0 to 21,32
@ 03,33  TO 21,79
public cd
cd=''
go top
cd=code
aide=texte
keyboard chr(27)
text= MEMOEDIT(aide,4,34,20,78,.F.)
keyboard chr(32)
dbedit(4,1,20,31,tab,'c00',0,0,0,'³')
return
function c00
l1=row()
c1=col()
do case
   case lastkey()=23
        lib=space(30)
        @ l1,c1 get lib
        read
       set order to 2
       go bottom
       rc=val(ordre)
       set order to 1
       append blank
       rc=rc+1
       ord=if(rc<10,'0'+str(rc,1,0),str(rc,2,0))
       replace ordre with ord
       replace libelle with lib
       return 2
   case lastkey()=13  .or. lastkey()=4
       set cursor on
       cd=code
       aide=texte
   if res
   text= MEMOEDIT(aide,4,34,20,78,.F.)
   else
   text= MEMOEDIT(aide,4,34,20,78,.T.)
   endif
         return 1
   return 1
   case trim(code)#trim(cd)
   cd=code
   aide=texte
   keyboard chr(27)
       text= MEMOEDIT(aide,4,34,20,78,.F.)
   return 1
   case lastkey()=27
       return 0
   return 1
   otherwise
   return 1
endcase
