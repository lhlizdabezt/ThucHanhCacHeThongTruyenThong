#import "config.typ": *
#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.10": *

#set document(
  title: "Báo cáo Lab 01 - Giới thiệu MATLAB Simulink",
  author: meta.name,
  keywords: ("Lab 01", "", "Simulink", "FIR", "Hamming"),
)
#set page(paper: "a4", margin: (left: 2.5cm, right: 2cm, top: 2cm, bottom: 2cm))
// Quy cách chung theo mục I của hướng dẫn trình bày của Khoa.
// Hộp dòng 1 em + leading 0,5 em tạo khoảng cách hai đường cơ sở 19,5 pt.
#set text(
  font: "Times New Roman",
  size: 13pt,
  lang: "vi",
  fill: ink,
  top-edge: 0.8em,
  bottom-edge: -0.2em,
)
#set par(
  justify: true,
  leading: 0.5em,
  spacing: 0.85em,
  first-line-indent: (amount: 1.25cm, all: true),
)
#set heading(numbering: "1.1.1")
#show heading: set text(font: "Times New Roman", size: 13pt, weight: "bold")
#show heading: set par(first-line-indent: 0pt)
#show heading.where(level: 1): it => [
  #pagebreak(weak: true)
  #block(above: 10pt, below: 8pt)[
    #it
    #v(3pt)
    #line(length: 100%, stroke: 0.6pt + ink)
  ]
]
#show link: set text(fill: blue)
#show link: underline
#show ref: set text(fill: blue)
// Times New Roman không có bảng OpenType MATH; Cambria Math chỉ phục vụ
// ký hiệu toán học, còn toàn bộ văn bản, tiêu đề, bảng và chú thích dùng TNR.
#show math.equation: set text(font: "Cambria Math", size: 13pt)
#set math.equation(numbering: "(1)")
#set figure(gap: 5pt)
#set figure.caption(separator: [: ])
#show figure.caption: caption => [
  #set par(first-line-indent: 0pt, justify: true)
  #context text(font: "Times New Roman", size: 13pt)[
    #text(weight: "bold")[#caption.supplement #caption.counter.display(
        caption.numbering,
      )]#caption.separator#caption.body
  ]
  #v(0.10cm)
]
#show table: set par(first-line-indent: 0pt, justify: false)
#show outline: set par(first-line-indent: 0pt)
#show: codly-init.with()
#codly(
  languages: codly-languages,
  stroke: 0.55pt + rgb("#777777"),
  radius: 2pt,
  fill: luma(98%),
  inset: 8pt,
  display-icon: false,
  breakable: false,
)
#show raw: set text(font: "Times New Roman", size: 13pt)
#show raw.where(block: false): it => box(
  fill: gray,
  inset: (
    x: 2pt,
    y: 1pt,
  ),
  stroke: 0.4pt + luma(89%),
  radius: 1.5pt,
)[#it]

// Bìa một trang, khung kép lấy phong cách từ báo cáo ASIC được cung cấp.
#set page(numbering: none, footer: none)
#rect(width: 100%, height: 100%, stroke: 2pt + ink, inset: 7pt)[
  #rect(width: 100%, height: 100%, stroke: 0.65pt + ink, inset: 15pt)[
    #set par(justify: false, leading: 0.5em, first-line-indent: 0pt)
    #align(center)[
      *ĐẠI HỌC QUỐC GIA THÀNH PHỐ HỒ CHÍ MINH* \
      *TRƯỜNG ĐẠI HỌC KHOA HỌC TỰ NHIÊN* \
      *KHOA ĐIỆN TỬ - VIỄN THÔNG* \
      BỘ MÔN VIỄN THÔNG VÀ MẠNG
      #v(1.1cm)
      #block(width: 100%, inset: 10pt, fill: pale, stroke: 0.7pt + blue)[
        *THỰC HÀNH CÁC HỆ THỐNG TRUYỀN THÔNG* \
        *Lớp: 24DTV_DKD2*
      ]
      #v(1.3cm)
      *BÁO CÁO THỰC HÀNH LAB 01*
      #v(0.6cm)
      #text(fill: blue, weight: "bold")[GIỚI THIỆU MATLAB SIMULINK]
      #v(0.4cm)
      #line(length: 10cm, stroke: 0.7pt + ink)
      #v(0.4cm)
      Tạo nguồn tín hiệu, phân tích tín hiệu \
      và thiết kế bộ lọc số FIR
    ]
    #v(1.4cm)
    #grid(
      columns: (4.8cm, 1fr),
      row-gutter: 9pt,
      [*Giảng viên hướng dẫn:*], [#meta.teacher],
      [*Sinh viên thực hiện:*], [#meta.name],
      [*Mã số sinh viên:*], [#meta.id],
      [*Lớp học phần:*], [#meta.class],
      [*Đơn vị đào tạo:*],
      [Khoa Điện tử - Viễn thông \
        Trường Đại học Khoa học Tự nhiên, ĐHQG-HCM],
    )
    #v(1fr)
    #align(center)[*Thành phố Hồ Chí Minh* \
      *Tháng 10 năm 2026*]
  ]
]
#pagebreak()
#set page(numbering: "1", footer: context [
  #set par(first-line-indent: 0pt)
  #line(length: 100%, stroke: 0.4pt + luma(65%))
  #v(3pt)
  #align(right)[#counter(page).display()]
])
#counter(page).update(1)
#outline(title: [MỤC LỤC], depth: 2)
#v(0.7cm)
#note([Phạm vi báo cáo], [
  Báo cáo giải toàn bộ 15 câu trong Bài 1 của giáo trình được cung cấp [1].
  Kết quả quan sát dùng các ảnh thực hành được cung cấp.
  Đồ thị đối chiếu và giá trị FIR tính lại được ghi rõ nguồn, để phân biệt
  với ảnh chụp từ Simulink.
])
#pagebreak()
#heading(numbering: none, outlined: false)[DANH MỤC CHỮ VIẾT TẮT]
#block[
  #set par(first-line-indent: 0pt, justify: false)
  #tab(
    (2.2cm, 1fr),
    [*Ký hiệu*],
    [*Ý nghĩa*],
    [FIR],
    [Bộ lọc có đáp ứng xung hữu hạn (Finite Impulse Response).],
    [DC],
    [Thành phần một chiều (Direct Current).],
    [Hz],
    [Hertz, đơn vị tần số: một chu kỳ trong một giây.],
    [kHz],
    [Kilohertz, bằng 1 000 Hz.],
    [dB],
    [Decibel, đơn vị biểu diễn độ lợi theo thang logarit.],
    [V],
    [Volt, đơn vị điện áp.],
    [s],
    [Giây, đơn vị thời gian.],
    [ms],
    [Mili giây, bằng 0,001 giây.],
  )
]
Ký hiệu của từng đại lượng trong công thức được giải thích tại nơi sử dụng.
Tên khối và tên trường thông số được giữ theo giao diện MATLAB Simulink để
thuận tiện đối chiếu với giáo trình và ảnh thực hành.
#pagebreak()
#outline(title: [DANH MỤC HÌNH], target: figure.where(kind: image))
#pagebreak()
#outline(title: [DANH MỤC BẢNG], target: figure.where(kind: table))
#pagebreak()

