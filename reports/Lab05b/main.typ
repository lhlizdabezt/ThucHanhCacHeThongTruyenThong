#import "config.typ": *
#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.10": *

#set document(
  title: "Báo cáo Lab 05b - Điều chế, băng thông và BER của BPSK, QPSK",
  author: meta.name,
  keywords: ("Lab 05b", "", "BPSK", "QPSK", "BER", "Simulink"),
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
  spacing: 0.65em,
  first-line-indent: (amount: 1.25cm, all: true),
)
#set heading(numbering: "1.1.1")
#show heading: set text(font: "Times New Roman", size: 13pt, weight: "bold")
#show heading: set par(first-line-indent: 0pt)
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
#show table: set par(
  first-line-indent: 0pt,
  justify: false,
  leading: 0.25em,
  spacing: 0.2em,
)
#show outline: set par(first-line-indent: 0pt)
#show: codly-init.with()
#codly(
  languages: codly-languages
    + (
      simulink: (name: "MATLAB Simulink", color: blue),
      matlab: (name: "MATLAB", color: blue),
    ),
  stroke: 0.55pt + rgb("#777777"),
  radius: 2pt,
  fill: luma(98%),
  inset: (x: 8pt, y: 3pt),
  display-icon: false,
  breakable: false,
)
#show raw: set text(font: "Times New Roman", size: 13pt)
#show raw.where(block: true): set par(
  leading: 0.25em,
  spacing: 0pt,
  first-line-indent: 0pt,
)
#show raw.where(block: false): it => box(
  fill: gray,
  inset: (
    x: 2pt,
    y: 1pt,
  ),
  stroke: 0.4pt + luma(89%),
  radius: 1.5pt,
)[#it]



#set page(numbering: none, footer: none)
#rect(width: 100%, height: 100%, stroke: 2pt + ink, inset: 7pt)[
  #rect(width: 100%, height: 100%, stroke: 0.65pt + ink, inset: 15pt)[
    #set par(justify: false, leading: 0.5em, first-line-indent: 0pt)
    #align(center)[
      *ĐẠI HỌC QUỐC GIA THÀNH PHỐ HỒ CHÍ MINH* \
      *TRƯỜNG ĐẠI HỌC KHOA HỌC TỰ NHIÊN* \
      *KHOA ĐIỆN TỬ - VIỄN THÔNG* \
      BỘ MÔN VIỄN THÔNG VÀ MẠNG
      #v(1.05cm)
      #block(width: 100%, inset: 10pt, fill: pale, stroke: 0.7pt + blue)[
        *THỰC HÀNH CÁC HỆ THỐNG TRUYỀN THÔNG* \
        *Lớp: 24DTV_DKD2*
      ]
      #v(1.15cm)
      *BÁO CÁO THỰC HÀNH LAB 05b*
      #v(0.65cm)
      #text(fill: blue, weight: "bold")[ĐIỀU CHẾ VÀ GIẢI ĐIỀU CHẾ SỐ]
      #v(0.35cm)
      #line(length: 10cm, stroke: 0.7pt + ink)
      #v(0.45cm)
      Điều chế và giải điều chế BPSK, QPSK \
      Khảo sát băng thông và tỉ lệ lỗi bit
      #v(0.35cm)
      *Phần 5–10*
    ]
    #v(1.2cm)
    #grid(
      columns: (4.7cm, 1fr),
      row-gutter: 10pt,
      [*Giảng viên hướng dẫn:*], [ThS. Ngô Minh Nghĩa],
      [*Sinh viên thực hiện:*], [Lương Hải Long],
      [*Mã số sinh viên:*], [],
      [*Lớp học phần:*], [24DTV_DKD2],
      [*Đơn vị đào tạo:*],
      [Khoa Điện tử - Viễn thông \
        Trường Đại học Khoa học Tự nhiên, ĐHQG-HCM],
    )
    #v(1fr)
    #align(center)[*Thành phố Hồ Chí Minh* \
      *Tháng 11 năm 2026*]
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

#show heading.where(level: 1): it => block(
  width: 100%,
  sticky: true,
  above: 9pt,
  below: 11pt,
)[
  #set par(first-line-indent: 0pt)
  #it
  #v(3pt)
  #line(length: 100%, stroke: 0.6pt + ink)
]
#set heading(numbering: (part, ..rest) => numbering(
  "1.1.",
  part + 4,
  ..rest.pos(),
))
#let q(n, title) = heading(level: 2, numbering: none)[Câu #n. #title]
#let fig(name, cap, width: 100%, alt: none) = [
  #figure(
    image("assets/" + name + ".png", width: width, alt: if alt == none {
      "Ảnh minh họa MATLAB Simulink, mô tả dưới hình."
    } else { alt }),
    caption: cap,
    supplement: [Hình],
  )
  #label(name)
]
#let pics(a, ac, b, bc, widths: (100%, 100%)) = grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  align: (center + top, center + top),
  fig(a, ac, width: widths.at(0)), fig(b, bc, width: widths.at(1)),
)
#let data = csv("ber.csv").slice(1)
#let datum(model, mode, db) = data.find(row => (
  row.at(0) == model and row.at(1) == mode and row.at(2) == db
))
#let br(model) = {
  let rows = data.filter(row => row.at(0) == model and row.at(1) == "1")
  figure(
    tab(
      (1.1fr, 1fr, 1.65fr, 1.45fr),
      table.header([*$E_b\/N_0$ (dB)*], [*Bit lỗi*], [*Bit so sánh*], [*BER*]),
      ..rows.map(row => (row.at(2), row.at(4), row.at(5), row.at(3))).flatten(),
      align: right,
    ),
    caption: [Kết quả quét $E_b\/N_0$ từ 0 đến 10 dB cho #if model == "ber_bpsk" [BPSK] else [QPSK].],
    supplement: [Bảng],
    kind: table,
  )
}
#let modes(model) = {
  let eb = datum(model, "1", "5")
  let es = datum(model, "2", "5")
  figure(
    tab(
      (1.35fr, 1.1fr, 0.8fr, 1.05fr, 1.25fr),
      table.header(
        [*Chế độ*],
        [*Mức (dB)*],
        [*Bit lỗi*],
        [*Bit so sánh*],
        [*BER*],
      ),
      [$E_b\/N_0$],
      [5],
      eb.at(4),
      eb.at(5),
      eb.at(3),
      [$E_s\/N_0$],
      [5],
      es.at(4),
      es.at(5),
      es.at(3),
      align: (left, right, right, right, right),
    ),
    caption: [BER của #if model == "ber_bpsk" [BPSK] else [QPSK] ở cùng giá trị đặt 5 dB trong hai chế độ.],
    supplement: [Bảng],
    kind: table,
  )
}



