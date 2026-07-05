
set talk off
set safety off
set date french
set century on
set key 28 to
close data
public var,var1
res_acc=''
var1=''
select 1
use ph1 index ph1_c
couleur2='w+/b,gr+/g,b+/b,gr+/b'
couleur22='w+/b,gr+/r,b+/b,gr+/b'
select 2
use vente index vtdt
setcolor(couleur2)
if file ("date.trs")
    restore from date.trs additive
else
store date() to d_deb,d_fin
endif

clear
@ 0,15 say "CONSULTATION DES MANQUES SELON LES VENTES "
@ 1,15 say "DE LA PERIODE DU:             AU:           "
@ 3,0 to 21,79
@ 22,0 to 24,79
@ 23,1 say 'F1/'
@ 23,17 say 'FIN/'
@ 23,32 say 'Shift F10/'
@ 23,56 say 'F10/'
@ 23,72 say 'ESC/'

set color to  r+/b,gr+/g,b+/b,gr+/b
@ 23,4 say 'PERIODE REF.'
@ 23,21 say 'SAISIE QT.'
@ 23,42 say 'EDIT.BON CMD'
@ 23,60 say 'EDIT.MANQUE'
@ 23,76 say 'FIN'
@ 1,32 say d_deb
@ 1,48 say d_fin

setcolor(couleur2)
select 4
use wr_ph1
@ 2,41 say 'Montant Commande:'
cum_cmd=0
sum stk*dos_3 to cum_cmd
go top
index on nom_comm to aa
declare tab[7],tb[7],tc[7],dab[7]
tab[1]='substr(NOM_COMM,1,25)'
tab[2]='CLASSE'
tab[3]='CUMM_ent'
tab[4]='Stock_Reel'
tab[5]='STOCK_Al'
tab[6]='STK'
tab[7]='DOS_3'
tb[1]='S P E C I A L I T E'
tb[2]='Dern.Vente'
tb[3]='Qt Vend.'
tb[4]="St_Reel"
tb[5]='St_Al.'
tb[6]='Qt Cmd.'
tb[7]='Prix_achat'

   dab[2]='9999999999'
   dab[3]='9999'
   dab[4]='9999'
   dab[5]='9999'
   dab[6]='9999'
   dab[7]='99999.99'
var=''
dbedit(4,1,20,78,tab,'mnq',dab,tb)
function mnq
parameters ch,lc
l1=row()
c1=col()
@ 2,65 say cum_cmd pict '9 999 999.99'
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
   case lastkey()=13   .and. lc=6
   setcolor(couleur22)
   champ=field(23)
   vari=&champ
   @ l1,c1 get vari pict '9999'
   read
   cum_cmd=cum_cmd-(dos_3*stk)
   replace stk  with vari
   cum_cmd=cum_cmd+(dos_3*vari)
@ 2,65 say cum_cmd pict '9 999 999.99'

   keyboard chr(24)+chr(1)
   setcolor(couleur2)
   var=''
   return 2
   ***************
   case  lastkey()=28
