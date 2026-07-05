set talk off
use ph2
copy stru to c:\NOUVEL\PH2
copy file ph1.dbf  to c:\NOUVEL\PH1.dbf
use c:\nouvel\ph1
replace all stock_reel with 0
replace all cumm_ent with 0
replace all code with recno()
use vente
copy stru to c:\NOUVEL\vente
use ph5
copy stru to c:\NOUVEL\ph5
use ph9
copy stru to c:\NOUVEL\ph9
use ph7
copy stru to c:\NOUVEL\ph7
use journee
copy stru to c:\NOUVEL\journee
use cos00
copy stru to c:\NOUVEL\cos00
use cos2
copy stru to c:\NOUVEL\cos2
use ph3
copy stru to c:\NOUVEL\ph3
use ph3_f
copy stru to c:\NOUVEL\ph3_f
use ph_cais
copy stru to c:\NOUVEL\ph_cais
use ph_bq1
copy stru to c:\NOUVEL\bq0
use ph_bq0
copy stru to c:\NOUVEL\ph_bq0

copy file pharm.exe  to c:\NOUVEL\PHarm.exe.dbf
copy file glob1.ovl to c:\NOUVEL\glob1.ovl
copy file glob2.ovl to c:\NOUVEL\glob2.ovl
copy file glob3.ovl to c:\NOUVEL\glob3.ovl
copy file glob4.ovl to c:\NOUVEL\glob4.ovl
copy file glob5.ovl to c:\NOUVEL\glob5.ovl

copy file sauv.exe to c:\NOUVEL\sauv.exe
copy file svr.exe to c:\NOUVEL\svr.exe
copy file svt.bat to c:\NOUVEL\svt.bat
copy file sv.bat to c:\NOUVEL\sv.bat



