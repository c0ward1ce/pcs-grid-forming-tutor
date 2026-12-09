#Requires -Version 5.1
<#
.SYNOPSIS
    只读质量自检脚本：校验 pcs-grid-forming-tutor 开源仓库结构、链接、48课完整性、脱敏与简体中文规范。
#>

$ErrorActionPreference = 'Stop'
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoRoot = Split-Path -Parent $scriptDir
$skillDir = Join-Path $repoRoot 'pcs-grid-forming-tutor'
$skillMdPath = Join-Path $skillDir 'SKILL.md'

$failures = New-Object System.Collections.Generic.List[string]

function Add-CheckResult {
    param(
        [bool]$Passed,
        [string]$Label,
        [string]$Detail = ''
    )
    if ($Passed) {
        Write-Host ("[PASS] {0}" -f $Label) -ForegroundColor Green
    } else {
        $msg = if ($Detail) { "{0} -> {1}" -f $Label, $Detail } else { $Label }
        Write-Host ("[FAIL] {0}" -f $msg) -ForegroundColor Red
        $failures.Add($msg) | Out-Null
    }
}

# 1. 基础文件与防双层嵌套检查
$nestedDir = Join-Path $skillDir 'pcs-grid-forming-tutor'
Add-CheckResult (-not (Test-Path $nestedDir)) '禁止双层嵌套目录' $nestedDir
Add-CheckResult (Test-Path $skillMdPath) 'SKILL.md 存在'

if (Test-Path $skillMdPath) {
    $skillRaw = Get-Content -Path $skillMdPath -Raw -Encoding UTF8

    # 2. Frontmatter 校验
    $hasFrontmatter = $skillRaw -match '(?s)^---\r?\n.*?name:\s*pcs-grid-forming-tutor\r?\n.*?description:\s*.+?---\r?\n'
    Add-CheckResult $hasFrontmatter 'SKILL.md YAML frontmatter 包含 name 与 description'

    # 3. SKILL.md 内所有相对链接校验
    $skillLinks = [regex]::Matches($skillRaw, '\]\(\./([^)#]+)\)')
    $brokenSkillLinks = @()
    foreach ($m in $skillLinks) {
        $rel = $m.Groups[1].Value -replace '/', '\'
        $target = Join-Path $skillDir $rel
        if (-not (Test-Path $target)) {
            $brokenSkillLinks += $m.Groups[1].Value
        }
    }
    Add-CheckResult ($brokenSkillLinks.Count -eq 0) 'SKILL.md 相对链接全部有效' ($brokenSkillLinks -join ', ')
}

# 4. README.md 相对链接校验
$readmePath = Join-Path $repoRoot 'README.md'
Add-CheckResult (Test-Path $readmePath) 'README.md 存在'
if (Test-Path $readmePath) {
    $readmeRaw = Get-Content -Path $readmePath -Raw -Encoding UTF8
    $readmeLinks = [regex]::Matches($readmeRaw, '\]\(\./([^)#]+)\)')
    $brokenReadmeLinks = @()
    foreach ($m in $readmeLinks) {
        $rel = $m.Groups[1].Value -replace '/', '\'
        $target = Join-Path $repoRoot $rel
        if (-not (Test-Path $target)) {
            $brokenReadmeLinks += $m.Groups[1].Value
        }
    }
    Add-CheckResult ($brokenReadmeLinks.Count -eq 0) 'README.md 相对链接全部有效' ($brokenReadmeLinks -join ', ')
}

# 5. 48 课与 5 类侧重画像覆盖检查
$currPath = Join-Path $skillDir 'references\curriculum-48-lessons.md'
if (Test-Path $currPath) {
    $currRaw = Get-Content -Path $currPath -Raw -Encoding UTF8
    $lessonHits = [regex]::Matches($currRaw, '第 \d+ 课：')
    Add-CheckResult ($lessonHits.Count -eq 48) ("48 课参考目录完整 (当前检出 {0} 课)" -f $lessonHits.Count)
    $hasProfiles = ($currRaw -match '概念入门') -and ($currRaw -match '数学建模') -and ($currRaw -match '嵌入式 DSP') -and ($currRaw -match '现场调试') -and ($currRaw -match '并网标准')
    Add-CheckResult $hasProfiles '5 类学习侧重画像完整定义'
} else {
    Add-CheckResult $false 'curriculum-48-lessons.md 存在'
}

# 6. 脱敏规则与纯繁体字扫描（扫描公开目录所有 .md / .ps1 / .sh / LICENSE）
$publicExtensions = @('*.md', '*.sh', 'LICENSE')
$scanFiles = Get-ChildItem -Path $repoRoot -Recurse -File -Include $publicExtensions | Where-Object {
    $_.Name -ne 'GITHUB_PUBLISH_GUIDE.md'
}

$hardcodedUserPathPattern = '([A-Za-z]:\\Users\\|/Users/|/home/[a-zA-Z0-9_-]+/)'
$tradPattern = '[體電網壓頻擬環測驗標準數機組開關斷線圖節進練習總結]'

$pathHits = @()
$tradHits = @()

foreach ($file in $scanFiles) {
    $txt = Get-Content -Path $file.FullName -Raw -Encoding UTF8
    if ($txt -match $hardcodedUserPathPattern) {
        $pathHits += $file.Name
    }
    if ($txt -match $tradPattern) {
        $tradHits += $file.Name
    }
}

Add-CheckResult ($pathHits.Count -eq 0) '脱敏检查：无个人绝对用户路径残留' ($pathHits -join ', ')
Add-CheckResult ($tradHits.Count -eq 0) '语言检查：无繁体字混入' ($tradHits -join ', ')

Write-Host '----------------------------------------------'
if ($failures.Count -eq 0) {
    Write-Host ("所有检查通过，共检查 {0} 个公开文档与脚本。" -f $scanFiles.Count) -ForegroundColor Green
    exit 0
} else {
    Write-Host ("检查失败，共发现 {0} 项问题。" -f $failures.Count) -ForegroundColor Red
    exit 1
}
