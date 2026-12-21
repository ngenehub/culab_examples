param(
    [string]$Source,

    [string]$Destination = "D:\z_temp\New folder (2)",

    [string]$Format = "7z",

    [string]$Method = "LZMA2",

    [ValidateRange(0,9)]
    [int]$Level = 5,

    [string]$Validate = "false"
)

# ============================================================
# 7-ZIP SINGLE-FILE COMPRESSION BENCHMARK
# ============================================================

$ErrorActionPreference = "Stop"

# ============================================================
# CONFIGURATION VALIDATION
# ============================================================

$SevenZip = "C:\Program Files\7-Zip\7z.exe"

if (-not (Test-Path -LiteralPath $SevenZip -PathType Leaf)) {
    throw "7-Zip executable not found: $SevenZip"
}

if ([string]::IsNullOrWhiteSpace($Source) -or -not (Test-Path -LiteralPath $Source -PathType Leaf)) {
    throw "Source file not found: $Source"
}

if ($Format -notin @("7z", "zip")) {
    throw "Invalid archive format. Use 7z or zip."
}

if ([string]::IsNullOrWhiteSpace($Method)) {
    throw "Compression method cannot be empty."
}

switch ($Validate.Trim().ToLowerInvariant()) {
    { $_ -in @("1", "true", "yes") }      { $DoValidate = $true; break }
    { $_ -in @("0", "false", "no", "") }  { $DoValidate = $false; break }
    default { throw "Invalid Validate value: '$Validate'. Use true/false or 1/0." }
}

$Source = (Resolve-Path -LiteralPath $Source).Path
$Destination = [System.IO.Path]::GetFullPath($Destination)

# ============================================================
# INITIALIZATION
# ============================================================

New-Item -ItemType Directory -Path $Destination -Force |
    Out-Null

# ============================================================
# HELPER FUNCTIONS
# ============================================================

function Quote-Argument {
    param([string]$Value)

    if ($Value -notmatch '[\s"]') {
        return $Value
    }

    return '"' + $Value.Replace('"', '\"') + '"'
}

function Invoke-SevenZip {
    param(
        [string]$ExecutablePath,
        [string[]]$Arguments
    )

    $ArgumentString = (
        $Arguments |
        ForEach-Object {
            Quote-Argument ([string]$_)
        }
    ) -join " "

    $ProcessInfo = New-Object System.Diagnostics.ProcessStartInfo
    $ProcessInfo.FileName = $ExecutablePath
    $ProcessInfo.Arguments = $ArgumentString
    $ProcessInfo.UseShellExecute = $false
    $ProcessInfo.CreateNoWindow = $true
    $ProcessInfo.RedirectStandardOutput = $true
    $ProcessInfo.RedirectStandardError = $true

    $Process = New-Object System.Diagnostics.Process
    $Process.StartInfo = $ProcessInfo

    $Timer = [System.Diagnostics.Stopwatch]::StartNew()
    $ExitCode = -1
    $StdErr = ""
    $ErrorMessage = $null

    try {
        [void]$Process.Start()

        $StdOutTask = $Process.StandardOutput.ReadToEndAsync()
        $StdErrTask = $Process.StandardError.ReadToEndAsync()

        $Process.WaitForExit()

        $null = $StdOutTask.Result
        $StdErr = $StdErrTask.Result
        $ExitCode = $Process.ExitCode
    }
    catch {
        $ErrorMessage = $_.Exception.Message
    }
    finally {
        $Timer.Stop()
        $Process.Dispose()
    }

    return [PSCustomObject]@{
        ExitCode       = $ExitCode
        StdErr         = $StdErr
        ErrorMessage   = $ErrorMessage
        ElapsedSeconds = $Timer.Elapsed.TotalSeconds
    }
}

# ============================================================
# COMPRESS SINGLE FILE
# ============================================================

$File = Get-Item -LiteralPath $Source
$ArchivePath = Join-Path $Destination ($File.Name + "." + $Format)

if (Test-Path -LiteralPath $ArchivePath) {
    Remove-Item -LiteralPath $ArchivePath -Force
}

[long]$OriginalBytes = $File.Length
[long]$CompressedBytes = 0
$CompressionOk = $false
$Valid = $false

$CompressResult = Invoke-SevenZip -ExecutablePath $SevenZip -Arguments @(
    "a"
    "-t$Format"
    "-m0=$Method"
    "-mx=$Level"
    "-y"
    "-bd"
    $ArchivePath
    $File.FullName
)

$RawElapsedSeconds = $CompressResult.ElapsedSeconds
$ElapsedSeconds = [math]::Round($RawElapsedSeconds, 3)

if ($null -eq $CompressResult.ErrorMessage) {
    $CompressionOk = ($CompressResult.ExitCode -eq 0) -and (Test-Path -LiteralPath $ArchivePath -PathType Leaf)
}

if ($CompressionOk) {
    $CompressedBytes = (Get-Item -LiteralPath $ArchivePath).Length
    $Valid = $true

    if ($DoValidate) {
        $TestResult = Invoke-SevenZip -ExecutablePath $SevenZip -Arguments @(
            "t"
            "-y"
            "-bd"
            $ArchivePath
        )

        if ($null -ne $TestResult.ErrorMessage) {
            $Valid = $false
            [Console]::Error.WriteLine("ERROR: $($TestResult.ErrorMessage)")
        }
        elseif ($TestResult.ExitCode -ne 0) {
            $Valid = $false
            [Console]::Error.WriteLine("ERROR: 7-Zip test exit code $($TestResult.ExitCode)")
            if (-not [string]::IsNullOrWhiteSpace($TestResult.StdErr)) {
                [Console]::Error.WriteLine($TestResult.StdErr)
            }
        }
    }
}
else {
    if ($null -ne $CompressResult.ErrorMessage) {
        [Console]::Error.WriteLine("ERROR: $($CompressResult.ErrorMessage)")
    }
    else {
        [Console]::Error.WriteLine("ERROR: 7-Zip exit code $($CompressResult.ExitCode)")
        if (-not [string]::IsNullOrWhiteSpace($CompressResult.StdErr)) {
            [Console]::Error.WriteLine($CompressResult.StdErr)
        }
    }
}

# ============================================================
# CALCULATE METRICS
# ============================================================

if ($CompressionOk -and $CompressedBytes -gt 0) {
    $CompressionRatio = [math]::Round([double]$OriginalBytes / [double]$CompressedBytes, 5)
}
else {
    $CompressionRatio = 0
}

if ($CompressionOk -and $RawElapsedSeconds -gt 0) {
    $BandwidthBs = [math]::Round([double]$OriginalBytes / $RawElapsedSeconds, 2)
}
else {
    $BandwidthBs = 0
}

# ============================================================
# OUTPUT RESULTS
# ============================================================

$CompressedFilePath = if ($CompressionOk) { $ArchivePath } else { "" }

Write-Output "File Path: $($File.FullName)"
Write-Output "CR: $CompressionRatio"
Write-Output "BW(B/s): $BandwidthBs"
Write-Output "Time(s): $ElapsedSeconds"
Write-Output "File Size: $OriginalBytes"
Write-Output "Compressed Size: $CompressedBytes"
Write-Output "Valid?: $Valid"
Write-Output "Compressed File Path: $CompressedFilePath"