do impor

   keyboard chr(32)
         return 2
   case  lastkey()=-19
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
         p=1
         pa=0
         st=0
      endif
      if stk>0
         if p=-1
            pa=39
            st=st+1
         else
               l=l+1
                @ l,0 say l_sep
            pa=0
            if st=5
               l=l+1
                @ l,0 say l_sep
               st=0
            endif
         endif
         @ l,1+pa say substr(nom_comm,1,29)
         @ l,31+pa say if(stk>0,stk,'') pict '9999'
         skip
         p=p*-1
      else
         skip
      endif
      if l>55  .and. st=0
            l=l+1
         @ l,0 say "'-----------------------------'--------'-----------------------------'--------'"
         eject
         test=0
      endif
   enddo
   if eof()
            l=l+1
      @ l,0 say "'-----------------------------'--------'-----------------------------'--------'"
   endif
   eject
   set device to screen
   keyboard chr(32)
   ****************
   return 2
   case  lastkey()=27
   return 0
   case  lastkey()=-8
         set device to screen
         save screen to aa1
         setcolor(couleur22)
         @ 10,17 clear to  12,58
         @ 11,22 say "Edition sur Disque  manque.txt "+ " Taper sur une touche"
         wait ''
         setcolor(couleur2)
         restore screen from aa1
   go top
   page=0
   test=0

         set device to print
         set printer to manque.txt
         set console off
       * set device to print
   do while .not. eof()
      if test=0
         page=page+1
         @ 0,2 say identif
         @ 1,70 say date()
         @ 2,70 say time()
         @ 3,25 say "LISTE DES MEDICAMENTS MANQUANTS"
         @ 3,72 say "PAGE:"+str(page,2,0)
         @ 4,25 say "  DU:"+dtoc(d_deb)+' '+'AU:'+dtoc(d_fin)
         l=4
         l_sep= "|                             |        |             |       |         |      |"
         @ l+1,0 say ".-----------------------------.--------.-------------.-------.---------.------."
         @ l+2,0 say '|      SPECIALITE             | Qt_Vend| Dern.Date Vt|St_Reel|St_alerte|Qt_Cmd|'
         @ l+3,0 say "|-----------------------------+--------+-------------+-------+---------+------|"
         l=l+4
        *@ l,0 say l_sep
         test=1
         p=0
         vr=substr(nom_comm,1,1)
      endif

         @ l,0 say '|'
         @ l,1 say substr(nom_comm,1,29)
         @ l,30 say '|'
         @ l,32 say if(Cumm_ent>0,cumm_ent,'') pict '99 999'
         @ l,39 say '|'
         @ l,41 say classe
         @ l,53 say '|'
         @ l,55 say if(stock_reel>0,stock_reel,'') pict '99 999'
         @ l,61 say '|'
         @ l,63 say if(stock_al>0,stock_al,'') pict '99 999'
         @ l,71 say '|'
         @ l,79 say '|'
         skip
         p=p+1
         l=l+1
         if p=5
            p=0
            @ l,0 say l_sep
            l=l+1
            p=0
         endif
      if l>55 .and. p=0
            l=l+1
         @ l,0 say "'-----------------------------'--------'-----------------------------'--------'"
         eject
         test=0
      endif
   enddo
   if eof()
            l=l+1
      @ l,0 say "'-----------------------------'--------'-----------------------------'--------'"
   endif
   eject
   set device to screen
   keyboard chr(32)
   ****************
   return 2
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
         set console off
         set device to print
         @ 0,2 say identif
         @ 1,70 say date()
         @ 2,70 say time()
         @ 3,25 say "LISTE DES MEDICAMENTS MANQUANTS"
         @ 3,72 say "PAGE:"+str(page,2,0)
         @ 4,25 say "  DU:"+dtoc(d_deb)+' '+'AU:'+dtoc(d_fin)
         l=4
         l_sep= "|                             |        |             |       |         |      |"
         @ l+1,0 say ".-----------------------------.--------.-------------.-------.---------.------."
         @ l+2,0 say '|      SPECIALITE             | Qt_Vend| Dern.Date Vt|St_Reel|St_alerte|Qt_Cmd|'
         @ l+3,0 say "|-----------------------------+--------+-------------+-------+---------+------|"
         l=l+4
         @ l,0 say l_sep
         test=1
         p=0
         vr=substr(nom_comm,1,1)
      endif

         @ l,1 say substr(nom_comm,1,29)
         @ l,32 say if(Cumm_ent>0,cumm_ent,'') pict '99 999'
         @ l,41 say classe
         @ l,55 say if(stock_reel>0,stock_reel,'') pict '99 999'
         @ l,63 say if(stock_al>0,stock_al,'') pict '99 999'
         skip
         p=p+1
         l=l+1
         @ l,0 say l_sep
         if p=5
            p=0
            l=l+1
            @ l,0 say l_sep
            p=0
         endif
      if l>55 .and. p=0
            l=l+1
         @ l,0 say "'-----------------------------'--------'-----------------------------'--------'"
         eject
         test=0
      endif
   enddo
   if eof()
            l=l+1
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
@ 1,32  get d_deb
@ 1,48  get d_fin &&valid(vldt(d_fin))
read
v_cre=savescreen(10,25,13,65)
set color to r+*/b,r/b+,b+/b,gr+/b
@ 12,25 say 'Patience Recherche En Cours'
  save all like d_* to date.trs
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
      replace date with vente->date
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
         replace classe with s_vente->date
      endif
      select 1
   endif
   skip
enddo
select 4
go top

select 6
fich=res_acc+'ph2'
ph1_0=res_acc+ 'ph2_cd'
use &fich shared index &ph1_0
select 4
do while .not. eof()
     pchat=0
    select 6
    seek wr_ph1->code
    do while .not. eof() .and. code=wr_ph1->code
       pchat=prix_achat
       skip
    enddo
    select 4
    replace dos_3 with pchat

skip
enddo
select 6
use
select 4
go top

           restscreen(10,25,13,65,v_cre)
setcolor(couleur2)
return
