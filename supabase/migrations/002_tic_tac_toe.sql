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
