#import "config.typ": handbook, boxed-cover, inner-cover, front-title, tab

#set document(
  title: "Ôn thi Thực hành Các Hệ thống Truyền thông – HK1 2026–2027",
  author: "Lương Hải Long",
  keywords: ("AM", "FM", "PCM", "TDM", "OOK", "BFSK", "BPSK", "QPSK", "Huffman", "Viterbi", "MATLAB Simulink"),
)
#show: handbook

#boxed-cover()
#pagebreak()
#inner-cover()
#pagebreak()

#front-title[MỤC LỤC]
#outline(title: none, depth: 2)

#v(0.6cm)
#front-title[KÝ HIỆU VÀ CHỮ VIẾT TẮT]
#tab(
  (1.12fr,3.28fr),
  table.header([Ký hiệu], [Ý nghĩa]),
  [AM, FM], [Điều biến biên độ, điều biến tần số],
  [DSB-FC, DSB-SC, SSB], [Hai dải biên có sóng mang, hai dải biên triệt sóng mang, một dải biên],
  [PCM, TDM], [Điều biến mã xung, ghép kênh phân chia theo thời gian],
  [OOK, BFSK, BPSK, QPSK], [Khóa bật–tắt, dịch tần nhị phân, dịch pha nhị phân, dịch pha bốn trạng thái],
  [AWGN, BSC], [Nhiễu trắng Gauss cộng, kênh nhị phân đối xứng],
  [BER], [Tỉ lệ lỗi bit],
  [MSB, ZOH], [Bit có trọng số lớn nhất, giữ mẫu bậc không],
  [$f_c,f_m,f_s$], [Tần số sóng mang, tần số tin, tần số lấy mẫu],
  [$T_b,R_b,R_s$], [Chu kỳ bit, tốc độ bit, tốc độ ký hiệu],
  [$E_b,E_s,N_0$], [Năng lượng mỗi bit, năng lượng mỗi ký hiệu, mật độ phổ công suất nhiễu theo quy ước của kênh],
  [$N_"lỗi", N_"so"$], [Số bit lỗi, số bit đã so sánh],
  [$R_c$], [Tỷ số mã của mã sửa sai],
)

#pagebreak(weak: true)
#front-title[DANH MỤC HÌNH]
#{
  show outline.entry: set text(size: 10.8pt)
  show outline: set par(leading: 0.24em, spacing: 0.15em)
  outline(title: none, target: figure.where(kind: image))
}
#v(0.42cm)
#front-title[DANH MỤC BẢNG]
#outline(title: none, target: figure.where(kind: table))

#include "00-huong-dan.typ"
#include "01-casio.typ"
#include "08-tra-nhanh.typ"
#include "18-phieu-de-mau.typ"
#include "19-muc-de-luyen.typ"
#include "26-tra-ten-khoi.typ"
#include "11-tai-lieu.typ"

#set heading(numbering: "A.1.1")
#counter(heading).update(0)

#include "13-co-so-mo-phong.typ"
#include "20-lap-am-fm.typ"
#include "21-lap-pcm-tdm.typ"
#include "22-lap-dieu-che-so.typ"
#include "23-lap-ma-hoa.typ"
#include "02-am-fm.typ"
#include "03-pcm-tdm.typ"
#include "04-so-bang-thong-ber.typ"
#include "05-huffman.typ"
#include "06-ma-sua-sai.typ"
#include "07-de-mau-2.typ"

#include "09-de-luyen.typ"
#include "25-phieu-lam-bai.typ"
#include "10-loi-giai-luyen.typ"
