
set safety off
set talk on
set date french
set escape on
set safety off
public cd_nt,lib,clt,name1,C_nt,C_mrq,C_tpe,C_prp,stock_sec,stock_alr,mess,mat1
vgapalette("l",07,30,20)
vgapalette("b",07,01,20)
keyboard chr(32)
las=0
couleur6='r+*/b,r+*/b+,b+/b,r+/b'
couleur5='w+/b,w+/b+,b+/b,r+/b'
couleur2='w+/b,gr+/b+,b+/b,gr+/b'
couleur9='r+*/b,gr+/b+,b+/b,gr+/b'
couleur7='w+/r,r/b+,b+/b,gr+/b'
couleur3='w+/rb,r/b+,b+/b,gr+/b'
couleur8='w+/g,r+*/b+,b+/b,r+/b'
*LOCAL mat2, famm, class, name3 ,mess1
public las1
public las,cpt,dtf,niv,ps,c_dci2,c_dci3
public nom_d,cdc,var,aa,car
public acc
restore from code_cos.sps additive
PUBLIC meCOS_nb,mec_id,mec_tp,mec_pr,mec_mq
public sais1
las1=0
aa=00
nfont := getfont()
STORE "" TO ECR,ECR1
keyboard chr(32)
las=0
setcolor(couleur2)
clear
@ 3,0 to 21,32
*@10,33 to 22,79
@ 0,07 SAY " MISE A JOUR NOMOCLATURE PRODUITS PARAPHARMACEUTIQUES "
select 7
use cos_id
delete for libelle=space(15)
pack
index on code to cos_id
use cos_marq
delete for libelle=space(15)
pack
index on code to cos_marq
use cos_type
delete for libelle=space(15)
pack
index on code to cos_type
use cos_prop
delete for libelle=space(15)
pack
index on code to cos_prop
select 1
*use cos00
*index on code to cos_c
*ndex on nom_comm to cos_n
set index to cos_n
go top
public fab[1],cab[1],tb[1],tab[2]
public dab[1],cap[1]
public tt[1],cc[1]
tab[1]='substr(NOM_COMM,1,25)'
cab[1]='D E S I G N A T I O N'
tab[2]='CODE'
keyboard chr(32)
setcolor(couleur2)
var=''
car=''
nb=0
ns=0
test=0
select 1
save screen to sais1
do while .t.
   *  rest screen from sais1
   @ 3,40 say 'Recherche Nom:'
   keyboard(chr(24))
   setcolor(couleur2)
   niv=1
   *set order to 2
   @ 04,36  TO 21,78
   @ 05,37  SAY "NOM:"
   @ 06,37  SAY "CODE:"
   @ 08,37  SAY "NATURE :"
   @ 10,37  SAY "MARQUE :"
   @ 12,37  SAY "TYPE   :"
   @ 14,37  SAY "CARACTERISTIQUE:"
   @ 17,37  SAY "STOCK SEC.:"
   @ 17,55  SAY "STOCK ALERTE:"
   @ 19,37  SAY "MESSAGE :"
   restore from code_cos.sps additive
   dbedit(4,1,20,31,tab,'c77',0,cab,0,'³')
   if lastkey()=27  .or. lastkey()=13
      if lastkey()=13
         cdc=code
      else
         cdc=0
      endif
      select 1
      set order to 1
      keyboard chr(13)
      return
   endif
enddo
**********
function c77
parameters ch,lc
set cursor on
ls=0
l1=row()
c1=col()
@ 3,54 say var
@ 22,00 to 24,78
@ 23,02 clear to 23,65
@ 23,08 say nom_comm
save screen to mc17
save screen to sais1
setcolor(couleur2)
do aff_cos
DO CASE
   CASE lastkey()=43
   @ 2,10 say space(len(var))
   var=''
   *  c11=1
   return 1
   CASE lastkey()=27  .or. lastkey()=13
   if niv=2
      niv=1
      keyboard chr(32)
   endif
   return 0
   CASE lastkey()=-1
   return 0
   case lastkey()=4
        do aff_cos
   @ 2,54 say space(20)
   @ 2,60 say "Modification"
         @ 05,41  get Name1 pict '@s26!' valid(valnm1(name1))
