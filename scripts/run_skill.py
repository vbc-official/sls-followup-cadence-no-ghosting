#!/usr/bin/env python3
"""Python runner and input validator for sls-followup-cadence-no-ghosting."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "185",
  "slug": "sls-followup-cadence-no-ghosting",
  "title": "Thiết kế lịch Follow-up đa điểm chạm tránh khách hàng im lặng",
  "description": "Xây dựng quy trình và kịch bản bám đuổi khách hàng (Follow-up Cadence) sau khi gửi báo giá hoặc sau cuộc gọi tư vấn, giúp duy trì tương tác có giá trị, phát hiện sớm lý do im lặng (Ghosting) và khôi phục các cơ hội bị đóng băng.",
  "category": "Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Ngữ cảnh cơ hội hiện tại",
      "detail": "Khách đang dừng ở bước nào (sau Discovery, sau Demo, hay sau khi nhận Báo giá/Hợp đồng)."
    },
    {
      "field": "Kho tài liệu giá trị bổ sung",
      "detail": "Case study cùng ngành, bài viết phân tích xu hướng, video hướng dẫn ngắn, chính sách ưu đãi theo đợt."
    },
    {
      "field": "Kênh liên hệ khách hàng ưu tiên",
      "detail": "Zalo, Email, Điện thoại hay Messenger."
    },
    {
      "field": "Mức độ ưu tiên của Deal",
      "detail": "Giá trị hợp đồng dự kiến (ACV) để quyết định đầu tư thời gian follow-up thủ công hay tự động."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Phòng ngừa im lặng ngay từ bước trước (Pre-emptive Alignment)",
      "actions": [
        "Trước khi kết thúc buổi họp/gửi báo giá, luôn chốt sẵn ngày giờ gọi lại cụ thể trên lịch (BAMFAM - Book A Meeting From A Meeting).",
        "Hỏi trước khách hàng: 'Nếu tới ngày đó anh/chị chưa kịp xem xong, em nên nhắn qua Zalo hay email để nhắc nhẹ cho tiện ạ?'."
      ]
    },
    {
      "stepTitle": "Thiết kế lịch trình Follow-up 30 ngày gồm 6-8 điểm chạm",
      "actions": [
        "Ngày 1-3 (Nhắc nhẹ & Làm rõ): Gửi tóm tắt 3 điểm chính và hỏi xem có câu hỏi kỹ thuật nào cần giải đáp thêm cho sếp/đội ngũ không.",
        "Ngày 5-14 (Trao giá trị mới): Chia sẻ 1 Case Study tương đồng, 1 số liệu tiết kiệm chi phí hoặc đề xuất phương án triển khai thử nghiệm (Pilot) nhỏ hơn."
      ]
    },
    {
      "stepTitle": "Áp dụng chiến thuật đổi kênh và tạo đòn bẩy tích cực",
      "actions": [
        "Nếu gửi Email không phản hồi sau 2 lần, chuyển sang nhắn tin ngắn qua Zalo hoặc gọi điện vào khung giờ khác trong ngày.",
        "Thông báo khéo về lịch triển khai sắp tới hoặc thời hạn kết thúc ưu đãi (nếu có thật, tuyệt đối không tạo khan hiếm giả)."
      ]
    },
    {
      "stepTitle": "Gửi thông điệp đóng hồ sơ (Break-up Message) ở điểm chạm cuối",
      "actions": [
        "Sau 21-30 ngày không có phản hồi, gửi tin nhắn lịch sự hỏi xem dự án đã tạm hoãn hay khách đã chọn giải pháp khác để phép đóng hồ sơ tạm thời.",
        "Sử dụng câu hỏi gợi mở không áp lực (ví dụ: 'Có phải dự án này hiện chưa phải ưu tiên của bên anh/chị trong quý này không ạ?')."
      ]
    },
    {
      "stepTitle": "Chuyển sang luồng nuôi dưỡng dài hạn (Long-term Nurture)",
      "actions": [
        "Đóng trạng thái Deal thành Closed-Lost (Lý do: Ngừng phản hồi/Hoãn kế hoạch) để làm sạch Pipeline.",
        "Đưa khách hàng vào danh sách nhận bản tin giá trị định kỳ 1-2 tháng/lần để kích hoạt lại khi thời điểm chín muồi."
      ]
    }
  ],
  "rules": [
    "Quy tắc Khoảng cách giãn dần (Fibonacci Cadence): Chạm vào Ngày 1, Ngày 3, Ngày 7, Ngày 14, Ngày 21, Ngày 30.",
    "Nguyên tắc 100% Giá trị: Cấm gửi tin nhắn chỉ có nội dung 'Em chào anh, anh xem tới đâu rồi ạ?' quá 1 lần trong toàn bộ chu kỳ.",
    "Tỷ lệ hồi sinh từ Break-up Message: Thường đạt 15-25% phản hồi thật (hoặc xác nhận hoãn, hoặc quay lại đàm phán) vì đánh trúng tâm lý sợ mất lịch sự của người mua."
  ],
  "pitfalls": [
    "Quá ngại làm phiền khách hàng nên chỉ nhắn 1 lần rồi bỏ cuộc luôn, đánh mất các thương vụ chỉ vì khách quá bận.",
    "Nhắn tin liên tục mỗi ngày một câu hỏi thúc ép khiến khách hàng khó chịu và chặn liên lạc.",
    "Bịa ra các lý do giả như 'Hôm nay hết hạn khuyến mãi' lặp đi lặp lại nhiều tuần làm mất uy tín thương hiệu."
  ],
  "checklist": [
    "Lịch trình Follow-up 30 ngày chi tiết theo từng ngày và kênh liên hệ.",
    "Bộ 6 mẫu tin nhắn/email Follow-up theo nguyên tắc Value-Add (không thúc ép).",
    "Mẫu tin nhắn Break-up chuẩn giúp khách hàng thoải mái phản hồi lý do thật.",
    "Quy trình chuyển đổi Deal im lặng sang danh sách Nuôi dưỡng dài hạn trên CRM."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
