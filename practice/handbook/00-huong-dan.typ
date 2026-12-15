#import "config.typ": tbl, tab

= Phạm vi ôn tập và cách làm bài <ke-hoach>

Đề cương HK1/26–27 quy định thời gian *35 phút*. Sinh viên dựng hoặc thiết lập mô hình chính theo yêu cầu trên máy tính và trả lời tự luận trên giấy. Đề mẫu in *30 phút* và dùng để luyện dạng câu hỏi. Kiểm tra thời gian ghi trên đề được phát trước khi bắt đầu làm bài. [1]–[3]

== Tài liệu A4 nên in và mang theo

#tbl(tab(
  (1.17fr, 2.8fr, 1.1fr),
  table.header([Bộ giấy], [Nội dung cần mang], [Tra trong PDF]),
  [*Tài liệu chính*], [In hai mặt A4, lật cạnh dài. Giữ nguyên cỡ trang. Gồm bài tính, hình Scope, hướng dẫn Casio và lời giải hai đề mẫu.], [Trước @de-luyen],
  [*Tra cứu tại bàn*], [In thêm bảng tra nhanh, phiếu điền đề mẫu và các bước dựng mạch nếu cần mở cạnh đề. Kẹp theo các mục AM–FM, PCM–TDM, điều biến số, mã hóa.], [@tom-tat, @phieu-de-mau và @lap-mo-hinh],
  [*Bộ 30 đề luyện*], [In mỗi đề theo chỉ mục, kèm phiếu nháp nếu cần thêm ô vẽ. Khi bấm giờ, để riêng phần lời giải.], [@muc-luc-de và @phieu-lam-bai],
), [Các phần của tài liệu dùng để in và tra cứu])

#context [
  Số trang in tính từ bìa ngoài. Bản công khai không kèm hai đề mẫu của giảng viên.
  Bộ đề luyện ở trang
  #locate(<de-luyen>).page()–#locate(<de-luyen-cuoi>).page().
  Lời giải đề luyện bắt đầu ở trang #locate(<dap-an>).page().
  Bảng tra nhanh ở trang #locate(<tom-tat>).page()–#locate(<tom-tat-cuoi>).page().
  Phiếu điền hai đề mẫu ở trang #locate(<phieu-de-mau>).page()–#locate(<phieu-de-mau-cuoi>).page().
  Bảng tra tên khối Việt–Anh ở trang #locate(<tra-ten-khoi>).page()–#locate(<tra-ten-khoi-cuoi>).page().
  Sổ tay lắp khối và nối cổng ở trang #locate(<lap-mo-hinh>).page()–#locate(<lap-mo-hinh-cuoi>).page().
  Phiếu nháp có trục vẽ ở trang #locate(<phieu-lam-bai>).page().
]

Nếu in từ các PDF tách chương hoặc tách đề, chọn in toàn bộ tệp đang mở. Góc dưới của mỗi trang vẫn mang số trang theo bản tổng để tra chéo giữa đề và lời giải.

Mang bút mực để ghi kết quả, bút chì, thước và tẩy để vẽ dạng sóng. Mang Casio fx-580VN X nếu ca thi cho phép dùng máy tính cầm tay. Để ngoài cùng các trang Bảng tra nhanh, Phiếu điền hai đề mẫu và Sổ tay dựng mô hình. Đề thi chính thức do giảng viên phát. In hai đề tham khảo và các đề luyện để tập làm trước buổi thi. [1]–[3]

== Nhận dạng đề và mở đúng phần

#tbl(tab(
  (1.1fr, 2.35fr, 1.15fr),
  table.header([Nếu đề yêu cầu], [Điểm phải chốt trước khi dựng], [Phần tra cứu]),
  [AM hoặc FM], [Loại điều biến, dải biên, biên độ, pha, đơn vị nhập khối, bậc và tần số cắt, số vệt Scope.], [@lap-am, @lap-fm],
  [PCM hoặc TDM], [Tín hiệu mẫu hay PCM, số luồng, số bit/mẫu, giới hạn lượng tử, thứ tự và độ dài khe.], [@lap-pcm, @lap-pcm-tdm, @lap-tdm-mau],
  [OOK, BFSK, BPSK hoặc QPSK], [Ánh xạ bit, tốc độ bit/ký hiệu, sóng mang, cách quyết định, điểm đo phổ và vị trí kênh.], [@lap-so, @lap-pho-so, @lap-ber-so],
  [Huffman], [Xác suất nguồn, bậc nhóm, thứ tự MSB, bảng mã dùng chung, số bit đệm.], [@lap-huffman],
  [Mã khối hoặc mã chập], [Ma trận hay đa thức sinh, thứ tự bit, trạng thái đầu, khung, kênh, trễ và tỷ số mã.], [@lap-ma-khoi, @lap-ma-chap, @lap-ber-chap],
), [Thông tin cần khoanh ngay khi đọc đề])