= Mục tiêu và thiết lập chung
Mục tiêu của Lab 01 là làm quen với MATLAB Simulink; thiết lập các khối nguồn,
quan sát tín hiệu bằng Scope và Spectrum Analyzer; khảo sát ảnh hưởng của
thời gian lấy mẫu, phép nhân tín hiệu và bộ lọc FIR thông thấp [1, tr. 1–7].

== Đối chiếu yêu cầu
#figure(
  tab(
    (1.1fr, 1.8fr, 0.6fr),
    [*Mục giáo trình*],
    [*Nội dung phải thực hiện*],
    [*Số câu*],
    [1.1],
    [Nguồn sine và ba thời gian lấy mẫu],
    [2],
    [1.2],
    [Nguồn nhị phân, xác suất bit 0 và tốc độ bit],
    [3],
    [2.1],
    [Phổ của tín hiệu sine 1 kHz],
    [1],
    [2.2],
    [Biểu thức, dạng sóng và phổ sau bộ nhân],
    [3],
    [3],
    [Phổ trước/sau lọc; đáp ứng và thay đổi bậc FIR],
    [6],
    [*Tổng*],
    [*Giải đầy đủ theo thứ tự đề bài*],
    [*15*],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Đối chiếu các câu của Lab 01],
)

== Quy ước và cách thực hiện
Tín hiệu sine dùng đúng biểu thức của giáo trình:
$ x(t) = A sin(omega t + phi), quad omega = 2 pi f. $ <eq-sine>
Trong đó $A$ là biên độ; $f$ là tần số (Hz); $omega$ là tần số góc
(rad/s); $phi$ là pha ban đầu (rad). Ký hiệu $T_s$ chỉ thời gian lấy mẫu,
$F_s$ chỉ tần số lấy mẫu và $T$ chỉ chu kỳ của sine:
$ F_s = 1/T_s, quad T = 1/f, quad t_n = n T_s. $ <eq-sampling>
Mỗi nguồn được nối với khối quan sát đúng theo hình của giáo trình. Với mô hình
rời rạc, đặt bước mô phỏng tương thích với thời gian lấy mẫu của các khối.
Nguồn nhị phân phát một mẫu trong mỗi khung; nguồn sine đặt Bias bằng 0 và
Phase bằng 0 nếu không có yêu cầu khác. Khi xem tín hiệu kHz, thu hẹp cửa sổ
Scope xuống vài mili giây để nhìn được các chu kỳ.

Ảnh chụp được giữ nguyên nội dung. Tên các khối và trường nhập liệu được giữ
như trong phần mềm để có thể đối chiếu thao tác; phần diễn giải dùng tiếng Việt.
Giáo trình ghi các hình được thực hiện trên MATLAB R2025a [1, tr. 4]. Báo cáo
không suy đoán phiên bản phần mềm từ ảnh cung cấp.

= Tạo nguồn tín hiệu
== Nguồn sine - Câu 1: thiết lập và quan sát
*Yêu cầu:* tạo sine có biên độ 2 V, tần số 1 kHz, pha 0 và Sample time
bằng `1/10000`; quan sát tín hiệu tại Scope [1, tr. 5].

#step(1, [Từ $f = 1000$ Hz, xác định tần số góc và chu kỳ:])
$
  omega = 2 pi times 1000 = 2000 pi " rad/s", quad
  T = 1/1000 = 0.001 " s" = 1 " ms".
$
#step(2, [Thay $A = 2$, $phi = 0$ vào @eq-sine:])
$ x(t) = 2 sin(2000 pi t). $ <eq-sine2>
#step(3, [Xác định tần số lấy mẫu và số mẫu trong một chu kỳ:])
$
  T_s = 1/10000 = 0.0001 " s", quad F_s = 10000 " Hz", quad
  T/T_s = 10.
