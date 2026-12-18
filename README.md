# Thiết kế lịch Follow-up đa điểm chạm tránh khách hàng im lặng

> **Nhóm chuyên môn:** Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng | **Kho độc lập:** `vbc-official/sls-followup-cadence-no-ghosting` | **Giấy phép:** MIT

Xây dựng quy trình và kịch bản bám đuổi khách hàng (Follow-up Cadence) sau khi gửi báo giá hoặc sau cuộc gọi tư vấn, giúp duy trì tương tác có giá trị, phát hiện sớm lý do im lặng (Ghosting) và khôi phục các cơ hội bị đóng băng.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Thiết kế lịch Follow-up đa điểm chạm tránh khách hàng im lặng** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Khách hàng hứa 'để xem lại báo giá rồi phản hồi' nhưng sau đó im lặng hoàn toàn, không nghe máy hoặc xem tin nhắn không trả lời.
- Nhân viên Sales chỉ biết nhắn các câu nhàm chán như 'Anh/chị xem báo giá chưa ạ?' gây phiền phức cho khách.
- Cần một lịch trình chuẩn để biết khi nào nên tiếp tục bám đuổi và khi nào nên gửi tin nhắn đóng hồ sơ (Break-up Message).

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `sls-followup-cadence-no-ghosting` để thực hiện: Thiết kế lịch Follow-up đa điểm chạm tránh khách hàng im lặng."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Thiết kế lịch Follow-up đa điểm chạm tránh khách hàng im lặng."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Thiết kế lịch Follow-up đa điểm chạm tránh khách hàng im lặng."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Nguyên tắc Value-Add Follow-up: Mỗi lần chạm đều phải mang lại thông tin hữu ích mới (case study, góc nhìn ngành, giải pháp thay thế) thay vì đòi hỏi câu trả lời.
- Kỹ thuật Break-up Email / Permission-based Closing (Chris Voss / Sandler): Trao quyền nói 'Không' để khách hàng cảm thấy an toàn và phản hồi thật.
- Quy tắc quản trị thời gian bán hàng: Không bỏ dở giữa chừng trước điểm chạm thứ 5, nhưng cũng không bám đuổi vô thời hạn gây loãng Pipeline.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Ngữ cảnh cơ hội hiện tại** | Khách đang dừng ở bước nào (sau Discovery, sau Demo, hay sau khi nhận Báo giá/Hợp đồng). |
| **Kho tài liệu giá trị bổ sung** | Case study cùng ngành, bài viết phân tích xu hướng, video hướng dẫn ngắn, chính sách ưu đãi theo đợt. |
| **Kênh liên hệ khách hàng ưu tiên** | Zalo, Email, Điện thoại hay Messenger. |
| **Mức độ ưu tiên của Deal** | Giá trị hợp đồng dự kiến (ACV) để quyết định đầu tư thời gian follow-up thủ công hay tự động. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Ngữ cảnh cơ hội hiện tại": "<Khách đang dừng ở bước nào (sau Discovery, sau D>",
  "Kho tài liệu giá trị bổ sung": "<Case study cùng ngành, bài viết phân tích xu hướ>",
  "Kênh liên hệ khách hàng ưu tiên": "<Zalo, Email, Điện thoại hay Messenger.>",
  "Mức độ ưu tiên của Deal": "<Giá trị hợp đồng dự kiến (ACV) để quyết định đầu>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Phòng ngừa im lặng ngay từ bước trước (Pre-emptive Alignment)
  - Trước khi kết thúc buổi họp/gửi báo giá, luôn chốt sẵn ngày giờ gọi lại cụ thể trên lịch (BAMFAM - Book A Meeting From A Meeting).
  - Hỏi trước khách hàng: 'Nếu tới ngày đó anh/chị chưa kịp xem xong, em nên nhắn qua Zalo hay email để nhắc nhẹ cho tiện ạ?'.

### Bước 2: Thiết kế lịch trình Follow-up 30 ngày gồm 6-8 điểm chạm
  - Ngày 1-3 (Nhắc nhẹ & Làm rõ): Gửi tóm tắt 3 điểm chính và hỏi xem có câu hỏi kỹ thuật nào cần giải đáp thêm cho sếp/đội ngũ không.
  - Ngày 5-14 (Trao giá trị mới): Chia sẻ 1 Case Study tương đồng, 1 số liệu tiết kiệm chi phí hoặc đề xuất phương án triển khai thử nghiệm (Pilot) nhỏ hơn.

### Bước 3: Áp dụng chiến thuật đổi kênh và tạo đòn bẩy tích cực
  - Nếu gửi Email không phản hồi sau 2 lần, chuyển sang nhắn tin ngắn qua Zalo hoặc gọi điện vào khung giờ khác trong ngày.
  - Thông báo khéo về lịch triển khai sắp tới hoặc thời hạn kết thúc ưu đãi (nếu có thật, tuyệt đối không tạo khan hiếm giả).

### Bước 4: Gửi thông điệp đóng hồ sơ (Break-up Message) ở điểm chạm cuối
  - Sau 21-30 ngày không có phản hồi, gửi tin nhắn lịch sự hỏi xem dự án đã tạm hoãn hay khách đã chọn giải pháp khác để phép đóng hồ sơ tạm thời.
  - Sử dụng câu hỏi gợi mở không áp lực (ví dụ: 'Có phải dự án này hiện chưa phải ưu tiên của bên anh/chị trong quý này không ạ?').

### Bước 5: Chuyển sang luồng nuôi dưỡng dài hạn (Long-term Nurture)
  - Đóng trạng thái Deal thành Closed-Lost (Lý do: Ngừng phản hồi/Hoãn kế hoạch) để làm sạch Pipeline.
  - Đưa khách hàng vào danh sách nhận bản tin giá trị định kỳ 1-2 tháng/lần để kích hoạt lại khi thời điểm chín muồi.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Quy tắc Khoảng cách giãn dần (Fibonacci Cadence): Chạm vào Ngày 1, Ngày 3, Ngày 7, Ngày 14, Ngày 21, Ngày 30.
- Nguyên tắc 100% Giá trị: Cấm gửi tin nhắn chỉ có nội dung 'Em chào anh, anh xem tới đâu rồi ạ?' quá 1 lần trong toàn bộ chu kỳ.
- Tỷ lệ hồi sinh từ Break-up Message: Thường đạt 15-25% phản hồi thật (hoặc xác nhận hoãn, hoặc quay lại đàm phán) vì đánh trúng tâm lý sợ mất lịch sự của người mua.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Quá ngại làm phiền khách hàng nên chỉ nhắn 1 lần rồi bỏ cuộc luôn, đánh mất các thương vụ chỉ vì khách quá bận.
- [!] Nhắn tin liên tục mỗi ngày một câu hỏi thúc ép khiến khách hàng khó chịu và chặn liên lạc.
- [!] Bịa ra các lý do giả như 'Hôm nay hết hạn khuyến mãi' lặp đi lặp lại nhiều tuần làm mất uy tín thương hiệu.

### Checklist đầu ra bắt buộc
- [ ] Lịch trình Follow-up 30 ngày chi tiết theo từng ngày và kênh liên hệ.
- [ ] Bộ 6 mẫu tin nhắn/email Follow-up theo nguyên tắc Value-Add (không thúc ép).
- [ ] Mẫu tin nhắn Break-up chuẩn giúp khách hàng thoải mái phản hồi lý do thật.
- [ ] Quy trình chuyển đổi Deal im lặng sang danh sách Nuôi dưỡng dài hạn trên CRM.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/sls-followup-cadence-no-ghosting.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\sls-followup-cadence-no-ghosting` (Windows) hoặc `~/.gemini/config/plugins/sls-followup-cadence-no-ghosting` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/sls-followup-cadence-no-ghosting/` vào `.agents/skills/sls-followup-cadence-no-ghosting` hoặc `.claude/skills/sls-followup-cadence-no-ghosting`.

### Cấu trúc tệp trong Repository
```text
sls-followup-cadence-no-ghosting/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/sls-followup-cadence-no-ghosting/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
