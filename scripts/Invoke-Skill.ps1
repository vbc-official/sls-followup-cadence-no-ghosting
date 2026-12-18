<#
.SYNOPSIS
PowerShell runner for standalone skill repository sls-followup-cadence-no-ghosting.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/sls-followup-cadence-no-ghosting'
)

$ErrorActionPreference = 'Stop'
$SkillId = '185'
$SkillSlug = 'sls-followup-cadence-no-ghosting'
$RepoUrl = 'https://github.com/vbc-official/sls-followup-cadence-no-ghosting.git'

$RequiredInputs = @(
    @{ Field = 'Ngữ cảnh cơ hội hiện tại'; Detail = 'Khách đang dừng ở bước nào (sau Discovery, sau Demo, hay sau khi nhận Báo giá/Hợp đồng).' },
    @{ Field = 'Kho tài liệu giá trị bổ sung'; Detail = 'Case study cùng ngành, bài viết phân tích xu hướng, video hướng dẫn ngắn, chính sách ưu đãi theo đợt.' },
    @{ Field = 'Kênh liên hệ khách hàng ưu tiên'; Detail = 'Zalo, Email, Điện thoại hay Messenger.' },
    @{ Field = 'Mức độ ưu tiên của Deal'; Detail = 'Giá trị hợp đồng dự kiến (ACV) để quyết định đầu tư thời gian follow-up thủ công hay tự động.' }
)
$Checklist = @(
    'Lịch trình Follow-up 30 ngày chi tiết theo từng ngày và kênh liên hệ.',
    'Bộ 6 mẫu tin nhắn/email Follow-up theo nguyên tắc Value-Add (không thúc ép).',
    'Mẫu tin nhắn Break-up chuẩn giúp khách hàng thoải mái phản hồi lý do thật.',
    'Quy trình chuyển đổi Deal im lặng sang danh sách Nuôi dưỡng dài hạn trên CRM.'
)

$WorkflowSteps = @(
    @{ Step = 'Phòng ngừa im lặng ngay từ bước trước (Pre-emptive Alignment)'; Actions = @('Trước khi kết thúc buổi họp/gửi báo giá, luôn chốt sẵn ngày giờ gọi lại cụ thể trên lịch (BAMFAM - Book A Meeting From A Meeting).', 'Hỏi trước khách hàng: ''Nếu tới ngày đó anh/chị chưa kịp xem xong, em nên nhắn qua Zalo hay email để nhắc nhẹ cho tiện ạ?''.') },
    @{ Step = 'Thiết kế lịch trình Follow-up 30 ngày gồm 6-8 điểm chạm'; Actions = @('Ngày 1-3 (Nhắc nhẹ & Làm rõ): Gửi tóm tắt 3 điểm chính và hỏi xem có câu hỏi kỹ thuật nào cần giải đáp thêm cho sếp/đội ngũ không.', 'Ngày 5-14 (Trao giá trị mới): Chia sẻ 1 Case Study tương đồng, 1 số liệu tiết kiệm chi phí hoặc đề xuất phương án triển khai thử nghiệm (Pilot) nhỏ hơn.') },
    @{ Step = 'Áp dụng chiến thuật đổi kênh và tạo đòn bẩy tích cực'; Actions = @('Nếu gửi Email không phản hồi sau 2 lần, chuyển sang nhắn tin ngắn qua Zalo hoặc gọi điện vào khung giờ khác trong ngày.', 'Thông báo khéo về lịch triển khai sắp tới hoặc thời hạn kết thúc ưu đãi (nếu có thật, tuyệt đối không tạo khan hiếm giả).') },
    @{ Step = 'Gửi thông điệp đóng hồ sơ (Break-up Message) ở điểm chạm cuối'; Actions = @('Sau 21-30 ngày không có phản hồi, gửi tin nhắn lịch sự hỏi xem dự án đã tạm hoãn hay khách đã chọn giải pháp khác để phép đóng hồ sơ tạm thời.', 'Sử dụng câu hỏi gợi mở không áp lực (ví dụ: ''Có phải dự án này hiện chưa phải ưu tiên của bên anh/chị trong quý này không ạ?'').') },
    @{ Step = 'Chuyển sang luồng nuôi dưỡng dài hạn (Long-term Nurture)'; Actions = @('Đóng trạng thái Deal thành Closed-Lost (Lý do: Ngừng phản hồi/Hoãn kế hoạch) để làm sạch Pipeline.', 'Đưa khách hàng vào danh sách nhận bản tin giá trị định kỳ 1-2 tháng/lần để kích hoạt lại khi thời điểm chín muồi.') }
)
$Rules = @(
    'Quy tắc Khoảng cách giãn dần (Fibonacci Cadence): Chạm vào Ngày 1, Ngày 3, Ngày 7, Ngày 14, Ngày 21, Ngày 30.',
    'Nguyên tắc 100% Giá trị: Cấm gửi tin nhắn chỉ có nội dung ''Em chào anh, anh xem tới đâu rồi ạ?'' quá 1 lần trong toàn bộ chu kỳ.',
    'Tỷ lệ hồi sinh từ Break-up Message: Thường đạt 15-25% phản hồi thật (hoặc xác nhận hoãn, hoặc quay lại đàm phán) vì đánh trúng tâm lý sợ mất lịch sự của người mua.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thiết kế lịch Follow-up đa điểm chạm tránh khách hàng im lặng'
            Category = 'Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng'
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