$
Nhập Amplitude = `2`, Bias = `0`, Frequency (rad/sec) = `1000*2*pi`,
Phase = `0`, Sample time = `1/10000`. Sơ đồ gồm Sine Wave nối trực tiếp Scope.
#pair(
  "220319",
  "220912",
  [Mô hình nguồn sine và thông số của Câu 1],
  height: 5cm,
)
#step(4, [Chạy mô phỏng, chọn khoảng thời gian vài chu kỳ và quan sát:])
#shot(
  "220239",
  [Dạng sóng sine 1 kHz với 10 mẫu mỗi chu kỳ],
  height: 5.4cm,
) <fig-sine10>
Dạng sóng tuần hoàn với chu kỳ 1 ms. Scope biểu diễn mẫu dạng bậc thang.
Biên độ của sine liên tục là 2 V; với 10 mẫu/chu kỳ và pha 0, mẫu lớn nhất
chỉ đạt $2 sin(2 pi/5) approx 1.9021$ V. Vì vậy, đỉnh trên Scope thấp hơn 2 V
không đồng nghĩa với đặt sai biên độ nguồn.

== Nguồn sine - Câu 2: thay đổi thời gian lấy mẫu
*Yêu cầu:* lần lượt đặt $T_s = 1/(2f)$, $1/(5f)$ và $1/(15f)$; vẽ và nhận xét.

#step(
  1,
  [Từ biểu thức sine và $t_n=n T_s$, tín hiệu tại các thời điểm lấy mẫu là:],
)
$ x[n] = x(n T_s) = 2 sin(2 pi f n T_s). $ <eq-discrete>
#step(2, [Đổi ba giá trị Sample time thành đại lượng cụ thể:])
#figure(
  tab(
    (1fr, 1fr, 1fr, 1fr),
    [*$T_s$*],
    [*Thời gian (s)*],
    [*$F_s$ (Hz)*],
    [*Mẫu/chu kỳ*],
    [$1/(2f)$],
    [0,0005],
    [2 000],
    [2],
    [$1/(5f)$],
    [0,0002],
    [5 000],
    [5],
    [$1/(15f)$],
    [0,000066667],
    [15 000],
    [15],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Các chế độ lấy mẫu của Câu 2],
)

*Trường hợp $T_s = 1/(2f)$.* Thay vào @eq-discrete:
$
  x[n] = 2 sin(2 pi f n/(2f)) = 2 sin(pi n) = 0,
  quad n = 0, 1, 2, dots.
$
#shot(
  "221015",
  [Scope tại hai mẫu/chu kỳ; trục tung được tự động phóng đến mức $10^(-15)$],
  height: 6cm,
)
Với pha bằng 0, mọi mẫu đều nằm ở điểm qua 0 của sine. Những dao động rất nhỏ
trong ảnh ở cỡ $10^(-15)$ là sai số số học khi tính sine, không phải tín hiệu
có biên độ vài volt. Đây là trường hợp ở đúng biên Nyquist và không bảo toàn
được thông tin biên độ/pha của sine đang xét. Khi lựa chọn tốc độ lấy mẫu để
tránh chồng phổ, dùng điều kiện $F_s > 2f_("max")$ thay vì lấy dấu bằng.

*Trường hợp $T_s = 1/(5f)$.* Khi đó:
$ x[n] = 2 sin(2 pi n/5). $
Một chu kỳ gồm năm mẫu có giá trị xấp xỉ:
$
  (x[0], x[1], x[2], x[3], x[4])
  = (0, 1.9021, 1.1756, -1.1756, -1.9021).
$
#shot("221212", [Dạng sóng với 5 mẫu mỗi chu kỳ], height: 5.8cm)
Tín hiệu không bị suy biến thành 0, nhưng các bậc thang còn lớn và hình dạng
sine biểu diễn khá thô. Số mẫu nhỏ cũng khiến đỉnh của sine liên tục không
nhất thiết xuất hiện đúng trên lưới lấy mẫu.

*Trường hợp $T_s = 1/(15f)$.* Khi đó:
$ x[n] = 2 sin(2 pi n/15), quad F_s = 15000 " Hz". $
#shot("221247", [Dạng sóng với 15 mẫu mỗi chu kỳ], height: 5.8cm)
Số mẫu tăng lên 15 trong một chu kỳ nên đường bậc thang bám dạng sine tốt hơn.
Mẫu dương lớn nhất xấp xỉ $2 sin(8 pi/15) approx 1.9890$ V, gần biên độ 2 V.
Chu kỳ tín hiệu vẫn là 1 ms; thay Sample time thay đổi mật độ biểu diễn,
không thay đổi tần số của nguồn.
#note([Kết luận Câu 2], [Hai mẫu/chu kỳ không phù hợp với sine pha 0 đang xét;
  5 mẫu/chu kỳ biểu diễn thô; 15 mẫu/chu kỳ cho hình dạng rõ và gần sine hơn.])

== Nguồn nhị phân - Câu 1: tốc độ 10 bit/s
*Yêu cầu:* đặt Probability of a zero = 0,5 và Sample time = `1/10`;
quan sát tại Scope [1, tr. 5–6].

