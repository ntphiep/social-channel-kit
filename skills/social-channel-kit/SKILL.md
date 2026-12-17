---
name: social-channel-kit
description: >
  Đăng video và xây kênh trên YouTube, TikTok, Instagram, Facebook: đăng và hẹn giờ 4 nền tảng, đổi bìa,
  banner, nhãn AI, đọc số 48 giờ và 7 ngày, tìm nguyên nhân 0 view, xây thương hiệu, chuẩn bị trả lời comment,
  đăng post và quảng cáo. Có script kiểm tra trang chính thức nào vừa đổi. Dùng khi người dùng nói "đăng video",
  "hẹn giờ đăng", "đổi bìa", "đổi banner", "nhãn AI", "0 view", "đọc số", "xây kênh", "tăng follow",
  "trả lời comment tự động", "chạy quảng cáo". KHÔNG dùng để dựng hay sửa video, việc đó là skill ai-video-studio.
compatibility: edgectl 0.7+ (plugin edge-pilot) với 1 Edge profile đã đăng nhập các nền tảng; python 3.10+; package playwright cho choose_file.py và real_click.py
---

# social-channel-kit

Mục đích của mọi lựa chọn: view, follow, thương hiệu, rồi tiền. Nhãn bằng chứng: `[live ngày]` đã tự chạy, `[CT]` trang chính thức, `[TC]` creator hay blog, `[chưa xác minh]`.

## Bắt đầu

1. Đọc config của kênh ở `~/.social-channel-kit/<kênh>.json` (mẫu: `references/config-example.json`). Id, handle, tên connection chỉ nằm ở đó, không ghi vào skill.
2. Chạy `python3 ${CLAUDE_SKILL_DIR}/scripts/check_updates.py` khi lần chạy trước đã quá 14 ngày, hoặc trước khi trả lời câu hỏi về luật nền tảng. Trang nào đổi thì đọc `--diff`, sửa đúng file reference, rồi `--accept`.
3. Mở đúng reference theo việc.

| Việc | Đọc |
|---|---|
| Đăng, hẹn giờ, sửa bài, nhãn AI, đọc số | `references/posting.md` |
| Bìa, banner, style kênh | `references/cover-brand.md` |
| Tăng view và follow, 0 view, thử nghiệm | `references/growth.md` |
| Trả lời comment, post, quảng cáo, API | `references/automation.md` |

## Luật không được bỏ

1. Hỏi trước khi đổi thứ người xem thấy, và hỏi kèm hình. Đã duyệt câu chữ hay hình nào thì chỉ áp đúng thứ đó.
2. Giữ style kênh, đổi bố cục và màu theo từng video. Người dùng chê 1 chi tiết thì sửa chi tiết đó, không thay cả style.
3. Đăng xong phải mở link công khai, rồi mới báo xong. Không đăng lại khi chưa chắc lần trước hỏng.
4. Không giải CAPTCHA, không nhập mật khẩu thay người dùng, không mua view, không comment hàng loạt.
5. Kiểm tra đang đứng ở đúng kênh hoặc page trước mọi thao tác ghi: clone thường mở tài khoản cá nhân trước.
6. Dừng mọi session `edgectl` đã mở.

## Script

| Lệnh | Việc |
|---|---|
| `scripts/yt-thumbnail.sh <session> <video_id> <ảnh>` | Đổi bìa YouTube, chờ lưu xong `[live 16/12/2026]` |
| `scripts/yt-related-video.sh <session> <short_id> <id đích>` | Gắn Related video cho Short, đọc lại ô đã lưu `[live 17/12/2026]` |
| `scripts/fb-thumbnail.sh <session> <reel_id> <ảnh>` | Đổi bìa reel Facebook đã đăng `[live 16/12/2026]` |
| `scripts/fb-ai-label.sh <session> <reel_id>` | Bật nhãn AI reel Facebook, đọc lại trên trang |
| `scripts/tiktok-thumbnail.sh <session> <post_id> <ảnh>` | Đổi bìa TikTok đã đăng, 1 lần mỗi ngày `[live 17/12/2026]` |
| `scripts/tiktok-hashtags.sh <session> tag...` | Gõ hashtag thành link, so chữ từng tag |
| `scripts/choose_file.py`, `scripts/real_click.py` | Chọn file qua nút, bấm chuột thật trong YouTube Studio |
| `scripts/check_updates.py` | So 14 trang chính thức với lần đọc trước |

Bài học mới thì sửa dòng cũ trong file reference, kèm ngày và nhãn bằng chứng; không chép thêm dòng nói ngược.
