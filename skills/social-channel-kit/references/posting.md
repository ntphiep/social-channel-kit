# Đăng, hẹn giờ, đọc số

## Trước khi đăng

- Người dùng đã duyệt đúng bản video, bìa và caption này. File mp4 mới hơn file nguồn dựng.
- Encode bản đăng: H.264, `yuv420p`, bt709, `-movflags +faststart`, không watermark của nền tảng khác.
- Caption: câu đầu chứa từ khoá người ta gõ tìm; TikTok, Instagram, Facebook không để URL; danh sách nguồn nằm cuối mô tả YouTube.
- Hashtag: YouTube 3, TikTok tối đa 5, Instagram tối đa 5.

## Mở trình duyệt

- `edgectl start <tên> --profile "<edge_profile>"`, dùng đường dẫn tuyệt đối cho mọi file; đường dẫn tương đối làm TikTok nhận file 0 byte `[live 15/12/2026]`.
- YouTube: mở `https://www.youtube.com/channel_switcher?authuser=<n>`, bấm đúng kênh, rồi mới vào Studio `[live 16/12/2026]`.
- Facebook: mở page, bấm "Switch to <page>". Thiếu bước này thì menu reel không có Edit reel và Insights `[live 16/12/2026]`.

## Từng nền tảng

| Nền tảng | Cách làm | Bẫy |
|---|---|---|
| YouTube | Studio, Create; Audience phải tự chọn; AI use chọn Yes khi có cảnh AI trông như thật; tag gõ từng cái rồi dấu phẩy | Studio bỏ qua click giả ở Done, Save, Publish: dùng `real_click.py` hoặc `choose_file.py` |
| YouTube | Bìa tự chọn cần tài khoản đã xác minh: Settings, Channel, Feature eligibility, Advanced là Enabled | Chưa xác minh thì hiện "One-time verification needed"; bấm nút có chữ Cancel ở cả 2 hộp |
| TikTok | `/tiktokstudio/upload`; dán caption, xoá tên file ở đầu ô, gõ hashtag bằng script; nhãn AI ở Show more | Bài hẹn giờ không sửa được: hẹn bài mới, kiểm tra, rồi mới xoá bài cũ |
| TikTok | Sửa caption hoặc bìa 1 lần mỗi ngày trong 7 ngày đầu | Sửa name và bio trên web bật CAPTCHA: người dùng làm trong app |
| Instagram | Meta Business Suite, `reels_composer/?asset_id=<page_id>`; nhãn AI bật sau khi bài lên, ở Edit | Reel đã đăng không đổi bìa trên web; caption gõ tay trong hộp Edit không lưu |
| Facebook | Cùng composer; nhãn AI bật ngay sau khi reel lên bằng `fb-ai-label.sh` | Lưu mất khoảng 10 giây, rời trang sớm thì mất thay đổi |
| Facebook | Đổi avatar hay cover | Facebook tự đăng 1 bài lên page, không tắt được |

Meta ghi reel có giọng AI nghe như thật mà thiếu nhãn thì mất đề xuất, lặp lại thì cả page bị `[CT, creators.facebook.com, 02/12/2026]`.

## Hậu kỳ mỗi video

1. Trong 15 phút đầu: mở 4 link công khai khi không đăng nhập, bật nhãn AI Instagram và Facebook, đổi bìa Facebook.
2. Trả lời comment trong 24 giờ đầu; người dùng duyệt câu trả lời.
3. Đọc số ở 48 giờ và 7 ngày, ghi vào file `metrics_file`, kèm giờ đọc và tuổi video.

| Nền tảng | Số cần ghi | Đọc ở đâu |
|---|---|---|
| YouTube | View, engaged views, Stayed to watch, average view duration, nguồn traffic, subscriber | Studio, Analytics của video; API trễ khoảng 2 ngày |
| TikTok | View, average watch time, nguồn traffic, follower | TikTok Studio; Display API không trả thời gian xem |
| Instagram | View, người xem, tỉ lệ chưa follow, share, save, follow | Insights; số view gộp cả view Facebook |
| Facebook | View, người xem, average watch time, phần trăm đã xem | View Insights khi đứng ở page |