== Quy trình 35 phút

+ *Phút 0–4.* Điền họ tên và MSSV. Đọc trọn đề rồi đánh dấu tên mô hình, tốc độ, các ngõ cần Scope, đơn vị và điểm phần tự luận. Viết nháp công thức định tốc độ và tần số trước khi kéo khối.
+ *Phút 4–19.* Dựng đường tín hiệu chính theo đúng chủ đề. Đặt giá trị ở nguồn rồi lần lượt đến các khối đổi tốc độ, điều biến hoặc mã hóa và thu. Nối các ngõ Scope theo thứ tự ghi trên đề. Với mô hình dài, chạy một đoạn ngắn để phát hiện lỗi nối, lỗi kiểu dữ liệu hoặc lỗi chu kỳ.
+ *Phút 19–27.* Mở Scope, kiểm tra đủ số vệt, phóng đến khung hoặc ký hiệu được yêu cầu. Khi mô hình chạy đúng, gọi giảng viên kiểm tra và ký phần mô hình theo hướng dẫn ca thi. Viết phần tự luận độc lập trong thời gian chờ.
+ *Phút 27–35.* Ghi kết quả số có đơn vị, khai triển đủ các thành phần tần số, vẽ các vệt có trục và mốc, đọc lại thứ tự bit và nộp theo hướng dẫn của giảng viên.

Tài liệu “Những điều cần lưu ý” cho biết các câu tự luận được chấm độc lập và yêu cầu đủ số ngõ quan sát. Nếu việc sửa một lỗi mô phỏng kéo dài, chuyển sang hoàn thành câu lý thuyết, sau đó trở lại khối lỗi khi còn thời gian. [2]

== Thao tác chung trên MATLAB Simulink

+ Tạo mô hình trống. Nhấp đúp nền và gõ chính xác tên khối hoặc tìm trong *Library Browser*. Chú ý các cặp khối phát–thu như `Buffer` và `Unbuffer`, `Integer to Bit Converter` và `Bit to Integer Converter`, `Uniform Encoder` và `Uniform Decoder`.
+ Nhập tham số theo đơn vị yêu cầu. Với nguồn rời rạc, ghi giá trị `Sample time` tại từng nguồn, rồi đối chiếu với bước giải và tốc độ sau khi ghép/ngắt khung. Khối `Zero-Order Hold` giữ mỗi mẫu đến mốc lấy mẫu tiếp theo. `Rate Transition` dùng tại biên chuyển tốc độ khi mô hình cần.
+ Dùng sơ đồ của đúng bài để nối đường điều biến/giải điều biến. Với `Scope`, mở thiết lập và thêm đủ ngõ vào. Chia mỗi tín hiệu một ô khi cần đối chiếu từng mốc. Với phổ, dùng `Spectrum Analyzer` và kiểm tra cách hiển thị một phía/hai phía, tần số lấy mẫu và đơn vị trục.
+ Đặt `Stop time` phù hợp. Nếu khối yêu cầu tốc độ rời rạc, đảm bảo bước cơ sở chia hết các chu kỳ rời rạc cùng tồn tại. Với mô hình lọc tương tự có trạng thái liên tục, dùng bộ giải phù hợp với phần liên tục. Kiểm tra tín hiệu ở ngay trước khối đầu tiên cho kết quả sai.
+ Với hình vẽ tự luận, đặt tên trục $t$ và đơn vị (s, ms hoặc µs). Trục dọc ghi $u$ (V) cho tín hiệu điện áp hoặc “Mức bit” cho chuỗi 0–1. Đánh dấu một chu kỳ, biên độ, mốc khe và chỗ đổi mức. Với phổ, ghi $f$ (Hz hoặc kHz), loại biên độ hoặc PSD và các vạch/dải tần tính được.

Sau khi thay dữ kiện, tính lại những tham số suy ra từ nguồn trước khi chạy. Ví dụ, khi đổi tốc độ bit cần kiểm tra đồng thời chu kỳ nguồn, số mẫu tích phân và cách căn trễ. Khi đổi tần số sóng mang, kiểm tra tần số lấy mẫu, thông dải hoặc thành phần cao tần ở đầu ra bộ nhân. [2], [4]
