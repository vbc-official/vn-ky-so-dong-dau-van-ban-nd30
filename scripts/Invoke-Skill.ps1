<#
.SYNOPSIS
PowerShell runner for standalone skill repository vn-ky-so-dong-dau-van-ban-nd30.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/vn-ky-so-dong-dau-van-ban-nd30'
)

$ErrorActionPreference = 'Stop'
$SkillId = '515'
$SkillSlug = 'vn-ky-so-dong-dau-van-ban-nd30'
$RepoUrl = 'https://github.com/vbc-official/vn-ky-so-dong-dau-van-ban-nd30.git'

$RequiredInputs = @(
    @{ Field = 'Tệp văn bản PDF gốc'; Detail = 'File PDF xuất từ bản Word chuẩn A4 NĐ 30/2020 (để trống vùng ký không chèn ảnh chữ ký giả).' },
    @{ Field = 'Chứng thư số hợp lệ'; Detail = 'USB Token cá nhân người có thẩm quyền và USB Token của tổ chức còn hiệu lực.' }
)
$Checklist = @(
    'File PDF giữ nguyên trạng thái chữ ký số hợp lệ (Valid Signature)',
    'Vị trí chữ ký xanh và dấu đỏ đúng chuẩn Phụ lục I Nghị định 30/2020/NĐ-CP'
)

$WorkflowSteps = @(
    @{ Step = 'Kiểm tra file PDF trước khi ký số'; Actions = @('Đảm bảo file PDF đã căn lề A4 chuẩn, Times New Roman 13-14 chữ đen, ẩn số trang 1.', 'Chừa khoảng trống thích hợp tại mục Quyền hạn, chức vụ người ký ở cuối văn bản.') },
    @{ Step = 'Thực hiện ký số theo đúng thứ tự 2 bước NĐ 30/2020'; Actions = @('Bước 1 (Người có thẩm quyền ký): Hình ảnh chữ ký viết tay màu xanh, đặt ngay giữa khoảng trống dưới chức vụ người ký.', 'Bước 2 (Văn thư/Tổ chức đóng dấu số): Hình ảnh con dấu màu đỏ kích thước bằng dấu thật, trùm lên khoảng 1/3 chữ ký về phía bên trái, kèm thông tin tên cơ quan và thời gian ký (Times New Roman màu đỏ hoặc đen theo cấu hình chuẩn).') }
)
$Rules = @(
    'Thứ tự bắt buộc: Người có thẩm quyền ký số trước -> Cơ quan/tổ chức ký số phát hành sau.',
    'Con dấu số trùm lên khoảng 1/3 chữ ký về phía bên trái; tuyệt đối không sửa nội dung PDF sau khi ký.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Quy chuẩn Ký số Tổ chức, Vị trí Hiển thị Chữ ký số và Con dấu trên Văn bản Điện tử NĐ 30/2020/NĐ-CP'
            Category = 'Văn bản Hành chính NĐ 30/2020, Hợp đồng & Thủ tục Hành chính'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
