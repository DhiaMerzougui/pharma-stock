set talk off
set safety off
select 1
use ph1
index on code to aa
replace all stk with 0
select 2
use ph2
go top
do  while .not. eof()
    cd=code
    st=quant_stoc
    select 1
    seek cd
    replace stk with stk+st
    select 2
    skip
enddo
select 1
set filter to stk#stock_reel
declare tab[5],tb[5]
tab[1]='substr(NOM_COMM,1,25)'
tab[2]='STOCK_REEL'
tab[3]='STK'
tab[4]='STOCK_REEL-STK'
tb[4]='DIFF'
clear
dbedit(1,3,24,79,tab,0,0,tb)
