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
- Facebook, trước khi đọc tiêu chí kiếm tiền hay bấm nút: cookie `i_user` phải bằng ID của page. Không có `i_user` là đang ở profile cá nhân, và cùng một URL hiện tiêu chí của profile `[live 17/12/2026]`.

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
| Hẹn giờ | Studio: mở Lên lịch, `fill` ô giờ rồi Enter, đọc lại giá trị trước khi bấm; Meta: bước Share, Schedule, gõ ngày `dd/mm/yyyy`, giờ, phút cho từng nền tảng | Bấm chuột rồi gõ vào ô giờ của Studio không ăn, giờ vẫn 00:00; Meta ghi múi giờ Asia/Jakarta, cùng UTC+7 `[live 29/12/2026]` |
| Mọi nền tảng | File trên 50 MB: `edgectl ab upload` vào `input[type=file]`; ab đi theo tab hiện tại, chọn tab bằng `ab tab t<n>`. Input chỉ hiện khi bấm (Meta): bật `Page.setInterceptFileChooserDialog` rồi gửi `DOM.setFileInputFiles` với `backendNodeId` của sự kiện `Page.fileChooserOpened` | Playwright `set_input_files` với file 44 MB treo rồi làm clone chết `[live 27/12/2026]` |
| Meta Business Suite | Composer mở theo `asset_id` trong URL; sai id thì ô Post to hiện page khác. Bước Share bật sẵn Auto-generated captions: phim có chữ in thì bỏ tick | Trang `facebook.com` không có `[role=main]` chứa caption reel: đọc lại caption và nhãn AI bằng cách mở lại Edit reel `[live 27/12/2026]` |

Meta ghi reel có giọng AI nghe như thật mà thiếu nhãn thì mất đề xuất, lặp lại thì cả page bị `[CT, creators.facebook.com, 02/12/2026]`.

## Video dài YouTube

1. Dùng script Playwright nối vào `edgectl cdp`, cửa sổ 1400 x 1000. Nút trong hộp upload nhận click của locator `[live 17/12/2026]`.
2. Tải file, điền tiêu đề, mô tả, audience, AI use, tag. Giọng đọc AI nghe như thật thì chọn Yes.
3. Thumbnail: nút Thử nghiệm mở hộp chọn giữa "Hình thu nhỏ thích ứng" và "Thử nghiệm A/B"; Thử nghiệm A/B có 3 chế độ, "Tiêu đề và hình thu nhỏ" ghép cặp tiêu đề với hình, ảnh nạp thẳng vào 3 `input[type=file][accept*=image]` cuối của hộp `[live 27/12/2026]`. Dừng thử nghiệm giữa chừng thì mở menu của hình, Xem báo cáo thử nghiệm, Chọn hình này, Dừng `[live 18/12/2026]`. A/B Testing, tối đa 3 hình. Video còn riêng tư hay đang hẹn giờ thì Studio ghi "Not eligible"; đọc lại sau khi công khai `[CT, support.google.com/youtube/answer/16391400]`.
4. Phụ đề: tải file `.srt` có mốc giờ chỉ khi phim không có chữ in sẵn; có chữ in mà thêm track CC thì người xem bật CC thấy 2 dòng chữ đè nhau `[live 20/12/2026]`.
5. Màn hình kết thúc: Studio chỉ cho đặt thành phần trong khung từ 2% tới 97,5% chiều ngang và từ 12,9% tới 84,5% chiều dọc; trên khung 1920 x 1080, nút đăng ký không lên cao hơn y 139 `[live 18/12/2026]`. Ô trống chừa trong video phải nằm trong khung đó. Chọn mẫu 1 video và 1 nút đăng ký hoặc "Lấy màn hình kết thúc của video gần đây nhất" (lấy vị trí nhưng ô video về cỡ mặc định 155 x 87 trên preview 480 x 270, phải kéo tay nắm góc để đổi cỡ; nút đăng ký bị hút về y 141 hoặc 157 trên khung 1080) `[live 27/12/2026]`, gõ giờ bắt đầu của từng thành phần, kéo tới ô trống đã chừa, tua tới cảnh cuối để xem có che chữ không. Ô giờ ghi phút:giây:khung hình.
6. Chờ kiểm tra bản quyền xong, chọn Schedule, gõ ngày và giờ, đọc lại câu xác nhận.
7. Sau khi công khai: ghim comment, gắn Related video từ các Short; link công khai trả 200 thì mới gắn được.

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
