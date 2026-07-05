
   select 3
   use ph_tables index ph_tables,ab_tables
   public net[1]
   net[1]='LIBELLE'
   set filter to codetb='F'
   go top
   keyboard(chr(32))
   * @ 2,49 to 05,71
   save screen to et2
   @ 5,24 to 09,51
   dbedit(6,25,08,50,net,'f3',0,a,b,0)
   select 1
   return 2
function f3
parameters lc,ch
do case
   case lastkey()=-9
   ntr='XX'
   libnt="TOUTES LES FORMES D'ACHAT"
   keyboard chr(32)
   case lastkey()=13
   if ntr#'XX'
      ntr=code
      libnt=libelle
   endif
   ntr=code
   case lastkey()=27
   keyboard(chr(32))
   frs=''
   select 1
   @ 4,24 to 13,61
   return 0
   otherwise
   return 1
endcase
