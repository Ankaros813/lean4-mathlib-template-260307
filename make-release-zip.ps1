param(
    [string]$OutputPath = ""
)

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not $OutputPath) {
    $OutputPath = Join-Path (Split-Path -Parent $repoRoot) "LeanWork.zip"
}

if (Test-Path $OutputPath) {
    Remove-Item $OutputPath -Force
}

$excludedDirs = @(".git", ".lake", ".build", "lake-packages")
$excludedFiles = @("lake-manifest.json")
$excludedExtensions = @(".olean", ".ilean", ".trace")
$normalizedRepoRoot = [System.IO.Path]::GetFullPath($repoRoot).TrimEnd("\", "/")

function Add-DirectoryToArchive {
    param(
        [Parameter(Mandatory = $true)]
        [string]$CurrentPath,
        [Parameter(Mandatory = $true)]
        [System.IO.Compression.ZipArchive]$Archive
    )

    Get-ChildItem -LiteralPath $CurrentPath -Force | ForEach-Object {
        if ($_.PSIsContainer) {
            if ($excludedDirs -contains $_.Name) {
                return
            }

            Add-DirectoryToArchive -CurrentPath $_.FullName -Archive $Archive
            return
        }

        if ($excludedFiles -contains $_.Name -or $excludedExtensions -contains $_.Extension) {
            return
        }

        if ($_.FullName -eq $OutputPath) {
            return
        }

        $fullPath = [System.IO.Path]::GetFullPath($_.FullName)
        $relativePath = $fullPath.Substring($normalizedRepoRoot.Length).TrimStart("\", "/")
        $entryName = ("LeanWork/" + $relativePath).Replace("\", "/")
        [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
            $Archive,
            $_.FullName,
            $entryName,
            [System.IO.Compression.CompressionLevel]::Optimal
        ) | Out-Null
    }
}

$archive = [System.IO.Compression.ZipFile]::Open($OutputPath, [System.IO.Compression.ZipArchiveMode]::Create)
try {
    Add-DirectoryToArchive -CurrentPath $repoRoot -Archive $archive
}
finally {
    $archive.Dispose()
}

Write-Output "Created: $OutputPath"
