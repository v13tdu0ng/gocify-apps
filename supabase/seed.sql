insert into public.apps (
  slug,
  name,
  summary_vi,
  summary_en,
  description_vi,
  description_en,
  privacy_policy_vi,
  privacy_policy_en,
  play_store_url,
  policy_updated_on,
  is_published,
  is_home_policy,
  sort_order
) values (
  'gba-pocket',
  'GBA Pocket',
  'Trình chơi game cầm tay trên Android. Dữ liệu game nằm trên máy của bạn.',
  'A handheld-game player for Android. Game files stay on your device.',
  'GBA Pocket để bạn tự thêm file game và chơi trên máy. Thư viện, save và tùy chọn nằm trên thiết bị. App không có tài khoản và không bán dữ liệu cá nhân.',
  'GBA Pocket lets you import your own game files and play them on your device. The library, saves, and settings stay on the device. The app has no account and does not sell personal data.',
  $policy_vi$
Chính sách này giải thích cách **GBA Pocket** xử lý thông tin. Ứng dụng được thiết kế để hoạt động chủ yếu trên máy của bạn. Chúng tôi không có tài khoản người dùng và không bán dữ liệu cá nhân.

## 1. Chúng tôi là ai

GBA Pocket (“Ứng dụng”, “chúng tôi”) là trình chơi game cầm tay trên Android, cho phép bạn tự thêm và chơi các file game do bạn cung cấp. Tên gói: `com.sopa.gbapocket`.

Liên hệ về quyền riêng tư: [code.with.dobby@gmail.com](mailto:code.with.dobby@gmail.com)

## 2. Thông tin ứng dụng lưu trên máy của bạn

Ứng dụng có thể lưu các dữ liệu sau **chỉ trên máy của bạn**:

- **File game bạn nhập** (ví dụ ROM `.gba` mà bạn chọn hoặc quét), được sao chép vào bộ nhớ riêng của ứng dụng để chơi offline.
- **Thông tin thư viện** như tên game, tên file, dung lượng và ngày thêm (lưu trong tùy chọn trên máy).
- **Dữ liệu save / save-state trong game** do trình giả lập tích hợp tạo ra (lưu trong WebView / bộ nhớ cục bộ trên máy).
- **Tùy chọn của ứng dụng** như độ mờ nút điều khiển trên màn hình hoặc tốc độ chơi.

Những thông tin này ở trên máy của bạn, trừ khi bạn chủ động chuyển, sao lưu hoặc chia sẻ (ví dụ qua sao lưu Android hoặc công cụ chuyển file mà bạn dùng).

## 3. Thông tin chúng tôi không thu thập

Chúng tôi **không** cố ý thu thập, truyền đi hoặc bán:

- Tên, địa chỉ email hoặc thông tin đăng nhập (ứng dụng không có đăng nhập)
- Dữ liệu vị trí
- Danh bạ, ảnh hoặc SMS
- Mã quảng cáo dùng để lập hồ sơ tiếp thị
- Dữ liệu phân tích hoặc báo cáo lỗi gửi về máy chủ của chúng tôi (tính đến ngày của chính sách này, ứng dụng không có các tính năng đó)

Tại thời điểm chính sách này, ứng dụng không gắn SDK quảng cáo hay analytics của bên thứ ba. Nếu điều đó thay đổi ở bản cập nhật sau, chính sách này sẽ được cập nhật trước hoặc khi các tính năng đó được phát hành.

## 4. Quyền truy cập và file

Khi bạn chọn *Thêm game* hoặc *Quét thư mục*, bộ chọn file của Android (Storage Access Framework) cho phép bạn cấp quyền với file hoặc thư mục bạn chọn. Ứng dụng chỉ dùng quyền đó để tìm file game được hỗ trợ và, khi bạn nhập, sao chép chúng vào bộ nhớ riêng của ứng dụng để chơi.

Ứng dụng không duyệt toàn bộ bộ nhớ máy nếu bạn không chọn qua giao diện hệ thống.

## 5. Internet / mạng

Việc chơi game được thiết kế để dùng nội dung đi kèm ứng dụng và file lưu trên máy của bạn. Chúng tôi không cung cấp hoặc tải ROM game có bản quyền từ internet. Bạn chỉ nên nhập file game mà bạn có quyền sử dụng hợp pháp.

Máy của bạn hoặc thành phần hệ thống Android (ví dụ bản cập nhật WebView từ Google) có thể tự thực hiện hoạt động mạng ngoài tầm kiểm soát của chúng tôi. Hoạt động đó tuân theo chính sách của các nhà cung cấp đó.

## 6. Quyền riêng tư của trẻ em

Ứng dụng là tiện ích cho người dùng nói chung và không cố ý thu thập thông tin cá nhân của trẻ em. Vì chúng tôi không vận hành tài khoản và không thu thập dữ liệu cá nhân trên máy chủ, chúng tôi không xử lý thông tin cá nhân của trẻ em trên mạng.

## 7. Thời gian lưu và cách xóa dữ liệu

Dữ liệu cục bộ ở trên máy cho đến khi bạn xóa một game trong ứng dụng, xóa bộ nhớ của ứng dụng trong cài đặt Android, hoặc gỡ cài đặt ứng dụng. Gỡ cài đặt sẽ xóa dữ liệu riêng của ứng dụng (gồm bản sao game đã nhập và save cục bộ do ứng dụng giữ), ngoại trừ bản sao lưu riêng mà bạn có thể đã tạo.

## 8. Lựa chọn của bạn

- Không nhập những file bạn không muốn lưu trong ứng dụng.
- Xóa từng game khỏi thư viện khi bạn không còn cần.
- Xóa dữ liệu ứng dụng hoặc gỡ cài đặt để xóa dữ liệu cục bộ của ứng dụng.
- Thu hồi quyền thư mục trong cài đặt Android nếu trước đó bạn đã cấp quyền cho một thư mục.

## 9. Thành phần của bên thứ ba

Ứng dụng nhúng các thành phần giả lập mã nguồn mở / bên thứ ba (gồm tài nguyên liên quan tới EmulatorJS) chạy cục bộ trong WebView của Android. Các thành phần đó xử lý dữ liệu game trên máy của bạn để chơi được game. Chúng tôi không dùng chúng để gửi thông tin cá nhân của bạn về máy chủ của chúng tôi.

## 10. Thay đổi chính sách này

Chúng tôi có thể cập nhật Chính sách quyền riêng tư này theo thời gian. Ngày “Cập nhật” ở đầu trang sẽ thay đổi khi chúng tôi làm vậy. Tiếp tục dùng ứng dụng sau khi cập nhật có nghĩa là bạn chấp nhận chính sách đã sửa.

## 11. Liên hệ

Câu hỏi về Chính sách quyền riêng tư này hoặc cách ứng dụng xử lý dữ liệu: [code.with.dobby@gmail.com](mailto:code.with.dobby@gmail.com)
$policy_vi$,
  $policy_en$
This policy explains how **GBA Pocket** handles information. The app is designed to work primarily on your device. We do not operate user accounts and we do not sell personal data.

## 1. Who we are

GBA Pocket (“the App”, “we”, “us”) is a handheld-game player for Android that lets you import and play game files you provide yourself. Package name: `com.sopa.gbapocket`.

Contact for privacy questions: [code.with.dobby@gmail.com](mailto:code.with.dobby@gmail.com)

## 2. Information the App stores on your device

The App may store the following data **locally on your device** only:

- **Game files you import** (for example `.gba` ROMs you select or scan), copied into the App’s private storage so they can be played offline.
- **Library metadata** such as game title, file name, size, and date added (stored in on-device preferences).
- **In-game save data / save states** created by the built-in emulator (stored in the App’s WebView / local storage on device).
- **App preferences** such as on-screen control opacity or playback speed settings.

This information stays on your device unless you deliberately move, back up, or share it yourself (for example via Android backup or file transfer tools you use).

## 3. Information we do not collect

We do **not** intentionally collect, transmit, or sell:

- Names, email addresses, or account credentials (the App has no sign-in)
- Location data
- Contacts, photos, or SMS
- Advertising IDs for marketing profiles
- Analytics or crash telemetry to our own servers (none are built into the App as of this date)

The App does not include third-party ads or analytics SDKs at the time of this policy. If that changes in a future update, this policy will be updated before or when those features ship.

## 4. Permissions and file access

When you choose *Add game* or *Scan folder*, Android’s system file picker (Storage Access Framework) lets you grant access to files or folders you select. The App uses that access only to find supported game files and, when you import them, to copy them into the App’s private storage for playback.

The App does not browse your entire device storage without your selection through the system UI.

## 5. Internet / network

Game playback is designed to use content bundled with the App and files stored on your device. We do not provide or download copyrighted game ROMs from the internet. You are responsible for only importing game files you have the legal right to use.

Your device or Android system components (for example WebView updates from Google) may perform their own network activity outside our control; that activity is governed by those providers’ policies.

## 6. Children’s privacy

The App is a general-audience utility and does not knowingly collect personal information from children. Because we do not operate accounts or collect personal data on our servers, we do not process children’s personal information online.

## 7. Data retention and deletion

Local data remains on your device until you delete a game in the App, clear the App’s storage in Android settings, or uninstall the App. Uninstalling removes the App’s private data (including imported copies of games and local saves held by the App), subject to any separate backups you may have created.

## 8. Your choices

- Do not import files you do not want stored in the App.
- Delete individual games from the library when you no longer need them.
- Clear app data or uninstall the App to remove local App data.
- Revoke folder access from Android settings if you previously granted a folder permission.

## 9. Third-party components

The App embeds open-source / third-party emulation components (including EmulatorJS-related assets) that run locally inside an Android WebView. Those components process game data on your device to enable gameplay; they are not used by us to send your personal information to our servers.

## 10. Changes to this policy

We may update this Privacy Policy from time to time. The “Last updated” date at the top will change when we do. Continued use of the App after an update means you accept the revised policy.

## 11. Contact

Questions about this Privacy Policy or the App’s data practices: [code.with.dobby@gmail.com](mailto:code.with.dobby@gmail.com)
$policy_en$,
  'https://play.google.com/store/apps/details?id=com.sopa.gbapocket&pcampaignid=web_share',
  '2026-08-11',
  true,
  true,
  0
)
on conflict (slug) do nothing;

