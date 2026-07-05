
set talk off
set safety off
set confirm off
set key 28 to
close data
set date french
@ 0,65 say date()
set century on
set epoch to 1960
public sens,sld1,sld0,cd_ch
select 6
use ph3
index on code to ph3
select 5
use ph3_f
index on trans_bq to ph3_f_bq
select 1
use ph_bq0
index on ctod(date) to ees
GO BOTTOM
sld0=solde
select 4
use ph_tables index ph_tables,ab_tables
select 3
use ph_cais
*ndex on date to ees3
public rec[10]
select 2
use ph_bq1
index on ctod(date) to ees2
GO BOTTOM
sld1=solde
public rec[10]

couleur11='w+/r,gr+/b+,b+/b,gr+/b'
couleur1='w+/bg,gr+/b+,b+/b,gr+/b'
couleur3='w+/br,gr+/b+,b+/b,gr+/b'
couleur2_1='r+*/b,gr+/b+,b+/b,gr+/b'
couleur3_1='r+*/b,gr+/b+,b+/b,gr+/b'
couleur2='w+/b,gr+/g,b+/b,gr+/b'
couleur33='w+*/r,gr+/rb,b+/b,gr+/b'
couleur7='w+/r,r/b+,b+/b,gr+/b'
couleur8='w+/b,r/b+,b+/b,gr+/b'
couleur9='r+*/b,g/b+,b+/b,gr+/b'
setcolor(couleur2)
clear
rang=1
fen=1
@2,01 to 21,39 double
@2,40 to 21,78 double
@ 22,2 say 'SOLDE:'
@ 22,50 say 'SOLDE:'
@ 24,2 say 'F1/'
@ 24,15 say 'TAB/'
@ 24,38 say 'F5/'
@ 24,48 say 'F9/'
@ 24,70 say 'ESC/'

set color to  r+/b,gr+/g,b+/b,gr+/b
@ 24,6 say 'AJOUTER'
@ 24,20 say 'CHANGE BANQUE'
@ 24,41 say 'DETAIL'
@ 24,51 say 'RECALCUL SOLDE'

@ 24,75 say 'FIN'

setcolor(couleur2)
@ 0,33 SAY "B A N Q U E S"
@ 1,15 SAY "CHEZ NOUS "
@ 1,55 SAY "CHEZ BANQUE"
declare tab[6],tb[6]
declare cab[7],cb[6]
go top
cab[1]='DATE'
cab[2]='REFERENCE'
cab[3]='MONTANT'
cab[4]='VL'
cab[5]='LET'
cab[6]='SOLDE'
cab[7]='DATE_VAL'
cb[4]='V'
cb[5]='R'

tab[1]='DATE'
tab[2]='REFERENCE'
tab[3]='MONTANT'
tab[4]='VL'
tab[5]='LET'
tab[6]='SOLDE'
tb[4]='V'
tb[5]='R'
keyboard chr(32)
ref='       '
nt1='  '
lib=space(30)
date1=ctod('  /  /  ')
store 0 to m_debit,m_credit,rc
do while .t.
   *eyboard chr(32)
   keyboard chr(18)+chr(03)+chr(03)+chr(01)
   select 1
   setcolor(couleur1)
   sep3='ÁÄÄÄÄÄÄÄÄ'
   sep='ÂÄÄÄÄÄÄÄÄ'
   dbedit(3,2,19,38,tab,'c140',0,tb,sep,'³',sep3,rang,fen)
   if lastkey()=9
    * keyboard chr(32)
   keyboard chr(18)+chr(03)+chr(03)+chr(01)
      select 2
      setcolor(couleur3)
      dbedit(3,41,19,77,cab,'c150',0,cb,sep,'³',sep3,rang,fen)
      setcolor(couleur1)
   endif
   if lastkey()=27
      exit
   endif
enddo
clear
return
function c150
parameters ch,lc
save screen to al9
rang=row()
fen=col()
set cursor on
ls=0
l1=row()
c1=col()
@ 20,41 say space(37)
@ 20,43 say libelle
setcolor(couleur3)
@ 22,65 say sld1 pict '99 999 999.99'
*setcolor(couleur2)
if lastkey()=7 .and. vl#'V'
   save screen to a1
   aa=field(lc)
setcolor(couleur2_1)
   @ 24,50 say "Veuillez Confirmer S.V.P"
setcolor(couleur1)
   *      a=00
   a=inkey()
   do while a=00
      a=inkey()
   enddo
   do case
      case a=7
      re=recno()
      delete
      pack
      locate for recno()=re
   endcase
   keyboard chr(32)
   restore screen from a1
   return 2
elseif lastkey()=27 &&.or. lastkey()=9
   return 0