#{
  set par(leading: 0.25em, spacing: 0pt, first-line-indent: 0pt)
  outline(title: [MỤC LỤC], depth: 1)
}

#v(14pt)
#heading(numbering: none, outlined: false)[DANH SÁCH CHỮ VIẾT TẮT]

#table(
  columns: (1.3fr, 3fr, 3.5fr),
  inset: 6pt,
  stroke: 0.4pt + luma(70%),
  table.header([*Ký hiệu*], [*Tên tiếng Anh*], [*Nghĩa tiếng Việt*]),
  [AWGN], [Additive white Gaussian noise], [Nhiễu Gauss trắng cộng],
  [BER], [Bit error rate], [Tỉ lệ lỗi bit],
  [BPSK], [Binary phase-shift keying], [Điều chế dịch pha nhị phân],
  [QPSK], [Quadrature phase-shift keying], [Điều chế dịch pha bốn trạng thái],
  [$I$], [In-phase], [Thành phần đồng pha],
  [$Q$], [Quadrature], [Thành phần vuông pha],
)

#pagebreak(weak: true)
#heading(numbering: none, outlined: false)[DANH SÁCH HÌNH]
#{
  set par(leading: 0.17em, spacing: 0pt, first-line-indent: 0pt)
  outline(title: none, target: figure.where(kind: image))
}

#pagebreak(weak: true)
#heading(numbering: none, outlined: false)[DANH SÁCH BẢNG]
#{
  set par(leading: 0.25em, spacing: 0.1em, first-line-indent: 0pt)
  outline(title: none, target: figure.where(kind: table))
}

#heading(numbering: none, outlined: false)[PHẠM VI VÀ QUY ƯỚC]

Báo cáo trình bày Phần 5–10 của bài thực hành “Điều chế và giải điều chế số” [1]. Phần 5 và Phần 7 khảo sát tín hiệu qua từng khối phát, thu. Phần 6 và Phần 8 đối chiếu băng thông tính từ tốc độ ký hiệu với phổ quan sát. Phần 9 và Phần 10 đo tỉ lệ lỗi bit trên kênh nhiễu Gauss trắng cộng (AWGN).

Trong báo cáo, $T_b$ là thời gian một bit, $T_s$ là thời gian một ký hiệu và $T_m$ là chu kỳ lấy mẫu ở nhánh sóng mang. $R_b$ và $R_s$ lần lượt là tốc độ bit và tốc độ ký hiệu. Ký hiệu $r$ chỉ hệ số uốn của bộ lọc tạo dạng xung, $f_c$ chỉ tần số sóng mang. Băng thông dải gốc $W_("SSB")$ được đọc từ 0 Hz đến biên dương của phổ. Băng thông dải qua $W_("DSB")$ là độ rộng toàn dải quanh sóng mang dương.

Các ảnh Scope, Spectrum Analyzer và chòm sao ghi lại tín hiệu của các mô hình tương ứng. Các bảng BER lấy số đếm tích lũy từ lần chạy kiểm tra trên MATLAB Simulink R2025b. Giá trị trên khối Display trong ảnh sơ đồ ghi trạng thái tại lần chụp ảnh. Báo cáo giữ nguyên tên trường cấu hình để có thể đối chiếu trực tiếp với giao diện.

#pagebreak(weak: true)
= Điều chế và giải điều chế BPSK

Mạch theo Hình 5.9 của đề [1]. Nguồn Bernoulli phát bit, bộ điều chế tạo ký hiệu dải gốc và `Product1` chuyển tín hiệu lên sóng mang 10 kHz. Ở bộ thu, `Product2` nhân lại với sóng mang đồng bộ. Khối tích phân và xả gom các mẫu trong một bit trước khi bộ giải điều chế quyết định giá trị thu.

#fig(
  "bpsk-model",
  [Mô hình điều chế và giải điều chế BPSK theo Hình 5.9 của đề.],
)

#q(1, [Xác định tốc độ bit])

Nguồn Bernoulli đặt xác suất phát bit 0 bằng 0,5 và chọn hạt giống tự động. Khung chứa một bit nên thời gian giữa hai bit bằng giá trị `Sample time` của nguồn. Từ @user-bpsk-gen, ta có

$
  T_b = 1/1000 " s" = 1 " ms", quad
  R_b = 1/T_b = 1000 " bit/s".
$

BPSK mang một bit trong mỗi ký hiệu. Do đó $T_s = T_b = 1 " ms"$ và $R_s = R_b = 1000 " baud"$.

#fig(
  "user-bpsk-gen",
  [Nguồn Bernoulli BPSK, mỗi khung chứa một bit.],
  width: 70%,
)

#q(2, [Chức năng và tham số hai khối dải gốc])

#step(1, [Ánh xạ bit ở bộ phát])
Khối `BPSK Modulator Baseband` biểu diễn hai giá trị bit bằng hai điểm đối cực trên trục thực. Với `Phase offset (rad)` bằng 0, khối dùng điểm $+1$ cho bit 0 và điểm $-1$ cho bit 1. Hai trạng thái cách nhau $pi$ rad. Hình minh họa lý thuyết trong [1] gán pha 0 cho bit 1. Ở mô hình này, cả bộ phát lẫn bộ thu dùng cùng quy ước của khối Simulink nên nhãn bit được khôi phục đúng.