#step(1, [Dùng Bernoulli Binary Generator nối Scope; chọn một mẫu/khung.])
#step(2, [Với một mẫu tương ứng một bit, thời gian của một bit là:])
$ R_b = 10 " bit/s", quad T_b = T_s = 1/R_b = 0.1 " s". $
#pair(
  "221429",
  "221423",
  [Thông số nguồn Bernoulli và chuỗi nhị phân quan sát ở 10 bit/s],
  height: 5.5cm,
)
#step(3, [Đọc tín hiệu: mức 0 tương ứng bit 0, mức 1 tương ứng bit 1.])
Mỗi vị trí bit dài 0,1 s. Khi hai hoặc nhiều bit liên tiếp giống nhau, Scope
giữ cùng một mức trong nhiều khoảng bit; độ rộng đoạn phẳng lúc đó là bội
của 0,1 s. Vì vậy không được suy ra tốc độ bit chỉ từ khoảng cách giữa các
cạnh chuyển mức. Giá trị khởi tạo Auto tạo một chuỗi ngẫu nhiên cụ thể;
một lần mô phỏng không bắt buộc có đúng 50% bit 0 và 50% bit 1.

== Nguồn nhị phân - Câu 2: ý nghĩa xác suất bit 0
*Yêu cầu:* thay Probability of a zero từ 0 đến 1 và giải thích.

#step(1, [Gọi $p_0$ là giá trị nhập trong Probability of a zero. Theo định nghĩa
  của khối [2], xác suất của hai mức là:])
$ P(b=0) = p_0, quad P(b=1) = 1-p_0, quad 0 <= p_0 <= 1. $
#step(2, [Xét các trường hợp tiêu biểu:])
#figure(
  tab(
    (0.7fr, 2fr),
    [*$p_0$*],
    [*Kết quả và ý nghĩa*],
    [0],
    [Luôn phát bit 1; Scope giữ mức 1.],
    [0,5],
    [Hai mức có cùng xác suất; chuỗi cụ thể vẫn ngẫu nhiên.],
    [1],
    [Luôn phát bit 0; Scope giữ mức 0.],
    [$0 < p_0 < 1$],
    [Tăng $p_0$ làm bit 0 có xu hướng xuất hiện nhiều hơn.],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Ý nghĩa Probability of a zero],
)

#pair(
  "221559",
  "221456",
  [Hai ảnh mức không đổi: bên trái mức 1, bên phải mức 0],
  height: 4.4cm,
)
Hai hình trên phù hợp với hai trường hợp biên $p_0=0$ và $p_0=1$. Các ảnh
Scope không hiển thị cửa sổ tham số tại thời điểm chụp, nên chúng được dùng
để minh họa mức tín hiệu, không để khẳng định các giá trị xác suất trung gian.
#shot(
  "221532",
  [Một chuỗi nhị phân ngẫu nhiên có cả mức 0 và mức 1],
  height: 4.5cm,
)
#step(3, [Kết luận: Probability of a zero điều khiển xác suất xuất hiện bit 0,
  không điều khiển biên độ mức logic và không tự thay đổi tốc độ bit.])

== Nguồn nhị phân - Câu 3: tốc độ 10 kbit/s
*Yêu cầu:* đổi Sample time để nguồn phát có tốc độ 10 kbit/s.
#step(1, [Đổi đơn vị: $R_b = 10 times 10^3 = 10000$ bit/s.])
#step(2, [Giữ một mẫu/khung và tính thời gian lấy mẫu:])
$ T_s = T_b = 1/10000 = 10^(-4) " s" = 100 " μs". $
#step(3, [Nhập `1/10000` vào Sample time; thu hẹp trục thời gian Scope.])
#pair(
  "221759",
  "221751",
  [Thiết lập `1/10000` và Scope khi phát 10 kbit/s],
  height: 4.5cm,
)
#note([Kết quả Câu 3], [Sample time cần nhập là `1/10000` s; tốc độ phát tăng
  1 000 lần so với 10 bit/s ban đầu.])

= Phân tích tín hiệu
== Miền tần số - Câu 1: phổ sine 1 kHz
*Yêu cầu:* Sine Wave có biên độ 1 V, tần số 1 kHz, Sample time `1/10000`;
quan sát Spectrum Analyzer và nhận xét [1, tr. 6].

#step(1, [Đặt nguồn $x(t)=sin(2000 pi t)$, $F_s=10000$ Hz; nối cùng nguồn
  vào Scope và Spectrum Analyzer.])
#step(2, [Thiết lập tần số lấy mẫu của bộ phân tích đúng 10 kHz. Giáo trình
  yêu cầu bật Buffer Input trên khối Spectrum Scope; với giao diện khác,
  kiểm tra cấu hình bộ đệm tương ứng.])
#step(3, [Quan sát đỉnh phổ và xác định tần số:])
#shot(
  "222143",
  [Phổ của sine 1 kHz tại Spectrum Analyzer],
  height: 6.8cm,
) <fig-spectrum>
Đỉnh phổ chính nằm tại 1 kHz, phù hợp với tần số đặt ở Sine Wave. Vì Bias bằng
0, nguồn không có thành phần một chiều lý tưởng. Trong phổ một phía có một
thành phần dao động ở 1 kHz; nếu chuyển sang phổ hai phía sẽ có hai vạch đối
xứng tại $-1$ kHz và $+1$ kHz, cùng biểu diễn một sine thực.

Phần trải rộng quanh đỉnh trong ảnh là kết quả biểu diễn phổ từ một đoạn tín
hiệu hữu hạn và cấu hình phân tích; không được coi mọi điểm trên đường phổ
là một tần số mới của nguồn. Trục biên độ của Spectrum Analyzer phụ thuộc
chế độ hiển thị nên báo cáo chỉ xác nhận vị trí đỉnh, không suy đoán công suất
tuyệt đối từ ảnh chưa cung cấp đầy đủ thiết lập.
#note([Kết quả], [Nguồn sine có một thành phần tần số dao động là 1 kHz;
  tần số Nyquist của phép lấy mẫu là 5 kHz, lớn hơn 1 kHz.])

