
keyboard chr(32)
close data
SET CURSOR On
couleur2='w+/b,gr+/b+,b+/b,gr+/b'
couleur22='w+/g,gr+/g,b+/b,gr+/b'
setcolor(couleur2)

clear
public et1,et2,libfrs,libprd
set date format to 'dd/mm/yyyy'
las=0
nv2=1
setcolor(couleur2)
@ 0,1 say identif
@ 0,25 say 'ETAT DES ACHATS DU:            AU:'
@ 1,25 say 'FOURNISSEUR:'
@ 2,25 say 'NATURE:'
@ 3,25 say 'FORME:'
ntp=''
ntr=''
frss=''
public frs,frss,ntr,ntp,libfrs,libnt
select 1
use ph3
index on raison to ph3
index on code to ph3_c
use ph3 index ph3,ph3_c
set order to 1
public nt[1]
nt[1]='RAISON'
go top
a=''
b=''
c=''
save screen to et1
setcolor(couleur2)
@ 4,24 to 13,61
dbedit(5,25,12,60,nt,'fn1',0,a,b,0)
keyboard(code)
function fn1
parameters lc,ch
do case
   case lastkey()=-9
   frss='XX'
   keyboard chr(13)
   case lastkey()=13
   rest screen from et1
   if frss#'XX'
      frs=code
      libfrs=raison
   else
      libfrs='TOUS LES FOURNISSEURS'
   endif
   @ 1,38 say libfrs
   select 3
   use ph_tables index ph_tables,ab_tables
   seek 'H'
   save screen to alp
   public net[1]
   net[1]='LIBELLE'
   set filter to codetb='H'
   go top
   keyboard(chr(32))
   * @ 2,49 to 05,71
   save screen to et2
   @ 5,24 to 09,51
   dbedit(6,25,08,50,net,'f2',0,a,b,0)
   keyboard(chr(32))
   @ 2,33 say libnt
   seek 'F'
   save screen to alp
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
   case lastkey()=27
   keyboard(chr(32))
   select 1
   @ 4,24 to 13,61
   return 0
   otherwise
   return 1
endcase
function f2
parameters lc,ch
do case
   case lastkey()=-9
   ntp='XX'
   libprd="TOUS LES PRODUITS"
   libnt="TOUS LES PRODUITS"
   keyboard chr(32)
   return 0
   case lastkey()=13
   ntp=code
   libnt=libelle
   libprd=libelle
   keyboard chr(32)
   return 0
endcase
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
   rest screen from et2
   @ 3,33 say libnt
   store date() to dtd,dtf
   SET CURSOR On
   @ 0,45 get dtd
   @ 0,60 get dtf
   read
            select 1
            set order to 2
   select 2
   use ph3_f
   copy stru to wredi
   select 5
   use wredi
   select 2
   if frss#'XX'
     *index on fourniss+dtos(ctod(date)) to ph3_cd
      index on fourniss to ph3_cd
      seek frs
   else
      index on dtos(ctod(date)) to ph3_cd
      go top
   endif
   i=1
   store 0 to mont_achat,mont_vt,mont_sp
   alpha=0
   do while .not. eof()  .and. if(frss#'XX',fourniss=frs,alpha=0)
      if  ctod(date)>=dtd .and. ctod(date)<=dtf
      if  if(ntr#'XX',type=ntr,alpha=0)
         if if(ntp#'XX',mode=ntp,alpha=0)
            mont_achat=mont_achat+montant
            mont_vt=mont_vt+mont_pp
            mont_sp=mont_sp+mont_shp
            mrg=0
            if montant>0
               mrg=((mont_pp/montant)-1)*100
            endif
            select 5
            append blank
            replace date with (ph3_f->date)
            replace fourniss with ph3_f->fourniss
            replace nfact with ph3_f->nfact
            replace TYPE with ph3_f->type
            replace reglement with ph3_f->reglement
            replace montant with ph3_f->montant
            replace mode  with ph3_f->mode
            replace reference with ph3_f->reference
            replace mont_pp with ph3_f->mont_pp
            replace mont_shp with ph3_f->mont_shp
            replace litige with ph3_f->litige
            replace regul  with ph3_f->regul
            select 2
         endif
      endif
      endif
      skip
   enddo
select 5
browse()
   tab[i]="'----------'-------------'------------'------------'-----------'------------'"
   i=i+1
   tab[i]='                           TOTAL PRIX ACHAT:'+str(mont_achat,12,2)
   i=i+1
   tab[i]='                           TOTAL PRIX VENTE:'+str(mont_vt,12,2)
   i=i+1
   tab[i]='                           TOTAL S . H . P :'+str(mont_sp,12,2)
   i=i+1
   mrg=0
   if mont_achat>0
      mrg=((mont_vt/mont_achat)-1)*100
   endif
   tab[i]='                           MARGE MOYENNE GL:'+str(mrg,12,2)
   @ 4,1 say '.----------.------------.------------.------------.--------.----------------.'
   @ 5,1 say '³  DATE    | NR. FACTURE|   MONTANT  | VENTE PPA  |   MARGE|REFERENCE PAIEM.³'
   @ 6,1 say '³----------+------------+------------+------------+--------+----------------³'
   @ 7,1 clear to 22,79
   var=achoice(7,1,22,79,tab,0,'trt')
   keyboard(chr(32))
   rest screen from et2
   @ 5,24 to 09,51
            select 1
            set order to 1
   select 3
   return 2
function trt
parameters ch,l
do case
    case lastkey()=-9
g=1
ll=1
test=0
set device to print
page=0
do while g<=i
if test=0
@ 1,1 say identif
@ 1,70 say date()
@ 2,70 say time()
@ 3,20 say 'ETAT DES ACHATS DU:            AU:'
   @ 3,40 say dtd
   @ 3,55 say dtf
@ 4,25 say 'FOURNISSEUR:'
@ 4,37 say libfrs
       @ 4,72 say "PAGE:"+str(page,2,0)
@ 5,25 say 'NATURE:'
@ 5,37 say libprd
page=page+1
   @ 7,1 say '.----------.------------.------------.------------.--------.----------------.'
   @ 8,1 say '³  DATE    | NR. FACTURE|   MONTANT  | VENTE PPA  |   MARGE|REFERENCE PAIEM.³'
   @ 9,1 say '³----------+------------+------------+------------+--------+----------------³'
   st=0
   ll=10
    test=1
endif
    st=st+1
   @ ll,1 say tab[g]
   g=g+1
   vr=tab[g]
       if st=5 .and. substr(vr,1,1)='³'
          ll=ll+1
          @ ll,1 say '|          |            |            |            |        |                |'
          st=0
       endif
   ll=ll+1
   if ll>50 .and. st=0
   @ ll,1 say "'----------'-------------'------------'------------'-----------'------------'"

   test=0
   endif
enddo
set device to screen
    return 2
    case lastkey()=27
           return 1
    otherwise

  @ 24,1 say cab[l]
  return 2
endcase

