# Windows Batch Tools

Bộ công cụ `.bat` tiện ích cho Windows.

## `Enter-BIOS.bat`
Tự động kiểm tra:
- Quyền **Administrator**
- Phiên bản **Windows** (Windows 7 vs Windows 8/8.1/10/11)
- Chuẩn khởi động **UEFI (GPT)** hay **Legacy BIOS (MBR)**

### Cách hoạt động
- **Windows 8 / 8.1 / 10 / 11 + UEFI (GPT):** Tự động chạy `shutdown /r /fw /t 0` để khởi động lại vào thẳng màn hình UEFI/BIOS.
- **Windows 7 hoặc Legacy BIOS (MBR):** Thông báo rõ lý do không hỗ trợ `/fw` và hỏi người dùng có muốn khởi động lại ngay để bấm phím cứng (`Del`, `F2`, `F10`, `F12`) hay không.

### Cách sử dụng
Chuột phải vào `Enter-BIOS.bat` $\rightarrow$ chọn **Run as administrator**.
