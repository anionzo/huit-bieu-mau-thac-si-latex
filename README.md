# Biểu mẫu đề án thạc sĩ HUIT bằng LaTeX

Các biểu mẫu đề án thạc sĩ (BM_ThS/xx/SĐH) dựng lại bằng LaTeX theo bản Word của Phòng Quản lý Sau đại học, Trường Đại học Công Thương TP. Hồ Chí Minh (HUIT). Điền thông tin một lần, build ra đủ 5 biểu mẫu PDF.

Đây là bộ mẫu do học viên tự dựng, không phải tài liệu chính thức của Trường. Trước khi nộp, đối chiếu với biểu mẫu Word mới nhất của Phòng Sau đại học.

| File | Biểu mẫu |
|---|---|
| `bmths-10-phieu-dang-ky-bao-ve-de-an.tex` | BM 10: Phiếu đăng ký bảo vệ đề án thạc sĩ |
| `bmths-11-thong-tin-de-an.tex` | BM 11: Thông tin về đề án thạc sĩ |
| `bmths-12-ly-lich-khoa-hoc.tex` | BM 12: Lý lịch khoa học của học viên |
| `bmths-13-xac-nhan-chinh-sua-de-an.tex` | BM 13: Bản xác nhận chỉnh sửa đề án thạc sĩ |
| `bmths-50-nhan-xet-de-an-nhd.tex` | BM 50: Bản nhận xét đề án (người hướng dẫn) |

## Cài đặt (Windows)
- MiKTeX (XeLaTeX, latexmk): `winget install MiKTeX.MiKTeX`
- Strawberry Perl (latexmk cần): `winget install StrawberryPerl.StrawberryPerl`
- Phông Times New Roman (có sẵn trên Windows)

## Dùng
1. Lấy mã về: bấm **Use this template** trên GitHub, hoặc `git clone`.
2. Tạo file thông tin của bạn từ file mẫu:
   ```powershell
   Copy-Item thongtin.mau.tex thongtin.tex
   ```
3. Mở `thongtin.tex`, điền vào giữa `{}`. Ô nào để trống thì biểu mẫu in dòng chấm như bản gốc (in ra rồi viết tay). Các bảng (quá trình công tác, đề tài, công trình, góp ý chỉnh sửa) điền theo dòng mẫu ghi ở chú thích ngay trên mỗi macro.
4. Build: `.\build.ps1` → `build\*.pdf` (mỗi biểu mẫu một PDF). `.\build.ps1 -Watch` build lại khi lưu, `.\build.ps1 -Clean` xoá file tạm.

Chưa có `thongtin.tex` thì biểu mẫu dùng `thongtin.mau.tex` và in toàn dòng chấm (bản trắng để viết tay).

**Thông tin cá nhân không bị đẩy lên git:** `thongtin.tex` và thư mục ảnh `anh/` nằm trong `.gitignore`. Đừng điền thông tin thật vào `thongtin.mau.tex`.

## Nhờ trợ lý AI điền
Mở thư mục này bằng Claude Code (hoặc agent khác đọc `AGENTS.md`) và nói "điền biểu mẫu cho tôi". Agent sẽ hỏi bạn từng nhóm thông tin, ghi vào `thongtin.tex` và build. Hướng dẫn cho agent ở `CLAUDE.md` / `AGENTS.md`.

## Cấu trúc
```
style/bieumau.sty      định dạng chung: lề, phông 13pt, quốc hiệu, dòng chấm, chữ ký
thongtin.mau.tex       file thông tin mẫu (trống), chép thành thongtin.tex để điền
thongtin.tex           thông tin của bạn (tự tạo, không commit)
noidung/               nội dung từng biểu mẫu
bmths-*.tex            file build cho từng biểu mẫu
AGENTS.md, CLAUDE.md   hướng dẫn cho trợ lý AI điền biểu mẫu
```
