#Requires -Version 5.1
<#
.SYNOPSIS
    只读质量自检脚本：校验 pcs-grid-forming-tutor 开源仓库结构、链接、模块化课程完整性、SVG 安全、脱敏与简体中文规范。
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
$readmeRaw = ''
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

# 5. 模块化课程体系（8 模块 + 4 节奏 + 5 侧重）检查
$currPath = Join-Path $skillDir 'references\curriculum-modular.md'
$oldCurrPath = Join-Path $skillDir 'references\curriculum-48-lessons.md'
Add-CheckResult (-not (Test-Path $oldCurrPath)) '已移除固定 48 课客制化文件'
if (Test-Path $currPath) {
    $currRaw = Get-Content -Path $currPath -Raw -Encoding UTF8
    $missingMods = @()
    for ($i = 1; $i -le 8; $i++) {
        if ($currRaw -notmatch ("### M{0} ·" -f $i)) {
            $missingMods += ("M{0}" -f $i)
        }
    }
    Add-CheckResult ($missingMods.Count -eq 0) '8 大知识模块 (M1~M8) 完整' ($missingMods -join ', ')

    $hasPaces = ($currRaw -match '极速入门') -and ($currRaw -match '岗位实战') -and ($currRaw -match '系统深造') -and ($currRaw -match '按需点菜')
    Add-CheckResult $hasPaces '4 种弹性学习节奏预设完整'

    $hasProfiles = ($currRaw -match '概念入门') -and ($currRaw -match '数学建模') -and ($currRaw -match '嵌入式 DSP') -and ($currRaw -match '现场调试') -and ($currRaw -match '并网标准')
    Add-CheckResult $hasProfiles '5 类学习侧重画像完整定义'
} else {
    Add-CheckResult $false 'curriculum-modular.md 存在'
}

# 6. 资料溯源与双轨采图配图规范检查
$resSourcingPath = Join-Path $skillDir 'references\resource-sourcing.md'
$visGuidePath = Join-Path $skillDir 'references\visual-assets-guide.md'
Add-CheckResult (Test-Path $resSourcingPath) 'resource-sourcing.md 存在'
if (Test-Path $resSourcingPath) {
    $resRaw = Get-Content -Path $resSourcingPath -Raw -Encoding UTF8
    $hasFourSections = ($resRaw -match '## Knowledge') -and ($resRaw -match '## 易变内容的官方核对来源') -and ($resRaw -match '## Wisdom') -and ($resRaw -match '## Gaps')
    Add-CheckResult $hasFourSections 'RESOURCES.md 四分节规范完整'
}
Add-CheckResult (Test-Path $visGuidePath) 'visual-assets-guide.md 存在'
if (Test-Path $visGuidePath) {
    $visRaw = Get-Content -Path $visGuidePath -Raw -Encoding UTF8
    $hasSevenCols = ($visRaw -match '\| 文件 \| 主题标签 \| 一句话说明 \| 来源 URL \| 许可 \| 尺寸 \| 抓取日期 \|')
    Add-CheckResult $hasSevenCols '图片库固定 7 列表头规范完整'
}

# 7. SVG 静态资产与安全性校验
$expectedSvgs = @('hero-banner.svg', 'focus-switch-demo.svg', 'workflow-animation.svg')
$svgIssues = @()
foreach ($svgName in $expectedSvgs) {
    $svgPath = Join-Path $repoRoot ("assets\" + $svgName)
    if (-not (Test-Path $svgPath)) {
        $svgIssues += ("缺失:{0}" -f $svgName)
        continue
    }
    $svgTxt = Get-Content -Path $svgPath -Raw -Encoding UTF8
    if ($svgTxt -match '<script') {
        $svgIssues += ("含script标签:{0}" -f $svgName)
    }
    if ($readmeRaw -and ($readmeRaw -notmatch [regex]::Escape($svgName))) {
        $svgIssues += ("README未引用:{0}" -f $svgName)
    }
}
Add-CheckResult ($svgIssues.Count -eq 0) 'SVG 动态演示资产存在、无 script 且已在 README 引用' ($svgIssues -join ', ')

# 7. 脱敏规则与纯繁体字扫描
$publicExtensions = @('*.md', '*.sh', '*.svg', 'LICENSE')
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
    Write-Host ("所有检查通过，共检查 {0} 个公开文档、SVG 与脚本。" -f $scanFiles.Count) -ForegroundColor Green
    exit 0
} else {
    Write-Host ("检查失败，共发现 {0} 项问题。" -f $failures.Count) -ForegroundColor Red
    exit 1
}
