# Hướng dẫn cho agent: điền biểu mẫu đề án thạc sĩ HUIT

Repo này là bộ biểu mẫu LaTeX (BM 10, 11, 12, 13, 50) của Phòng Sau đại học HUIT. Người dùng là học viên muốn điền và in biểu mẫu của họ. Mọi biểu mẫu đọc thông tin từ một file: `thongtin.tex`.

## Quy tắc bắt buộc
- **Thông tin cá nhân chỉ ghi vào `thongtin.tex`.** File này nằm trong `.gitignore`. Không bao giờ ghi thông tin thật vào `thongtin.mau.tex`, `README.md`, `noidung/`, `style/` hay bất kỳ file nào được git theo dõi.
- Không `git add -f thongtin.tex`, không commit/push thông tin cá nhân, không gỡ `thongtin.tex` khỏi `.gitignore`.
- **Không bịa.** Chỉ điền điều người dùng nói. Không biết thì để trống `{}` (biểu mẫu in dòng chấm để viết tay). Không tự viết tóm tắt kết quả, ứng dụng, hướng tiếp theo; nếu người dùng nhờ soạn thì soạn nháp từ tài liệu họ đưa, đưa họ duyệt rồi mới ghi.
- Mục nhận xét của người hướng dẫn (BM 50, macro `\NX...`) do người hướng dẫn viết; chỉ điền khi người dùng đưa nguyên văn.
- Không sửa `noidung/`, `style/`, `bmths-*.tex` trừ khi người dùng yêu cầu rõ (vd. biểu mẫu Word của Trường đổi).

## Quy trình khi người dùng nhờ điền
1. Nếu chưa có `thongtin.tex`: chép `thongtin.mau.tex` thành `thongtin.tex`. Nếu đã có thì đọc để biết ô nào còn trống, không ghi đè ô đã điền khi chưa hỏi.
2. Hỏi người dùng biểu mẫu nào cần in, rồi hỏi **theo nhóm**, mỗi lần một nhóm, chỉ những ô biểu mẫu đó dùng:
   - Học viên: họ tên, giới tính, ngày sinh, nơi sinh, mã số học viên, ngành, mã ngành, khóa, ngày nhập học, số tín chỉ tích lũy.
   - Ngoại ngữ (BM 10): văn bằng/chứng chỉ, nơi cấp, ngày cấp.
   - Đề tài: số và ngày quyết định giao đề tài, tên đề tài tiếng Việt và tiếng Anh, người hướng dẫn (học hàm, học vị, họ tên, cơ quan), có một hay hai người hướng dẫn.
   - Thông tin đề án (BM 11): thay đổi đề tài/gia hạn/người hướng dẫn, tóm tắt kết quả, khả năng ứng dụng, hướng tiếp theo, công trình liên quan.
   - Lý lịch khoa học (BM 12): dân tộc, quốc tịch, đơn vị công tác, địa chỉ, hộ khẩu, điện thoại, email, ảnh 3x4 (đặt trong `anh/`), quá trình học đại học/thạc sĩ, quá trình công tác, đề tài, công trình công bố.
   - Xác nhận chỉnh sửa (BM 13): ngày hội đồng, các góp ý và nội dung đã sửa kèm trang.
   - Ngày ký (nếu muốn in sẵn).
   Nói rõ ô nào được để trống để viết tay sau.
3. Ghi vào `thongtin.tex`:
   - Thoát ký tự đặc biệt LaTeX: `\%`, `\&`, `\#`, `\_`; ngoặc kép dùng ``` ``…'' ``` hoặc “…”.
   - Ô nhiều đoạn: ngắt bằng `\par`.
   - Có một người hướng dẫn: bỏ dấu `%` trước `\motnhdtrue`.
   - Bảng: theo dòng mẫu ở chú thích trên macro, mỗi dòng kết thúc `\\\hline`, ví dụ `\newcommand{\BangCongTac}{03/2025 -- nay & Tên cơ quan & Chức vụ \\\hline}`.
4. Build: `.\build.ps1` (Windows PowerShell). Đạt khi exit 0 và không có dòng lỗi màu vàng. PDF ở `build\`.
5. Kiểm bằng mắt nếu có công cụ (vd. `pdftoppm -r 60 -png build\bmths-12-ly-lich-khoa-hoc.pdf tmp`): chữ không tràn ô, không còn dòng chấm ở ô đã điền.
6. Báo lại người dùng: biểu mẫu nào đã build, ô nào còn trống. Khi tóm tắt, không chép lại số điện thoại, email, địa chỉ ra ngoài cuộc trò chuyện hay vào file nào khác.
