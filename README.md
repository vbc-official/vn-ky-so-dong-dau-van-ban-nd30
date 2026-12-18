# Quy chuẩn Ký số Tổ chức, Vị trí Hiển thị Chữ ký số và Con dấu trên Văn bản Điện tử NĐ 30/2020/NĐ-CP

> **Nhóm chuyên môn:** Văn bản Hành chính NĐ 30/2020, Hợp đồng & Thủ tục Hành chính | **Kho độc lập:** `vbc-official/vn-ky-so-dong-dau-van-ban-nd30` | **Giấy phép:** MIT

Hướng dẫn chi tiết kỹ thuật ký số của người có thẩm quyền và ký số của cơ quan/tổ chức lên văn bản PDF theo đúng vị trí, kích thước, màu sắc quy định tại Phụ lục I Nghị định 30/2020/NĐ-CP.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Quy chuẩn Ký số Tổ chức, Vị trí Hiển thị Chữ ký số và Con dấu trên Văn bản Điện tử NĐ 30/2020/NĐ-CP** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 2 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 2 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 2 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Ban hành văn bản điện tử, quyết định, công văn, hợp đồng PDF ký bằng USB Token gửi đối tác hoặc cơ quan nhà nước.
- Cần cấu hình đúng vị trí hiển thị chữ ký số cá nhân và hình ảnh con dấu đỏ điện tử.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `vn-ky-so-dong-dau-van-ban-nd30` để thực hiện: Quy chuẩn Ký số Tổ chức, Vị trí Hiển thị Chữ ký số và Con dấu trên Văn bản Điện tử NĐ 30/2020/NĐ-CP."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Quy chuẩn Ký số Tổ chức, Vị trí Hiển thị Chữ ký số và Con dấu trên Văn bản Điện tử NĐ 30/2020/NĐ-CP."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Quy chuẩn Ký số Tổ chức, Vị trí Hiển thị Chữ ký số và Con dấu trên Văn bản Điện tử NĐ 30/2020/NĐ-CP."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Nghị định 30/2020/NĐ-CP (Điều 13 và Phụ lục I về chữ ký số trên văn bản điện tử).
- Luật Giao dịch điện tử số 20/2023/QH15.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Tệp văn bản PDF gốc** | File PDF xuất từ bản Word chuẩn A4 NĐ 30/2020 (để trống vùng ký không chèn ảnh chữ ký giả). |
| **Chứng thư số hợp lệ** | USB Token cá nhân người có thẩm quyền và USB Token của tổ chức còn hiệu lực. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Tệp văn bản PDF gốc": "<File PDF xuất từ bản Word chuẩn A4 NĐ 30/2020 (đ>",
  "Chứng thư số hợp lệ": "<USB Token cá nhân người có thẩm quyền và USB Tok>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kiểm tra file PDF trước khi ký số
  - Đảm bảo file PDF đã căn lề A4 chuẩn, Times New Roman 13-14 chữ đen, ẩn số trang 1.
  - Chừa khoảng trống thích hợp tại mục Quyền hạn, chức vụ người ký ở cuối văn bản.

### Bước 2: Thực hiện ký số theo đúng thứ tự 2 bước NĐ 30/2020
  - Bước 1 (Người có thẩm quyền ký): Hình ảnh chữ ký viết tay màu xanh, đặt ngay giữa khoảng trống dưới chức vụ người ký.
  - Bước 2 (Văn thư/Tổ chức đóng dấu số): Hình ảnh con dấu màu đỏ kích thước bằng dấu thật, trùm lên khoảng 1/3 chữ ký về phía bên trái, kèm thông tin tên cơ quan và thời gian ký (Times New Roman màu đỏ hoặc đen theo cấu hình chuẩn).

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Thứ tự bắt buộc: Người có thẩm quyền ký số trước -> Cơ quan/tổ chức ký số phát hành sau.
- Con dấu số trùm lên khoảng 1/3 chữ ký về phía bên trái; tuyệt đối không sửa nội dung PDF sau khi ký.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Đóng dấu số tổ chức trước rồi mới ký số người đại diện, hoặc đặt dấu lệch hoàn toàn khỏi chữ ký.
- [!] Nén hoặc chỉnh sửa file PDF sau khi ký làm mất hiệu lực xác thực chữ ký số.

### Checklist đầu ra bắt buộc
- [ ] File PDF giữ nguyên trạng thái chữ ký số hợp lệ (Valid Signature)
- [ ] Vị trí chữ ký xanh và dấu đỏ đúng chuẩn Phụ lục I Nghị định 30/2020/NĐ-CP

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/vn-ky-so-dong-dau-van-ban-nd30.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\vn-ky-so-dong-dau-van-ban-nd30` (Windows) hoặc `~/.gemini/config/plugins/vn-ky-so-dong-dau-van-ban-nd30` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/vn-ky-so-dong-dau-van-ban-nd30/` vào `.agents/skills/vn-ky-so-dong-dau-van-ban-nd30` hoặc `.claude/skills/vn-ky-so-dong-dau-van-ban-nd30`.

### Cấu trúc tệp trong Repository
```text
vn-ky-so-dong-dau-van-ban-nd30/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/vn-ky-so-dong-dau-van-ban-nd30/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