#step(2, [Quyết định bit ở bộ thu])
Khối `BPSK Demodulator Baseband` nhận ký hiệu thu sau phép tích phân. `Hard decision` trả về bit 0 hoặc 1 theo vùng quyết định. Khi đặt `Phase offset (rad)` bằng 0, bộ thu dùng dấu phần thực để phân biệt hai trạng thái. Góc pha tham chiếu được đặt giống ở hai đầu để dấu của ký hiệu tương ứng đúng với bit phát.

#pics(
  "user-bpsk-mod",
  [Pha tham chiếu của bộ điều chế BPSK.],
  "gui-bpsk-demod",
  [Quyết định cứng và pha tham chiếu của bộ giải điều chế BPSK.],
)

#q(3, [Xác định chu kỳ tích phân])

Hai sóng mang có biên độ 1 V, tần số $f_c = 10 " kHz"$ và chu kỳ lấy mẫu $T_m = 1\/100000 " s"$. Mỗi cửa sổ quyết định bao trọn một bit. Số mẫu cần cộng là

$ N = T_b/T_m = (1\/1000)/(1\/100000) = 100. $

Vì vậy đặt `Integration period (number of samples)` bằng 100 và `Offset (number of samples)` bằng 0. Khối cộng 100 mẫu, đưa ra kết quả và xóa bộ cộng để xử lý bit tiếp theo. Cửa sổ bắt đầu từ mẫu đầu của ký hiệu. Độ trễ một bit quan sát được ở đầu ra dùng để căn chỉnh bộ đếm lỗi, tách biệt với thông số `Offset`.

#fig(
  "gui-bpsk-integrate",
  [Bộ tích phân BPSK đặt 100 mẫu mỗi cửa sổ, độ lệch 0 mẫu.],
  width: 54%,
)

#q(4, [Dạng sóng tại Scope1 và Scope2])

#step(1, [Đọc các ngõ của Scope1])
Từ trên xuống trong @bpsk-scope1 là ký hiệu dải gốc, sóng mang 10 kHz và tín hiệu sau `Product1`. Đặt $a$ là mức ký hiệu $+1$ hoặc $-1$. Tích $a sin(2 pi f_c t)$ giữ biên độ sóng mang. Khi $a$ đổi dấu, tín hiệu đảo pha $pi$ rad. Một bit kéo dài 1 ms, ứng với 10 chu kỳ sóng mang. Cùng một vị trí trong chu kỳ, đỉnh dương của sóng mang ứng với đỉnh âm của tín hiệu điều chế khi ký hiệu bằng $-1$.

#fig(
  "bpsk-scope1",
  [Scope1 BPSK. Từ trên xuống là ký hiệu dải gốc, sóng mang và tín hiệu sau bộ nhân phát.],
)

#step(2, [Đọc các ngõ của Scope2])
Từ trên xuống trong @bpsk-scope2 là bit phát, tín hiệu sau `Product2`, kết quả tích phân và bit thu. Bộ nhân thu đưa sóng mang về thành phần chậm có dấu $a$ và thành phần dao động ở $2 f_c = 20 " kHz"$, như thấy từ

$ a sin^2(2 pi f_c t) = a/2 (1 - cos(4 pi f_c t)). $

Trong 100 mẫu có đúng 10 chu kỳ sóng mang và 20 chu kỳ của thành phần 20 kHz. Thành phần dao động cộng lại bằng 0, còn tổng phần chậm là $100 a\/2 = 50 a$. Vì vậy ngõ tích phân nhận hai mức xấp xỉ $+50$ và $-50$ để bộ thu quyết định bit. Trên @bpsk-scope2, mức 1 của bit phát từ 1 đến 2 ms xuất hiện ở bit thu từ 2 đến 3 ms.

#fig(
  "bpsk-scope2",
  [Scope2 BPSK. Từ trên xuống là bit phát, tín hiệu sau bộ nhân thu, tổng 100 mẫu và bit thu.],
  width: 82%,
)

#grid(
  columns: (1.9fr, 1fr),
  gutter: 12pt,
  align: (left + top, center + horizon),
  [
    #step(3, [Căn chỉnh và kiểm tra bit thu])
    Khối #raw("Find Delay") báo trễ 1 bit (1 ms). Căn #raw("Receive delay") bằng 1, bộ đếm ghi 0 lỗi trên 10 000 bit sau 10 s (@bpsk-display).
  ],
  fig("bpsk-display", [Bộ đếm lỗi và độ trễ BPSK.]),
)

#pagebreak(weak: true)
= Băng thông của tín hiệu BPSK

Theo Hình 5.10 của đề [1], đặt bộ lọc `Raised Cosine Transmit Filter` giữa bộ điều chế BPSK và khối lấy phần thực. Bộ lọc có dạng căn bậc hai, độ dài 10 ký hiệu, 10 mẫu ra mỗi ký hiệu và hệ số khuếch đại 1. `Spectrum Analyzer1` nhận phần thực của tín hiệu sau lọc. `Spectrum Analyzer2` nhận tín hiệu đã nhân với sóng mang 10 kHz. Hai máy phân tích lần lượt nhận tín hiệu ở 10 kHz và 100 kHz. Ở nhánh nhân, mỗi mẫu dải gốc được giữ qua 10 bước lấy mẫu của sóng mang.

#fig("bpsk-bw-model", [Mô hình đo phổ BPSK theo Hình 5.10 của đề.])
#pics(
  "user-bpsk-filter",
  [Bộ lọc BPSK ở lần chạy $r = 0.5$, với 10 mẫu ra mỗi ký hiệu.],
  "user-bpsk-real",
  [Chọn phần thực của tín hiệu BPSK sau bộ lọc.],
)

#pagebreak(weak: true)
#q(1, [Quan sát phổ với hệ số uốn bằng 1])

