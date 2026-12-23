# Mở các app của Tika Crazy trên Mac

[English](install-mac-apps.md) · **Tiếng Việt**

> Mới dùng lần đầu? Bắt đầu với [hướng dẫn bắt đầu](getting-started.vi.md).

Hướng dẫn này dùng cho [Taskline](https://github.com/tikacrazy/taskline), [Menuline](https://github.com/tikacrazy/menuline), [Crispline](https://github.com/tikacrazy/crispline), [Clipline](https://github.com/tikacrazy/clipline) và [Shotline](https://github.com/tikacrazy/shotline). Các app này miễn phí, mã nguồn mở và chưa được Apple chứng nhận (muốn được chứng nhận phải trả phí tài khoản nhà phát triển Apple). Vì vậy macOS sẽ hỏi bạn xác nhận hai việc mà app trên App Store không cần:

1. Bạn có muốn mở app này không, **chỉ lần đầu**.
2. Với một số app, quyền **Trợ năng** hoặc **Ghi màn hình**, để app làm việc được với cửa sổ, phím hoặc vùng màn hình.

| App | Mở bằng mọi cách (lần đầu) | Trợ năng | Khác |
|---|---|---|---|
| Taskline | Có | **Bắt buộc**, để liệt kê và điều khiển cửa sổ | **Ghi màn hình**, không bắt buộc: để hiện ảnh thu nhỏ khi chuyển cửa sổ bằng ⌥⇥. Chỉ hỏi quyền điều khiển Finder khi bạn chọn Dọn sạch Thùng rác |
| Clipline | Có | Không bắt buộc: để app dán giúp bạn (nhấn ⌘V) | — |
| Shotline | Có | Không cần | **Ghi màn hình**, cần để chụp màn hình (không cần khi đọc chữ từ ảnh đã sao chép) |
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

> **Cài bằng lệnh cài đặt một dòng hoặc Homebrew?** Khi đó macOS không hỏi bước này, bạn chuyển thẳng sang bước 2.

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

**Quyền này dùng để làm gì.** Taskline đọc tên và vị trí cửa sổ, rồi đưa lên trước, thu nhỏ hoặc đóng cửa sổ bạn chọn. Nếu bạn chọn ⌘⇥ làm phím chuyển cửa sổ, Taskline bắt thêm đúng tổ hợp đó (và ⌘\`). Clipline chỉ nhấn ⌘V giúp bạn sau khi bạn chọn một mục. Không app nào ghi lại những gì bạn gõ hay gửi gì đi đâu. Bạn có thể tắt công tắc bất cứ lúc nào: khi đó Taskline không hiện gì, còn Clipline chỉ sao chép để bạn tự nhấn ⌘V.

## 3. Cho phép Ghi màn hình (Shotline, ảnh thu nhỏ của Taskline)

Shotline sẽ hỏi vào lần đầu bạn nhấn `⇧⌘2` hoặc `⌥⌘T`. Để bật:

1. Bấm **Mở Cài đặt** trong thông báo, hoặc tự mở **Cài đặt hệ thống → Quyền riêng tư & Bảo mật → Ghi màn hình và âm thanh hệ thống** (Screen & System Audio Recording).
2. Bật công tắc cạnh **Shotline**. macOS có thể hỏi mật khẩu hoặc Touch ID.
3. **Thoát và mở lại Shotline** (Shotline có nút **Thoát và mở lại** trong Cài đặt) để macOS áp dụng quyền.
4. Trên macOS 15 Sequoia trở lên, macOS thỉnh thoảng hỏi lại có tiếp tục cho phép Ghi màn hình không: chọn **Cho phép**.

**Quyền này dùng để làm gì.** Shotline chỉ chụp màn hình khi bạn nhấn phím tắt chụp. Ảnh chụp chỉ nằm trong RAM, không bao giờ lưu xuống đĩa nếu bạn không bấm **Lưu**, và không gửi đi đâu. Bạn vẫn dùng được **Đọc chữ từ ảnh đã sao chép** mà không cần quyền này.

**Taskline (không bắt buộc).** Không cấp quyền này thì ⌥⇥ vẫn chuyển cửa sổ được, chỉ hiện biểu tượng app. Muốn thấy ảnh thu nhỏ, bấm **Bật…** ở dòng **Ảnh thu nhỏ cửa sổ** trong Cài đặt của Taskline, bật công tắc cạnh **Taskline**, rồi thoát và mở lại Taskline. Ảnh chỉ được chụp khi bảng chuyển cửa sổ đang mở hoặc khi bạn rê chuột lên nút trên thanh tác vụ, chỉ nằm trong RAM, không bao giờ được lưu hay gửi đi đâu.

## 4. Trình điều khiển quạt của Fanline (tuỳ chọn, chỉ khi muốn chỉnh quạt)

Xem nhiệt độ và vòng quay quạt trong Fanline **không cần mật khẩu** và không cài thêm gì. Chỉ khi bạn muốn tự chỉnh tốc độ quạt mới cần vào **Fanline → Cài đặt… → Cài trình điều khiển quạt…**.

- **Vì sao macOS hỏi mật khẩu:** ghi tốc độ quạt vào SMC yêu cầu quyền quản trị (root). Hộp thoại do chính macOS hiện lên; Fanline không bao giờ thấy mật khẩu của bạn.
- **Nó cài hai tệp nào, ở đâu:**
  - `/Library/PrivilegedHelperTools/io.github.tikacrazy.fanline.helper`
  - `/Library/LaunchDaemons/io.github.tikacrazy.fanline.helper.plist`
- **Cách gỡ:** bấm **Gỡ trình điều khiển quạt…** trong Cài đặt của Fanline, hoặc chạy lệnh:
  ```bash
  sudo launchctl bootout system/io.github.tikacrazy.fanline.helper 2>/dev/null || true
  sudo rm -f /Library/PrivilegedHelperTools/io.github.tikacrazy.fanline.helper /Library/LaunchDaemons/io.github.tikacrazy.fanline.helper.plist
  ```

## 5. Các thông báo khác có thể gặp

- **"Đã thêm mục nền"** (Background Items Added): hiện khi app bật Khởi động cùng máy. Đây là bình thường. Có thể tắt trong Cài đặt của app hoặc ở **Cài đặt hệ thống → Cài đặt chung → Mục đăng nhập**.
- **"Taskline" muốn truy cập để điều khiển "Finder"**: chỉ hiện khi bạn chọn **Dọn sạch Thùng rác** trong Taskline. Bấm **Cho phép** để dọn Thùng rác từ thanh tác vụ.

## Không chạy?

- **Đã bật mà Taskline không hiện cửa sổ** (hoặc Clipline không dán): trong **Quyền riêng tư & Bảo mật → Trợ năng**, chọn app, bấm **−** để xoá, rồi thêm lại bằng **+** và bật lên. Thoát rồi mở lại app.
- **Đã bật Ghi màn hình mà Shotline vẫn không chụp được**: trong **Quyền riêng tư & Bảo mật → Ghi màn hình và âm thanh hệ thống**, chọn **Shotline**, bấm **−** để xoá, thêm lại bằng **+** và bật lên, rồi thoát và mở lại Shotline.
- **Không thấy nút Vẫn mở**: bấm đúp mở app lại, rồi xem lại trong vòng một hai phút. Hoặc dùng lệnh Terminal ở trên.
- **Vẫn bị kẹt?** [Mở issue](https://github.com/tikacrazy/taskline/issues) trên trang GitHub của app, kèm phiên bản macOS và ảnh chụp thông báo.
