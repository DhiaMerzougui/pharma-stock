set decimals to 2
close data

set confirm off
couleur6='r+*/b,r+*/b+,g+/b,r+/b'
couleur5='w+/b,w+/b+,g+/b,r+/b'
couleur2='w+/b,r/b+,g+/b,gr+/b'
couleur7='w+/r,r/b+,g+/b,gr+/b'
couleur8='w+/g,r+*/b+,g+/b,r+/b'
couleur9='w+*/rb,r*+/b+,g+/b,gr+/b'
couleur3='w+/rb,r/b+,g+/b,gr+/b'
keyboard chr(32)
close data
setcolor(couleur2)
clear
public con,co
con=0
@ 8,32  SAY " RAPPROCHEMENT SUIVANT  "
SET COLOR TO br+/b,W+/B
@10,32  PROMPT "  MEME DATE ET MONTANT  "
@11,32  PROMPT "MEME REFERENCE & MONTANT"
@12,32  PROMPT " M E M E  M O N T A N T "
MENU TO CHX
if lastkey()=27
return
endif
@20,42  PROMPT " SANS CONFIRMATION  "
@20,42  PROMPT " AVEC CONFIRMATION  "
MENU TO CON
if lastkey()=27
return
endif
clear
@ 10,20 to 14,60
@ 11,25 say 'Patience Raprochement en cours'
select 1
use ph_bq0
index on reference to ref
copy stru to resul_bq
select 3
use resul_bq
select 2
use ph_bq1
index on reference to ref2
select 1
go top
do case
case chx=1
select 2
index on montant to  mt1
select 1
go top
do while .not. eof()
  @ 13,25 say date+"     "+reference
  if  let # 'R'
     ref=reference
     dat=date
     md=montant
     select 2
     seek md
     if .not. eof() .and. let#'R'
         if dat=date
            ref1=reference
            dat1=date
            md1=montant
            co=0
           do conf
            if co=2
            replace let with 'R'
            select 1
            replace let with 'R'
            select 2
            endif
          endif
      endif
   endif
select 1
skip
enddo
return
case chx=2
select 2
index on reference to ref2
select 1
go top
do while .not. eof()
  @ 13,25 say date+"     "+reference
  if  let # 'R'
     ref=reference
     dat=date
     md=montant
    *mc=montant_c
     select 2
     seek ref
     if .not. eof() .and. let# 'R'
         if md=montant
            ref1=reference
            dat1=date
            md1=montant
            co=0
            do conf
            if co=2
            replace let with 'R'
            select 1
            replace let with 'R'
            select 2
            endif
          endif
      endif
   endif
select 1
skip
enddo
return
case chx=3
select 2
index on montant to  mt1

select 1
go top
do while .not. eof()
  @ 13,25 say date+"   "+reference+" "+str(montant,15,2)
  if  let # 'R'
     ref=reference
     dat=date
     md=montant
     mt=val(str(montant,15,2))
     select 2
     seek mt
     if .not. eof() .and.  let #'R'
            ref1=reference
            dat1=date
            md1=montant
            co=0
            do conf
            if co=2
            replace let with 'R'
            go bottom
            select 1
            replace let with 'R'
            select 2
            endif
      endif
   endif
select 1
skip
enddo
return
endcase
procedure conf
     save screen to cf
if con=2
@ 18,1 clear to 21,79
@ 18,1 to 21,79
@ 19,2 say "Chez Nous"
@ 20,2 say "Chez Eux "
setcolor(couleur2)
@ 19,21 say dat
@ 19,35 say ref
@ 19,48 say md
@ 20,21 say dat1
@ 20,35 say ref1
@ 20,48 say md1
     set color to g*/r
     @ 23,30 say "Veuillez Confirmer S.V.P O/N"
     a1='O'
     @ 23,59 get a1
     read
     set color to w/b
     do case
        case a1='o' .OR. A1='O'
           CO=2
        otherwise
           CO=0
     endcase
     restore screen from cf
endif
return