== Mạch nhân - Câu 1: biểu thức sau bộ nhân
*Yêu cầu:* một nguồn sine được chia vào cả hai ngõ vào Product như Hình 1.4
của giáo trình; xác định biểu thức sau nhân và các tần số [1, tr. 6–7].

#step(1, [Phân biệt phép nhân trong đề: hai ngõ vào nhận cùng tín hiệu,
  nên đầu ra là bình phương của sine:])
$ y(t) = x(t) x(t) = A^2 sin^2(omega t + phi). $
#step(2, [Áp dụng đồng nhất thức lượng giác cơ bản:])
$ sin^2(theta) = (1-cos(2 theta))/2. $
#step(3, [Thay $theta=omega t+phi$ và tách thành hai thành phần:])
$ y(t) = A^2/2 - A^2/2 cos(2 omega t + 2 phi). $ <eq-product-general>
#step(4, [Với $A=1$, $f=1000$ Hz và $phi=0$:])
$ y(t) = sin^2(2000 pi t) = 1/2 - 1/2 cos(4000 pi t). $ <eq-product>
Thành phần không đổi là $1/2$, tương ứng tần số 0 Hz. Thành phần dao động
có tần số góc $4000 pi$ rad/s, nên:
$ f_y = (4000 pi)/(2 pi) = 2000 " Hz" = 2 " kHz". $
Dấu trừ trước cosine thể hiện pha của thành phần dao động, không phải biên
độ âm. Biên độ thành phần cosine là 0,5 theo thang biên độ tuyến tính.

#note([Kết quả Câu 1], [Sau Product có thành phần một chiều 0,5 và một thành
  phần dao động 2 kHz. Tín hiệu liên tục lý tưởng nằm trong khoảng từ 0 đến 1.])
Chọn Sample time = `1/10000`, tức $F_s=10000$ Hz. Sau nhân, tần số lớn nhất
là 2 kHz; tốc độ lấy mẫu này thỏa $10000 > 2 times 2000$ và cho 5 mẫu mỗi
chu kỳ của tín hiệu sau nhân.

== Mạch nhân - Câu 2: dạng sóng và phổ
#step(1, [Nối Sine Wave vào cả hai ngõ Product; đầu ra nối Scope và Spectrum
  Analyzer. Đặt nguồn biên độ 1, pha 0, tần số `1000*2*pi`.])
#step(2, [Từ @eq-product, chu kỳ đầu ra là $T_y=1/2000=0.5$ ms.
  Tại $T_s=0.1$ ms, năm mẫu trong một chu kỳ lần lượt xấp xỉ:])
$
  (y[0], y[1], y[2], y[3], y[4])
  = (0, 0.9045, 0.3455, 0.3455, 0.9045).
$
#shot(
  "222620",
  [Scope của tín hiệu sau nhân; các mẫu đều không âm],
  height: 5cm,
)
#step(3, [Đối chiếu dạng sóng với phổ suy ra từ biểu thức:])
#figure(
  image("assets/product.svg", width: 100%, height: 5.3cm, fit: "contain"),
  caption: [Dạng sóng lấy mẫu và phổ biên độ của bình phương sine (tính lý thuyết)],
  supplement: [Hình],
)
Ảnh Scope phù hợp với các mẫu 0; 0,3455; 0,9045. Bộ ảnh không có phổ sau
Product được xác nhận đủ sơ đồ và thông số; phổ 0 Hz và 2 kHz ở hình đối
chiếu được tính trực tiếp từ @eq-product.

== Mạch nhân - Câu 3: số thành phần tần số
Kể cả một chiều, có *hai thành phần*: 0 Hz và 2 kHz. Chỉ đếm dao động,
có *một thành phần*: 2 kHz; không còn 1 kHz.

= Thiết kế lọc số
== Câu 1: phổ trước khi lọc
*Yêu cầu:* cộng hai sine có $f_1=1000$ Hz và $f_2=3000$ Hz; đặt Sample time
`1/30000`; quan sát Spectrum Analyzer1 [1, tr. 7].

#step(1, [Theo các cửa sổ tham số được cung cấp, hai nguồn có biên độ 1,
  Bias = 0, Phase = 0; tần số góc lần lượt `2*pi*1000` và `2*pi*3000`.])
#pair(
  "223402",
  "223410",
  [Thông số hai nguồn 1 kHz và 3 kHz, cùng Sample time `1/30000`],
  height: 5.2cm,
)
#step(2, [Cộng hai nguồn tại Add. Tín hiệu trước bộ lọc là:])
$ u(t) = sin(2000 pi t) + sin(6000 pi t). $ <eq-input-filter>
$ F_s = 30000 " Hz", quad T_s = 1/30000 " s" approx 33.333 " μs". $
#step(3, [Nối đầu ra Add vào Spectrum Analyzer1 và quan sát:])
#shot("223516", [Phổ trước lọc: hai đỉnh tại 1 kHz và 3 kHz], height: 5.5cm)

== Câu 2: số thành phần trước khi lọc
Biểu thức @eq-input-filter và ảnh phổ đều cho *hai thành phần dao động*,
tại 1 kHz và 3 kHz. Hai sine đều có pha 0 và không có Bias, nên không có
thành phần một chiều lý tưởng. Với $F_s=30000$ Hz, tần số Nyquist là 15 kHz,
đủ lớn để biểu diễn cả hai nguồn mà không chồng phổ.

