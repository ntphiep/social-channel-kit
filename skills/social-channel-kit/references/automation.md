# Tự động hoá: phương án và rủi ro

Chưa bật việc nào. Mỗi việc cần người dùng duyệt riêng trước khi chạy lần đầu.

| Việc | Phương án | Được phép | Rủi ro |
|---|---|---|---|
| Trả lời comment YouTube | Data API `comments.insert`; AI soạn, người duyệt cả loạt 1 lần mỗi ngày | Có; cấm comment lặp và số lượng lớn (CT) | Thấp khi có người duyệt |
| Trả lời comment Instagram, Facebook | Graph API hoặc Composio, cùng cách duyệt | Có | Thấp; token Instagram hỏng khi đổi mật khẩu |
| Trả lời comment TikTok | Làm tay trong app | Chưa xác minh có API comment cho tài khoản thường | Tự động hoá trên web bật CAPTCHA |
| Comment sang tin nhắn riêng | Instagram private replies: 1 tin mỗi comment, trong 7 ngày (CT) | Có | Chỉ đáng khi có quà để gửi |
| Đăng post, quiz | YouTube Posts làm tay; Facebook và Instagram qua API | Có | Nội dung lặp làm page mất đề xuất |
| Đăng video YouTube, Instagram, Facebook | Data API, Content Publishing API | Có | Thấp |
| Đăng video TikTok | App điện thoại hoặc hẹn giờ trong TikTok Studio | App chưa audit chỉ đăng riêng tư (CT) | TikTok cấm "automation tools, scripts" để lách hệ thống; điều khiển Studio bằng script có bị tính không: chưa xác minh |
| Quảng cáo YouTube | Studio, Promotions | Có | 2 nguồn chính thức lệch nhau về việc có tính vào YPP |
| Quảng cáo page Facebook | Meta Ads, mục tiêu follower; creator dùng 2 tới 5 USD mỗi ngày (TC) | Có | Nhắm rộng thì follower kém chất |
| TikTok Promote | Trong app | Có | Không gỡ được tài khoản bị hạn chế (suy luận) |

## Thứ tự nên bật

1. Soạn sẵn câu trả lời comment YouTube và Facebook, người dùng duyệt rồi gửi.
2. Đọc số 48 giờ và 7 ngày tự động, chỉ đọc.
3. Post và quiz giữa 2 video.
4. Quảng cáo: chờ có khoảng 10 video, và chỉ đẩy video đã giữ người tốt. Người dùng đặt trần tiền trước.

Dấu hiệu phải tắt ngay: CAPTCHA, cảnh báo tài khoản, comment bị ẩn, reach giảm 2 video liền sau khi bật.
