#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
