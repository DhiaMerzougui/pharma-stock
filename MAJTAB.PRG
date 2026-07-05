
set date french
public stb
couleur2='w+/b,gr+/b+,b+/b,gr+/b'
set cursor on
set key 28 to tota5
use pharm.hlp
locate for code='MAJTAB'
aide=texte
setcolor(couleur2)
clear
close data
@ 3,0 to 21,32
@ 22,00 to 24,79
*@ 22,0 say 'Ã'
@ 10,33  TO 22,79
@ 22,79 say '´'
@ 22,33 say 'Á'
*@ 22,33 say 'À'
@ 0,20 SAY " MISE A JOUR DES TABLES DE LAISONS"
select 2
use ph_table
index on codetb+code to ph_tables
index on codetb+varia2 to ab_tables
select 1
use tables
go top
public tab[2],cab[3]
public dab[3],cap[2]
public tt[2],cc[2]
tab[1]='LIBELLE'
vgapalette("g",30,01,10)
*vgapalette("r",15,32,10)
*gapalette("fg",30,01,10)
vgapalette("r",15,32,22)
vgapalette("br",25,10,30)
vgapalette("b",01,01,15)
vgapalette("l",41,01,15)
vgapalette("k",60,57,30)
vgapalette("w",11,63,31)
sep='ÂÄÄÄÄÄÄÄÄ'
keyboard chr(32)
couleur6='r+*/b,gr+/b+,b+/b,gr+/b'
setcolor(couleur2)
*ouleur5='w+/b,w+/b+,g+/b,r+/b'
couleur2='w+/b,gr+/b+,b+/b,gr+/b'
couleur7='w+/r,r/b+,b+/b,gr+/b'
couleur9='w+*/rb,r*+/b+,b+/b,gr+/b'
couleur3='w+/rb,r/b+,b+/b,gr+/b'
couleur8='w+/g,r+*/b+,b+/b,r+/b'
select 1
go top
do while .t.
   setcolor(couleur2)
   ecr=savescreen(3,34,19,78)
   dbedit(4,1,20,31,tab,'p7',0,0,0,'³')
   if lastkey()=27  &&.or. lastkey()=13
      SELECT 2
      index on codetb+code to ph_tables
      index on codetb+varia2 to ab_tables
      close data
      return
   endif
enddo
**********
function p7
parameters ch,lc
l1=row()
c1=col()
tabl=code_tb
STB=suitetb
do remp
select 3
use wr_tab
if tabl#codetb
   select 3
   use wr_tab
   zap
   select 2
   use ph_table index ph_tables
   seek tabl
   do while .not. eof() .and. codetb=tabl
      select 3
      append blank
      replace codetb with tabl
      replace code with ph_table->code
      replace libelle with ph_table->libelle
      replace varia1 with ph_table->varia1
      replace varia2 with ph_table->varia2
      replace varia3 with ph_table->varia3
      replace res with ph_table->res
      select 2
      skip
   enddo
endif
select 3
DO CASE
   CASE lastkey()#27
   select 3
   go top
   dbedit(11,34,21,78,pab,'p17',dab,pb,sep,'³')
   select 1
   return 1
   case lastkey()=27
   select 1
   return 0
endcase
function p17
parameters ch,lc
do case
   case lastkey()=4
   keyboard chr(32)
   dbedit(11,34,21,78,pab,'p18',dab,pb,sep,'³')
   keyboard chr(19)
   case lastkey()=19  .or. lastkey()=27
   *     keyboard chr(32)
   return 0
   otherwise
   return 0
