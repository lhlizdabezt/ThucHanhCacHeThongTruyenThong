#import "tap-de.typ": papers

= Bộ 30 đề luyện 35 phút <de-luyen>

#for (i, (id, _, paper)) in papers.enumerate() {
  if i > 0 { pagebreak() }
  [#metadata(none)#label("de-l" + id)]
  paper
}
#metadata(none) <de-luyen-cuoi>
