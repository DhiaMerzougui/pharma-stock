
set talk off
set safety off
set date french
set century on
vgapalette("g",30,01,10)
vgapalette("r",15,32,22)
vgapalette("br",25,10,30)
vgapalette("b",01,01,15)
vgapalette("l",41,01,15)
vgapalette("k",60,57,30)
vgapalette("w",11,63,31)
couleur11='w+/b,gr+/g,b+/b,gr+/b'
couleur12='g+/b,gr+/g,b+/b,gr+/b'
couleur13='gr+/b,gr+/g,b+/b,gr+/b'
couleur14='r+/b,gr+/g,b+/b,gr+/b'
couleur66='w+/r,gr+/g,b+/b,gr+/b'
couleur6='r+*/b,r+*/b+,b+/b,r+/b'
couleur5='w+/b,r+/b+,b+/b,r+/b'
couleur44='w/rg,w+/rg,b+/b,gr+/b'
couleur1='w+/br,gr+/g,b+/b,gr+/b'
couleur2='w+/b,gr+/g,b+/b,gr+/b'
couleur1='w+/r,gr+/b+,b+/b,gr+/b'
couleur7='w+/r,r/b+,b+/b,gr+/b'
couleur22='w+/g,gr+/g,b+/b,gr+/b'
couleur3='w+/r,gr+/rb,b+/b,gr+/b'
couleur33='w+/bg,gr+/g+,b+/b,gr+/b'
couleur77='w+/w,r/b+,g+/b,gr+/b'
couleur9='r+*/b,g/b+,b+/b,gr+/b'
couleur8='w+/b,r/b+,b+/b,gr+/b'
setcolor(couleur2)
clear
close data
restore from journee.sps additive
res_acc=''
public var,var1,ind,mes1,mes2,mes3,les1,les2,les3
mes1='ORDRE CLASSE PHARMACOTHERAPEUTIQUE'
mes2='ORDRE BOITES VENDUES             '
mes3="ORDRE CHIFFRE D'AFFAIRES         "
var1=''
select 7
use ph0
index on code to ph0_c
select 6
      use ph_tables
      index on codetb+code to ph_tables
      index on codetb+varia2 to ab_tables
use ph_tables index ph_tables
select 1
fich=res_acc+'ph1'
ph1_1=res_acc+'ph1_c'
use &fich shared index &ph1_1
couleur2='w+/b,gr+/g,b+/b,gr+/b'
couleur22='w+/b,gr+/r,b+/b,gr+/b'
select 3
use wr_stat
select 2
fich=res_acc+'vente'
vente_0=res_acc+'vtdt'
use &fich shared index &vente_0
setcolor(couleur2)
if file ("date.trs")
   restore from date.trs additive
else
   store date() to d_deb,d_fin
