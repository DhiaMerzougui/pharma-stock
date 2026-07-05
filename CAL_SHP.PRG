
set talk off
set date french
set century on
clear
select 1
use journee
select 2
use ph2
index on num_trans to ph2_trs
select 9
use ph9

index on ctod(date_reg) to ph9_dt
select 5
use vente
index on ctod(date) to vtdt
select 1
go top


do while .not. eof()
@ 10,13 say date

trec=0
tshp=0
   var='JR'+substr(date,1,2)+subst(date,4,2)+substr(date,9,2)
      select 5
      seek ctod(journee->date)


      do while .not. eof() .and. journee->date=date
          @ 15,50 say recno()
         if nature='1'
            cd=code
            trs=num_trans
            qt=quantite
            select 2
            seek trs
            do while .not. eof()
               if cd=code
                  tshp=tshp+(qt*shp)
                  exit
               endif
               skip
            enddo
            select 5
         endif
         skip
      enddo
      select 9
      seek ctod(journee->date)
      if .not. eof()
      trec=0
      do while .not. eof()  .and. ctod(date_reg)=ctod(journee->date)
         if nature='02'
            trec=trec+montant_c
         endif
         skip
      enddo
      else
      endif
      select 1
      replace autres with tshp
      replace credit with trec

      skip
   enddo
