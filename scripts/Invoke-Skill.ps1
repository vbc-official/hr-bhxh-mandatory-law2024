<#
.SYNOPSIS
PowerShell runner for standalone skill repository hr-bhxh-mandatory-law2024.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/hr-bhxh-mandatory-law2024'
)

$ErrorActionPreference = 'Stop'
$SkillId = '055'
$SkillSlug = 'hr-bhxh-mandatory-law2024'
$RepoUrl = 'https://github.com/vbc-official/hr-bhxh-mandatory-law2024.git'

$RequiredInputs = @(
    @{ Field = 'Loại hợp đồng và thời hạn'; Detail = 'HĐLĐ không xác định thời hạn, xác định thời hạn từ đủ 01 tháng trở lên, hay thỏa thuận làm việc có trả lương và sự quản lý.' },
    @{ Field = 'Hình thức làm việc và thu nhập'; Detail = 'Toàn thời gian hay không trọn thời gian (part-time), mức tiền lương tính theo tháng.' },
    @{ Field = 'Chức danh và tư cách pháp lý'; Detail = 'Người quản lý doanh nghiệp, kiểm soát viên, chủ hộ kinh doanh có đăng ký kinh doanh, người đại diện phần vốn.' },
    @{ Field = 'Tình trạng cá nhân đặc biệt'; Detail = 'Quốc tịch (Việt Nam hay nước ngoài), đang hưởng lương hưu/trợ cấp BHXH hàng tháng hay không, đang đóng ở đơn vị khác hay không.' }
)
$Checklist = @(
    'Bảng phân loại đối tượng tham gia BHXH, BHYT, BHTN, TNLĐ-BNN cho từng nhân sự.',
    'Danh mục hồ sơ chứng minh miễn đóng BHXH đối với các trường hợp ngoại lệ.',
    'Kế hoạch báo tăng BHXH và điều chỉnh quỹ lương đóng BHXH theo Luật BHXH 2024.',
    'Thông báo tỷ lệ khấu trừ bảo hiểm gửi cho từng nhóm nhân sự (nhất là Part-time, người nước ngoài).'
)

$WorkflowSteps = @(
    @{ Step = 'Kiểm tra điều kiện cơ bản của người lao động theo HĐLĐ'; Actions = @('Xác định có làm việc theo HĐLĐ xác định thời hạn từ đủ 01 tháng trở lên (hoặc thỏa thuận có nội dung việc làm, tiền lương, quản lý điều hành theo Điều 2 Luật BHXH 2024).', 'Lưu ý: Người làm việc không trọn thời gian có tiền lương trong tháng bằng hoặc cao hơn mức tiền lương làm căn cứ đóng BHXH bắt buộc thấp nhất (bằng mức tham chiếu) thuộc diện đóng BHXH bắt buộc.') },
    @{ Step = 'Rà soát nhóm người quản lý và chủ hộ kinh doanh'; Actions = @('Kiểm tra người quản lý doanh nghiệp, kiểm soát viên, người đại diện phần vốn nhà nước/doanh nghiệp không hưởng tiền lương: thuộc diện tham gia BHXH bắt buộc theo Luật BHXH 2024.', 'Kiểm tra chủ hộ kinh doanh của hộ kinh doanh có đăng ký kinh doanh: thuộc diện tham gia BHXH bắt buộc theo lộ trình quy định của Chính phủ.') },
    @{ Step = 'Xác định các trường hợp ngoại lệ không phải đóng'; Actions = @('Người đang hưởng lương hưu, trợ cấp BHXH hàng tháng (từ nguồn quỹ BHXH), trợ cấp hàng tháng theo quy định.', 'Người lao động nước ngoài di chuyển trong nội bộ doanh nghiệp, đã đủ tuổi nghỉ hưu theo BLLĐ, hoặc thuộc diện điều ước quốc tế có quy định khác.', 'Người giúp việc gia đình (trừ trường hợp pháp luật có quy định mở rộng riêng) hoặc người đang thử việc theo Hợp đồng thử việc riêng.') },
    @{ Step = 'Xử lý trường hợp giao kết nhiều HĐLĐ'; Actions = @('Xác định HĐLĐ giao kết đầu tiên để đóng BHXH, BHTN và HĐLĐ có mức lương cao nhất để đóng BHYT.', 'Đảm bảo các HĐLĐ còn lại đều phải đóng bảo hiểm TNLĐ-BNN (0.5%) theo quy định của Luật ATVSLĐ.') },
    @{ Step = 'Lập hồ sơ báo tăng và lưu trữ căn cứ miễn đóng'; Actions = @('Thực hiện báo tăng BHXH trong thời hạn quy định kể từ ngày HĐLĐ có hiệu lực.', 'Thu thập bản sao quyết định hưởng lương hưu hoặc sổ BHXH/xác nhận đang đóng ở công ty thứ nhất để làm căn cứ giải trình khi thanh tra.') }
)
$Rules = @(
    'Mức tiền lương làm căn cứ đóng BHXH bắt buộc thấp nhất = Mức tham chiếu (theo Luật BHXH 2024); cao nhất = 20 x Mức tham chiếu.',
    'Lao động không trọn thời gian (Part-time): Nếu Lương tháng >= Mức tham chiếu thì BẮT BUỘC đóng BHXH.',
    'NLĐ ký nhiều HĐLĐ: Đóng BHXH, BHTN theo HĐLĐ đầu tiên; đóng BHYT theo HĐLĐ cao nhất; đóng TNLĐ-BNN (0.5%) tại tất cả các HĐLĐ.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Xác định đối tượng đóng BHXH bắt buộc theo Luật BHXH 2024'
            Category = 'Nhân sự, Lao động, Lương & BHXH 2026'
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