Phổ dải gốc trên @bpsk-sa1-r1 tập trung quanh 0 Hz. Máy hiển thị nửa dương của phổ thực, với dốc suy giảm rõ gần 1 kHz. Sau phép nhân với sóng mang, @bpsk-sa2-r1 cho thấy dải phổ dương tập trung quanh 10 kHz và trải xấp xỉ từ 9 đến 11 kHz. Hai phía của dải quanh 10 kHz mang phổ đã dịch từ hai nửa của phổ dải gốc.

#fig(
  "bpsk-sa1-r1",
  [Spectrum Analyzer1 của BPSK với $r = 1$, phổ dải gốc một phía.],
  width: 93%,
)
#fig(
  "bpsk-sa2-r1",
  [Spectrum Analyzer2 của BPSK với $r = 1$, phổ dải qua quanh 10 kHz.],
  width: 93%,
)

#pagebreak(weak: true)
#q(2, [Tính và đối chiếu băng thông khi hệ số uốn bằng 1])

#step(1, [Thay tốc độ ký hiệu vào công thức của bài giảng])
Dùng quan hệ băng thông dải gốc và dải qua ở Phần A của đề [1]. Với $R_s = 1000 " baud"$ và $r = 1$,

$ W_("SSB") = (1+r) R_s/2 = (1+1) 1000/2 " Hz" = 1000 " Hz". $
$ W_("DSB") = (1+r) R_s = (1+1) times 1000 " Hz" = 2000 " Hz". $

#step(2, [Xác định các biên và so sánh với ảnh phổ])
Quanh sóng mang dương, các biên danh định là $f_c - W_("SSB") = 9 " kHz"$ và $f_c + W_("SSB") = 11 " kHz"$. Khi đọc phổ thực nghiệm, biên có thể dịch nhẹ tùy mức chọn và độ phân giải của máy phân tích. Do bộ lọc chỉ trải trên 10 ký hiệu, ngoài biên danh định vẫn quan sát được phần phổ nhỏ. Dùng mốc thấp hơn đỉnh của dải phổ chính 20 dB để đối chiếu. Khi $r=1$, phổ đo được có biên dải gốc khoảng 0,93 kHz và dải qua từ 9,09 đến 10,91 kHz, tức khoảng 1,82 kHz. Các độ rộng đo theo ngưỡng này nhỏ hơn biên danh định do sườn bộ lọc đã suy giảm trước biên.

#q(3, [Tính lại và kiểm tra khi hệ số uốn bằng 0,5])

Chỉ thay `Rolloff factor` từ 1 xuống 0,5 và giữ nguyên tốc độ ký hiệu, sóng mang cùng các điểm đo. Thay $r = 0.5$ vào hai biểu thức trên cho

$ W_("SSB") = (1+0.5) 1000/2 " Hz" = 750 " Hz". $
$ W_("DSB") = (1+0.5) times 1000 " Hz" = 1500 " Hz". $

Biên dải gốc dịch về 0,75 kHz. Dải qua danh định trải từ 9,25 đến 10,75 kHz. So với trường hợp $r = 1$, mỗi biên dải qua tiến gần sóng mang 250 Hz, nên toàn dải thu hẹp 500 Hz, tương ứng 25%. Với cùng mốc 20 dB dưới đỉnh, @bpsk-sa1-r05 cho biên dải gốc khoảng 0,70 kHz và @bpsk-sa2-r05 cho dải qua từ 9,29 đến 10,71 kHz, rộng khoảng 1,41 kHz.

#pagebreak(weak: true)
#fig("bpsk-sa1-r05", [Spectrum Analyzer1 của BPSK với $r = 0.5$.], width: 93%)
#fig("bpsk-sa2-r05", [Spectrum Analyzer2 của BPSK với $r = 0.5$.], width: 93%)


#pagebreak(weak: true)
= Điều chế và giải điều chế QPSK

Mạch theo Hình 5.11 của đề [1]. Khối tách phần thực và phần ảo đưa ký hiệu dải gốc vào hai nhánh $I$ và $Q$. Hai nhánh dùng cùng tần số 10 kHz và lệch pha $pi\/2$. Bộ cộng ghép hai tín hiệu lên cùng một sóng mang. Ở đầu thu, hai bộ nhân đồng bộ và hai khối tích phân khôi phục các thành phần $I$, $Q$ để tái tạo ký hiệu phức.

#fig(
  "qpsk-model",
  [Mô hình điều chế và giải điều chế QPSK theo Hình 5.11 của đề.],
)

#q(1, [Xác định tốc độ bit và tốc độ baud])

#step(1, [Tính tốc độ nguồn])
Nguồn có thời gian một bit $T_b = 1\/2000 " s"$. Tham số `Samples per frame` bằng 2, nên mỗi khung chứa hai bit và có chu kỳ $2T_b = 1 " ms"$. Tốc độ nguồn là

$ R_b = 1/T_b = 1/(1\/2000 " s") = 2000 " bit/s". $

#step(2, [Quy đổi từ bit sang ký hiệu])
Một khung hai bit tạo đúng một ký hiệu QPSK. Do đó

$
  R_s = R_b/2 = 2000/2 " baud" = 1000 " baud", quad
  T_s = 1/R_s = 1 " ms".
$

Hai bit có thể xuất hiện đồng thời ở cổng dạng khung. Khi trải thành chuỗi nối tiếp, khoảng thời gian giữa hai bit vẫn là 0,5 ms.

#q(2, [Chức năng và tham số hai khối dải gốc])

#step(1, [Ánh xạ cặp bit thành một ký hiệu])
`QPSK Modulator Baseband` dùng `Input type = Bit` để nhận cặp bit. `Constellation ordering = Gray` đặt các cặp chỉ khác một bit vào hai điểm kề nhau. `Phase offset (rad)` bằng $pi\/4$ xoay bốn pha tới $pi\/4$, $3pi\/4$, $5pi\/4$ và $7pi\/4$. Phần thực $I$ và phần ảo $Q$ đều lấy các mức $plus.minus 1\/sqrt(2)$ ở các điểm này.

