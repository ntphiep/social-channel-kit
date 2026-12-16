# Social Channel Kit

Plugin cho Claude Code, gói 1 skill đăng video và xây kênh trên YouTube, TikTok, Instagram, Facebook. Script lo thao tác lặp như đổi bìa, bật nhãn AI và kiểm tra trang chính thức nào vừa đổi; reference ghi luật kèm nguồn; Claude lo hỏi, làm và kiểm tra lại trên trang công khai.

## Cài đặt

```bash
ln -s ~/W/social-channel-kit/skills/social-channel-kit ~/.claude/skills/social-channel-kit
mkdir -p ~/.social-channel-kit
cp skills/social-channel-kit/references/config-example.json ~/.social-channel-kit/my-channel.json
```

- Cần `edgectl` của plugin [edge-pilot](https://github.com/ntphiep/edge-pilot) và 1 Edge profile đã đăng nhập các nền tảng.
- Script `choose_file.py` và `real_click.py` cần package `playwright`.

## Giữ mới

```bash
python3 skills/social-channel-kit/scripts/check_updates.py --diff
python3 skills/social-channel-kit/scripts/check_updates.py --accept
```

Danh sách trang nằm ở `skills/social-channel-kit/references/sources.json`. Trang cần JavaScript thì thêm `--session <tên session edgectl>`.

## Giấy phép

MIT.
