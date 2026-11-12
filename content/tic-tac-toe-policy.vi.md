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