#step(2, [Khôi phục hai bit của ký hiệu])
`QPSK Demodulator Baseband` nhận ký hiệu phức ghép từ hai nhánh thu. `Hard decision` chọn điểm chòm sao theo vùng quyết định. `Output type = Bit` trả lại hai bit theo ánh xạ Gray. Bộ phát và bộ thu dùng cùng độ lệch pha $pi\/4$ để mỗi vùng quyết định trả về đúng nhãn bit đã phát.

#pics(
  "gui-qpsk-mod",
  [Cấu hình bộ phát QPSK, đầu vào bit, ánh xạ Gray và lệch pha $pi\/4$.],
  "gui-qpsk-demod",
  [Cấu hình bộ thu QPSK, đầu ra bit và quyết định cứng.],
)

#q(3, [Tính chu kỳ tích phân của hai nhánh])

Các khối `Sine Wave1` và `Sine Wave3` có pha 0. Các khối `Sine Wave2` và `Sine Wave4` có pha $pi\/2$. Với khối `Sine Wave` nhập tần số theo rad/s như @user-qpsk-carrier, tần số 10 kHz được đặt là $2 pi times 10000 " rad/s"$.

#pics(
  "user-qpsk-carrier",
  [Sóng mang nhánh $I$, chu kỳ lấy mẫu 10 µs.],
  "gui-qpsk-integrate",
  [Chu kỳ tích phân trên một nhánh thu QPSK.],
  widths: (76%, 100%),
)

Cả hai cửa sổ tích phân theo ký hiệu QPSK. Từ $T_s=1 " ms"$ và $T_m=10 " µs"$,

$ N = T_s/T_m = (1\/1000)/(1\/100000) = 100. $

Hai khối `Integrate and Dump` dùng cùng chu kỳ 100 mẫu và độ lệch 0 mẫu. Như vậy hai giá trị $I$ và $Q$ được đưa ra từ cùng một cửa sổ ký hiệu.

#q(4, [Dạng sóng tại Scope1 và Scope2])

#step(1, [Theo dõi cặp bit và hai nhánh phát])
Bốn ô trên @qpsk-scope1 lần lượt biểu diễn cặp bit trong khung, mức $I$, mức $Q$ và tín hiệu sau `Add`. Với cách mắc các pha 0 và $pi\/2$, phép cộng ở bộ phát là

$ s(t) = I sin(2 pi f_c t) + Q cos(2 pi f_c t). $

Trong một ký hiệu, hai hệ số giữ nguyên. Khi chuyển ký hiệu, đổi dấu một nhánh làm pha dịch $pi\/2$ theo một trong hai chiều. Đổi dấu cả hai nhánh làm pha dịch $pi$. Nếu lặp lại cặp bit, pha được giữ nguyên.

#fig(
  "qpsk-scope1",
  [Scope1 QPSK. Từ trên xuống là khung bit, nhánh $I$, nhánh $Q$ và tín hiệu dải qua.],
)

#step(2, [Thu hai thành phần và ghép bit])
Tại bộ thu, tích chéo giữa sóng sin và cos có tổng bằng 0 trong cửa sổ 100 mẫu. Tích cùng nhánh cho tổng $50 I$ và $50 Q$ tương ứng. Hai thành phần được ghép lại, rồi giải ánh xạ Gray theo đúng góc pha đã đặt.

#step(3, [Căn chỉnh hai dãy trên Scope2])
`Unbuffer1` và `Unbuffer2` trải các khung phát và thu thành chuỗi bit để quan sát. Trên @qpsk-scope2, xung ở dãy phát từ 0,5 đến 1 ms xuất hiện ở dãy thu từ 1,5 đến 2 ms. `Find Delay` báo trễ 2 bit, tức 1 ký hiệu hay 1 ms. Sau khi đặt `Receive delay` bằng 2, lần kiểm tra 10 s ghi nhận 0 lỗi trên 20 000 bit so sánh.

#fig(
  "qpsk-scope2",
  [Scope2 QPSK. Bit phát ở trên và bit thu sau giải điều chế ở dưới.],
)

#pagebreak(weak: true)
= Băng thông của tín hiệu QPSK

Mạch thực hiện theo Hình 5.12 của đề [1]. `Spectrum Analyzer1` đo tín hiệu dải gốc phức ở đầu ra bộ lọc căn cosin nâng. Hai nhánh $I$, $Q$ được nhân với hai sóng mang vuông pha rồi cộng lại. `Spectrum Analyzer2` đo ở sau bộ cộng.

#fig("qpsk-bw-model", [Mô hình đo phổ QPSK theo Hình 5.12 của đề.])

Bộ lọc giữ độ dài 10 ký hiệu và hệ số khuếch đại 1. Mô hình QPSK chọn 100 mẫu ra mỗi ký hiệu để khớp trực tiếp nhịp 100 kHz của bộ nhân sóng mang. Hai khối `Unbuffer` trải khung 100 mẫu trên hai nhánh trước khi nhân. Thay đổi số mẫu biểu diễn mỗi ký hiệu giữ nguyên tốc độ ký hiệu $R_s = 1000 " baud"$.

#fig(
  "gui-qpsk-filter",
  [Cấu hình bộ lọc QPSK tại $r = 1$, với 100 mẫu ra mỗi ký hiệu.],
  width: 54%,
)

#pagebreak(weak: true)
#q(1, [Quan sát phổ với hệ số uốn bằng 1])

Trên @qpsk-sa1-r1, phổ dải gốc hiển thị hai phía quanh 0 Hz và suy giảm mạnh gần hai biên $-1$ và $+1 " kHz"$. @qpsk-sa2-r1 cho thấy cụm phổ dải qua quanh 10 kHz, với hai sườn phổ ở khoảng 9 và 11 kHz. Phổ hai phía của tín hiệu phức ở máy thứ nhất và dải quanh sóng mang ở máy thứ hai được đọc theo hai quy ước băng thông đã nêu đầu báo cáo.

#fig(
  "qpsk-sa1-r1",
  [Spectrum Analyzer1 của QPSK với $r = 1$, hiển thị hai phía quanh 0 Hz.],
  width: 93%,
)
#fig(
  "qpsk-sa2-r1",
  [Spectrum Analyzer2 của QPSK với $r = 1$, hiển thị vùng quanh 10 kHz.],
  width: 93%,
)