#pagebreak(weak: true)

== Câu 3: thiết kế FIR Hamming bậc 10
*Yêu cầu:* Digital Filter Design dạng Lowpass, FIR - Window Hamming,
Specify order = 10, $F_s=30000$ Hz, $F_c=1500$ Hz; vẽ đáp ứng biên độ.

#step(1, [Chọn Lowpass; chọn FIR và phương pháp Window; đặt cửa sổ Hamming.])
#step(2, [Đặt Specify order = `10`, đơn vị Hz, Fs = `30000`, Fc = `1500`.
  Ảnh cung cấp còn cho thấy Scale Passband được bật.])
#shot(
  "223802",
  [Cấu hình FIR Hamming bậc 10 và đáp ứng biên độ từ Digital Filter Design],
  height: 10.4cm,
) <fig-filter10>
#step(3, [Kiểm tra: bậc 10 ứng với 11 hệ số. Tần số cắt chuẩn hóa theo
  tần số Nyquist là:])
$ W_c = F_c/(F_s/2) = 1500/15000 = 0.1. $
#step(4, [Quan sát đáp ứng: vùng tần số thấp có độ lợi gần 0 dB; biên độ giảm
  khi tần số tăng, kèm các điểm triệt và gợn ngoài vùng thấp.])
Đáp ứng trong @fig-filter10 có vùng chuyển tiếp rộng do bộ lọc bậc thấp.
Mục tiêu là giữ thành phần 1 kHz tốt hơn thành phần 3 kHz. Một bộ lọc FIR
hữu hạn không mặc nhiên triệt hết 3 kHz chỉ vì tần số này lớn hơn $F_c$.

#pagebreak(weak: true)

== Câu 4: đáp ứng tại 1 kHz, 3 kHz và tần số cắt
Ảnh đáp ứng không có con trỏ đặt đúng ba tần số cần đọc. Để đưa ra giá trị
có thể kiểm tra, bảng dưới dùng phép tính độc lập tương đương cấu hình
`fir1(10,0.1,'low',hamming(11),'scale')`. Đây là số liệu tính lại, không phải
giá trị đo bằng con trỏ trên ảnh. Cách chuẩn hóa và số hệ số đối chiếu theo
tài liệu chính thức của MATLAB [3].

#step(1, [Giữ đúng $F_s=30000$ Hz, $F_c=1500$ Hz, bậc 10, Hamming và
  chuẩn hóa độ lợi tại một chiều bằng 1.])
#step(2, [Tính độ lợi biên độ tại ba tần số bằng đáp ứng tần số của các hệ
  số FIR. Quy đổi độ lợi tuyến tính $G$ sang dB:])
$ G_("dB") = 20 log_(10)(G). $ <eq-db>
Ở đây $G$ là tỉ số biên độ đầu ra/đầu vào của riêng một thành phần sine.
Không dùng $10 log_(10)$ cho một tỉ số biên độ.
#figure(
  tab(
    (1fr, 1fr, 1fr),
    [*Tần số*],
    [*Độ lợi $G$*],
    [*$G_("dB")$*],
    [1 kHz],
    [0,918783],
    [−0,735743 dB],
    [1,5 kHz ($F_c$)],
    [0,825714],
    [−1,663409 dB],
    [3 kHz],
    [0,455537],
    [−6,829519 dB],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Đáp ứng tính lại của FIR bậc 10 với Scale Passband],
) <tab-gain>
#step(3, [Ví dụ thay số tại 3 kHz:])
$ G_("dB")(3000) = 20 log_(10)(0.455537) approx -6.829519 " dB". $
#step(4, [Diễn giải: nguồn 1 kHz biên độ 1 cho biên độ ổn định xấp xỉ
  0,918783; nguồn 3 kHz biên độ 1 còn xấp xỉ 0,455537.])
Mức biên độ của thành phần 3 kHz chỉ còn khoảng 49,58% so với thành phần
1 kHz ở đầu ra. Hai thành phần đầu vào có cùng biên độ, nên bộ lọc phân biệt
chúng theo tần số nhưng bậc 10 chưa cho mức suy giảm cao tại 3 kHz.

#note([Cách hiểu $F_c$], [Giao diện mô tả $F_c$ là điểm cắt danh định 6 dB.
  Với cửa sổ ngắn và chuẩn hóa Scale Passband, độ lợi thực tại tần số nhập
  không nhất thiết bằng đúng −6 dB. Kết quả tính lại ở đây là −1,663409 dB;
  không thay giá trị này bằng −6 dB chỉ theo dòng mô tả của giao diện.])
Các giá trị độ lợi làm tròn đến sáu chữ số thập phân. Khi cần đối chiếu trực
tiếp trên máy thực hành, xuất hệ số từ Digital Filter Design rồi dùng `freqz`
tại đúng các tần số 1000, 1500 và 3000 Hz.

== Câu 5: phổ sau lọc và so sánh
#step(1, [Nối đầu ra Digital Filter Design vào Spectrum Analyzer; dùng cùng
  tần số lấy mẫu 30 kHz cho hai bộ phân tích trước và sau lọc.])
#step(2, [Quan sát hai phổ; bỏ qua giai đoạn quá độ đầu khi đánh giá biên độ
  ổn định. Hai ảnh dưới thể hiện các đỉnh tại 1 kHz và 3 kHz.])