*        READ
 *       if lastkey()=27
  *         return 0
   *     endif
         save screen to fo1
      do while .t.
         car=''
         var=''
         @ 08,45  get C_nt pict '!!!' &&valid cosnt(c_nt)
         @ 10,45  get C_mrq pict '!!!' &&valid cosnt(c_mrq)
         @ 12,45  get C_tpe pict '!!!' &&valid cosnt(c_tpe)
         @ 14,45  get C_prp pict '!!!' &&valid cosnt(c_prp)
         @ 17,49  get stock_sec pict '9999'
         @ 17,69  get stock_alR pict '9999'
         @ 19,47  get mess
         read
         select 1
         if lastkey()=27
            SEEK mat1
            var=''
            keyboard chr(32)
            rest screen from mc17
            return 1
         endif
         keyboard ''
         save screen to a1
         setcolor(couleur9)
         @ 21,60 say "Saisie correcte O/N"
         aa=00
         aa=inkey()
         do while aa=00
            aa=inkey()
         enddo
         rest screen from a1
         setcolor(couleur2)
         do case
            case aa=79 .or. aa=111
            keyboard ''
            exit
            otherwise
            *  / loop
         endcase
      enddo
      aa=00
      car=''
      replace nom_comm with trim(name1)
      replace code_nt with c_nt
      replace code_mrq with c_mrq
      replace code_type with c_tpe
      replace code_prp with c_prp
      replace stock_s with stock_sec
      replace stock_al with stock_alr
      mecos_nb=(mat1)
    * save all like mec* to code_cos.sps
      cdc=mat1
      keyboard(chr(32))
       return 2
   CASE (lastkey()>64 .and. lastkey()<91)  .or. lastkey()=45 .or. (lastkey()>96 .and. lastkey()<123)
   var1=var
  *var=var+ltrim(UPPER(chr(lastkey())))
   var=var+(UPPER(chr(lastkey())))
   seek Var
   if eof()
      save screen to sais1
      MAT1=SPACE(6)
      store space(3) to c_nt,c_mrq,c_tpe,c_prp
      c_dci=0
      c_dci2=0
      c_dci3=0
      cond=SPACE(4)
      NAME1=space(30)
      POS=SPACE(2)
      store 0 to dos,dos2,dos3
      mess=space(30)
      store space(3)  to unt,unt2,unt3
      STOCK_alR=0
      STOCK_SEC=0
      restore from code_cos.sps additive
      mecos_nb=mecos_nb+1
      mat1=mecos_nb
      keyboard (var)
      do while .t.
      car=''
      var=''
   @ 2,54 say space(20)
      @ 2,60 say "Creation    "
         @ 05,41  get Name1 pict '@s26!' valid(valnm1(name1))
         @ 06,41  get MAT1 pict '9999' valid(valcosm(mat1))
*        READ
 *       if lastkey()=27
  *         return 0
   *     endif
         save screen to fo1
         @ 08,45  get C_nt pict '!!!' &&valid cosnt(c_nt)
         @ 10,45  get C_mrq pict '!!!' &&valid cosnt(c_mrq)
         @ 12,45  get C_tpe pict '!!!' &&valid cosnt(c_tpe)
         @ 14,45  get C_prp pict '!!!' &&valid cosnt(c_prp)
         @ 17,49  get stock_sec pict '9999'
         @ 17,69  get stock_alR pict '9999'
         @ 19,47  get mess
         read
         select 1
         if lastkey()=27
            SEEK VAR1
            var=''
            keyboard chr(32)
            rest screen from mc17
            return 1
         endif
         keyboard ''
         save screen to a1
        *set color to  r+*/  / /
         setcolor(couleur9)
         @ 21,60 say "Saisie correcte O/N"
         aa=00
         aa=inkey()
         do while aa=00
            aa=inkey()
         enddo
         rest screen from a1
         setcolor(couleur2)
         do case
            case aa=79 .or. aa=111
            keyboard ''
            exit
            otherwise
            *  / loop
         endcase
      enddo
      aa=00
      car=''
      append blank
      replace code with mat1
      replace nom_comm with trim(name1)
      replace code_nt with c_nt
      replace code_mrq with c_mrq
      replace code_type with c_tpe
      replace code_prp with c_prp
      replace stock_s with stock_sec
      replace stock_al with stock_alr
      mecos_nb=(mat1)
      save all like mec* to code_cos.sps
      cdc=mat1
      keyboard(chr(27))
   endif
   keyboard(chr(32))
   rest screen from sais1
   return 2
   OTHERWISE
   return 1
endCASE
function valnm1
parameters name1
if len(trim(name1))>0
    keyboard chr(13)
   return .t.
else
   return .f.
