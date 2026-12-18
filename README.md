# Xác định đối tượng đóng BHXH bắt buộc theo Luật BHXH 2024

> **Nhóm chuyên môn:** Nhân sự, Lao động, Lương & BHXH 2026 | **Kho độc lập:** `vbc-official/hr-bhxh-mandatory-law2024` | **Giấy phép:** MIT

Rà soát, phân loại chính xác các nhóm đối tượng thuộc diện tham gia BHXH bắt buộc (bao gồm chủ hộ kinh doanh, người quản lý không hưởng lương, làm việc không trọn thời gian) theo Luật BHXH số 41/2024/QH15 có hiệu lực từ 01/07/2025.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Xác định đối tượng đóng BHXH bắt buộc theo Luật BHXH 2024** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Khi tiếp nhận nhân sự mới ở các vị trí đặc thù: bán thời gian (part-time), người quản lý điều hành không hưởng lương, người đang hưởng lương hưu, lao động nước ngoài.
- Khi rà soát danh sách nhân sự toàn công ty để tuân thủ các điểm mới của Luật BHXH 2024.
- Khi xây dựng chính sách đóng BHXH cho chủ hộ kinh doanh hoặc thành viên HĐQT/kiểm soát viên.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `hr-bhxh-mandatory-law2024` để thực hiện: Xác định đối tượng đóng BHXH bắt buộc theo Luật BHXH 2024."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Xác định đối tượng đóng BHXH bắt buộc theo Luật BHXH 2024."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Xác định đối tượng đóng BHXH bắt buộc theo Luật BHXH 2024."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Bảo hiểm xã hội số 41/2024/QH15 (có hiệu lực từ ngày 01/07/2025), đặc biệt Điều 2 về đối tượng tham gia BHXH bắt buộc.
- Luật Bảo hiểm y tế sửa đổi và Luật Việc làm (xác định đối tượng đóng BHYT, BHTN song hành).
- Các Nghị định hướng dẫn chi tiết thi hành Luật BHXH 2024.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Loại hợp đồng và thời hạn** | HĐLĐ không xác định thời hạn, xác định thời hạn từ đủ 01 tháng trở lên, hay thỏa thuận làm việc có trả lương và sự quản lý. |
| **Hình thức làm việc và thu nhập** | Toàn thời gian hay không trọn thời gian (part-time), mức tiền lương tính theo tháng. |
| **Chức danh và tư cách pháp lý** | Người quản lý doanh nghiệp, kiểm soát viên, chủ hộ kinh doanh có đăng ký kinh doanh, người đại diện phần vốn. |
| **Tình trạng cá nhân đặc biệt** | Quốc tịch (Việt Nam hay nước ngoài), đang hưởng lương hưu/trợ cấp BHXH hàng tháng hay không, đang đóng ở đơn vị khác hay không. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Loại hợp đồng và thời hạn": "<HĐLĐ không xác định thời hạn, xác định thời hạn >",
  "Hình thức làm việc và thu nhập": "<Toàn thời gian hay không trọn thời gian (part-ti>",
  "Chức danh và tư cách pháp lý": "<Người quản lý doanh nghiệp, kiểm soát viên, chủ >",
  "Tình trạng cá nhân đặc biệt": "<Quốc tịch (Việt Nam hay nước ngoài), đang hưởng >"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kiểm tra điều kiện cơ bản của người lao động theo HĐLĐ
  - Xác định có làm việc theo HĐLĐ xác định thời hạn từ đủ 01 tháng trở lên (hoặc thỏa thuận có nội dung việc làm, tiền lương, quản lý điều hành theo Điều 2 Luật BHXH 2024).
  - Lưu ý: Người làm việc không trọn thời gian có tiền lương trong tháng bằng hoặc cao hơn mức tiền lương làm căn cứ đóng BHXH bắt buộc thấp nhất (bằng mức tham chiếu) thuộc diện đóng BHXH bắt buộc.