endcase
function p18
parameters ch,lc
set cursor on
l1=row()
cc=col()
do case
   case lastkey()=07 .and. res
   save screen to a1
   setcolor(couleur6)
   @ 24,50 say "Rubrique reserv‚e "
   *  @ l1,c1 say nom
   a=00
   a=inkey()
   do while a=00
      a=inkey()
   enddo
   rest screen from  a1
   case lastkey()=07 .and.  res=.f.
   save screen to a1
   setcolor(couleur6)
   @ 24,50 say "Veuillez Confirmer S.V.P"
   *  @ l1,c1 say nom
   a=00
   a=inkey()
   do while a=00
      a=inkey()
   enddo
   do case
      case a=7
      acc=codetb+code
      delete
      pack
      select 2
      use ph_table index ph_tables
      seek acc
      if .not. eof()
         delete
         pack
      endif
      select 3
   endcase
   keyboard chr(32)
   restore screen from a1
   * KEYBOARd chr(200)
   setcolor(couleur2)
   return 2
   case lastkey()=-47 .and. .not. res
         replace res with .t.

   keyboard chr(32)
   setcolor(couleur2)
   return 1
   case lastkey()=13 .and. (lc=2 .or. lc=3 )  .and. res
   save screen to a1
   setcolor(couleur6)
   @ 24,50 say "Rubrique reserv‚e "
   *  @ l1,c1 say nom
   a=00
   a=inkey()
   do while a=00
      a=inkey()
   enddo
   rest screen from a1
   keyboard chr(32)
   setcolor(couleur2)
   return 1
   case lastkey()=17 .and. (lc=4)
   champ=field(6)
   @ l1,cc get &champ pict '@!'
   read
   acc=codetb+code
   select 2
   use ph_table index ph_tables
   seek acc
   REPLACE varia3 WITH wr_tab->varia3
   select 3
   keyboard chr(32)
   setcolor(couleur2)
   return 2
   case lastkey()=13 .and. (lc=2 .or. lc=3 .or. lc=4)  .and. .not. res
   setcolor(couleur9)
   if stb=2 .and. lc=3
      champ=field(lc+2)
   elseif stb=4  .and. lc=4
      champ=field(lc+2)
   elseif stb=5  .and. lc=4
      champ=field(lc)
   elseif stb=5  .and. lc=3
      champ=field(lc+2)
   else
      champ=field(lc+1)
   endif
   *  vari=&champ
   @ l1,cc get &champ  &&ict '@!'
   read
   acc=codetb+code
   select 2
   use ph_table index ph_tables
   seek acc
   REPLACE LIBELLE WITH wr_tab->libelle
   REPLACE varia1 WITH wr_tab->varia1
   REPLACE varia2 WITH wr_tab->varia2
   REPLACE varia3 WITH wr_tab->varia3
   REPLACE res WITH wr_tab->res
   select 3
   keyboard chr(32)
   setcolor(couleur2)
   return 2
   case lastkey()=22
   erc=savescreen(l1,33,18,78)
   lib=space(30)
   cd='  '
   abr=space(6)
   cai=' '
   vt='O'
   restscreen(l1+1,33,19,78,erc)
   if stb=2
      @ l1,34 get cd valid vlcd(cd)
      @ l1,39 get lib pict '@!'
      @ l1,70 get abr &&pict '@!'
   elseif stb=1
      @ l1,34 get cd valid vlcd(cd)
      @ l1,39 get lib   pict '@!'
      @ l1,70 get cai   pict '@!'
   elseif stb=4
      @ l1,35 get cd valid vlcd(cd)
      @ l1,40 get lib   pict '@!'
      @ l1,71 get cai   pict '@!'
      @ l1,76 get vt pict '@!'
   elseif stb=5
      @ l1,34 get cd valid vlcd(cd)
      @ l1,39 get lib   pict '@!'
      @ l1,70 get abr  &&ict '@!'
      @ l1,77 get cai  pict '@!'
   elseif stb=0
      @ l1,39 get cd valid vlcd(cd)
      @ l1,44 get lib   pict '@!'
   endif
   read
   setcolor(couleur2)
   if lastkey()#27
      APPEND BLANK
      REPLACE CODE with cd
      REPLACE LIBELLE WITH LIB
      REPLACE varia1 WITH cai
      REPLACE varia2 WITH abr
      REPLACE varia3 WITH vt
      select 2
      use ph_table index ph_tables
      append blank
      REPLACE CODEtb with tabl
      REPLACE CODE with cd
      REPLACE LIBELLE WITH LIB
      REPLACE varia1 WITH cai
      REPLACE varia2 WITH abr
      REPLACE varia3 WITH vt
   endif
   select 3
   keyboard chr(13)
   return 1
   case  (lastkey()=19 .and. lc=1) .or. lastkey()=27
   return 0
   otherwise
   return 1
