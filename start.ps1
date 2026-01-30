Import-Module .\poshdoc2pdf.psm1
ConvertTo-Pdf -InputDirectory ".\IN"  -TmpDirectory ".\TMP" -OutputDirectory ".\OUT" -LibreOfficeExe "C:\Program Files\LibreOffice\program\soffice.exe" -Verbose
Remove-Module -Name "poshdoc2pdf"