endif
function cosnt
parameters cd_nt
restore from code_cos.sps additive
*ublic tab[2],tb[2]
select 7
clt=row()
do case
   case row()=8
   use cos_id
   index on libelle to bb
   use cos_id index cos_id,bb
   tb[1] ="  N A T U R E "
   case row()=10
   use cos_marq
   index on libelle to bb
   use cos_marq index cos_marq,bb
   tb[1] ="  M A R Q U E "
   case row()=12
   use cos_type
   index on libelle to bb
   use cos_type index cos_type,bb
   tb[1] ="  T Y P E     "
   case row()=14
   use cos_prop
   index on libelle to bb
   use cos_prop index cos_prop,bb
   tb[1] ="CARACTERISTIQUE"
endcase
go top
set order to 1
seek cd_nt
if .not. eof()
   lib=libelle
   if las1=24
      return .t.
   endif
else
   lib=space(15)
endif
set order to 2
seek lib
if eof()
   go top
endif
fAb[1] ="LIBELLE"
*tb[1] ="NATURE"
sep='ÂÄÄÄÄÄÄÄÄ'
car1=''
car=''
*eclare tb[1]
ll=row()+1
cc=col()+5
@ ll-1,cc-1 to ll+11,cc+21
keyboard chr(200)
las1=0
cHOIX =DBEDIT (ll,cc,ll+10,cc+20,fAB,'bss5',0,TB,sep,'³')
if lastkey()=13
   a_nt=code
   rest screen from fo1
   @ clt,45 say code
   @ clt,49 say libelle
   save screen to fo1
   keyboard code+chr(13)
   las1=24
   return .f.
else
   return .f.
endif
function bss5
parameters ch,lc
set cursor on
l1=row()
c1=col()
do case
   CASE (lastkey()>64 .and. lastkey()<91)  .or. lastkey()=45 .or. (lastkey()>96 .and. lastkey()<123)
   car1=car
   car=car+ltrim(UPPER(chr(lastkey())))
   seek car
   if eof()
      tone(300,3)
      tone(300,3)
      car=''
      keyboard chr(32)
      RETURN  2
   else
      keyboard chr(32)
      return 2
   endif
   case lastkey()=13
   return 0
   case lastkey()=27
   return 0
   case lastkey()=07
   save screen to a1
   set color to  r+*/  / /
   @ 24,50 say "Veuillez Confirmer S.V.P"
   *  @ l1,c1 say nom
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
   * KEYBOARd chr(200)
   return 2
   case lastkey()=22
   ecr=savescreen(l1,1,18,25)
   lib=space(15)
   @ l1,c1 say lib
   restscreen(l1+1,1,19,25,ecr)
   LIB=getinput(lib,l1,cc,.t.)
   APPEND BLANK
   do case
      case clt=8
      mec_id=mec_id+1
      REPLACE CODE with str(meC_ID,3,0)
      case clt=10
      mec_mq=mec_mq+1
      REPLACE CODE with str(meC_mq,3,0)
      case clt=12
      mec_tp=mec_tp+1
      REPLACE CODE with str(meC_tp,3,0)
      case clt=14
      mec_pr=mec_pr+1
      REPLACE CODE with str(meC_pr,3,0)
   endcase
   REPLACE LIBELLE WITH LIB
   save all like mec* to code_cos.sps
   keyboard chr(13)
   return 1
   otherwise
   *  keyboard chr(200)
   return 1
endcase

procedure aff_cos
C_nt=code_nt
C_mrq=code_mrq
C_tpe=code_type
C_prp=code_prp
stock_sec=stock_s
stock_alr= stock_al
select 7
use cos_id index cos_id
seek c_nt
lbnt=libelle
use cos_marq index cos_marq
seek c_mrq
lbmq=libelle
use cos_type index cos_type
seek c_tpe
lbtp=libelle
use cos_prop index cos_prop
seek c_prp
lbpr=libelle
select 1
name1=nom_comm
mat1=code
@ 05,41  say nom_comm
@ 06,41  say code
@ 08,45  say Code_nt+' '+lbnt
@ 10,45  say Code_mrq+' '+lbmq
@ 12,45  say Code_type+' '+lbtp
@ 14,45  say Code_prp+' '+lbpr
@ 17,49  say stock_s
@ 17,69  say stock_al
**    @ 19,47  say message
return
function valcosm
parameter mat1
*if mod=0
*  keyboard chr(13)
* return .t.
*endif
set index to cos_c
seek  mat1
if eof()
   keyboard chr(13)
   set index to cos_n
   return .t.
else
   tone(100,3)
   tone(100,3)
   set index to cos_n
   return .f.
endif