### Bước 2: Rà soát nhóm người quản lý và chủ hộ kinh doanh
  - Kiểm tra người quản lý doanh nghiệp, kiểm soát viên, người đại diện phần vốn nhà nước/doanh nghiệp không hưởng tiền lương: thuộc diện tham gia BHXH bắt buộc theo Luật BHXH 2024.
  - Kiểm tra chủ hộ kinh doanh của hộ kinh doanh có đăng ký kinh doanh: thuộc diện tham gia BHXH bắt buộc theo lộ trình quy định của Chính phủ.

### Bước 3: Xác định các trường hợp ngoại lệ không phải đóng
  - Người đang hưởng lương hưu, trợ cấp BHXH hàng tháng (từ nguồn quỹ BHXH), trợ cấp hàng tháng theo quy định.
  - Người lao động nước ngoài di chuyển trong nội bộ doanh nghiệp, đã đủ tuổi nghỉ hưu theo BLLĐ, hoặc thuộc diện điều ước quốc tế có quy định khác.
  - Người giúp việc gia đình (trừ trường hợp pháp luật có quy định mở rộng riêng) hoặc người đang thử việc theo Hợp đồng thử việc riêng.

### Bước 4: Xử lý trường hợp giao kết nhiều HĐLĐ
  - Xác định HĐLĐ giao kết đầu tiên để đóng BHXH, BHTN và HĐLĐ có mức lương cao nhất để đóng BHYT.
  - Đảm bảo các HĐLĐ còn lại đều phải đóng bảo hiểm TNLĐ-BNN (0.5%) theo quy định của Luật ATVSLĐ.

### Bước 5: Lập hồ sơ báo tăng và lưu trữ căn cứ miễn đóng
  - Thực hiện báo tăng BHXH trong thời hạn quy định kể từ ngày HĐLĐ có hiệu lực.
  - Thu thập bản sao quyết định hưởng lương hưu hoặc sổ BHXH/xác nhận đang đóng ở công ty thứ nhất để làm căn cứ giải trình khi thanh tra.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Mức tiền lương làm căn cứ đóng BHXH bắt buộc thấp nhất = Mức tham chiếu (theo Luật BHXH 2024); cao nhất = 20 x Mức tham chiếu.
- Lao động không trọn thời gian (Part-time): Nếu Lương tháng >= Mức tham chiếu thì BẮT BUỘC đóng BHXH.
- NLĐ ký nhiều HĐLĐ: Đóng BHXH, BHTN theo HĐLĐ đầu tiên; đóng BHYT theo HĐLĐ cao nhất; đóng TNLĐ-BNN (0.5%) tại tất cả các HĐLĐ.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Bỏ sót không đóng BHXH cho nhân sự Part-time có thu nhập tháng đạt ngưỡng mức tham chiếu theo Luật BHXH 2024.
- [!] Không đóng BHXH cho Giám đốc/Thành viên HĐQT chuyên trách hoặc người quản lý không hưởng lương thuộc diện bắt buộc.
- [!] Không lưu giấy tờ chứng minh NLĐ đang đóng BHXH tại công ty khác khi ký HĐLĐ thứ hai, dẫn đến bị truy thu khi cơ quan BHXH kiểm tra.

### Checklist đầu ra bắt buộc
- [ ] Bảng phân loại đối tượng tham gia BHXH, BHYT, BHTN, TNLĐ-BNN cho từng nhân sự.
- [ ] Danh mục hồ sơ chứng minh miễn đóng BHXH đối với các trường hợp ngoại lệ.
- [ ] Kế hoạch báo tăng BHXH và điều chỉnh quỹ lương đóng BHXH theo Luật BHXH 2024.
- [ ] Thông báo tỷ lệ khấu trừ bảo hiểm gửi cho từng nhóm nhân sự (nhất là Part-time, người nước ngoài).

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/hr-bhxh-mandatory-law2024.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\hr-bhxh-mandatory-law2024` (Windows) hoặc `~/.gemini/config/plugins/hr-bhxh-mandatory-law2024` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/hr-bhxh-mandatory-law2024/` vào `.agents/skills/hr-bhxh-mandatory-law2024` hoặc `.claude/skills/hr-bhxh-mandatory-law2024`.

### Cấu trúc tệp trong Repository
```text
hr-bhxh-mandatory-law2024/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/hr-bhxh-mandatory-law2024/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
