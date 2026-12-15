# Mở các app của Tika Crazy trên Mac

[English](install-mac-apps.md) · **Tiếng Việt**

Hướng dẫn này dùng cho [Taskline](https://github.com/tikacrazy/taskline), [Menuline](https://github.com/tikacrazy/menuline), [Crispline](https://github.com/tikacrazy/crispline) và [Clipline](https://github.com/tikacrazy/clipline). Các app này miễn phí, mã nguồn mở và chưa được Apple chứng nhận (muốn được chứng nhận phải trả phí tài khoản nhà phát triển Apple). Vì vậy macOS sẽ hỏi bạn xác nhận hai việc mà app trên App Store không cần:

1. Bạn có muốn mở app này không, **chỉ lần đầu**.
2. Với một số app, quyền **Trợ năng**, để app làm việc được với cửa sổ hoặc phím của app khác.

| App | Mở bằng mọi cách (lần đầu) | Trợ năng | Khác |
|---|---|---|---|
| Taskline | Có | **Bắt buộc**, để liệt kê và điều khiển cửa sổ | Chỉ hỏi quyền điều khiển Finder khi bạn chọn Dọn sạch Thùng rác |
| Clipline | Có | Không bắt buộc: để app dán giúp bạn (nhấn ⌘V) | — |
| Menuline | Có | Không cần | — |
| Crispline | Có | Không cần | — |

> **Về mật khẩu.** Trong các bước dưới đây, macOS có thể hỏi mật khẩu máy hoặc Touch ID. Hộp thoại đó do chính macOS hiện ra (có hình ổ khoá và tên người dùng của bạn), app không hề thấy bạn gõ gì. Không app nào trong số này tự hỏi mật khẩu trong cửa sổ của nó. Nếu thấy như vậy, đừng gõ, và hãy [báo lỗi](https://github.com/tikacrazy/taskline/issues).

## 1. Mở app lần đầu

1. Kéo app (ví dụ **Taskline.app**) vào thư mục **Ứng dụng** (Applications), rồi bấm đúp để mở.
2. macOS báo **Không mở "Taskline"** (hoặc *không thể mở vì Apple không thể kiểm tra phần mềm độc hại*). Bấm **Xong**. Đừng bấm Chuyển vào Thùng rác.
3. Mở **Cài đặt hệ thống → Quyền riêng tư & Bảo mật**, cuộn xuống phần **Bảo mật**.
4. Cạnh dòng **"Taskline" đã bị chặn để bảo vệ máy Mac của bạn**, bấm **Vẫn mở** (Open Anyway). Nút này chỉ hiện khoảng một tiếng sau bước 2, nếu không thấy thì bấm đúp mở app lại trước.
5. Nhập mật khẩu máy Mac hoặc chạm Touch ID khi macOS hỏi.
6. Ở hộp thoại cuối, bấm **Vẫn mở** lần nữa.

Xong: từ giờ app mở bình thường, kể cả sau khi cập nhật.

<details>
<summary>Thích dùng Terminal hơn?</summary>

Một lệnh làm thay bước 2–6. Lệnh này gỡ dấu "tải về từ internet" khỏi app:

```bash
xattr -dr com.apple.quarantine /Applications/Taskline.app
```

Thay `Taskline` bằng tên app. Lệnh này không cần mật khẩu.
</details>

> Trên macOS cũ (trước 15 Sequoia) bạn cũng có thể bấm chuột phải vào app, chọn **Mở**, rồi **Mở** lần nữa.

## 2. Cho phép Trợ năng (Taskline, Clipline)

App sẽ hỏi vào lần đầu cần dùng. Để bật:

1. Bấm nút mở cài đặt trong thông báo (**Mở Cài đặt hệ thống** với Taskline, **Mở cài đặt Trợ năng** với Clipline), hoặc tự mở **Cài đặt hệ thống → Quyền riêng tư & Bảo mật → Trợ năng**.
2. Bật công tắc cạnh tên app. macOS có thể hỏi mật khẩu hoặc Touch ID.
3. Quay lại app. Taskline hiện cửa sổ ngay; Clipline sẽ dán mục tiếp theo bạn chọn.

Nếu app chưa có trong danh sách, bấm **+** ở dưới, chọn app trong **Ứng dụng** rồi bật lên.

**Quyền này dùng để làm gì.** Taskline đọc tên và vị trí cửa sổ, rồi đưa lên trước, thu nhỏ hoặc đóng cửa sổ bạn bấm. Clipline chỉ nhấn ⌘V giúp bạn sau khi bạn chọn một mục. Không app nào đọc những gì bạn gõ hay gửi gì đi đâu. Bạn có thể tắt công tắc bất cứ lúc nào: khi đó Taskline không hiện gì, còn Clipline chỉ sao chép để bạn tự nhấn ⌘V.

## 3. Các thông báo khác có thể gặp

- **"Đã thêm mục nền"** (Background Items Added): hiện khi app bật Khởi động cùng máy. Đây là bình thường. Có thể tắt trong Cài đặt của app hoặc ở **Cài đặt hệ thống → Cài đặt chung → Mục đăng nhập**.
- **"Taskline" muốn truy cập để điều khiển "Finder"**: chỉ hiện khi bạn chọn **Dọn sạch Thùng rác** trong Taskline. Bấm **Cho phép** để dọn Thùng rác từ thanh tác vụ.

## Không chạy?

- **Đã bật mà Taskline không hiện cửa sổ** (hoặc Clipline không dán): trong **Quyền riêng tư & Bảo mật → Trợ năng**, chọn app, bấm **−** để xoá, rồi thêm lại bằng **+** và bật lên. Thoát rồi mở lại app.
- **Không thấy nút Vẫn mở**: bấm đúp mở app lại, rồi xem lại trong vòng một hai phút. Hoặc dùng lệnh Terminal ở trên.
- **Vẫn bị kẹt?** [Mở issue](https://github.com/tikacrazy/taskline/issues) trên trang GitHub của app, kèm phiên bản macOS và ảnh chụp thông báo.