elseif lastkey()=9
   return 0
elseif lastkey()=-29
       replace vl with 'V'
   keyboard chr(32)
    return 1
elseif lastkey()=-8
do cal_solde
    keyboard chr(32)
    return 2
elseif lastkey()=28
   save screen to al9
   *   save screen to rt
   setcolor(couleur11)
   @ 07,20 clear to 19,60
   @ 07,20 to 19,60
   @ 08,21 say 'DATE:'
   @ 10,21 say 'DATE_VAL:'
   * 10,21 say 'OPERATION:'
   @ 12,21 say 'REFERENCE'
   @ 14,21 say 'MONTANT DEBIT:'
   @ 16,21 say 'MONTANT CREDIT:'
   @ 18,21 say 'LIBELLE:'
   date1_V=ctod('  /  /    ')
   @ 08,27 GET DATE1 valid(vald_t(date1))
   @ 10,32 GET DATE1_V
   * 10,32 get nt1 pict '!!' valid(vallbq1(nt1))
   @ 12,32 GET ref &&valid(vlrf1(ref))
   @ 14,35 GET M_DEBIT pict '999 999 999.99' valid(m_cr(m_debit))
   @ 16,35 GET M_CREDIT pict '999 999 999.99' &&valid(md(m_debit))
   @ 18,30 GET lib pict '@s30!'
   read
   if lastkey()=27
      rest screen from al9
      keyboard chr(32)
      return 2
   endif
   save screen to cf
   @ 20,30 say "Saisie correcte O/N"
   a1='O'
   @ 20,50 get a1
   read
   setcolor(couleur1)
   do case
      case a1='o' .OR. A1='O'
      append blank
      replace date with dtoc(DATE1)
*     replace op with nt1
      replace date_val with dtoc(DATE1_v)
      replace reference with ref
      replace montant with if(M_DEBIT>0,m_debit*-1,m_credit)
      replace libelle  with lib
      replace solde with sld1+montant
      sld1=sld1+montant
      ref='       '
      date1=ctod('  /  /  ')
      lib=space(30)
      store 0 to m_debit,m_credit
      keyboard chr(28)
      rest screen from al9
      go bottom
      return 2
      otherwise
      rest screen from al9
      keyboard chr(28)
      rest screen from rt
      return 1
   endcase
else
   *    rest screen from rt
   return 1
endif
function c140
parameters ch,lc
save screen to al9
rang=row()
fen=col()
set cursor on
ls=0
l1=row()
c1=col()
@ 20,2 say space(37)
@ 20,2 say libelle
setcolor(couleur1)
@ 22,25 say sld0 pict '99 999 999.99'
*etcolor(couleur3)
if lastkey()=7  .and. vl#'V'
   save screen to a1
setcolor(couleur2_1)
   @ 24,50 say "Veuillez Confirmer S.V.P"
setcolor(couleur1)
   *      a=00
   a=inkey()
   do while a=00
      a=inkey()
   enddo
   do case
      case a=7
      re=recno()
      delete
      pack
      locate for recno()=re
   endcase
   keyboard chr(32)
   restore screen from a1
   return 2
elseif lastkey()=-8
do cal_solde1
    keyboard chr(32)
    return 2
elseif lastkey()=-4  .and. num_trans>0
   save screen to detbq
   select 7
   use det_ph3
   zap
   select 5
   seek ph_bq0->num_trans
   do while .not. eof() .and. trans_bq=ph_bq0->num_trans
      select 7
      append blank
      replace fourniss with ph3_f->fourniss
      replace nfact with ph3_f->nfact
      replace date with ph3_f->date
      replace montant with ph3_f->montant
      select 5
      skip
   enddo
   select 7
   go top
   if .not. bof()
      go bottom
      rcc=recno()
      go top
      declare det[4],tb[4]
      tb[4]='FOURNISSEUR'
      tb[2]='NUMERO'
      det[1]='DATE'
      det[2]='NFACT'
      det[3]='MONTANT'
      det[4]='substr(PH3->raison,1,20)'
      set relation to fourniss into ph3
      sep='ÂÄÄÄÄÄÄÄÄ'
      setcolor(couleur2)
      @ 11,4 to 14+if(rcc<9,rcc,8),76
      @ 12,5 clear to 13+if(rcc<9,rcc,8),75

      cHOIX =DBEDIT (12,5,13+if(rcc<9,rcc,7),75,det,0,0,tb,sep,'³')
   endif
   select 1
   rest screen from detbq
   setcolor(couleur1)
   keyboard chr(32)
   return 1
elseif lastkey()=9
   return 0