#pagebreak(weak: true)
#q(2, [Tính và đối chiếu băng thông khi hệ số uốn bằng 1])

Dùng tốc độ ký hiệu $R_s = R_b\/2 = 1000 " baud"$ trong công thức băng thông của bài giảng [1]. Kết quả là

$ W_("SSB") = (1+1) 1000/2 " Hz" = 1000 " Hz". $
$ W_("DSB") = (1+1) times 1000 " Hz" = 2000 " Hz". $

Ở dải gốc, độ rộng từ $-1$ đến $+1 " kHz"$ của phần phổ chính là 2 kHz, ứng với $W_("SSB")=1 " kHz"$ tính theo một phía. Ở dải qua, khoảng từ 9 đến 11 kHz rộng 2 kHz, phù hợp với $W_("DSB")$. Đọc gần đúng trên lưới tần số ở mức 20 dB dưới đỉnh mỗi phổ, hai biên dải gốc ở khoảng −0,96 và +0,92 kHz. Hai biên dải qua ở khoảng 9,07 và 10,94 kHz, cho độ rộng khoảng 1,87 kHz. Phổ đo được có sườn chuyển tiếp và gợn do bộ lọc hữu hạn và phép ước lượng phổ.

#q(3, [Tính lại và kiểm tra khi hệ số uốn bằng 0,5])

Giữ $R_s$ và $f_c$ như cũ rồi thay $r = 0.5$ vào công thức. Khi đó

$ W_("SSB") = (1+0.5) 1000/2 " Hz" = 750 " Hz". $
$ W_("DSB") = (1+0.5) times 1000 " Hz" = 1500 " Hz". $

Biên danh định của phổ dải gốc là $plus.minus 0.75 " kHz"$. Quanh 10 kHz, hai biên danh định là 9,25 và 10,75 kHz. Cùng cách đọc tại mốc 20 dB dưới đỉnh, @qpsk-sa1-r05 cho hai biên xấp xỉ −0,73 và +0,69 kHz. @qpsk-sa2-r05 cho hai biên xấp xỉ 9,27 và 10,70 kHz, cách nhau khoảng 1,42 kHz. Ở cùng tốc độ 1000 baud và cùng $r$, băng thông danh định của QPSK bằng băng thông BPSK ở Phần 6.

#pagebreak(weak: true)
#fig("qpsk-sa1-r05", [Spectrum Analyzer1 của QPSK với $r = 0.5$.])
#fig("qpsk-sa2-r05", [Spectrum Analyzer2 của QPSK với $r = 0.5$.])


#pagebreak(weak: true)
= Tỉ lệ lỗi bit của điều chế BPSK

Mô hình Hình 5.13 của đề [1] truyền ký hiệu dải gốc qua kênh AWGN. `Constellation Diagram1` lấy tín hiệu ngay trước kênh và `Constellation Diagram2` lấy tín hiệu sau kênh. Bộ giải điều chế đưa ra bit cứng để `Error Rate Calculation` so với bit phát. Hai đầu vào bộ đếm đã đồng bộ trong mô hình này, nên `Receive delay` đặt bằng 0.

#fig("bpsk-ber-model", [Mô hình khảo sát BER của BPSK theo Hình 5.13 của đề.])

#q(1, [Giải thích các tham số của kênh AWGN])

#step(1, [Chọn đại lượng quy định mức nhiễu])
`Mode` xác định đại lượng mà khối dùng để đặt mức nhiễu. Với `Signal to noise ratio (Eb/No)`, giá trị 5 dB là tỉ số giữa năng lượng trên một bit $E_b$ và mật độ phổ công suất nhiễu $N_0$. Chế độ `Es/No` dùng năng lượng trên một ký hiệu $E_s$. Cần ghi rõ chế độ bên cạnh giá trị theo dB vì hai tỉ số có thể khác nhau.

#step(2, [Khai báo số bit trên một ký hiệu])
`Number of bits per symbol` là số bit $k$ tạo nên một ký hiệu. Đối với BPSK, $k = 1$. Một ký hiệu mang năng lượng của đúng một bit, nên $E_s = E_b$.

#step(3, [Khai báo công suất và thời gian ký hiệu])
`Input signal power, referenced to 1 ohm` là công suất tín hiệu mà khối dùng làm chuẩn khi xác định công suất nhiễu. Cấu hình dùng 1 W trên tải tham chiếu $1 Omega$, phù hợp với ký hiệu chuẩn hóa có môđun 1. `Symbol period` là thời gian một ký hiệu ở đầu vào kênh. Nguồn BPSK có $T_b = 1 " ms"$ và một bit trên mỗi ký hiệu, nên nhập $T_s = 1\/1000 " s"$. Giá trị này ứng với từng ký hiệu dù cổng truyền theo khung 200 ký hiệu.

#fig(
  "user-bpsk-eb",
  [Cấu hình kênh AWGN BPSK ở chế độ $E_b\/N_0 = 5 " dB"$.],
  width: 79%,
)

#q(2, [So sánh chòm sao tại 5 dB và 10 dB])

#step(1, [Xác định hai vị trí lý tưởng])
Trước kênh, hai ký hiệu có tọa độ $(+1,0)$ và $(-1,0)$ trên mặt phẳng $I$–$Q$. Sau kênh, điểm thu phân tán theo cả hai trục. Với pha tham chiếu bằng 0, biên quyết định giữa hai trạng thái nằm tại $I=0$.

#step(2, [Đọc độ phân tán trên cùng thang trục])
Ở 5 dB trong @bpsk-const5, hai cụm loe rộng về phía biên quyết định. Ở 10 dB trong @bpsk-const10, hai tâm cụm vẫn ở cùng vị trí và đám điểm gọn hơn. Khi $E_b\/N_0$ tăng với cùng công suất tín hiệu, kênh cộng nhiễu yếu hơn. Do đó xác suất điểm thu vượt sang phía bên kia của $I=0$ giảm. Mỗi ảnh cho thấy phân bố của một tập ký hiệu. Giá trị BER được lấy từ bộ đếm trên toàn lượt chạy.

