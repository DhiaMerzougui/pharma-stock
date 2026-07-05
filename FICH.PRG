set talk off
clear
select 1
use ph_table
index on codetb+code to ph_tables
index on codetb+varia2 to ab_tables
use ph_table index ph_tables
copy stru extend to jrs_beta
select 2
use jrs_beta
zap
      append blank
        replace field_name with 'DATE'
        replace field_type with 'C'
        replace field_len with 10
        replace field_dec with 0
select 1
go top
seek 'F'
do while .not. eof()
   if codetb='F'
      select 2
      append blank
        replace field_name with 'AP'+ltrim(ph_table->code)
        replace field_type with 'N'
        replace field_len with 12
        replace field_dec with 2
       select 1
        skip
   else
   exit
   endif
enddo
select 1
go top
seek 'H'
do while .not. eof()
   if codetb='H'
      select 2
      append blank
        replace field_name with 'PR'+ltrim(ph_table->code)
        replace field_type with 'N'
        replace field_len with 12
        replace field_dec with 2
       select 1
        skip
   else
   exit
   endif

enddo
select 2
browse()
