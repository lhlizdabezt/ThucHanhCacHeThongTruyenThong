#import "config.typ": *
= Phụ lục: Thông số khối và ảnh kiểm tra bổ sung

== Phép sai phân và thiết lập thời gian

Bản kiểm tra dùng khối `Discrete Transfer Fcn` để hiện thực phép sai phân chia chu kỳ mẫu. Hai khối Constant phía sau bộ lọc lấy giá trị theo mục 3.4. Chu kỳ tín hiệu là 20 µs; bước solver là 10 µs để biểu diễn cả sườn lên và sườn xuống của xung lấy mẫu có độ rộng 50%.

```simulink
Discrete Transfer Fcn
Numerator: [50000 -50000]
Denominator: [1 0]
Sample time: 1/50000
Solver: ode4 (Runge-Kutta)
Type: Fixed-step
Fixed-step size: 1e-5
Stop time: 0.2
```

== Khối lấy mẫu và chuyển tốc độ

Khối `Pulse Generator` phát xung chu kỳ 20 µs, độ rộng 50%. `Sample and Hold` chốt tại sườn lên, trạng thái ban đầu bằng 0. `Rate Transition` đưa tín hiệu sang chu kỳ mẫu 20 µs theo đúng yêu cầu đề.

```simulink
Pulse Generator
Period (secs): 1/50000
Pulse Width (% of period): 50
Sample and Hold
Trigger type: Rising edge
Initial condition: 0
Rate Transition
Output port sample time: 1/50000
```

#shot(
  "083248",
  [Thông số Pulse Generator dùng để tạo thời điểm lấy mẫu.],
  width: 52%,
)
#shot(
  "083234",
  [Thông số Sample and Hold: chốt sườn lên và trạng thái đầu bằng 0.],
  width: 72%,
)
#shot("083243", [Rate Transition đặt chu kỳ mẫu đầu ra bằng 20 µs.], width: 72%)

== Hệ số căn chỉnh của mô hình thực hành

Khối `Add` thực hiện phép trừ; khối `Divide` chia tín hiệu đã trừ DC cho hệ số biên độ. Cần kiểm tra đúng dấu của `Add` và thứ tự hai cổng vào `Divide`.

```simulink
Add
List of signs: +-
Divide
Number of inputs: */
FM Modulator Passband
Carrier frequency (Hz): 5000
Initial phase (rad): 0
Frequency deviation (Hz): 1000 hoặc 2000
```

#shot("083355", [Hằng số trừ DC ban đầu trong sơ đồ thực hành.], width: 78%)
#shot(
  "083401",
  [Hệ số chia 6 × 10⁸ ở một lần thử trước; mô hình lưu cuối dùng 7,2 × 10⁸.],
  width: 78%,
)
#shot("083413", [Dấu cộng và trừ trong khối Add.], width: 55%)

== Phổ bổ sung từ các mô hình kiểm tra

#block(breakable: false)[
  Các ảnh được chụp trực tiếp từ Spectrum Analyzer sau khi chạy mô hình 0,2 s. Phổ hai phía dùng thang dBm và tải tham chiếu 1 Ω. Độ rộng phân giải hiển thị là 25 Hz trước khâu thu và 200 Hz sau lọc. Thang dBm sau bình phương đạo hàm chỉ dùng để so sánh các thành phần, không biểu thị công suất phát thực tế.
]

#spectrum(
  "mod1000_spectrum",
  [Phổ thông tin 500 Hz ở đầu vào bộ điều chế trong lần chạy kiểm tra.],
)
#spectrum("mod1000_spectrum1", [Phổ FM với độ lệch 1 kHz trong mô hình phát.])
#spectrum(
  "fixed1000_spectrum1",
  [Phổ FM trước khâu thu của bản dùng sai phân, độ lệch 1 kHz.],
)
#spectrum(
  "fixed1000_spectrum2",
  [Phổ sau FIR bậc 330, trước khâu trừ DC, độ lệch 1 kHz.],
)
#spectrum(
  "fixed1000_spectrum3",
  [Phổ sau trừ DC và chuẩn hóa biên độ, độ lệch 1 kHz.],
)
#spectrum(
  "fixed2000_spectrum1",
  [Phổ FM với độ lệch 2 kHz theo thông số riêng của câu 4.],
)
#spectrum(
  "fixed2000_spectrum2",
  [Phổ sau FIR bậc 330, trước khâu trừ DC, độ lệch 2 kHz.],
)
#spectrum(
  "fixed2000_spectrum3",
  [Phổ tín hiệu thu sau trừ DC và chuẩn hóa biên độ, độ lệch 2 kHz.],
)