#shot(
  "223539",
  [Phổ sau lọc trong bộ ảnh; thành phần 3 kHz giảm so với thành phần 1 kHz],
  height: 5.4cm,
)
#shot(
  "225139",
  [Scope ba ngõ: sine 1 kHz, tổng hai sine và tín hiệu sau lọc],
  height: 6cm,
)
#step(3, [So sánh theo biểu thức đầu vào và @tab-gain:])
#figure(
  tab(
    (1fr, 1fr, 1fr),
    [*Thành phần*],
    [*Trước lọc*],
    [*Sau lọc bậc 10*],
    [1 kHz],
    [Biên độ 1],
    [Biên độ ≈ 0,918783],
    [3 kHz],
    [Biên độ 1],
    [Biên độ ≈ 0,455537],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [So sánh biên độ ổn định tính lại trước và sau lọc],
)
Sau lọc bậc 10 vẫn có *hai thành phần dao động*: 1 kHz và 3 kHz; thành phần
3 kHz suy giảm mạnh hơn. Không kết luận đầu ra chỉ còn 1 kHz khi phổ vẫn có
đỉnh 3 kHz và độ lợi tại 3 kHz khác 0. Bộ lọc không sinh thêm tần số trong
chế độ tuyến tính ổn định; các thay đổi chủ yếu là biên độ và pha.

== Câu 6: thay đổi bậc 15, 20 và 30
*Yêu cầu:* giữ nguyên Lowpass, Hamming, $F_s=30000$ Hz và $F_c=1500$ Hz;
thay Specify order lần lượt thành 15, 20, 30; vẽ đáp ứng và nhận xét.

#step(1, [Thay Specify order = `15`, thiết kế lại bộ lọc và quan sát:])
#shot(
  "225233",
  [Đáp ứng biên độ của FIR Hamming bậc 15 trong ảnh thực hành],
  height: 7cm,
)
#step(2, [Thay Specify order = `20`, giữ các trường còn lại và quan sát:])
#shot(
  "225244",
  [Đáp ứng biên độ của FIR Hamming bậc 20 trong ảnh thực hành],
  height: 7cm,
)
Bậc 15 có 16 hệ số và bậc 20 có 21 hệ số. So với bậc 10, đoạn suy giảm
trở nên dốc hơn và vùng chuyển tiếp thu hẹp. Các điểm triệt dịch chuyển
theo bậc; không nên so sánh hiệu quả lọc chỉ bằng vị trí một điểm triệt.
Để đánh giá đúng hai tín hiệu của bài, cần đọc riêng độ lợi tại 1 kHz và 3 kHz.

#step(3, [Thay Specify order = `30`, giữ nguyên Fs, Fc và Hamming:])
#shot(
  "225254",
  [Đáp ứng biên độ của FIR Hamming bậc 30 trong ảnh thực hành],
  height: 7cm,
)
#step(4, [Tính lại độ lợi tại hai tần số nguồn với cùng cấu hình chuẩn hóa:])
#figure(
  tab(
    (0.7fr, 1fr, 1fr, 1fr),
    [*Bậc*],
    [*Tại 1 kHz (dB)*],
    [*Tại 3 kHz (dB)*],
    [*Tại 1,5 kHz (dB)*],
    [10],
    [−0,735743],
    [−6,829519],
    [−1,663409],
    [15],
    [−1,394826],
    [−13,401338],
    [−3,167677],
    [20],
    [−1,968407],
    [−20,613847],
    [−4,513014],
    [30],
    [−2,258271],
    [−39,039203],
    [−5,828228],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Đối chiếu bốn bậc FIR bằng phép tính độc lập],
)
Bậc 30 giảm thành phần 3 kHz còn khoảng 0,011170 lần biên độ đầu vào,
tương ứng −39,039203 dB. Thành phần 1 kHz còn khoảng 0,771057 lần biên độ
đầu vào, nên cũng suy giảm. Đối với cấu hình cụ thể này, tăng bậc cải thiện
việc loại 3 kHz nhưng không đồng nghĩa với biên độ 1 kHz tiến về 1.
Vùng chuyển tiếp đang nằm gần các tần số cần giữ và cần loại.

Số hệ số tăng từ 11 lên 16, 21 và 31. Do đó lượng tính toán và độ trễ tăng
khi nâng bậc. Nếu mục tiêu của bài là giảm rõ thành phần 3 kHz, bậc 30 cho
kết quả tốt nhất trong bốn bậc được khảo sát; đổi lại phải chấp nhận suy giảm
1 kHz và chi phí thực hiện cao hơn.

#figure(
  image(
    "assets/filter_comparison.svg",
    width: 100%,
    height: 9cm,
    fit: "contain",
  ),
  caption: [Đáp ứng bốn bậc trên cùng trục; đồ thị tính lại theo Hamming và
    chuẩn hóa độ lợi một chiều],
  supplement: [Hình],
)
#shot(
  "225348",
  [Scope sau khảo sát bậc cao: ngõ ra gần dạng sine 1 kHz hơn],
  height: 6cm,
)
Đồ thị chung giúp so sánh trong cùng thang đo: bậc lớn làm vùng chuyển tiếp
hẹp hơn và độ suy giảm tại 3 kHz tăng trong nhóm cấu hình này. Ảnh Scope
cuối cho thấy đầu ra gần sine tần số thấp; tuy nhiên chỉ nhìn dạng sóng không
đủ chứng minh thành phần 3 kHz bằng 0. Ảnh này không hiển thị bậc bộ lọc,
nên chỉ được dùng minh họa hình dạng sau khảo sát, không gán một bậc cụ thể.
#note([Kết luận Câu 6], [Trong bốn cấu hình, độ lợi 3 kHz lần lượt khoảng
  −6,83; −13,40; −20,61 và −39,04 dB khi bậc tăng 10 → 15 → 20 → 30.
  Bộ lọc bậc 30 phân tách hai thành phần rõ hơn, còn tín hiệu 1 kHz vẫn bị suy giảm.])

