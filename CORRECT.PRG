

set talk off
select 1
use ph1
a=0
do while .not. eof()
  if code>a
     a=code
  endif
  skip
enddo
? a
sq=1
do while .not. bof()

    if code<a
       replace code with a+sq
       sq=sq+1
    endif
    skip-1
    if code=a
       a=a+sq
       save all like a to code.sps
       exit
    endif
enddo
return
