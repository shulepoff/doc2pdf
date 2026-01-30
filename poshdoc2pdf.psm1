function ConvertTo-Pdf {
[cmdletbinding()]
param(
[Parameter(Mandatory=$true)]$InputDirectory,
[Parameter(Mandatory=$true)]$OutputDirectory,
[Parameter(Mandatory=$true)]$TmpDirectory,
[Parameter(Mandatory=$true)]$LibreOfficeExe, 
$ConvertTo = "pdf",
$ConvertFrom = "xlsx"
)

Write-Verbose "Checking if LibreOffice EXE Location exists"
If (!(Test-Path $LibreOfficeExe))
{
    Write-Error "LibreOffice EXE location was not found, please specify another location"
}

Write-Verbose "Checking if OutputDirectory exists"
if (!(Test-Path $OutputDirectory))
{
    New-Item -ItemType Directory $Out
}

Write-Verbose "Checking if InputDirectory exists"
if (!(Test-Path $InputDirectory))
{
    Write-Error "Input directory was not found, please speciy another location"
}
Write-Verbose "Checking if TmpDirectory exists"
if (!(Test-Path $InputDirectory))
{
    Write-Error "Temporary directory was not found, please speciy another location"
}
$Files = Get-ChildItem $InputDirectory -Filter "*.$ConvertFrom"

foreach($File in $Files)
{
    if ($File.Exists)
    {
        $Argument = '--headless --convert-to ' + $ConvertTo + ' --outdir "' + $TmpDirectory + '" "' + $File.FullName + '"'
        Write-Verbose "Starting convert using Arguments: $Argument"
        Start-Process $LibreOfficeExe -ArgumentList $Argument -Wait
        Write-Verbose "$File has been converted"
         
        $name = $file.BaseName + "." + $ConvertTo
        Write-Host "Move file $name to $OutputDirectory"
        Move-Item -Path (Join-Path -Path $TmpDirectory -ChildPath $name) -Destination $OutputDirectory -Force
        Write-Verbose "File moved to $OutputDirectory"
    }
}

Write-Verbose "OK"
}