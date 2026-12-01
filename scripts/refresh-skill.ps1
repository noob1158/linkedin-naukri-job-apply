param(
    [string[]]$TargetPath
)

$ErrorActionPreference = 'Stop'
$repoOwner = 'noob1158'
$repoName = 'linkedin-naukri-job-apply'
$branch = 'main'
$tempRoot = [System.IO.Path]::GetFullPath([System.IO.Path]::GetTempPath())
$tempPrefix = $tempRoot.TrimEnd([char[]]@([char]92, [char]47)) + [System.IO.Path]::DirectorySeparatorChar
$workDir = Join-Path $tempRoot ("ln-job-skill-refresh-" + [guid]::NewGuid().ToString('N'))

if (-not $TargetPath -or $TargetPath.Count -eq 0) {
    $TargetPath = @((Join-Path $HOME '.agents/skills/linkedin-naukri-job-apply'))
    $legacyPath = Join-Path $HOME '.codex/skills/linkedin-naukri-job-apply'
    if (Test-Path -LiteralPath $legacyPath) {
        $TargetPath += $legacyPath
    }
}

try {
    New-Item -ItemType Directory -Force -Path $workDir | Out-Null
    $archive = Join-Path $workDir 'skill.zip'
    $archiveUrl = "https://github.com/$repoOwner/$repoName/archive/refs/heads/$branch.zip"
    Invoke-WebRequest -Uri $archiveUrl -OutFile $archive
    Expand-Archive -LiteralPath $archive -DestinationPath $workDir -Force

    $sourceDir = Join-Path $workDir "$repoName-$branch"
    if (-not (Test-Path -LiteralPath (Join-Path $sourceDir 'SKILL.md'))) {
        throw 'The GitHub archive did not contain the expected SKILL.md.'
    }

    $files = Get-ChildItem -LiteralPath $sourceDir -File -Recurse
    foreach ($target in $TargetPath) {
        $targetFull = [System.IO.Path]::GetFullPath($target)
        New-Item -ItemType Directory -Force -Path $targetFull | Out-Null
        $changedCount = 0
        foreach ($file in $files) {
            $relative = $file.FullName.Substring($sourceDir.Length).TrimStart([char[]]@([char]92, [char]47))
            $destination = Join-Path $targetFull $relative
            $destinationDir = Split-Path -Parent $destination
            New-Item -ItemType Directory -Force -Path $destinationDir | Out-Null
            $needsCopy = -not (Test-Path -LiteralPath $destination)
            if (-not $needsCopy) {
                $sourceHash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
                $targetHash = (Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash
                $needsCopy = $sourceHash -ne $targetHash
            }
            if ($needsCopy) {
                Copy-Item -LiteralPath $file.FullName -Destination $destination -Force
                $changedCount++
            }
        }

        foreach ($relative in @('SKILL.md', 'agents/openai.yaml', 'scripts/refresh-skill.ps1')) {
            $expected = (Get-FileHash -LiteralPath (Join-Path $sourceDir $relative) -Algorithm SHA256).Hash
            $actual = (Get-FileHash -LiteralPath (Join-Path $targetFull $relative) -Algorithm SHA256).Hash
            if ($actual -ne $expected) {
                throw "Refresh verification failed for $relative at $targetFull"
            }
        }
        if ($changedCount -gt 0) {
            Write-Output "Updated $changedCount file(s) in $targetFull from GitHub $repoOwner/$repoName ($branch)."
        }
        else {
            Write-Output "$targetFull already matches GitHub $repoOwner/$repoName ($branch)."
        }
    }
}
catch {
    Write-Error "Could not refresh the skill from GitHub: $($_.Exception.Message)" -ErrorAction Continue
    exit 1
}
finally {
    $resolvedWork = [System.IO.Path]::GetFullPath($workDir)
    if ($resolvedWork.StartsWith($tempPrefix, [System.StringComparison]::OrdinalIgnoreCase) -and (Test-Path -LiteralPath $resolvedWork)) {
        Remove-Item -LiteralPath $resolvedWork -Recurse -Force
    }
}
