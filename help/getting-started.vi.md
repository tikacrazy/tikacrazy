# Bắt đầu với các app Mac của Tika Crazy

[English](getting-started.md) · **Tiếng Việt**

Các app nhỏ, miễn phí, nằm trên thanh menu của máy Mac. Cài cả bộ mất khoảng một phút, kể cả khi bạn chưa từng dùng Terminal.

| App | Làm gì | Cần |
|---|---|---|
| [**Taskline**](https://github.com/tikacrazy/taskline) | Thanh tác vụ kiểu Windows: mỗi cửa sổ một nút, có menu Start để tìm app, và ⌥⇥ để chuyển cửa sổ | Quyền Trợ năng; quyền Ghi màn hình không bắt buộc (để hiện ảnh thu nhỏ cửa sổ) |
| [**Menuline**](https://github.com/tikacrazy/menuline) | Ẩn các biểu tượng không cần trên thanh menu | Không cần gì |
| [**Crispline**](https://github.com/tikacrazy/crispline) | Chữ sắc nét và chỉnh độ sáng cho màn hình ngoài | Máy Mac chip Apple (M1 trở lên) |
| [**Clipline**](https://github.com/tikacrazy/clipline) | Lưu mọi thứ bạn sao chép, gọi lại bằng ⌃⌥V | Quyền Trợ năng, không bắt buộc (để dán giúp bạn) |
| [**Shotline**](https://github.com/tikacrazy/shotline) | Chụp màn hình, vẽ mũi tên, khung, che vùng nhạy cảm, lấy chữ | Quyền Ghi màn hình |
| [**Fanline**](https://github.com/tikacrazy/fanline) | Nhiệt độ và điều khiển quạt trên thanh menu | Không cần gì để xem nhiệt độ; chỉnh quạt cần cài trình điều khiển, có hỏi mật khẩu |
| [**Pulseline**](https://github.com/tikacrazy/pulseline) | Theo dõi CPU, GPU, RAM, mạng, ổ đĩa, pin và app đang ngốn máy trên thanh menu | Không cần gì |

Phần lớn cần **macOS 14 Sonoma trở lên**; riêng Taskline chạy được từ macOS 12 và Menuline từ macOS 13. Trên máy cũ hơn, lệnh cài tự bỏ qua app không chạy được. Không nhất thiết phải cài cả bộ: xem "Chỉ cài vài app" bên dưới.

## 1. Cài đặt

1. Mở **Terminal**: nhấn **⌘ Space**, gõ `Terminal`, nhấn **Return** (phím Enter). Một cửa sổ có con trỏ nhấp nháy hiện ra.
2. Sao chép dòng dưới, dán vào Terminal (**⌘V**) rồi nhấn **Return**:
   ```bash
   curl -fsSL https://raw.githubusercontent.com/tikacrazy/tikacrazy/main/install.sh | bash
   ```
3. Chờ tới khi hiện **✅ Done**. Lệnh này tải từng app từ GitHub vào thư mục **Ứng dụng** (Applications). Lệnh không hỏi mật khẩu và không thay đổi gì khác.
4. Đóng Terminal được rồi.

**Chỉ cài vài app?** Thêm tên app vào cuối, ví dụ:
```bash
curl -fsSL https://raw.githubusercontent.com/tikacrazy/tikacrazy/main/install.sh | bash -s -- clipline shotline
```

**Ngại chạy lệnh?** Script rất ngắn, bạn có thể [đọc trước](../install.sh). Hoặc tự tải từng app trên trang GitHub của nó (**Releases → tệp .zip**), kéo vào Ứng dụng, rồi làm theo [các bước mở app lần đầu](install-mac-apps.vi.md#1-mở-app-lần-đầu).

## 2. Mở mỗi app một lần

Mở **Ứng dụng** trong Finder và bấm đúp từng app. Biểu tượng của app hiện trên thanh menu ở góc trên bên phải màn hình. Từ lần sau app tự chạy khi bạn đăng nhập.

| App | Việc đầu tiên |
|---|---|
| **Taskline** | macOS hỏi quyền **Trợ năng**: bấm **Mở Cài đặt hệ thống** rồi bật Taskline. Thanh tác vụ hiện ở cuối màn hình. Taskline tự ẩn Dock để Dock không che thanh tác vụ; có thể đổi lại trong Cài đặt của Taskline. Sau đó giữ **⌥** và nhấn **⇥** để chuyển cửa sổ; muốn thấy ảnh thu nhỏ thay cho biểu tượng, bấm **Bật…** ở dòng **Ảnh thu nhỏ cửa sổ** trong Cài đặt. |
| **Menuline** | Thanh menu có thêm hai mục nhỏ: vạch ngăn **\|** và mũi tên **‹ ›**. Giữ **⌘** và kéo các biểu tượng không cần sang **bên trái vạch ngăn**, rồi bấm mũi tên để ẩn chúng. |
| **Crispline** | Cắm màn hình ngoài, bấm **biểu tượng màn hình** trên thanh menu và chọn một cỡ dưới tên màn hình. Bấm **Giữ** khi được hỏi; nếu màn hình trông không ổn, cứ chờ 15 giây là nó tự quay lại như cũ. |
| **Clipline** | Sao chép vài thứ như bình thường, rồi nhấn **⌃⌥V**, chọn một mục và nhấn **Return**. Lần đầu, app hỏi quyền Trợ năng để dán giúp bạn. Không cấp thì mục đó chỉ được sao chép, bạn tự nhấn ⌘V. |
| **Shotline** | Nhấn **⇧⌘2** rồi kéo chọn một vùng màn hình. Lần đầu, app hỏi quyền **Ghi màn hình**: bật lên, rồi thoát và mở lại Shotline (trong Cài đặt của Shotline có nút **Thoát và mở lại**). |
| **Fanline** | Nhiệt độ hiện ngay trên thanh menu. Muốn chỉnh quạt thì vào **Cài đặt… → Cài trình điều khiển quạt…**, macOS sẽ hỏi mật khẩu quản trị. Nếu đang dùng Macs Fan Control thì hãy thoát nó trước. |
| **Pulseline** | CPU, RAM và mạng hiện ngay trên thanh menu. Bấm vào biểu tượng để xem đầy đủ chỉ số và các app đang ngốn máy (giữ **⌥** để Buộc thoát). |

macOS hỏi các quyền này vì những app này làm việc với cửa sổ của app khác hoặc với màn hình. Từng quyền được giải thích kỹ trong [hướng dẫn cấp quyền](install-mac-apps.vi.md), kèm cách xử lý khi đã bật quyền mà app vẫn không chạy.


## 3. Bảng phím tắt

⌃ là Control, ⌥ là Option, ⌘ là Command, ⇧ là Shift.

| App | Phím tắt | Làm gì |
|---|---|---|
| Taskline | ⌃⌥S | Mở hoặc đóng menu Start |
| | ⌃⌥1 … ⌃⌥9 | Chuyển sang nút thứ 1 tới 9 trên thanh tác vụ |
| | ⌃⌥D | Hiện màn hình nền |
| | ⌃⌥T | Ẩn hoặc hiện thanh tác vụ |
| | ⌥⇥ | Chuyển cửa sổ: giữ ⌥, nhấn ⇥ để chọn, thả ra để chuyển. Khi bảng đang mở: S để tìm, W để đóng, M để thu nhỏ |
| | ⌥\` | Chuyển giữa các cửa sổ của app đang dùng |
| Menuline | ⌃⌥M | Hiện hoặc ẩn các biểu tượng đã giấu |
| Crispline | ⌃⌥⌘↑ / ⌃⌥⌘↓ | Sáng hơn / tối hơn (màn hình đang có con trỏ) |
| Clipline | ⌃⌥V | Mở lịch sử sao chép (gõ để tìm, Return để dán, ⌘1–9 cho 9 mục đầu) |
| Shotline | ⇧⌘2 | Chụp màn hình: kéo chọn vùng hoặc bấm vào một cửa sổ |
| | ⌥⌘T | Lấy chữ trong một vùng màn hình |
| | ⌃⌥⇧T | Lấy chữ lại ở đúng vùng lần trước |

Phần lớn phím tắt đổi được hoặc tắt được trong **Cài đặt** của từng app (bấm biểu tượng của app trên thanh menu, chọn **Cài đặt…**).

## 4. Cập nhật

Mỗi app kiểm tra bản mới mỗi ngày một lần và báo cho bạn khi có. Muốn cập nhật cả bộ một lúc, chạy lại đúng dòng lệnh cài đặt ở trên: app nào đã mới nhất thì bỏ qua, app đang chạy sẽ tự mở lại.

## 5. Gỡ cài đặt

**Gỡ một app:** bấm biểu tượng của app trên thanh menu, chọn **Thoát**, rồi kéo app từ **Ứng dụng** vào Thùng rác. Nếu app vẫn còn trong **Cài đặt hệ thống → Cài đặt chung → Mục đăng nhập** hay trong **Quyền riêng tư & Bảo mật**, xoá luôn ở đó. Một vài app cần lưu ý:

- **Taskline** trả Dock về như cũ khi bạn thoát app.
- **Crispline** trả màn hình về như cũ khi bạn thoát app.
- **Clipline** lưu lịch sử sao chép trong `~/Library/Application Support/Clipline`. Xoá thư mục đó để xoá lịch sử (trong Finder: **Đi → Đi tới thư mục…** rồi dán đường dẫn).
- **Fanline**: nếu đã cài trình điều khiển quạt, hãy bấm **Gỡ trình điều khiển quạt…** trong Cài đặt của Fanline *trước* khi xoá `Fanline.app`.

**Gỡ cả bộ app:** dán đoạn dưới vào Terminal. Đoạn này thoát từng app, chuyển app vào Thùng rác (vẫn lấy lại được), xoá lịch sử của Clipline và gỡ trình điều khiển quạt của Fanline (lệnh `sudo` sẽ hỏi mật khẩu của bạn nếu đã cài helper):
```bash
for a in Taskline Menuline Crispline Clipline Shotline Fanline Pulseline; do osascript -e "tell application \"$a\" to quit" 2>/dev/null; done
for a in Taskline Menuline Crispline Clipline Shotline Fanline Pulseline; do [ -d "/Applications/$a.app" ] && mv "/Applications/$a.app" ~/.Trash/; done
rm -rf ~/Library/Application\ Support/Clipline
sudo launchctl bootout system/io.github.tikacrazy.fanline.helper 2>/dev/null || true
sudo rm -f /Library/PrivilegedHelperTools/io.github.tikacrazy.fanline.helper /Library/LaunchDaemons/io.github.tikacrazy.fanline.helper.plist
```

## Câu hỏi hay gặp

**App có an toàn không?**
- Các app này là mã nguồn mở: ai cũng đọc được từng dòng mã trên GitHub.
- App không thu thập dữ liệu gì. Thứ duy nhất app gửi qua mạng là lệnh kiểm tra bản mới mỗi ngày (tới `api.github.com`), tắt được trong Cài đặt.
- Clipline và Shotline không bao giờ tải lên những gì bạn sao chép hay chụp.

**Sao macOS báo không xác minh được nhà phát triển?** Apple chỉ thôi cảnh báo với app có nhà phát triển trả phí tài khoản Apple hằng năm. Các app này miễn phí nên không có tài khoản đó. Cài bằng dòng lệnh ở trên thì macOS không hiện cảnh báo này. Cài từ tệp .zip tải về thì cảnh báo hiện một lần ([cách xử lý](install-mac-apps.vi.md#1-mở-app-lần-đầu)).

**Sao macOS hỏi mật khẩu?** Chỉ macOS hỏi, trong cửa sổ của chính nó, khi bạn đổi một cài đặt quyền riêng tư hoặc khi cài/gỡ trình điều khiển quạt của Fanline. App không bao giờ thấy mật khẩu đó và không bao giờ tự hỏi. Nếu cửa sổ của app nào hỏi mật khẩu, đừng gõ, và hãy báo lỗi.

**Không thấy biểu tượng của app trên thanh menu.**
- Có thể thanh menu đã đầy. Trên MacBook có tai thỏ, các biểu tượng không đủ chỗ sẽ bị giấu sau tai thỏ. Dùng Menuline để ẩn bớt biểu tượng không cần, hoặc thoát bớt app.
- Nếu Menuline đang giấu biểu tượng đó, bấm mũi tên **‹ ›** hoặc nhấn **⌃⌥M**.
- Lúc nào bạn cũng có thể mở lại app từ Ứng dụng để vào Cài đặt.

**Phím tắt không chạy.** Có thể app khác đang dùng cùng tổ hợp phím. Chọn phím tắt khác trong Cài đặt của app.

**Lỗi khác.** Mở một issue trên trang GitHub của app (**Issues → New issue**), ghi phiên bản macOS và những gì bạn thấy. Có ảnh chụp càng tốt.
