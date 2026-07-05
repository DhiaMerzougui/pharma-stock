
 echo off
 pkzip H:\s_garde\16\sauvegarde *.dbf *.dbt *.hlp *.trs pharm*.exe *.ovl *.sps sv.bat pharm_r.exe glob?_r.ovl *.ntx
 pause
 pkzip D:\s_garde\16\sauvegarde *.dbf *.dbt *.hlp *.trs pharm*.exe *.ovl *.sps sv.bat pharm_r.exe glob?_r.ovl *.ntx
 echo on
 pkzip F: @toto  -xph13.dbf
 echo on