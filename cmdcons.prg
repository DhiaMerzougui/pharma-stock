
set talk off
set safety off
set date french
set century on

close data
public var,var1
var1=''
select 1
use ph1 index ph1_c
couleur2='w+/b,gr+/g,b+/b,gr+/b'
couleur22='w+/b,gr+/r,b+/b,gr+/b'
select 2
use vente
index on ctod(date) to vtdt
setcolor(couleur2)
clear
@ 0,15 say "CONSULTATION DES MANQUES SELON LES VENTES "
@ 1,15 say "DE LA PERIODE DU:             AU:           "
@ 24,1 say 'F1/'
@ 24,17 say 'FIN/'
@ 24,32 say 'F9/'
@ 24,51 say 'F10/'
@ 24,72 say 'ESC/'

set color to  r+/b,gr+/g,b+/b,gr+/b
@ 24,4 say 'PERIODE REF.'
@ 24,21 say 'SAISIE QT.'
@ 24,35 say 'EDITION BON CMD'
@ 24,55 say 'EDITION MANQUE'

@ 24,76 say 'FIN'

select 4
use wr_ph1
go top
index on nom_comm to aa
declare tab[7],tb[7],tc[7]
tab[1]='substr(NOM_COMM,1,25)'
tab[2]='STOCK_Al'
tab[3]='Stock_Reel'
tab[4]='CUMM_ent'
tab[5]='STK'
tb[1]='S P E C I A L I T E'
tb[2]='Stock Al.'
tb[4]='Qt Vend.'
tb[5]='Qt Cmd.'
@ 3,0 to 22,79
var=''
dbedit(4,1,21,78,tab,'mnq',0,tb)
function mnq
parameters ch,lc
l1=row()
c1=col()
do case
   CASE (lastkey()>64 .and. lastkey()<91)  .or. lastkey()=45 .or. (lastkey()>96 .and. lastkey()<123)
   var1=var
   var=var+ltrim(UPPER(chr(lastkey())))
   seek Var
   if eof()
      seek Var1
      tone(300,3)
      tone(300,3)
      var=''
   endif
   keyboard(chr(32))
   return 2
   CASE lastkey()=07
   var=''
   c11=1
   return 1
   CASE lastkey()=8
   lng=len(trim(var))
   var=substr(var,1,lng-1)
   @ 3,49 say space(14)
   @ 3,49 say substr(var,1,14)
   seek var
   keyboard chr(32)
   return 2
   case  lastkey()=06
   keyboard chr(13)
   case lastkey()=13   .and. lc=5
   setcolor(couleur22)
   champ=field(23)
   vari=&champ
   @ l1,c1 get vari
   read
   replace stk  with vari
   keyboard chr(24)+chr(1)
   setcolor(couleur2)
   var=''
   return 2
   ***************
   case  lastkey()=28