endif
@ 0,15 say "CONSULTATION DES  VENTES "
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
use th_stat
index on crypt(nom1,'OUSSAMA') to c_therap
index on cod0 to c_therap
index on nb to nb_therap
index on mt to mt_therap
use th_stat index c_therap,nb_therap,mt_therap
go top
declare tab[7],br[7],tc[7]
declare tb[7]
tab[1]="crypt(nom,'OUSSAMA')"
tab[2]='nb'
tab[3]='mt'
tab[4]='taux'
br[1]='NOM_COMM'
br[2]='Qt'
br[3]='Mt'
tb[1]='NOM_COMM'
tb[2]='Quantite'
tb[3]='Montant'
*tb[3]='Qt Vend.'
*tb[4]="St_Reel"
*tb[6]='Qt Cmd.'
var=''
set order to 1
ind=1
lb='MES'+ltrim(str(ind,1,0))
@ 2,1 say &lb
dbedit(4,1,20,78,tab,'mnq_th',0,br,0)
function mnq_th
parameters ch,lc
l1=row()
c1=col()
do case

   CASE lastkey()=-8 .or. lastkey()=-18
   go top
   test=0
   aa=lastkey()
   ECR1=SAVESCREEN(6,0,22,79)
   setcolor(couleur22)
   @ 11,12 clear to 14,68
   @ 11,12 to 14,68
   bb=dirname()
   fich=bb+'\'+djrep+'\'+'cons_th.txt'
   @ 12,20 say "Edition sur disque dur chemin :"+trim(bb)+'\'+djrep+'\'+'cons_th.txt'
   @ 13,20 say "          Taper sur une touche   "
   wait ''
   restscreen(6,0,22,79,ecr1)
   setcolor(couleur2)
   go top
   set console off
   set device to print
   set printer to &fich
   l=0
   set device to print
   page=1
     l=1
   do while .not. eof()
     if aa=-18
        if substr(cod0,3,8)='00000000'
           @ l,1 say substr(crypt(nom1,'OUSSAMA'),1,40)
           @ l,42 say '|'
           @ l,43 say nb
           @ l,57 say '|'
           @ l,58 say mt
           l=l+1
        endif
     else
     @ l,1 say substr(crypt(nom1,'OUSSAMA'),1,40)
     @ l,42 say '|'
     @ l,43 say nb
     @ l,57 say '|'
     @ l,58 say mt
     l=l+1
     endif
    skip
   enddo
   keyboard chr(32)
   return 2
   CASE lastkey()=-3  .or. lastkey()=-13
   nm=crypt(nom1,'OUSSAMA')
   nb1=  nb
   mt1=mt
   if lastkey()=-3
   do case
      case substr(cod0,3,8)='00000000'
      cds=substr(cod0,1,2)
      select 3
      copy to wr_med for substr(cod0,1,2)=cds
      case substr(cod0,5,6)='000000'
      cds=substr(cod0,1,4)
      select 3
      copy to wr_med for substr(cod0,1,4)=cds
      case substr(cod0,7,4)='0000'
      cds=substr(cod0,1,6)
      select 3
      copy to wr_med for substr(cod0,1,6)=cds
      case substr(cod0,9,2)='00'
      cds=substr(cod0,1,8)
      select 3
      copy to wr_med for substr(cod0,1,8)=cds
   endcase
   else
      select 3
      sum quantite to nb1
      sum montant to mt1
      copy to wr_med
   endif
   select 5
   use wr_med
   set relation to dci into ph0
   replace all nom_comm with  crypt(ph0->nom_comm,'OUSSAMA')

   go top
   do while .not. eof()
   set relation to code into ph1
   ps=ph1->posologie
   ds=ph1->dosage
   set relation to 'A'+ps into ph_tables
   replace  nom_comm with trim(substr(nom_comm,1,25))+' '+ltrim(ph_tables->varia2)+' '+ltrim(str(ds,8,0))
   skip
   enddo


    select 5
    copy stru to wr_med1
    select 8
    use wr_med1
    index on nom_comm to wr_med1
    select 5
    go top
    do while .not. eof()
       nm=nom_comm
       qt=quantite
       mt=montant
       select 8
       seek nm
       if eof()
           append blank
          replace nom_comm with nm
          replace quantite with quantite+qt
          replace montant with montant+mt
       else
          replace quantite with quantite+qt
          replace montant with montant+mt
       endif
     select 5
    skip
    enddo
    select 8
    go top

   index on nom_comm to med_n
   index on quantite to med_nb
   index on montant  to med_mt
   use wr_med1 index med_n,med_nb,med_mt
   ord=1
   les1='ORDRE SPECIALITE                 '
   les2='ORDRE BOITES VENDUES             '
   les3="ORDRE CHIFFRE D'AFFAIRE          "
   setcolor(couleur3)
   @ 5,2 clear to 21,76
   @ 5,2 to 21,76
   @ 6,3 say  nm
   @ 7,3 say  nb1
   @ 7,38 say mt1
set cursor on
   @ 8,3 to 08,76
   dbedit(9,3,20,75,tb,'det_cl',0)
    select 5
     use
    select 8
    use
   use
   select 4
   keyboard chr(32)
   return 2
   setcolor(couleur2)
   CASE lastkey()=-4   .or. lastkey()=-14
   nm=crypt(nom1,'OUSSAMA')
   nb1=  nb
   mt1=mt
   if lastkey()=-4
   do case
      case substr(cod0,3,8)='00000000'
      cds=substr(cod0,1,2)
      select 3
      copy to wr_med for substr(cod0,1,2)=cds
      case substr(cod0,5,6)='000000'
      cds=substr(cod0,1,4)
      select 3
      copy to wr_med for substr(cod0,1,4)=cds
      case substr(cod0,7,4)='0000'
      cds=substr(cod0,1,6)
      select 3
      copy to wr_med for substr(cod0,1,6)=cds
      case substr(cod0,9,2)='00'
      cds=substr(cod0,1,8)
      select 3
      copy to wr_med for substr(cod0,1,8)=cds
   endcase
   else
      select 3
      sum quantite to nb1
      sum montant to mt1
      copy to wr_med
   endif
   select 5
   use wr_med
   index on nom_comm to med_n
   index on quantite to med_nb
   index on montant  to med_mt
   use wr_med index med_n,med_nb,med_mt
   ord=1
   les1='ORDRE SPECIALITE                 '
   les2='ORDRE BOITES VENDUES             '
   les3="ORDRE CHIFFRE D'AFFAIRE          "
   setcolor(couleur3)
   @ 5,2 clear to 21,76
   @ 5,2 to 21,76
   @ 6,8 say  nm
   @ 7,8 say  nb1
   @ 7,38 say mt1
  *@ 8,8 to 08,69