= Tổng hợp kết quả và kiểm tra
#figure(
  tab(
    (1fr, 2fr),
    [*Nội dung*],
    [*Kết quả chính*],
    [Nguồn sine],
    [2 V; 1 kHz; chu kỳ 1 ms; 10 mẫu/chu kỳ ở Fs = 10 kHz.],
    [Thay Sample time],
    [2 mẫu/chu kỳ suy biến ở pha 0; 5 mẫu thô; 15 mẫu rõ hơn.],
    [Nguồn nhị phân],
    [10 bit/s: Ts = 0,1 s; 10 kbit/s: Ts = 0,0001 s.],
    [Probability of a zero],
    [Xác suất bit 0; hai giá trị biên 0 và 1 cho chuỗi mức 1 và mức 0.],
    [Phổ sine],
    [Một thành phần dao động 1 kHz.],
    [Bình phương sine],
    [Một chiều 0,5 và cosine 2 kHz có biên độ 0,5.],
    [Trước lọc],
    [Hai thành phần: 1 kHz và 3 kHz.],
    [Sau lọc bậc 10],
    [Còn cả hai thành phần; độ lợi 1 kHz ≈ 0,9188 và 3 kHz ≈ 0,4555.],
    [Nâng bậc FIR],
    [Bậc 30 giảm 3 kHz khoảng 39,04 dB; đồng thời giảm 1 kHz khoảng 2,26 dB.],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Tổng hợp kết quả Lab 01],
)

== Kiểm tra tính nhất quán
Các tần số góc đều đổi từ Hz theo $omega=2 pi f$. Sample time được đổi theo
$F_s=1/T_s$; nguồn nhị phân dùng một mẫu cho một bit. Phổ sau Product được
xác định từ bình phương sine, không nhầm với nhân hai nguồn tần số khác nhau.
Kết luận về lọc phân biệt rõ suy giảm và triệt hoàn toàn. Giá trị độ lợi FIR
được tính theo đúng lựa chọn Scale Passband thể hiện trên ảnh.

== Giới hạn dữ liệu
Bộ nguồn cung cấp gồm một PDF giáo trình và 44 ảnh PNG. Không có mô hình
`.slx`, dữ liệu tín hiệu xuất từ Simulink hay tệp hệ số lọc đã xuất.
Do đó các con số FIR là phép tính đối chiếu theo cấu hình trên ảnh; các ảnh
Scope/Spectrum Analyzer là bằng chứng quan sát. Báo cáo không khẳng định
đã chạy lại mô hình Simulink từ những ảnh này.

= Tài liệu tham khảo
[1] Khoa Điện tử - Viễn thông, Bộ môn Viễn thông và Mạng, Trường Đại học
Khoa học Tự nhiên, ĐHQG-HCM, “Bài 1: Giới thiệu MATLAB Simulink,”
_Giáo trình thực hành Các hệ thống truyền thông_, 2026, tr. 1–7.

[2] MathWorks, “Bernoulli Binary Generator,” tài liệu khối nguồn nhị phân.
#link("https://www.mathworks.com/help/comm/ref/bernoullibinarygenerator.html")[Tài liệu chính thức].
Truy cập ngày 03/10/2026.

[3] MathWorks, “fir1,” tài liệu thiết kế FIR theo phương pháp cửa sổ.
#link("https://www.mathworks.com/help/signal/ref/fir1.html")[Tài liệu chính thức].
Truy cập ngày 03/10/2026.

[4] MathWorks, “Sine Wave,” tài liệu khối tạo sine của Simulink.
#link("https://www.mathworks.com/help/simulink/slref/sinewave.html")[Tài liệu chính thức].
Truy cập ngày 03/10/2026. Công thức và thông số nguồn sine được đối chiếu
với tài liệu này; yêu cầu bài tập và thứ tự lời giải theo [1].


= Phụ lục: tái kiểm tra giá trị FIR
Đoạn MATLAB dưới đây cho phép tính lại ba giá trị đáp ứng trong Câu 4 và
so sánh bốn bậc của Câu 6. `fir1` thiết kế bộ lọc theo cửa sổ Hamming;
`freqz` đánh giá đáp ứng tại đúng các tần số cần kiểm tra. Các lệnh là phương
tiện đối chiếu số liệu, không bổ sung một bài toán lý thuyết ngoài yêu cầu.

```matlab
Fs = 30000;
Fc = 1500;
fkiemtra = [1000 1500 3000];
for N = [10 15 20 30]
    b = fir1(N,Fc/(Fs/2),'low',hamming(N+1),'scale');
    H = freqz(b,1,2*pi*fkiemtra/Fs);
    G = abs(H);
    GdB = 20*log10(G);
    fprintf('Bac %d\n',N);
    disp(table(fkiemtra(:),G(:),GdB(:), ...
        'VariableNames',{'TanSo_Hz','DoLoi','DoLoi_dB'}));
end
```

Phép tính độc lập dùng cửa sổ Hamming đối xứng và chuẩn hóa tại một chiều,
đối chiếu với quy ước của `fir1`. Khi có mô hình gốc, nên thay `b` trong
phần kiểm tra bằng hệ số xuất trực tiếp từ Digital Filter Design để xác
nhận kết quả của đúng mô hình thực hành.
