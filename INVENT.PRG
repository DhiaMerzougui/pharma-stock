
set talk on
set date french
set century on
close data
acc=.f.
public rs,vart,cdc,c_d1,dt,var,nove
public acc
var=''
public l1,c1,mtrg,msrg,AIDE
mtrg=0
msrg=space(30)
cdc=0
*set procedure to majst
vgapalette("1",07,15,10)
couleur2='w+/b,gr+/b+,bg/b,gr+/b'
couleur22='w+/b,gr+/bg+,bg/b,gr+/b'
couleur66='r+/b,r*+/b+,bg/b,gr+/b'
couleur4='w+/r,gr+/b+,bg/b,gr+/b'
SET COLOR TO /1
clear
lts=0
*SET COLOR TO br/b
public b,val1,las,mar,a,c_dci
public sss,vari,lts
public pachat,pvente,tx
select 1
use ph1 index ph1_c
select 2
use invent
index on prix_vente to inv_pr
index on p_vent_pub to inv_pp
index on Nom_COMM+str(p_vent_pub,8,2) to inv_nm
use invent index inv_nm,inv_pr,inv_pp
declare tab[11],tb[11],dab[11]
go top
virg=.f.
filt=.f.
*TAB[1]='CODE'
TAB[1]='substr(NOM_COMM,1,30)'
TAB[2]='LOT'
TAB[3]='DATE_PER'
TAB[4]='P_VENT_PUB'
TAB[5]='SHP'
TAB[6]='QUANT_STOC'
TAB[7]='STOCK_REEL'
TAB[8]='QUANTITE'
tb[4] ="P_PUBLIC"
tb[6] ="S_TH."
tb[7] ="S_REEL"
dab[4]='9999.99'
dab[5]='9.99'
dab[6]='9999'
dab[7]='9999'
setcolor(couleur2)
keyboard chr(32)
go top
store 0 to mtshp,mtpp,mtgl,mtach
go top
showtime(0,70,.f.,"w+/b",.f.)
@ 4,0 to 19,79
@ 1,19 say ' I N V E N T A I R E '
@ 1,45 to 3,70
@ 2,46 say 'PRIX PUBLIC:'
sep='ÂÄÄÄÄÄÄÄÄ'
cHOIX =DBEDIT (05,1,18,78,TAB,'brr',0,tb,sep,'³')
return
function brr
parameters ch,lc
set cursor on
ls=0
*ts=0
l1=row()
c1=col()
q_t=0
cod_t=space(3)
champ=field(lc)
@ 03,2 say space(43)
setcolor(couleur66)
set relation to code into ph1
@ 03,2 say trim(ph1->nom_comm)+':'+ltrim(str(ph1->stock_reel,8,0))
setcolor(couleur22)
@ 20,2 say 'FOURNISSEUR:'+FOURNISS
@ 21,2 say 'FACTURE NR:'+nfact +'DU:'+dtoc(date)
@ 22,2 say 'MONTANT:'+str(montant,12,2)
@ 23,2 say 'FORME:'+TYPE
@0,1 say if(acc,'PRIX VENTE ','PRIX PUBLIC')
@ 1,1 say if(virg=.f.,'Sans Virgule','Avec Virgule')
@ 2,1 say if(filt=.t.,'Condition Quantite > 0','Sans Condition       ')
do case
   CASE (lastkey()>47 .and. lastkey()<58) .and. lc=1
   nb=0
   vr=lastkey()
   keyboard chr(vr)
   if virg
      @ 2,58 get nb pict '99 999.99'
   else
      @ 2,58 get nb pict '9 999 999'
   endif
   read
   if virg=.f.
      nb=nb/100
   endif
   if acc
      set order to 2
   else
      set order to 3
   endif
   seek nb
   if .not. eof()
      nove=code
      skip
      tstqt=0
      if nb=p_vent_pub
         skip-1
         sl=0
         declare sel[60]
         do while nb=p_vent_pub
            il=1
            do while il<=sl
               if substr(sel[il],1,4)=str(code,4,0)
                  exit
               endif
               il=il+1
            enddo
            if il>sl
               sl=sl+1
               sel[sl]=str(code,4,0)+'³'+substr(nom_comm,1,30)+'³'+str(p_vent_pub,8,2)
            endif
            skip
         enddo
         save screen to sll1
         setcolor(couleur4)
         if sl>10
            @ 6,11 clear to 19,65
            @ 6,11 to 19,65
         elseif sl>1
            @ 6,11 clear to 7+sl,65
            @ 6,11 to 7+sl,65
         endif
         * setcolor(couleur4)
         if sl=1
            nove=val(substr(sel[1],1,4))
            *nm=nom_comm
            *  keyboard chr(13)
         elseif sl>1
            vsl=achoice(7,12,18,64,sel,0,'ivv2',0,0)
            setcolor(couleur2)
            rest screen from sll1
         endif
      endif
      go top
      seek nb
      do while nb=p_vent_pub
         set color to b/r
         if nove=code
            exit
         endif
         skip
      enddo
      set order to 1
      keyboard chr(32)
      return 2
   else
      set order to 2
      seek nb
      if .not. eof()
         set order to 1
         keyboard chr(4)
         return 2
      endif
      tone(100,3)
      tone(150,3)
      var=''
      set order to  1
      go top
      keyboard chr(32)
      return 2
   endif
   CASE (lastkey()>64 .and. lastkey()<91)  .or. lastkey()=45 .or. (lastkey()>96 .and. lastkey()<123) &&.or. lastkey()=(32)
   var1=var
   var=var+ltrim(UPPER(chr(lastkey())))
   seek Var
   if eof()
      seek Var1
      mod=1
      tone(100,3)
      tone(150,3)
      var=''
      keyboard chr(32)
   else
      keyboard(chr(32))
   endif
   return 1
   CASE lastkey()=403
   virg=if(virg=.t.,.f.,.t.)
   @ 6,35 say if(virg=.f.,'Sans Virgule','Avec Virgule')
   keyboard chr(32)
   return 2
   case lastkey()=-7
   acc=if(acc,.f.,.t.)
   keyboard(chr(32))
   return 1
   case lastkey()=4
   save screen to mc17
   keyboard chr(32)
   case lastkey()=07
   var=''
   keyboard chr(32)
   return 2
   case lastkey()=13 .and. lc=1
   keyboard chr(4)+chr(4)+chr(4)
   lc=4
   return 1
   case lastkey()=13 .and. lc=2
   champ=field(4)
   setcolor(couleur22)
   vari=&champ
   set color to w+/b+/r/w+
   @ l1,c1 get vari
   read
   replace lot  with vari
   keyboard chr(4)+chr(13)
   setcolor(couleur2)
   var=''
   return 2
   case lastkey()=13 .and. lc=3
   champ=field(6)
   setcolor(couleur22)
   vari=&champ
   vard=ctod(vari)
   set color to w+/b+/r/w+
   @ l1,c1 get vard
   read
   replace date_per  with dtoc(vard)
   keyboard chr(4)+chr(4)
   setcolor(couleur2)
   var=''
   return 2
   case lastkey()=13 .and. lc=7
   setcolor(couleur22)
   if stock_reel>0
      setcolor(couleur66)
      tone(100,3)
      tone(100,3)
      tone(200,3)
      tone(150,3)
   endif
   champ=field(20)
   vari=&champ
   @ l1,c1 get vari
   read
   var=''
  *if vari>quantite .and. substr(fourniss,1,5)#'STOCK'
   *  tone(100,3)
    * tone(150,3)
     *keyboard chr(32)
     *return 2
   *ndif
   replace stock_reel with vari
   dbcommitall()
   keyboard chr(1)
   setcolor(couleur2)
   return 2
   case lastkey()=13 .and. lc=4
   champ=field(10)
   varex=0
   varex=&champ
   vari=&champ
   setcolor(couleur22)
   @ l1,c1 get vari
   read
   *eplace shp with vari
   replace p_vent_pub with vari
   keyboard chr(4)
   setcolor(couleur2)
   return 2
   case lastkey()=06 .or. lastkey()=09 .or. lastkey()=43
   keyboard chr(6)+chr(13)
   return 2
   case lastkey()=-29
   if filt
      set filter to
      filt=.f.
   else
      set filter to quant_stoc>0
      filt=.t.
   endif
   keyboard chr(32)
   return 2
   case lastkey()=09 &&.and. lc=1
   replace stock_reel with quant_stoc
   keyboard chr(32)
   return 2
   case lastkey()=13 .and. lc=5
   champ=field(13)
   varex=0
   varex=&champ
   vari=&champ
   setcolor(couleur22)
   @ l1,c1 get vari
   read
   replace shp with vari
   replace p_vent_pub with p_vent_pub-varex+shp
   setcolor(couleur2)
   keyboard chr(4)+chr(4)+chr(13)
   return 2
   case lastkey()=27
   return 0
   otherwise
   return 1
endcase

function ivv2
parameters mo,ch,fe
set cursor on
eta=0
do case
   case lastkey()=13 .or. sl=1
   nove=val(substr(sel[ch],1,4))
   * cd=bec[ch]
   re=ch
   return 0
   case lastkey()=27
   nove=val(substr(sel[ch],1,4))
     las=27
   re=ch
   return 0
   otherwise
   return 2
endcase