#pics(
  "bpsk-const5",
  [Chòm sao BPSK sau AWGN tại $E_b\/N_0 = 5 " dB"$.],
  "bpsk-const10",
  [Chòm sao BPSK sau AWGN tại $E_b\/N_0 = 10 " dB"$.],
)

#q(3, [Đổi chế độ từ năng lượng bit sang năng lượng ký hiệu])

#step(1, [Quy đổi về cùng đại lượng])
Mỗi ký hiệu BPSK mang một bit, do đó

$ E_s = 1 times E_b = E_b, quad E_s/N_0 = E_b/N_0. $

Mức 5 dB trong hai chế độ tương ứng cùng mức nhiễu đối với tín hiệu BPSK. Giữ công suất vào, chu kỳ ký hiệu và điều kiện dừng, rồi đổi `Mode` như @gui-bpsk-es.

#fig(
  "gui-bpsk-es",
  [Kênh AWGN BPSK sau khi chuyển sang chế độ $E_s\/N_0 = 5 " dB"$.],
  width: 76%,
)

#step(2, [Đối chiếu các giá trị BER])
#modes("ber_bpsk") <bpsk-modes>

Hai lượt chạy trong @bpsk-modes lần lượt so sánh 17 000 và 18 800 bit để gặp 100 lỗi. Hai BER đều ở mức vài phần nghìn. Chênh lệch giữa hai lượt có thể xuất hiện do hiện thực ngẫu nhiên của nguồn bit và nhiễu. Quan hệ $E_s=E_b$ cho thấy việc đổi cách khai báo tỉ số ở cùng 5 dB không làm thay đổi mức nhiễu danh định.

#q(4, [Đo BER khi quét từ 0 đến 10 dB])

#step(1, [Thiết lập điều kiện dừng])
Nguồn Bernoulli dùng xác suất bit 0 bằng 0,5, hạt giống tự động, 200 bit mỗi khung và chu kỳ bit 1 ms. Khối đếm dùng `Entire frame`, bật `Stop simulation` và đặt ngưỡng 100 lỗi. Giữ `Maximum number of symbols` và `Stop Time` bằng `inf` để mỗi lượt dừng theo số lỗi.

```simulink
Error Rate Calculation
Computation mode          Entire frame
Output data               Port
Stop simulation           Bật
Target number of errors   100
Maximum number of symbols inf
```

#fig(
  "gui-ber-stop",
  [Cấu hình khối đếm lỗi khi khảo sát BPSK, với ngưỡng dừng 100 lỗi.],
  width: 52%,
)

#step(2, [Tính BER từ bộ đếm])
Ngõ ra `Error Rate Calculation` gồm BER, số bit lỗi và tổng số bit đã so sánh. Ký hiệu $N_"lỗi"$ là số bit sai và $N_"so sánh"$ là tổng số bit đã đối chiếu. Tại mỗi mức $E_b\/N_0$, tính

$ "BER" = N_"lỗi"/N_"so sánh". $

Chẳng hạn tại 5 dB, có 100 lỗi trong 17 000 bit, nên

$ "BER" = 100/17000 approx 5.882 times 10^(-3). $

#br("ber_bpsk") <bpsk-sweep>

#step(3, [Nhận xét về số liệu đo])
BER giảm từ $7.857 times 10^(-2)$ ở 0 dB xuống $3.790 times 10^(-6)$ ở 10 dB. Ở 10 dB, cần so sánh hơn 26 triệu bit để gặp đủ 100 lỗi. Tại 0, 2 và 6 dB, số lỗi lần lượt là 110, 105 và 101, vượt ngưỡng 100 vì khối xử lý trọn khung 200 bit trước khi dừng. @bpsk-sweep dùng số lỗi thực tế ở từng lượt để tính BER.

#pagebreak(weak: true)
= Tỉ lệ lỗi bit của điều chế QPSK

Mô hình theo Hình 5.14 của đề [1]. Nguồn Bernoulli có chu kỳ bit 0,5 ms và 200 bit mỗi khung. Bộ phát nhóm thành 100 ký hiệu QPSK trên khung 0,1 s, nên $T_s = 1 " ms"$. Kênh AWGN khai báo 2 bit mỗi ký hiệu và công suất chuẩn 1 W. Bộ phát và bộ thu cùng dùng Gray, lệch pha $pi\/4$ và trao đổi dữ liệu theo bit. Hai khối `Unbuffer` đưa bit phát và bit thu về từng mẫu để bộ đếm so sánh.

#fig("qpsk-ber-model", [Mô hình khảo sát BER của QPSK theo Hình 5.14 của đề.])

#q(1, [Đổi chế độ từ năng lượng bit sang năng lượng ký hiệu])

#step(1, [Xác định mức năng lượng bit tương đương])
Vì một ký hiệu mang hai bit, năng lượng của ký hiệu bằng hai lần năng lượng trung bình trên bit. Ở dạng tuyến tính và dạng dB, ta có

$ E_s = 2 E_b, quad E_s/N_0 = 2 E_b/N_0. $
$ (E_s\/N_0)_"dB" = (E_b\/N_0)_"dB" + 10 log_10(2). $

Khi đổi `Mode` từ $E_b\/N_0$ sang $E_s\/N_0$ và giữ cùng giá trị đặt 5 dB, mức tương đương trên mỗi bit là

$ (E_b\/N_0)_"dB" = 5 - 10 log_10(2) approx 1.99 " dB". $

#fig(
  "gui-qpsk-eb",
  [Kênh AWGN QPSK ở chế độ $E_b\/N_0$, với 2 bit mỗi ký hiệu.],
  width: 78%,
)

#step(2, [Đo và kiểm tra kết quả])
#modes("ber_qpsk") <qpsk-modes>