endcase
function vlcd
parameters cd
set order to 1
acc=codetb+ltrim(cd)
select 2
use ph_table index ph_tables
seek  acc
if eof()
   select 3
   return .t.
else
   tone(100,3)
   tone(100,3)
   select 3
   return .f.
endif
procedure remp
if tabl='I'
   do colr
else
   setcolor(couleur2)
   @ 01,46 clear to 09,79
endif
select 1
if stb=1
   public  pab[3],pb[3],dab[3]
   pab[1]='CODE'
   pab[2]='LIBELLE'
   pab[3]='VARIA1'
   pb[3]=libst
   dab[3]='!'
elseif stb=2
   public  pab[3],pb[3],dab[3]
   pab[1]='CODE'
   pab[2]='LIBELLE'
   pab[3]='VARIA2'
   pb[3]=libst
   *  dab[3]='!'
elseif stb=5
   public  pab[4],pb[4],dab[4]
   pab[1]='CODE'
   pab[2]='LIBELLE'
   pab[3]='VARIA2'
   pab[4]='VARIA1'
   pb[3]=trim(libst)
   pb[4]=trim(libst1)
   *dab[3]='!'
   dab[4]='!'
elseif stb=4
   public  pab[4],pb[4],dab[4]
   pab[1]='CODE'
   pab[2]='LIBELLE'
   pab[3]='VARIA1'
   pab[4]='VARIA3'
   pb[3]=trim(libst)
   pb[4]=trim(libst1)
   dab[3]='!'
   dab[4]='!'
elseif stb=0
   public  pab[3],pb[3],dab[2]
   pab[1]='CODE'
   pab[2]='LIBELLE'
   *           pab[3]='CODE'
endif
return
procedure tota5
set key 28 to
setcolor(couleur3)
save screen to aaaa
text= MEMOEDIT(aide,9,18,21,62,.F.)
restore screen from aaaa
setcolor(couleur2)
set key 28 to tota5
keyboard chr(32)
return
procedure colr
setcolor(couleur2)
@ 01,46 clear to 09,79
@ 01,46 to 09,79
set color to N/B
@ 02,47 say 'N'
set color to N*/B
@ 02,55 say 'N*'
set color to N+/B
@ 02,62 say 'N+  '+space(2)
set color to N+*/B
@ 02,72 say 'N+* '
set color to W/B
@ 03,47 say 'W'
set color to W*/B
@ 03,55 say 'W*'
set color to W+/B
@ 03,62 say 'W+ '+space(2)
set color to W+*/B
@ 03,72 say 'W+* '
set color to r/B
@ 04,47 say 'R'
set color to r*/B
@ 04,55 say 'R*'
set color to r+/B
@ 04,62 say 'R+ '+space(2)
set color to r+*/B
@ 04,72 say 'R+* '
set color to g/B
@ 05,47 say 'G'
set color to g*/B
@ 05,55 say 'G*'
set color to G+/B
@ 05,62 say 'G+ '+space(2)
set color to G+*/B
@ 05,72 say 'G+* '
set color to Gr/B
@ 06,47 say 'GR'
set color to Gr*/B
@ 06,55 say 'GR*'
set color to Gr+/B
@ 06,62 say 'GR+ '+space(2)
set color to Gr+*/B
@ 06,72 say 'GR+* '
set color to Br/B
@ 07,47 say 'BR  '
set color to Br*/B
@ 07,55 say 'BR*'
set color to Br+/B
@ 07,62 say 'BR+ '+space(2)
set color to Br+*/B
@ 07,72 say 'BR+* '
set color to Bg/B
@ 08,47 say 'BG'+space(2)
set color to Bg*/B
@ 08,55 say 'BG*'
set color to Bg+/B
@ 08,62 say 'BG+ '+space(2)
set color to Bg+*/B
@ 08,72 say 'BG+* '
setcolor(couleur2)
return
