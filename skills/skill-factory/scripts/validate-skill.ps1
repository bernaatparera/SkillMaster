param(
    [Parameter(Mandatory = $true)]
    [string]$SkillDir
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Unquote([string]$value) {
    $v = $value.Trim()
    if (($v.StartsWith("'") -and $v.EndsWith("'")) -or ($v.StartsWith('"') -and $v.EndsWith('"'))) {
        return $v.Substring(1, $v.Length - 2)
    }
    return $v
}

$resolvedDir = (Resolve-Path $SkillDir).Path
$folderName = Split-Path -Leaf $resolvedDir
$skillFile = Join-Path $resolvedDir "SKILL.md"

$errors = [System.Collections.Generic.List[string]]::new()

if (-not (Test-Path $skillFile)) {
    $errors.Add("Missing SKILL.md at: $skillFile")
}

if ($errors.Count -eq 0) {
    $raw = Get-Content -Path $skillFile -Raw
    $fmMatch = [regex]::Match($raw, "(?s)^---\r?\n(.*?)\r?\n---")
    if (-not $fmMatch.Success) {
        $errors.Add("SKILL.md does not contain valid YAML frontmatter delimited by --- markers.")
    } else {
        $frontmatter = $fmMatch.Groups[1].Value

        $nameMatch = [regex]::Match($frontmatter, "(?m)^name:\s*(.+)$")
        if (-not $nameMatch.Success) {
            $errors.Add("Frontmatter is missing required field: name")
        } else {
            $name = Unquote $nameMatch.Groups[1].Value
            if ($name -ne $folderName) {
                $errors.Add("Frontmatter name '$name' does not match folder name '$folderName'.")
            }
            if ($name -notmatch "^[a-z0-9]+(?:-[a-z0-9]+)*$") {
                $errors.Add("Name '$name' is not valid kebab-case.")
            }
        }

        $descMatch = [regex]::Match($frontmatter, "(?m)^description:\s*(.+)$")
        if (-not $descMatch.Success) {
            $errors.Add("Frontmatter is missing required field: description")
        } else {
            $description = Unquote $descMatch.Groups[1].Value
            if ($description -notmatch "(?i)\buse when\b") {
                $errors.Add("Description should include 'Use when ...' trigger wording.")
            }
        }

        $linkMatches = [regex]::Matches($raw, "\[[^\]]+\]\((\.\/[^)]+)\)")
        foreach ($match in $linkMatches) {
            $relativePath = $match.Groups[1].Value
            $relativeNoAnchor = $relativePath.Split("#")[0]
            $targetPath = Join-Path $resolvedDir $relativeNoAnchor.Substring(2)
            if (-not (Test-Path $targetPath)) {
                $errors.Add("Referenced file does not exist: $relativePath")
            }
        }
    }
}

if ($errors.Count -gt 0) {
    Write-Host "Validation failed for $resolvedDir" -ForegroundColor Red
    foreach ($err in $errors) {
        Write-Host "- $err" -ForegroundColor Red
    }
    exit 1
}

Write-Host "Validation passed for $resolvedDir" -ForegroundColor Green
