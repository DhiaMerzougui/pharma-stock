SET TALK OFF
SET SAFETY OFF
SELECT 1
USE PH3
REPLACE all cd with code
replace all code with str(recno(),4,0)
index on cd to aa
select 2
use ph3_f
go top
do while .not. eof()
   cdd=fourniss
   select 1
   seek cdd
   if .not. eof()
      select 2
       replace fourniss with ph3->code
   else
      select 2
   endif
   skip
enddo

select 3
use ph2
go top
do while .not. eof()
   cdd=fourniss
   select 1
   seek cdd
   if .not. eof()
      select 3
       replace fourniss with ph3->code
   else
      select 3
   endif
   skip
enddo


