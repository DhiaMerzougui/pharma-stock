
set talk off
set safety off
close data
set date french
set key 28 to
set epoch to 1960
set century on
public sens
select 6
use ph3
index on code to ph3
select 5
use ph3_f
index on trans_cs to ph3_f_cs
select 3
use ph_tables index ph_tables,ab_tables
select 2
use ph_bq0
select 1
use ph_cais
index on ctod(date) to phcais
*et index to
couleur1='w+/r,gr+/b+,b+/b,gr+/b'
couleur2='w+/b,gr+/g,b+/b,gr+/b'
couleur3='w+/r,gr+/rb,b+/b,gr+/b'
couleur7='w+/r,r/b+,b+/b,gr+/b'
couleur8='w+/b,r/b+,b+/b,gr+/b'
*couleur9='r+*/b,g/b+,b+/b,gr+/b'
couleur9='r+*/b,gr+/g,b+/b,gr+/b'
setcolor(couleur2)
clear
rang=1
fen=1
*@0,0 to 24,79
@21,0 to 23,79
@1,0 to 20,79
@ 22,2 say 'F1/'
@ 22,19 say 'SUPPR/'
@ 22,68 say 'ECHAP/'
@ 22,6 say 'AJOUTER'
@ 22,25 say 'SUPPRIMER'
@ 22,74 say 'FIN'
@ 0,30 SAY "     C A I S S E      "
couleur8='b/r,g,r,,br/b'
declare tab[7],ab[7],bat[7]
public cd_ch
go top
set relation to 'O'+op into ph_tables
tab[1]='DATE'
tab[2]='ph_tables->varia2'
tab[3]='LIBELLE'
tab[4]='REFERENCE'
tab[5]='if(MONTANT_D>0,montant_d*-1,montant_c)'
tab[7]='VALID'
ab[5]='MONTANT'
ab[7]='E'
bat[3]='!!!!!!!!!!!!!!!!!!!!'
bat[5]='9 999 999.99'
bat[6]='99 999 999.99'
bat[7]='!'
ab[2]='OPER.'
tab[6]='SOLDE'
keyboard chr(32)
ref='       '
date1=ctod('  /  /  ')
store 0 to m_debit,m_credit
lb=space(25)
nt1='  '
sep='ÂÄÄÄÄÄÄÄÄ'
dbedit(2,1,19,78,tab,'c13',bat,ab,sep,'³',rang,fen)
clear
return
function c13
parameters ch,lc
save screen to al9
rang=row()
fen=col()
set cursor on
ls=0
l1=row()
c1=col()
if lastkey()=7 .and. valid#'V'
   save screen to a1
   aa=field(lc+1)
   setcolor(couleur9)
   @ row(),col() say &aa
   @ 24,50 say "Veuillez Confirmer S.V.P"
   a=00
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
   setcolor(couleur2)
   keyboard chr(32)
   restore screen from a1
   return 2
elseif lastkey()=-4  .and. num_trans>0
   save screen to detbq
   select 7
   use det_ph3
   zap
   select 5
   seek ph_cais->num_trans
   do while .not. eof() .and. trans_cs=ph_cais->num_trans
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
      @ 11,4 to 19,76
      @ 12,5 clear to 18,75
      cHOIX =DBEDIT (12,5,18,75,det,0,0,tb,sep,'³')
   endif
   select 1
   rest screen from detbq
   setcolor(couleur1)
   keyboard chr(32)
   return 1
elseif lastkey()=27
   return 0
elseif lastkey()=-8
   do cal2_solde
   keyboard chr(32)
   return 2
elseif lastkey()=-29
   replace valid with 'V'
   keyboard chr(32)
   return 1
elseif lastkey()=28
   ref='       '
   date1=ctod('  /  /  ')
   store 0 to m_debit,m_credit
   lb=space(25)
   nt1='  '
   setcolor(couleur3)
   @ 06,20 clear to 18,60
   @ 06,19 to 18,60
   @ 07,21 say 'DATE:'
   @ 08,21 say 'OPERATION:'
   @ 10,21 say 'LIBELLE:'
   @ 12,21 say 'REFERENCE'
   @ 14,21 say 'MONTANT DEBIT:'
   @ 16,21 say 'MONTANT CREDIT:'
   @ 07,34 GET DATE1 valid(valdtt(date1))
   @ 08,32 get nt1 pict '!!' valid(vallcai(nt1))
   @ 10,28 GET lb pict '@s!'
   @ 12,32 GET ref valid(vlrf(ref))
   @ 14,35 GET M_DEBIT pict '999 999 999.99' valid(valmd(m_debit))
   @ 16,36 GET M_CREDIT pict '999 999 999.99' valid(valmc(m_credit))
   read
   setcolor(couleur2)
   if lastkey()=27
      keyboard chr(32)
      return 2
   endif
   save screen to cf
   setcolor(couleur9)
   @ 20,30 say "Saisie correcte O/N"
   a1='O'
   @ 20,50 get a1
   read
   setcolor(couleur2)
   do case
      case a1='o' .OR. A1='O'
      go bottom
      sld=solde
      append blank
      replace date with dtoc(DATE1)
      replace reference with ref
      replace montant_d with M_DEBIT
      replace montant_c with M_CREDIT
      replace libelle with lb
      replace op with nt1
      replace charge with cd_ch
      replace solde with sld-montant_d+montant_c
      if op='01'
         select 2
         go bottom
         sld2=solde
         append blank
         replace date with dtoc(DATE1)
         replace reference with ref
         replace montant with if(M_DEBIT>0,m_debit,m_credit*-1)
         replace libelle with lb
         replace op with nt1
         replace solde with sld2-montant
         select 1
      endif
      ref='       '
      date1=ctod('  /  /  ')
      store 0 to m_debit,m_credit
      setcolor(couleur7)
      keyboard chr(28)
      rest screen from al9
      go bottom
      return 2
      otherwise
      rest screen from al9
      store 0 to m_debit,m_credit
      setcolor(couleur7)
      keyboard chr(28)
      return 1
   endcase
else
   return 1
endif
function valmd
parameters m_debit
if m_debit>0
   keyboard chr(13)
   return .t.
elseif m_debit=0
   return .t.
else
   return .f.
endif
function valmc
parameters m_credit
if m_debit=0
   if m_credit>0
      return .t.
   else
      return .f.
   endif
elseif m_debit>0
   return .t.
endif
function valdtt
if date1<=date() .and. date1#ctod('  /  /    ')
   return .t.
else
   return .f.
endif
function vlrf
if sens='C'
   keyboard chr(13)
   return .t.
else
   return .t.
endif
function vallcai
parameter nt
ls=0
select 3
seek 'O'+nt1
if eof()
   tone(246.90)
   tone(246.60)
   tone(246.200)
   save screen to alp
   public nt[1]
   nt[1]='LIBELLE'
   set filter to codetb='O'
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
         @ 9,34 say trim(libelle)
   endif
   select 1
   return .t.
endif

procedure cal2_solde
go top
sld=0
do while .not. eof()
   replace solde with if(montant_d>0,sld-montant_d,sld+montant_c)
   sld=if(montant_d>0,sld-montant_d,sld+montant_c)
   skip
enddo