set cursor on
   @ 8,3 to 08,76
   dbedit(9,3,20,75,tb,'det_cl',0)
  *dbedit(9,8,20,68,tb,'det_cl',0)
   use
   select 4
   keyboard chr(32)
   return 2
   setcolor(couleur2)
   case lastkey()=27
   return 0
   CASE lastkey()=-1
   ind=ind+1
   if ind>3
      ind=1
   endif
   set order to ind
   go top
   lb='MES'+ltrim(str(ind,1,0))
   @ 2,1 say &lb
   keyboard chr(32)
   return 2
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
   case  lastkey()=28
   do impor_th
   keyboard chr(32)
   return 2
   otherwise
   return 1
endcase
procedure impor_th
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


   fich=res_acc+'EXER'+ltrim(str(year(d_fin),4,0))+'\vente'
   vente_0=res_acc+'EXER'+ltrim(str(year(d_fin),4,0))+'\vtdt'
   if file ("&fich..dbf")
      select 2
      use &fich shared index &vente_0
  else
      fich=res_acc+'vente'
      vente_0=res_acc+'vtdt'
      select 2
      use
      use &fich shared index &vente_0
   endif


select 2
seek d_deb
al=d_deb
do while eof()  .and. al<=d_fin
   al=al+1
   seek al
enddo
select 3
use wr_stat
zap
index on code to wr_stat
select 2
do while .not. eof() .and. ctod(date)<=d_fin
   if nature='1'
      cds=code
      qt=quantite
      vt=prix
      select 3
      seek cds
      if eof()
         append blank
         replace code with cds
      endif
      if vt>0
         pmp=0
         pmp=((quantite*p_vente)+(qt*vt))/(quantite+qt)
         replace p_vente with pmp
      endif
      replace quantite with quantite+qt
      replace date with vente->date
      select 2
   endif
   skip
enddo
select 4
use th_stat
zap
index on cod0 to aa
select 3
go top
do while .not. eof()
   set relation to code into ph1
   cds=ph1->classe
   select 4
   k=2
   do while k<10
   seek substr(cds,1,k)+replicate('0',10-k)
   if  eof()
      append blank
      replace cod0 with substr(cds,1,k)+replicate('0',10-k)
      replace nb with nb+wr_stat->quantite
      replace mt with mt+(wr_stat->quantite *wr_stat->p_vente)
   else
      replace nb with nb+wr_stat->quantite
      replace mt with mt+(wr_stat->quantite *wr_stat->p_vente)
   endif
  if substr(cds,1+k,2)='00' .and. substr(cds,3+k,2)='00'
      exit
  endif
  k=k+2
  enddo



   *        seek substr(cds,1,2)
   *       if .not. eof()
   *      replace nb with nb+wr_stat->quantite
   *     replace mt with mt+(wr_stat->quantite *wr_stat->p_vente)
   *    endif
   select 3
   skip
enddo
select 10
use therap
index on cod0 to therap
select 3
set relation to code into ph1
replace all nom_comm with ph1->nom_comm
replace all dci with ph1->dci
replace all cod0 with ph1->classe
replace all montant with quantite * p_vente
select 4
go top
set relation to cod0 into therap
replace all nom with therap->nom
replace all nom1 with therap->nom1
restscreen(10,25,13,65,v_cre)
index on crypt(nom1,'OUSSAMA') to c_therap
index on cod0 to c_therap
index on nb to nb_therap
index on mt to mt_therap
use th_stat index c_therap,nb_therap,mt_therap
set order to 1
go top
setcolor(couleur2)
return
function det_cl
parameters ch,lc
l1=row()
c1=col()
do case
   CASE lastkey()=-8
   go top
   test=0
   ECR1=SAVESCREEN(6,0,22,79)
   setcolor(couleur22)
   @ 11,12 clear to 14,68
   @ 11,12 to 14,68
   bb=dirname()
   @ 12,20 say "Edition sur disque dur chemin :"+trim(bb)+'\'+'cons_th.txt'
   @ 13,20 say "          Taper sur une touche   "
   wait ''
   restscreen(6,0,22,79,ecr1)
   setcolor(couleur2)
   go top
   set console off
   set device to print
   set printer to cons_th.txt
   l=0
   set device to print
   page=1
     l=1
   do while .not. eof()
     @ l,1 say nom_comm
     @ l,42 say '|'
     @ l,43 say quantite
     @ l,57 say '|'
     @ l,58 say montant
    l=l+1
    skip
   enddo
   keyboard chr(32)
   return 2
   CASE lastkey()=-1
   ord=ord+1
   if ord>3
      ord=1
   endif
   set order to ord
   go top
   lb='lES'+ltrim(str(ord,1,0))
   @ 8,8 say &lb
   keyboard chr(32)
   return 2
   case lastkey()=27
   return 0
   otherwise
   return 2
endcase
