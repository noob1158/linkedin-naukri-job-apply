$ErrorActionPreference = 'Stop'
$repoOwner = 'noob1158'
$repoName = 'linkedin-naukri-job-apply'
$branch = 'main'
$tempRoot = [System.IO.Path]::GetFullPath([System.IO.Path]::GetTempPath())
$tempPrefix = $tempRoot.TrimEnd([char[]]@([char]92, [char]47)) + [System.IO.Path]::DirectorySeparatorChar
$workDir = Join-Path $tempRoot ("ln-job-skill-refresh-" + [guid]::NewGuid().ToString('N'))

$TargetPath = @((Join-Path $HOME '.agents/skills/linkedin-naukri-job-apply'))
$RefreshSkillTargetPath = @((Join-Path $HOME '.agents/skills/refresh-linkedin-naukri-skill'))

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
    $refreshSourceDir = Join-Path $sourceDir 'skills/refresh-linkedin-naukri-skill'
    if (-not (Test-Path -LiteralPath (Join-Path $refreshSourceDir 'SKILL.md'))) {
        throw 'The GitHub archive did not contain the expected refresh skill.'
    }

    # Remove only the two named skills from the known user skill roots. This clears
    # legacy copies and the old nested refresh skill before installing one copy.
    $managedSkillNames = @('linkedin-naukri-job-apply', 'refresh-linkedin-naukri-skill')
    $managedRoots = @((Join-Path $HOME '.agents/skills'), (Join-Path $HOME '.codex/skills'))
    foreach ($root in $managedRoots) {
        $rootFull = [System.IO.Path]::GetFullPath($root).TrimEnd([char[]]@([char]92, [char]47)) + [System.IO.Path]::DirectorySeparatorChar
        foreach ($skillName in $managedSkillNames) {
            $candidate = [System.IO.Path]::GetFullPath((Join-Path $root $skillName))
            if (-not $candidate.StartsWith($rootFull, [System.StringComparison]::OrdinalIgnoreCase)) {
                throw "Refusing to remove a skill path outside the managed root: $candidate"
            }
            if (Test-Path -LiteralPath $candidate) {
                Remove-Item -LiteralPath $candidate -Recurse -Force
            }
        }
    }

    # Do not nest the standalone refresher inside the main skill, where recursive
    # discovery can expose it as an extra selector entry.
    $files = @(Get-ChildItem -LiteralPath $sourceDir -File -Recurse | Where-Object {
        $relative = $_.FullName.Substring($sourceDir.Length).TrimStart([char[]]@([char]92, [char]47)).Replace([char]92, [char]47)
        -not $relative.StartsWith('skills/refresh-linkedin-naukri-skill/', [System.StringComparison]::OrdinalIgnoreCase)
    })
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

    $refreshFiles = Get-ChildItem -LiteralPath $refreshSourceDir -File -Recurse
    foreach ($target in $RefreshSkillTargetPath) {
        $targetFull = [System.IO.Path]::GetFullPath($target)
        New-Item -ItemType Directory -Force -Path $targetFull | Out-Null
        $changedCount = 0
        foreach ($file in $refreshFiles) {
            $relative = $file.FullName.Substring($refreshSourceDir.Length).TrimStart([char[]]@([char]92, [char]47))
            $destination = Join-Path $targetFull $relative
            New-Item -ItemType Directory -Force -Path (Split-Path -Parent $destination) | Out-Null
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
        foreach ($relative in @('SKILL.md', 'agents/openai.yaml')) {
            $expected = (Get-FileHash -LiteralPath (Join-Path $refreshSourceDir $relative) -Algorithm SHA256).Hash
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
