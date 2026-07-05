set talk off
clear
set safety off
select 1
use cos2
index on code to aa
replace all quant_sort with 0
replace all quant_stoc with quantite
select 2
use cos00
index on code to a
replace all stock_reel with 0
select 1
go top
do while .not. eof()
cd=code
qt=quant_stoc
select 2
 seek cd
 if .not. eof()
     replace stock_reel with stock_reel+qt
 endif
 select 1
 skip
enddo
select 3
use vente
index on code to vt
go top
l=1
do while .not. eof()
   if nature='2'
   cd=code
   qt=quantite
   pr=prix
   select 1
   seek cd
   if .not. eof()
   ss=0
   do while code=cd
      if prix_vente=abs(pr) .and. quant_stoc>=qt
         if pr>0
         replace quant_stoc with quant_stoc-qt
         replace quant_sort with quant_sort+qt
         select 2
         seek cd
         replace stock_reel with stock_reel-qt
         elseif pr<0
         replace quant_stoc with quant_stoc+qt
         replace quant_sort with quant_sort-qt
         select 2
         seek cd
         replace stock_reel with stock_reel+qt
         else
                ? cd,qt
         endif
         exit
      endif
      skip
    enddo

    else
        set relation to cd into cos00
        set device to print
        @ l,1 say str(cd,4,0)+cos00->nom_comm+str(pr,9,2)+str(qt,4,0)
        l=l+1
        set device to screen
    endif
    select 3
  endif
    skip
enddo
