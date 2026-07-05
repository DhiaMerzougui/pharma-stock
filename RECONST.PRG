set talk off
set safety off
set century on
set date french
select 1
use journee
index on ctod(date) to jj
dt=date()
@ 10,10 get dt
read
seek dt
do while .not. eof()
? date
wait ''
   dt=date
   var='JR'+substr(date,1,2)+subst(date,4,2)+substr(date,9,2)
    select 2
    use vente
    copy to &var for date=dt
    select 1

skip
enddo
