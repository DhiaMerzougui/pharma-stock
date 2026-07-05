set talk off
set safety off
select 1
use ph_marge
index on code to ph_marge
select 2
use ph2
index on code to ph2
do while .not. eof()
   t_d1=((prix_vente/prix_achat)-1) &&*100
   t_d1=val(str(t_d1,5,2))*100
   if t_d1>4 .and. t_d1<50
   cd=code
   select 1
   seek cd
   if eof()
      append blank
      replace code with cd
      replace marge with t_d1
   else
      replace marge with t_d1
   endif

   select 2
   endif
   skip
enddo
