clear
select 2
use pharm.hlp
prg=space(6)
@ 7,25 get prg pict '!!!!!!'
read
locate for code=prg
if eof()
aide=texte
else
aide=texte
endif
save screen to aaaa
text= MEMOEDIT(aide,9,18,21,62,.T.)
restore screen from aaaa
do case
   case lastkey()=23
       if eof()
           append blank
           replace code with prg
        endif
       replace texte with text
endcase
keyboard chr(32)
