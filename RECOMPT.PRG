
set talk off
clear
set safety off
select 2
use ph2
replace all quant_sort with 0
replace all quant_stoc with quantite
index on code to aa
select 1
use ph1
replace all stock_reel with 0
index on code to a
select 2
go top
do while .not. eof()
   cd=code
   qt=quant_stoc
   select 1
   seek cd
   if .not. eof()
      replace stock_reel with stock_reel+qt
   endif
   select 2
   skip
enddo
select 3
use vente
index on code to vt
go top
l=1
mtc=0
mtd=0
do while .not. eof()
   if nature='1'
      cd=code
      qt=quantite
      trs=num_trans
      lt=lot
      pr=prix
      select 2
      seek cd
      if .not. eof()
         ss=0
         bb=0
         do while code=cd
            if pr>0
               if p_vent_pub=pr  .and. trs=num_trans .and. quant_stoc>=qt
                  replace quant_stoc with quant_stoc-qt
                  replace quant_sort with quant_sort+qt
                  select 1
                  seek cd
                  replace stock_reel with stock_reel-qt
                  bb=1
                  exit
               endif
            elseif pr<0
               if p_vent_pub=pr*-1  .and. trs=num_trans
                  bb=1
                  replace quant_stoc with quant_stoc+qt
                  replace quant_sort with quant_sort-qt
                  select 1
                  seek cd
                  replace stock_reel with stock_reel+qt
                  exit
               endif
            endif
            skip
         enddo
         if bb=0
            select 2
            seek cd
            do while code=cd
               if (p_vent_pub=abs(pr) .and. quant_stoc>=qt) .or. (ltrim(lt)=ltrim(lot) .and. trs=num_trans .and. quant_stoc>=qt)
                  if pr>0
                     replace quant_stoc with quant_stoc-qt
                     replace quant_sort with quant_sort+qt
                     select 1
                     seek cd
                     replace stock_reel with stock_reel-qt
                     bb=1
                     exit
                  elseif pr<0
                     bb=1
                     replace quant_stoc with quant_stoc+qt
                     replace quant_sort with quant_sort-qt
                     select 1
                     seek cd
                     replace stock_reel with stock_reel+qt
                     exit
                  endif
               endif
               skip
            enddo
          endif
            if bb=0
               if pr>0
               mtc=mtc+(qt*pr)
               else
               mtd=mtd+(qt*pr)
               endif
               *set device to sc  t
               set relation to cd into ph1
               @ l,1 say str(cd,4,0)+lt+ph1->nom_comm+str(pr,9,2)+str(qt,4,0)
               if l>23
                  wait
                  clear
                  l=0
               endif
               l=l+1
            endif
      else
         set relation to cd into ph1
         *set device to sc  t
         @ l,1 say 'erreur'+str(cd,4,0)+ph1->nom_comm+str(pr,9,2)+str(qt,4,0)
         l=l+1
         set device to screen
      endif
      select 3
   endif
   skip
enddo
? mtc
? mtd