elseif lastkey()=-29
       replace vl with 'V'
   keyboard chr(32)
    return 1
elseif lastkey()=27
   return 0
elseif lastkey()=28
   setcolor(couleur11)
   save screen to al9
   @ 07,20 clear to 19,60
   @ 07,20 to 19,60
   @ 08,21 say 'DATE'
   @ 10,21 say 'OPERATION:'
   @ 12,21 say 'REFERENCE:'
   @ 14,21 say 'MONTANT DEBIT:'
   @ 16,21 say 'MONTANT CREDIT:'
   @ 18,21 say 'LIBELLE:'
   @ 08,34 GET DATE1
   @ 10,32 get nt1 pict '!!' valid(vallbq(nt1))
   @ 12,32 GET ref valid(vlrf1(ref))
   @ 14,35 GET M_DEBIT pict '999 999 999.99' &&valid(mc(m_credit))
   @ 16,35 GET M_CREDIT pict '999 999 999.99' &&valid(md(m_debit))
   @ 18,30 GET lib pict '@s30!'
   read
   if lastkey()=27
      keyboard chr(32)
      rest screen from al9
      return 2
   endif
   setcolor(couleur33)
   save screen to cf
   @ 19,30 say "Saisie correcte O/N"
   a1='O'
   @ 20,50 get a1
   read
   do case
      case a1='o' .OR. A1='O'
      go bottom
      sld=solde
      append blank
      replace date with dtoc(DATE1)
      replace op with nt1
      replace charge with cd_ch
      replace reference with ref
      replace montant with if(M_DEBIT>0,m_debit*-1,m_credit)
      replace libelle  with lib
      *replace solde with sld-m_debit+m_credit
      replace solde with solde+montant
      sld0=sld0+montant
      if op='01'
         select 3
         go bottom
         sld2=solde
         append blank
         replace date with dtoc(DATE1)
         replace reference with ref
         replace montant_c with M_DEBIT
         replace libelle with lib
         replace op with nt1
         replace solde with sld2+montant_c
         select 1
      endif
      ref='       '
      date1=ctod('  /  /  ')
      lib=space(30)
      store 0 to m_debit,m_credit
      keyboard chr(28)
      rest screen from al9
      go bottom
      return 2
      otherwise
      rest screen from al9
      keyboard chr(28)
      return 1
   endcase
else
   return 1
endif
function vallbq1
parameter nt
set confirm off
ls=0
select 4
seek 'N'+nt1
if eof()
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to alp
   public nt[1]
   nt[1]='LIBELLE'
   set filter to codetb='N'
   go top
   keyboard(chr(32))
   @ 3,39 to 10,71
   dbedit(4,40,9,70,nt,0,0,0,0,0)
   keyboard(code)
   *ens=varia1
   restore screen from alp
   select 2
   return .f.
else
   @ row(),col() say trim(libelle)
   sens=varia1
   select 2
   return .t.
endif
function vallbq
parameter nt
ls=0
select 4
seek 'N'+nt1
if eof()
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to alp
   public nt[1]
   nt[1]='LIBELLE'
   set filter to codetb='N'
   go top
   keyboard(chr(32))
   @ 3,39 to 10,71
   dbedit(4,40,9,70,nt,0,0,0,0,0)
   keyboard(code)
   *ens=varia1
   restore screen from alp
   select 1
   return .f.
else
   @ row(),col() say trim(libelle)
   sens=varia1
   if code='10' .or. nt1='10'
      cd_op=code
      seek 'E'
         save screen to alp
         public nt[1]
         nt[1]='LIBELLE'
         set filter to codetb='E'
         go top
         keyboard(chr(32))
         @ 3,39 to 10,71
         dbedit(4,40,9,70,nt,0,0,0,0,0)
         cd_ch=code
         restore screen from alp
         @ 11,34 say trim(libelle)
   endif
   select 1
   return .t.
endif

function vald_t
keyboard dtoc(date1)+chr(1)
set confirm on
if date1<=date() .and. date1#ctod('  /  /    ')
   return .t.
else
   return .f.
endif

function m_cr
if m_debit >0
   keyboard chr(13)
   return .t.
endif
return .t.
function vlrf1
if sens='C'
   keyboard chr(13)
   return .t.
else
   return .t.
endif

procedure cal_solde1
go top
sld=0
do while .not. eof()
      replace solde with sld+montant
      sld=sld+montant
      skip
enddo
@ 22,25 say solde pict '99 999 999.99'
      sld0=sld
procedure cal_solde
go top
sld=0
do while .not. eof()
      replace solde with sld+montant
      sld=sld+montant
      skip
enddo
      sld1=sld
@ 22,65 say solde pict '99 999 999.99'
