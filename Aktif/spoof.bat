@echo off
setlocal EnableDelayedExpansion

:generatesmbios
set /a "x=%random% %% 3 + 1"
set /a "y=%random% %% 9 + 1"
set /a "z=%random% %% 9 + 1"

:generaterdate
set /a MM=%RANDOM% %% 12 + 1
set /a DD=%RANDOM% %% 30 + 1
set /a YYYY=%RANDOM% %% 14 + 2010
if %MM% LSS 10 set MM=0%MM%
if %DD% LSS 10 set DD=0%DD%

:spoof
AMIDEWINx64.EXE /ID %MM%/%DD%/%YYYY%
AMIDEWINx64.EXE /SV !random_string!
AMIDEWINx64.EXE /SS !random_string!
AMIDEWINx64.EXE /SF !random_string!
AMIDEWINx64.EXE /SU AUTO
AMIDEWINx64.EXE /SK !random_string!
AMIDEWINx64.EXE /SF !random_string!
AMIDEWINx64.EXE /BV !random_string!
AMIDEWINx64.EXE /BS !random_string!
AMIDEWINx64.EXE /BT !random_string!
AMIDEWINx64.EXE /BLC !random_string!
AMIDEWINx64.EXE /CV !random_string!
AMIDEWINx64.EXE /CS !random_string!
AMIDEWINx64.EXE /CM !random_string!
AMIDEWINx64.EXE /CA !random_string!
AMIDEWINx64.EXE /CSK !random_string!
AMIDEWINx64.EXE /PSN !random_string!
AMIDEWINx64.EXE /PAT !random_string!
AMIDEWINx64.EXE /PPN !random_string!
AMIDEWINx64.EXE /BSH 3 !random_string!
AMIDEWINx64.EXE /BMH 3 !random_string!
AMIDEWINx64.EXE /BPH 3 !random_string!
AMIDEWINx64.EXE /BVH 3 !random_string!
AMIDEWINx64.EXE /CSH 4 !random_string!
AMIDEWINx64.EXE /CMH 4 !random_string!
AMIDEWINx64.EXE /CVH 4 !random_string!
AMIDEWINx64.EXE /CAH 4 !random_string!
AMIDEWINx64.EXE /CSKH 4 !random_string!
AMIDEWINx64.EXE /BTH 3 !random_string!
AMIDEWINx64.EXE /BLCH 3 !random_string!
AMIDEWINx64.EXE /IVN !random_string!
AMIDEWINx64.EXE /IV %x%.%y%.%z%
AMIDEWINx64.EXE /SM !random_string!
AMIDEWINx64.EXE /SP !random_string!
AMIDEWINx64.EXE /BM !random_string!
AMIDEWINx64.EXE /BP !random_string!
AMIDEWINx64.EXE /SCO 1 !random_string!
exit