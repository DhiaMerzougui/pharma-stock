set talk off
close data
couleur2='w+/b,gr+/g,b+/b,gr+/b'
setcolor(couleur2)
clear
public var,cap,lap,var1
var=''
select 1
use ph0
index on crypt(nom_comm,'OUSSAMA') to ph0_n
@ 4,1 to 21,79
@ 19,2 to 19,78
@ 23,67 say "Esc : Quitter"
declare cap[1],lap[1]
cap[1]="crypt(nom_comm,'OUSSAMA')"
lap[1]="DENOMINATION COMMUNE"
keyboard ''
dbedit(05,02,18,78,cap,'d44',0,LAP,0,0,0)

index on code to ph0_c
index on crypt(nom_comm,'OUSSAMA') to ph0_n
close data
return
function d44
parameters ch,lc
set cursor on
ls=0
l1=row()
c1=col()
DO CASE
   CASE lastkey()=27
        return 0
   CASE lastkey()=8
   lng=len(trim(var))
   var=substr(var,1,lng-1)
   @ 2,54 say space(20)
   @ 2,54 say var
   seek var
   keyboard chr(200)
   return 2
   CASE lastkey()=07
  *@ 2,10 say space(len(var))
   var=''
   @ 2,54 say space(20)
   keyboard chr(200)
   *  c11=1
   return 1
   CASE (lastkey()>64 .and. lastkey()<91)  .or. lastkey()=45 .or. (lastkey()>96 .and. lastkey()<123) .or. lastkey()=(32)
   var1=var
   var=var+if(lastkey()=32,' ',ltrim(UPPER(chr(lastkey()))))
   seek Var
   if eof()
      tone(300,3)
      tone(300,3)
      var=var1
      alp=1
      if alp=1
         SAVE SCREEN TO FL1
         @ l1-1,c1-1 clear to l1+1,c1+45
         @ l1-1,c1-1 to l1+1,c1+45
         @ l1,c1 say 'DCI Inexistante Voulez vous la cre‚er  O/N'
         aa=00
         aa=inkey()
         do while aa=00
            aa=inkey()
         enddo
      endif
      var=''
      REST SCREEN FROM FL1
      IF AA=79 .or. aa=111
         lbl=space(60)
         @ 20,5 get lbl pict '@!'
         read
         append blank
         replace code with recno()
         replace nom_comm with crypt(LBL,'OUSSAMA')
         keyboard chr(200)
         var=lbl
         return 2
      else
      keyboard chr(200)
      return 1

      ENDIF
   else
   keyboard chr(200)
   return 1
   endif
   otherwise
   *keyboard chr(200)
   return 1
endcase