do impor

   keyboard chr(32)
         return 2
   case  lastkey()=-8
   go top
   page=0
   test=0
   do while .not. eof()
      if test=0
         page=page+1
         set device to screen
         save screen to aa1
         setcolor(couleur22)
         @ 10,17 clear to  12,58
         @ 11,22 say "Inserez page:"+str(page,2,0)+ " et Taper sur une touche"
         wait ''
         setcolor(couleur2)
         restore screen from aa1
         set device to print
         set printer to lpt1
         set console off
         set device to print
         @ 0,2 say identif
         @ 1,70 say date()
         @ 2,70 say time()
         @ 3,25 say "     BON DE COMMANDE           "
         @ 3,72 say "PAGE:"+str(page,2,0)
         l=4
         l_sep= "|                             |        |                             |        |"
         @ l+1,0 say ".-----------------------------.--------.-----------------------------.--------."
         @ l+2,0 say '|      SPECIALITE             | QUANT. |     SPECIALITE              | QUANT. |'
         @ l+3,0 say "|-----------------------------+--------+-----------------------------+--------|"
         l=l+4
         @ l,0 say l_sep
         test=1
         p=0
         vr=substr(nom_comm,1,1)
      endif
      if stk>0
         if vr#substr(nom_comm,1,1)
            vr=substr(nom_comm,1,1)
            p=0
            l=l+1
            @ l,0 say l_sep
         endif
         if p=0
            pa=0
         elseif p=1
            pa=39
         endif
         @ l,1+pa say substr(nom_comm,1,29)
         @ l,31+pa say if(stk>0,stk,'') pict '9999'
         skip
         p=p+1
         if p=2
            p=0
            l=l+1
            @ l,0 say l_sep
         endif
      else
         skip
      endif
      if l>55
         @ l,0 say "'-----------------------------'--------'-----------------------------'--------'"
         eject
         test=0
      endif
   enddo
   if eof()
      @ l,0 say "'-----------------------------'--------'-----------------------------'--------'"
   endif
   eject
   set device to screen
   keyboard chr(32)
   ****************
   return 2
   case  lastkey()=27
   return 0
   case  lastkey()=-9
   go top
   page=0
   test=0
   do while .not. eof()
      if test=0
         page=page+1
         set device to screen
         save screen to aa1
         setcolor(couleur22)
         @ 10,17 clear to  12,58
         @ 11,22 say "Inserez page:"+str(page,2,0)+ " et Taper sur une touche"
         wait ''
         setcolor(couleur2)
         restore screen from aa1
         set device to print
         set printer to lpt1
   set printer to frs.txt
         set console off
         set device to print
         @ 0,2 say identif
         @ 1,70 say date()
         @ 2,70 say time()
         @ 3,25 say "LISTE DES MEDICAMENTS MANQUANTS"
         @ 3,72 say "PAGE:"+str(page,2,0)
         l=4
         l_sep= "|                             |        |                             |        |"
         @ l+1,0 say ".-----------------------------.--------.-----------------------------.--------."
         @ l+2,0 say '|      SPECIALITE             | QUANT. |     SPECIALITE              | QUANT. |'
         @ l+3,0 say "|-----------------------------+--------+-----------------------------+--------|"
         l=l+4
         @ l,0 say l_sep
         test=1
         p=0
         vr=substr(nom_comm,1,1)
      endif

         if vr#substr(nom_comm,1,1)
            vr=substr(nom_comm,1,1)
            p=0
            l=l+1
            @ l,0 say l_sep
         endif
         if p=0
            pa=0
         elseif p=1
            pa=39
         endif
         @ l,1+pa say substr(nom_comm,1,29)
         @ l,31+pa say if(stk>0,stk,'') pict '9999'
         skip
         p=p+1
         if p=2
            p=0
            l=l+1
            @ l,0 say l_sep
         endif
      if l>55
         @ l,0 say "'-----------------------------'--------'-----------------------------'--------'"
         eject
         test=0
      endif
   enddo
   if eof()
      @ l,0 say "'-----------------------------'--------'-----------------------------'--------'"
   endif
   eject
   set device to screen
   keyboard chr(32)
   ****************
   return 2
   otherwise
   return 1
endcase
procedure impor
*********************
set cursor on
store date() to d_deb,d_fin
* 11,14 clear to 17,60
@ 1,33 say 'Du:' get d_deb
@ 1,48 say 'Au:' get d_fin &&valid(vldt(d_fin))
read
if lastkey()=27
    select 4
     return
endif
select 2
seek d_deb
al=d_deb
do while eof()  .and. al<=d_fin
   al=al+1
   seek al
enddo
select 3
use s_vente
zap
index on code to s_vente
select 2
do while .not. eof() .and. ctod(date)<=d_fin
   if nature='1'
      cds=code
      qt=quantite
      select 3
      seek cds
      if eof()
         append blank
         replace code with cds
      endif
      replace quantite with quantite+qt
      select 2
   endif
   skip
enddo
select 4
use wr_ph1
zap
index on nom_comm to aa
select 1
go top
do while .not. eof()
   if stock_reel-stock_al<=0
      cds=code
      select 3
      seek cds
      if .not. eof()
         select 4
         append blank
         replace code with ph1->code
         replace nom_comm with ph1->nom_comm
         replace stock_reel with ph1->stock_reel
         replace cumm_ent with s_vente->quantite
         replace stock_al with ph1->stock_al
      endif
      select 1
   endif
   skip
enddo
select 4
go top
return
