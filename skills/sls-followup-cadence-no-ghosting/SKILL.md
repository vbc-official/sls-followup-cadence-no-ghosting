---
name: sls-followup-cadence-no-ghosting
description: >-
  Kích hoạt khi: Khách hàng hứa 'để xem lại báo giá rồi phản hồi' nhưng sau đó im lặng hoàn toàn, không nghe máy hoặc xem tin nhắn không trả lời. Xây dựng quy trình và kịch bản bám đuổi khách hàng (Follow-up Cadence) sau khi gửi báo giá hoặc sau cuộc gọi tư vấn, giúp duy trì tương tác có giá trị, phát hiện sớm lý do im lặng (Ghosting) và khôi phục các cơ hội bị đóng băng. Đầu ra: Lịch trình Follow-up 30 ngày chi tiết theo từng ngày và kênh liên hệ.
---

# Thiết kế lịch Follow-up đa điểm chạm tránh khách hàng im lặng

> **Nhóm chuyên môn:** Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng | **Repository:** `vbc-official/sls-followup-cadence-no-ghosting`

## 1. Khi nào kích hoạt
- Khách hàng hứa 'để xem lại báo giá rồi phản hồi' nhưng sau đó im lặng hoàn toàn, không nghe máy hoặc xem tin nhắn không trả lời.
- Nhân viên Sales chỉ biết nhắn các câu nhàm chán như 'Anh/chị xem báo giá chưa ạ?' gây phiền phức cho khách.
- Cần một lịch trình chuẩn để biết khi nào nên tiếp tục bám đuổi và khi nào nên gửi tin nhắn đóng hồ sơ (Break-up Message).

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Nguyên tắc Value-Add Follow-up: Mỗi lần chạm đều phải mang lại thông tin hữu ích mới (case study, góc nhìn ngành, giải pháp thay thế) thay vì đòi hỏi câu trả lời.
- Kỹ thuật Break-up Email / Permission-based Closing (Chris Voss / Sandler): Trao quyền nói 'Không' để khách hàng cảm thấy an toàn và phản hồi thật.
- Quy tắc quản trị thời gian bán hàng: Không bỏ dở giữa chừng trước điểm chạm thứ 5, nhưng cũng không bám đuổi vô thời hạn gây loãng Pipeline.

## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Ngữ cảnh cơ hội hiện tại** | Khách đang dừng ở bước nào (sau Discovery, sau Demo, hay sau khi nhận Báo giá/Hợp đồng). |
| **Kho tài liệu giá trị bổ sung** | Case study cùng ngành, bài viết phân tích xu hướng, video hướng dẫn ngắn, chính sách ưu đãi theo đợt. |
| **Kênh liên hệ khách hàng ưu tiên** | Zalo, Email, Điện thoại hay Messenger. |
| **Mức độ ưu tiên của Deal** | Giá trị hợp đồng dự kiến (ACV) để quyết định đầu tư thời gian follow-up thủ công hay tự động. |

## 4. Quy trình thực hiện từng bước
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

## 5. Công thức & Quy tắc kiểm soát
- Quy tắc Khoảng cách giãn dần (Fibonacci Cadence): Chạm vào Ngày 1, Ngày 3, Ngày 7, Ngày 14, Ngày 21, Ngày 30.
- Nguyên tắc 100% Giá trị: Cấm gửi tin nhắn chỉ có nội dung 'Em chào anh, anh xem tới đâu rồi ạ?' quá 1 lần trong toàn bộ chu kỳ.
- Tỷ lệ hồi sinh từ Break-up Message: Thường đạt 15-25% phản hồi thật (hoặc xác nhận hoãn, hoặc quay lại đàm phán) vì đánh trúng tâm lý sợ mất lịch sự của người mua.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Quá ngại làm phiền khách hàng nên chỉ nhắn 1 lần rồi bỏ cuộc luôn, đánh mất các thương vụ chỉ vì khách quá bận.
- [!] Nhắn tin liên tục mỗi ngày một câu hỏi thúc ép khiến khách hàng khó chịu và chặn liên lạc.
- [!] Bịa ra các lý do giả như 'Hôm nay hết hạn khuyến mãi' lặp đi lặp lại nhiều tuần làm mất uy tín thương hiệu.

### Checklist đầu ra bắt buộc
- [ ] Lịch trình Follow-up 30 ngày chi tiết theo từng ngày và kênh liên hệ.
- [ ] Bộ 6 mẫu tin nhắn/email Follow-up theo nguyên tắc Value-Add (không thúc ép).
- [ ] Mẫu tin nhắn Break-up chuẩn giúp khách hàng thoải mái phản hồi lý do thật.
- [ ] Quy trình chuyển đổi Deal im lặng sang danh sách Nuôi dưỡng dài hạn trên CRM.