insert into public.apps (
  slug,
  name,
  summary_vi,
  summary_en,
  description_vi,
  description_en,
  privacy_policy_vi,
  privacy_policy_en,
  play_store_url,
  policy_updated_on,
  is_published,
  is_home_policy,
  sort_order
) values (
  'tic-tac-toe',
  'Tic Tac Toe',
  'Cờ ca-rô cho trẻ từ 6 tuổi. Chơi với máy trên điện thoại, hoặc với người khác qua mạng.',
  'Tic-tac-toe for ages 6 and up. Play a bot on the device, or another person online.',
  'tictoktoe (com.sopa.tictoktoe) là trò chơi cờ ca-rô dành cho trẻ từ 6 tuổi trở lên, chơi với máy hoặc với người khác qua mạng.',
  'tictoktoe (com.sopa.tictoktoe) is a tic-tac-toe game for children aged 6 and older. You can play against a bot or against another person online.',
  $tic_policy_vi$
Ứng dụng **tictoktoe** (`com.sopa.tictoktoe`) là trò chơi cờ ca-rô dành cho trẻ từ 6 tuổi trở lên, chơi với máy hoặc với người khác qua mạng. Chính sách này mô tả dữ liệu ứng dụng thực sự xử lý, để phụ huynh và người chơi biết rõ.

## Dữ liệu trên máy của bạn

Những mục sau nằm trên thiết bị và không được gửi đi khi bạn chỉ chơi với máy:

- **Mã người chơi**: chuỗi ngẫu nhiên tạo một lần, lưu bằng DataStore, dùng để nhận diện bạn trong ván online. Đây không phải tài khoản và không gắn với tên thật, email hay số điện thoại.
- **Tên hiển thị**: tên bạn tự nhập, tối đa 20 ký tự. Hãy dùng biệt danh, không dùng tên thật.
- **Ngôn ngữ**: lựa chọn tiếng Việt, English, 한국어, 日本語 hoặc 中文, lưu trong bộ nhớ tùy chọn của ứng dụng.

Sao lưu Android đang bật. Google có thể đưa các mục trên vào bản sao lưu tài khoản Google của bạn, theo cài đặt sao lưu của thiết bị. Xóa dữ liệu ứng dụng hoặc gỡ ứng dụng sẽ xóa bản sao trên máy.

Chơi với máy diễn ra hoàn toàn trên thiết bị. Nước đi và kết quả ván đó không được gửi lên máy chủ.

## Dữ liệu khi chơi online

Khi bạn tạo phòng, vào phòng hoặc ghép nhanh, ứng dụng kết nối Firebase Realtime Database (khu vực `asia-southeast1`, dự án `tictoktoe-340ca`) và gửi:

- mã người chơi và tên hiển thị;
- mã phòng, bàn cờ, lượt đi, kết quả và trạng thái rời phòng;
- với ghép nhanh: tên hiển thị và thời điểm vào hàng chờ.

Đối thủ trong cùng phòng nhìn thấy tên hiển thị và các nước đi. Ứng dụng không yêu cầu đăng nhập, không thu email, số điện thoại, danh bạ, vị trí, ảnh hay quảng cáo.

Firebase (Google) xử lý kết nối tới cơ sở dữ liệu, bao gồm dữ liệu kỹ thuật như địa chỉ IP, theo [chính sách của Firebase và Google](https://firebase.google.com/support/privacy).

Phòng đang chờ được xóa khi người tạo hủy. Hàng chờ và hộp thư ghép trận được xóa khi đã ghép xong hoặc khi bạn hủy. Phòng đang chơi được xóa sau khi cả hai người rời ván. Nếu một ván bị bỏ dở, dữ liệu phòng có thể còn trên máy chủ cho đến khi bị xóa.

## Việc chúng tôi không làm

Ứng dụng không bán dữ liệu, không có quảng cáo, không gắn SDK phân tích hay báo cáo sự cố, và không dùng dữ liệu để lập hồ sơ quảng cáo.

## Trẻ em

tictoktoe dành cho trẻ từ 6 tuổi trở lên, gồm cả trẻ dưới 13 tuổi. Ứng dụng không có quảng cáo và không thu email, số điện thoại, danh bạ, vị trí hay ảnh.

Khi trẻ chỉ chơi với máy, nước đi ở trên thiết bị. Khi chơi online, ứng dụng gửi biệt danh, mã người chơi ngẫu nhiên và trạng thái ván tới Firebase để ghép trận và đồng bộ bàn cờ. Đối thủ trong phòng nhìn thấy biệt danh và các nước đi. Phụ huynh nên nhắc trẻ dùng biệt danh, không dùng tên thật.

Để xóa dữ liệu trên máy, hãy xóa dữ liệu ứng dụng hoặc gỡ cài đặt. Muốn xóa dữ liệu ván online còn trên máy chủ, hãy liên hệ theo địa chỉ ở cuối trang.

## Thay đổi

Khi cách ứng dụng xử lý dữ liệu thay đổi, chính sách này sẽ được cập nhật và ngày hiệu lực ở đầu trang sẽ đổi theo.

## Liên hệ

[code.with.dobby@gmail.com](mailto:code.with.dobby@gmail.com)
$tic_policy_vi$,
  $tic_policy_en$
**tictoktoe** (`com.sopa.tictoktoe`) is a tic-tac-toe game for children aged 6 and older. You can play against a bot or against another person online. This policy describes the data the app actually handles, so parents and players can see what is stored.

## Data on your device

The following stay on the device and are not uploaded when you only play the bot:

- **Player id**: a random identifier created once and stored with DataStore. It identifies you in an online match. It is not an account and is not tied to your real name, email, or phone number.
- **Display name**: a name you type, up to 20 characters. Use a nickname, not a real name.
- **Language**: your choice of Tiếng Việt, English, 한국어, 日本語, or 中文, stored in the app’s preferences.

Android backup is enabled. Google may include the items above in your Google account backup, according to your device backup settings. Clearing app data or uninstalling the app removes the on-device copy.

Bot games run entirely on the device. Moves and results from those games are not sent to a server.

## Data when you play online

Creating a room, joining a room, or using quick match connects to Firebase Realtime Database (region `asia-southeast1`, project `tictoktoe-340ca`) and sends:

- your player id and display name;
- the room code, board, turn, result, and whether a player has left;
- for quick match: your display name and the time you joined the queue.

The other player in the room can see your display name and the moves. The app does not require sign-in and does not collect email, phone number, contacts, location, photos, or advertising data.

Firebase (Google) processes the database connection, including technical data such as IP address, under the [Firebase and Google privacy terms](https://firebase.google.com/support/privacy).

A waiting room is deleted when its creator cancels. Queue and matchmaking inbox entries are removed when a match is found or when you cancel. A live room is deleted after both players leave. If a match is abandoned, its room data can remain on the server until it is deleted.

## What we do not do

The app does not sell data. It has no ads, no analytics SDK, and no crash-reporting SDK, and it does not use data to build advertising profiles.

## Children

tictoktoe is for children aged 6 and older, including children under 13. The app has no ads and does not collect email, phone number, contacts, location, or photos.

Bot games stay on the device. Online play sends a nickname, a random player id, and the match state to Firebase so the app can match players and keep the board in sync. The other player in the room can see the nickname and the moves. Parents should tell children to use a nickname, not their real name.

To remove on-device data, clear the app’s data or uninstall it. To ask for leftover online match data to be deleted from the server, use the contact address at the end of this policy.

## Changes

If the app’s data practices change, this policy will be updated and the effective date at the top will change with it.

## Contact

[code.with.dobby@gmail.com](mailto:code.with.dobby@gmail.com)
$tic_policy_en$,
  'https://play.google.com/store/apps/details?id=com.sopa.tictoktoe',
  '2026-11-13',
  true,
  false,
  1
)
on conflict (slug) do update set
  name = excluded.name,
  summary_vi = excluded.summary_vi,
  summary_en = excluded.summary_en,
  description_vi = excluded.description_vi,
  description_en = excluded.description_en,
  privacy_policy_vi = excluded.privacy_policy_vi,
  privacy_policy_en = excluded.privacy_policy_en,
  play_store_url = excluded.play_store_url,
  policy_updated_on = excluded.policy_updated_on,
  is_published = excluded.is_published;