Ở @qpsk-modes, BER tăng từ khoảng $5.558 times 10^(-3)$ lên $3.660 times 10^(-2)$ khi đổi chế độ, tức tăng khoảng 6,6 lần. Kết quả trong chế độ $E_s\/N_0$ ở 5 dB gần với BER $3.524 times 10^(-2)$ khi chạy ở $E_b\/N_0=2 " dB"$, phù hợp với mức tương đương 1,99 dB tính được.

#q(2, [So sánh chòm sao tại 5 dB và 10 dB])

#step(1, [Xác định vị trí và biên quyết định])
Bốn cụm điểm sau kênh nằm quanh các vị trí có $I, Q = plus.minus 1\/sqrt(2) approx plus.minus 0.707$. Với độ lệch pha $pi\/4$, mỗi góc phần tư chứa một điểm chuẩn. Hai trục $I=0$ và $Q=0$ là các biên giữa các vùng quyết định. Theo ánh xạ Gray, hai góc phần tư liền kề mang các cặp bit khác nhau đúng một vị trí.

#step(2, [So sánh hai mức nhiễu])
@qpsk-const5 cho thấy bốn cụm trải rộng hơn về phía các trục quyết định. Trên @qpsk-const10, bốn cụm thu lại quanh cùng các điểm chuẩn. Ở 10 dB, khả năng vượt biên sang góc phần tư khác thấp hơn. Một lần vượt qua một trục sang vùng liền kề dẫn đến sai một bit trong cặp.

#pics(
  "qpsk-const5",
  [Chòm sao QPSK sau AWGN tại $E_b\/N_0 = 5 " dB"$.],
  "qpsk-const10",
  [Chòm sao QPSK sau AWGN tại $E_b\/N_0 = 10 " dB"$.],
)

#q(3, [Đo BER khi quét từ 0 đến 10 dB])

#step(1, [Giữ cố định cấu hình và thay mức nhiễu])
Giữ `Number of bits per symbol` bằng 2, `Symbol period` bằng 1 ms, công suất chuẩn 1 W và chế độ `Eb/No`. Đặt ngưỡng dừng ở 100 bit lỗi và thời gian chạy `inf` như ở Phần 9. Mỗi mức nhiễu là một lượt chạy riêng, với bộ đếm bắt đầu lại từ 0. Hai khối `Unbuffer` đưa từng bit vào bộ đếm nên số bit so sánh tại thời điểm dừng có thể lẻ.

#step(2, [Tính BER từ số bit đã đối chiếu])
Tại 5 dB, mô hình dừng khi ghi 100 lỗi sau 17 991 bit. Áp dụng cùng định nghĩa BER,

$ "BER" = 100/17991 approx 5.558 times 10^(-3). $

#br("ber_qpsk") <qpsk-sweep>

BER giảm theo từng bước tăng $E_b\/N_0$ trong @qpsk-sweep. Ở 0 dB, mô hình chỉ cần 1 445 bit để ghi 100 lỗi. Ở 10 dB, cần 22 518 470 bit, tương ứng BER khoảng $4.441 times 10^(-6)$.

#q(4, [So sánh BER của QPSK và BPSK])

#step(1, [So sánh tại cùng năng lượng bit trên mật độ phổ nhiễu])
Ghép từng hàng cùng $E_b\/N_0$ của @bpsk-sweep và @qpsk-sweep. Hai đường trên @ber-compare có cùng xu hướng và cùng bậc độ lớn trong toàn dải đo. Tại 5 dB, BER là $5.882 times 10^(-3)$ với BPSK và $5.558 times 10^(-3)$ với QPSK. Tại 10 dB, hai giá trị lần lượt là $3.790 times 10^(-6)$ và $4.441 times 10^(-6)$. Thứ tự giữa hai giá trị thay đổi theo điểm đo. Với ngưỡng dừng khoảng 100 lỗi, các lượt chạy có dao động thống kê.

#fig(
  "ber-compare",
  [BER BPSK và QPSK theo $E_b\/N_0$ từ bộ đếm Simulink. Trục tung dùng thang logarit.],
)

#step(2, [Liên hệ với tốc độ truyền])
QPSK dùng hai nhánh vuông pha và ánh xạ Gray. Ở cùng $E_b\/N_0$, chất lượng quyết định theo bit của hai mô hình trong kênh AWGN gần nhau. Với cùng 1000 baud và cùng bộ lọc tạo dạng xung, QPSK mang 2000 bit/s trong khi BPSK mang 1000 bit/s. Hai phương pháp dùng cùng băng thông danh định ở cùng $R_s$ và $r$, như kết quả ở Phần 6 và Phần 8.

#pagebreak(weak: true)
#heading(numbering: none, outlined: false)[KẾT LUẬN]

Mạch BPSK và QPSK đều thu đúng dãy bit sau khi căn độ trễ tương ứng 1 bit và 2 bit. Hai mạch cùng chạy ở 1000 baud nên cùng đạt băng thông dải qua 2 kHz khi hệ số uốn bằng 1. Giảm hệ số uốn xuống 0,5 làm băng thông dải qua còn 1,5 kHz.

Với bộ thu quyết định cứng trên kênh AWGN, BER đo được của BPSK và QPSK giảm cùng xu hướng khi tăng $E_b\/N_0$. Việc so sánh ở cùng giá trị đặt 5 dB cho kết quả khác nhau giữa hai chế độ $E_b\/N_0$ và $E_s\/N_0$ ở QPSK vì mỗi ký hiệu chứa hai bit.

#v(10pt)
#heading(numbering: none, outlined: false)[TÀI LIỆU THAM KHẢO]

#block[
  #set par(first-line-indent: 0pt, hanging-indent: 0.75cm)
  [1] Bộ môn Viễn thông và Mạng, Khoa Điện tử – Viễn thông, Trường Đại học Khoa học Tự nhiên, ĐHQG-HCM, _Giáo trình Thực hành Các hệ thống truyền thông_, “Bài 5a và 5b. Điều chế và giải điều chế số,” 2026, phần A và phần B, mục 5–10.
]
