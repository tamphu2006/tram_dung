# Trạm dừng 🌼

Sổ tay "second brain" của riêng bạn: lịch tuần/tháng, nhật ký biết ơn, ảnh mỗi tuần, thư mục ghi chú và tệp, góc thở 1 phút.
Trang chạy trên **GitHub Pages**, dữ liệu lưu trên **Supabase**. Cả hai đều miễn phí và không phụ thuộc vào Claude.

## Các file

| File | Là gì |
|---|---|
| `index.html` | Toàn bộ trang web |
| `cover.jpg` | Ảnh bìa (thay bằng ảnh khác cùng tên nếu muốn) |
| `config.js` | Nơi điền địa chỉ Supabase của bạn |
| `supabase.sql` | Lệnh tạo bảng dữ liệu, kho ảnh và quyền riêng tư |

---

## Bước 1 — Tạo Supabase (khoảng 5 phút)

1. Vào https://supabase.com, đăng ký bằng tài khoản GitHub.
2. Bấm **New project**. Đặt tên `tram-dung`, tạo một mật khẩu database (lưu lại), chọn **Region: Southeast Asia (Singapore)**, rồi bấm **Create**. Đợi khoảng 1–2 phút.
3. Ở menu trái chọn **SQL Editor**, bấm **New query**, dán toàn bộ nội dung file `supabase.sql`, rồi bấm **Run**. Thấy chữ *Success* là xong.
4. Vào **Project Settings → API** (hoặc **Data API**), copy 2 thứ:
   - **Project URL**, có dạng `https://abcdxyz.supabase.co`
   - **anon public key**, một chuỗi dài bắt đầu bằng `eyJ...`
5. Mở file `config.js` và dán 2 giá trị đó vào giữa dấu ngoặc kép.

> Anon key được phép để công khai. Dữ liệu vẫn an toàn nhờ quy tắc trong `supabase.sql`: mỗi tài khoản chỉ đọc và ghi được dữ liệu của chính mình.

## Bước 2 — Đưa lên GitHub Pages

1. Vào https://github.com/new, đặt tên repo `tram-dung`, chọn **Public** (GitHub Pages miễn phí yêu cầu repo công khai), rồi bấm **Create repository**.
2. Bấm **uploading an existing file** và kéo cả 5 file vào: `index.html`, `cover.jpg`, `config.js`, `supabase.sql`, `README.md`. Bấm **Commit changes**.
3. Vào **Settings → Pages**. Ở mục *Source* chọn **Deploy from a branch**, Branch chọn **main** / **(root)**, rồi bấm **Save**.
4. Đợi khoảng 1 phút. Trang của bạn sẽ ở: **https://tamphu2006.github.io/tram-dung/**

> Repo công khai nghĩa là ai cũng xem được *code*, nhưng **không** xem được nhật ký của bạn. Nhật ký nằm trong Supabase và được khoá theo tài khoản.

## Bước 3 — Tạo tài khoản và khoá cửa

1. Trong Supabase, vào **Authentication → URL Configuration**, đặt **Site URL** là `https://tamphu2006.github.io/tram-dung/` rồi bấm Save. Bước này để link xác nhận trong email trỏ đúng về trang của bạn.
2. Mở trang của bạn, bấm **Tạo tài khoản** bằng email và mật khẩu, mở email để xác nhận, rồi quay lại **Đăng nhập**.
3. **Quan trọng:** sau khi đã có tài khoản, vào **Authentication → Sign In / Providers** (có thể nằm trong **Settings**) và **tắt "Allow new users to sign up"**. Từ giờ không ai tạo thêm tài khoản trên trang của bạn được nữa.

## Dùng trên điện thoại

Mở link trong Safari hoặc Chrome, bấm **Chia sẻ → Thêm vào Màn hình chính**. Trang sẽ có biểu tượng như một app.

---

## Những điều nên biết

- **Gói miễn phí của Supabase:** cơ sở dữ liệu 500 MB và kho tệp 1 GB, dư cho nhật ký cá nhân. Ảnh được tự thu nhỏ trước khi tải lên. Mỗi tệp tối đa 50 MB.
- **Tạm ngủ khi bỏ lâu:** project miễn phí sẽ **bị tạm dừng nếu không ai dùng trong 1 tuần**. Supabase gửi email báo trước. Dữ liệu không mất: vào supabase.com, mở project, bấm **Restore** là chạy lại. Nếu bạn mở trang vài ngày một lần thì sẽ không bị dừng.
- **Sao lưu:** cuối trang có nút **Tải bản sao lưu**. Nút này tải về 1 file `.json` (để nhập lại) và 1 file `.md` (đọc như sổ). Nên bấm mỗi tháng một lần; trang sẽ nhắc nếu quá 30 ngày chưa sao lưu. Ảnh và tệp gốc nằm trong Supabase Storage, nên giữ thêm bản trên điện thoại hoặc Drive.
- **Nhập lại:** nút **Nhập lại** đọc file `.json` và gộp vào dữ liệu hiện có.
- **Chưa điền `config.js`?** Trang vẫn chạy, nhưng chỉ lưu trong trình duyệt đó (có dải vàng báo).

## Đổi giao diện

- Ảnh bìa: thay `cover.jpg`.
- Tên thư mục mặc định, câu quote, tâm trạng: tìm `FOLD0`, `QUOTES`, `MOODS` trong `index.html`.
- Màu: các biến `--sage`, `--butter`, `--pink`, `--lav`, `--sky`, `--mint` ở đầu `index.html`.
# tram_dung
# tram_dung
