set talk off
setcolor(couleur2)
clear
close data
restore from journee.sps additive
set century on
set date to french
select 3
use ph_exp
index on ctod(date) to ph_exp
select 2
use ph_fer
index on ctod(date) to ph_fer
public lib
select 1
use jour
index on ord to jour
*eplace all etat with 'O'
declare tab[2],Tb[2]
public d_deb,d_fin,niv
store date() to d_deb,d_fin
d_deb=djr
keyboard chr(13)
@ 1,27 say 'Parametrage Journees Ouvrables'
@ 2,29 say 'Du:' get d_deb
@ 2,45 say 'Au:' get d_fin
read
            keyboard chr(18)
@ 3,1 to 13,25
@ 3,26 to 22,54
@ 4,27 Say ' Journees Ferries'
@ 3,55 to 22,79
@ 4,57 Say '   G a r d e s    '
@ 22,1 to 24,79
@ 23,2 say 'TAB/Deplacement   INSER/Ajouter        SUPPR/Supprimer    ECHAP/Quitter'
niv=0

do while .t.
select 1
tab[1]='JRS'
tab[2]='ETAT'
tb[1]='Jour Semaine'
tb[2]='Ouvrable'
niv=1
var=dbedit(4,2,12,24,tab,'JJt',0,tb,'-','³')
   if lastkey()=27
      clear
      exit
   elseif lastkey()=9
            keyboard chr(18)
        select 2
      tab[1]='DATE'
      tab[2]='LIBFR'
      tb[1]='Journees '
      tb[2]='Ferries '
niv=2
      var=dbedit(4,28,21,53,tab,'Jfr',0,tb,'-','³')
      if lastkey()=27
         select 1
      elseif lastkey()=9
         keyboard chr(18)
         select 3
         tab[1]='DATE'
         tab[2]='LIBFR'
         *b[1]='Journees Ouvr.'
         tb[2]='        '
         tb[1]='G a r d e s '
        * tb[2]='  Jour  '
         niv=3
         var=dbedit(4,56,21,78,tab,'Jex',0,tb,'-','³')

      if lastkey()=27 .or. lastkey()=9
         keyboard 'W'
         select 1
         endif
       endif
   endif
enddo
cnf='NON'
@ 10,15 to 16,65
@ 12,18  say "Demarrage de g‚n‚ration des journees ouvrables"
@ 14,25  say "Veuillez Confirmer S.V.P:" get cnf valid valon(cnf) pict '!!!'
read
if cnf='OUI'
select 4
use ph_ferri
index on ctod(date) to ph_ferri
go top
do while .not. eof()
if ctod(date)>=d_deb .and. ctod(date)<=d_fin  .and. .not. arrete
   delete
endif
skip
enddo
pack
go top
dt=d_deb
do while  dt>=d_deb .and. dt<=d_fin
       aa=dow(dt)
       select 1
       go top
       locate for recno()=aa
       jrn=jrs
       if etat='O'
          select 2
          seek dt
          if .not. eof()
            select 3
            seek dt
            if eof()
             select 4
             append blank
             replace date with dtoc(dt)
             replace jour with jrn
            endif
           endif
       elseif etat='N'
          select 3
          seek dt
          if eof()
             select 4
             append blank
             replace date with dtoc(dt)
             replace jour with jrn
          endif
       endif
dt=dt+1
enddo
 return
else
close data
return
endif

function jex
parameters ch,lc
set cursor on
l1=row()
c1=col()
do case
    case lastkey()=07
      save screen to a1
       set color to r+*/b
      @ 24,50 say "Veuillez Confirmer S.V.P"
      setcolor(couleur2)
      a=00
      a=inkey()
      do while a=00
         a=inkey()
      enddo
      do case
         case a=7
         delete
         pack
      endcase
      restore screen from a1
      keyboard 'W'
      return 2
    case lastkey()=22
       ecr=savescreen(l1,56,21,78)
       lib=ctod('  /  /    ')
       restscreen(l1+1,56,21,78,ecr)
       @ l1,c1+13 say space(10)
       @ l1,c1 get lib valid valjrs(lib)
        read
       if lastkey()=27
           keyboard 'W'
           return 2
       endif
       aa=dow(lib)
       select 1
       go top
       locate for recno()=aa
       jr=jrs
       select 3

       seek (lib)
       if eof()
       APPEND BLANK
       REPLACE libfr with jr
       REPLACE date WITH dtoc(lib)
       endif
       keyboard 'W'
       return 1
    case lastkey()=27
          return 0
    case lastkey()=9
          return 0
   otherwise
   return 1

endcase
function jfr
parameters ch,lc
set cursor on
l1=row()
c1=col()
do case
    case lastkey()=07
      save screen to a1
       set color to r+*/b
      @ 24,50 say "Veuillez Confirmer S.V.P"
      setcolor(couleur2)
      a=00
      a=inkey()
      do while a=00
         a=inkey()
      enddo
      do case
         case a=7
         delete
         pack
      endcase
      restore screen from a1
      keyboard 'W'
      return 2
    case lastkey()=22
       ecr=savescreen(l1,28,21,53)
       lib=ctod('  /  /    ')
       restscreen(l1+1,28,21,53,ecr)
       @ l1,c1+11 say space(10)
       @ l1,c1 get lib valid(dtpr(lib))
        read
       if lastkey()=27
           keyboard 'W'
           return 2
       endif
       aa=dow(lib)
       select 1
       go top
       locate for recno()=aa
       jr=jrs
       select 2

       seek (lib)
       if eof()
       APPEND BLANK
       REPLACE libfr with jr
       REPLACE date WITH dtoc(lib)
       endif
       keyboard 'W'
       return 1
    case lastkey()=27
          return 0
    case lastkey()=9
          return 0
   otherwise
   return 1

endcase

function jjt
parameters a,b
do case

   case lastkey()=32
            replace etat with  if(ETAT='O','N','O')
            keyboard "w"
            return 2
   case lastkey()=13 .or. lastkey()=27
        return 0
   case lastkey()=9
        return 0
   otherwise
       return 1
endcase
function dtpr
parameters lib
if lib>=d_deb .and. lib<=d_fin
       if niv=2
       select 2
       elseif niv=3
       select 3
       endif
       seek (lib)
       if eof()
          return .t.
       else
   tone(100,3)
   tone(100,3)
          return .f.
       endif
else
   tone(100,3)
   tone(100,3)
  return .f.
endif

function valon
parameters cnf
if cnf='OUI'.or. cnf='NON'
   return .t.
else
   return .f.
endif
function valjrs
parameters  lib

       aa=dow(lib)
       select 1
       go top

       locate for recno()=aa
       if etat='N'
          select 3
          return .t.
       else
       select 2
       seek lib
       if eof()
   tone(100,3)
   tone(100,3)
          keyboard chr(27)
          select 3
          return .f.
       else
          select 3
          return .t.
       endif
       endif
