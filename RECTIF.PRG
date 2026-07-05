set talk off
select 1
use ph1
select 2
use ph_tables
index on codetb+code to ph_tables
select 1
go top

lg=1
name1=''
do while lg<=len(trim(nom_comm))
   if substr(nom_comm,lg,1)=space(1)
      select 3
      seek 'A'+nom
      if eof()
         select 1
         nom=nom+substr(nom_comm,lg,1)
         name1=ltrim(name1)+nom
         nom=''
      else
         select 1
         exit
      endif
   else
set relation to 'A'+posologie into ph_tables
      nom=nom+substr(nom_comm,lg,1)+' '+trim(ph_tables->varia2)+' '
set relation to 'B'+posologie into ph_tables
      nom=nom+substr(nom_comm,lg,1)+' '+trim(ph_tables->varia2)+' '
   endif
   lg=lg+1
enddo
name1=name1+space(29-len(trim(name1)))
