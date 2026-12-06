#import "config.typ": *

= Phụ lục: thiết lập và thao tác trong MATLAB Simulink
== Chạy mô hình và quan sát tín hiệu
#step(1, [Mở mô hình cần khảo sát trong `MATLAB Simulink`. Kiểm tra
  các khối nguồn và bộ lọc theo bảng thông số của từng phần.])
#step(2, [Trong `Model Settings`, chọn bộ giải rời rạc với bước cố định.
  Đặt bước lấy mẫu đúng với Sample time của nguồn và tần số lấy mẫu của bộ lọc.])
```simulink
Solver type: Fixed-step
Solver: discrete (no continuous states)
Fixed-step size: 1/50000 hoặc 1/100000
Stop time: 0.2
```
#step(3, [Nhấn `Run`. Mở Scope1 để quan sát các nhánh điều chế;
  mở Scope2 để so sánh thông tin gốc và tín hiệu sau thu. Chọn cửa sổ
  20 ms cho thông tin 200 Hz, 4 ms cho thông tin 1 kHz.])
#step(4, [Mở Spectrum Analyzer tại từng điểm đo trước và sau lọc.
  Giữ cùng thang tần số khi đối chiếu các ảnh của một mô hình.])
```simulink
Spectrum type: Power
Spectrum units: dBm
Plot as two-sided spectrum: bật
Reference load: 1 ohm
RBW: 50 Hz
```
Các khung trên ghi tên trường và giá trị thiết lập trong giao diện,
không phải chương trình thực thi. Khi đọc phổ hai phía, cặp đỉnh đối
xứng biểu diễn cùng một thành phần thực.

== Thay đổi hệ số điều chế và bộ lọc chọn biên
#step(1, [Với DSB-FC, mở `Sine Wave1` và đổi Amplitude thành `2.5`;
  mở `Sine Wave2` và đổi Amplitude thành `2`. Giữ `Constant = 5`.
  Chạy lại và đối chiếu Scope1 với đường bao lý thuyết 15 V và 5 V.])
#step(2, [Với SSB, cấu hình `Digital Filter Design1` như sau,
  nhấn `Design Filter` để áp dụng thiết kế rồi chạy lại mô hình.])
```simulink
Response type: Lowpass
Design method: FIR - Window
Window: Hamming
Specify order: 200
Fs: 100000 Hz
Fc: 10000 Hz
Scale Passband: bật
```
#step(3, [Giữ `Digital Filter Design2` ở bậc 30, Fs = 100 kHz,
  Fc = 2 kHz. Quan sát Spectrum Analyzer2 để kiểm tra chọn 9 kHz;
  Spectrum Analyzer3 và Spectrum Analyzer4 kiểm tra trước và sau lọc thu.])
#step(4, [Lưu trường hợp thay đổi thành mô hình riêng. Các ảnh của
  cấu hình ban đầu và cấu hình chọn LSB phải được nhận diện rõ để tránh
  dùng kết quả của hai thiết lập khác nhau cho cùng một nhận xét.])
