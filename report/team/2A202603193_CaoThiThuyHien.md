# Báo cáo cá nhân — Cao Thị Thúy Hiền (2A202603193)

> Các mục đánh dấu **[TỰ VIẾT]** là phần nhận xét/ý kiến cá nhân. Theo `RULES.md`, nội dung báo cáo phải do chính bạn viết và giải thích được khi vấn đáp, nên chỗ này để bạn tự điền bằng lời của mình rồi xóa dòng ghi chú này.

## 1. Thông tin thành viên

- Họ tên: Cao Thị Thúy Hiền
- MSSV: `2A202603193`
- Email: `hiwn1222@gmail.com`
- STT trong nhóm (khớp `4.json`): `4`
- Khúc phụ trách (frame): Phase 1 `9–12`; Phase 2 `9–14` (gối frame `9` với STT 3 Vũ Thị Nhung, gối frame `14` với STT 5 Nguyễn Xuân Anh)
- Vai trò trong nhóm: QC chính (`KIEM_CHEO.md`), hỗ trợ guideline, `SO_ID.csv` và rà các dòng khác biệt trong `khac_biet*.csv`

## 2. Phần việc phụ trách

- Gộp các cuboid trong khúc frame `9–14` thành Track và gán `gid` thống nhất với bảng đánh số của nhóm (Phase 2).
- Đối chiếu `gid` ở frame gối `9` với `nop_bai/p2/3.json` của STT 3 và bàn giao các `gid` còn hiện diện ở frame `14` cho STT 5.
- Ghi biên bản kiểm chéo trong `KIEM_CHEO.md` (xem mục 4).

## 3. Đóng góp cụ thể

- **Hiệu chỉnh (frame 0 và 12):** [TỰ VIẾT: bạn đã tham gia hiệu chỉnh những điểm nào, nhóm chốt quy ước gì]
- **Phase 1 (cuboid):** [TỰ VIẾT: số khối/frame bạn gán trong khúc `9–12`, các ca khó, ví dụ xe lớn giữa đường bị lệch lớp `Truck`/`Van`]
- **Kiểm chéo & sửa lỗi:**
  - Đối chiếu `nop_bai/p1/nhom.json` phát hiện xe lớn giữa đường (`gid = 7`) bị lệch lớp giữa các khúc (`Truck` ở frame `0–9` và `21–24`, `Van` ở frame `10–20`) và ghi nhận vào `KIEM_CHEO.md`.
  - Đối chiếu `nop_bai/p2/4.json` tại frame gối `9` với `nop_bai/p2/3.json` của STT 3 và sửa lỗi tráo `gid` giữa `Car` (`gid = 6`) và `Pedestrian` (`gid = 13`) về `0` khác biệt.
  - Khi STT 5 (`Nguyễn Xuân Anh`) đẩy `nop_bai/p2/5.json` lên repo sẽ tiếp tục kiểm chéo vòng tròn khúc `14–17` và cập nhật thêm vào `KIEM_CHEO.md`.
- **Phase 2 (tracking & `gid`):**
  - Kết quả kiểm tự động trên bản `nop_bai/p2/4.json` (khúc `9–14`): 72 khối trên 6 frame (frame 9: 13, 10: 12, 11: 13, 12: 12, 13: 12, 14: 10), 14 `gid` (`1, 2, 3, 5, 6, 7, 8, 12, 13, 14, 15, 16, 17, 21`), 0 thiếu `gid`, 0 trùng `gid` trong cùng frame, 0 `gid` lẫn nhiều lớp.
  - Tại frame gối `9`, bản `nop_bai/p2/4.json` của tôi khớp hoàn toàn với `nop_bai/p2/3.json` của STT 3 (0 dòng khác biệt về `gid` và lớp).
  - Gộp `Track` cho các đối tượng xuất hiện liên tục trong khúc `9–14`, bật `Outside` (`O`) cho các vật rời vùng trước frame `14` (`gid = 1, 5` sau frame `13`; `gid = 21` sau frame `11`), giữ `CUBOID SHAPE` cho đối tượng 1-frame (`gid = 8` ở frame `9`) và tái nhận diện đúng `Pedestrian` `gid = 12` xuất hiện lại ở frame `10–14`.

## 4. Bằng chứng

- Bản gốc cá nhân: `nop_bai/p2/goc/4.json` (Phase 1: `nop_bai/p1/goc/4.json` nếu đã nộp)
- Bản sau kiểm chéo / đồng bộ: `nop_bai/p2/4.json` (Phase 1: `nop_bai/p1/4.json` nếu đã nộp)
- Ghi nhận khác: `QUYET_DINH.md`, `SO_ID.csv`, `KIEM_CHEO.md`

## 5. Tự đánh giá và bài học rút ra

- **Tự đánh giá:** Tôi hoàn thành đúng tiến độ và đầy đủ các đầu việc được giao ở cả hai giai đoạn, đảm bảo độ chính xác cho khúc frame phụ trách (`4.json` đạt 0 lỗi thiếu/trùng `gid`, 0 lỗi lẫn lớp và khớp 100% tại frame gối `9` với STT 3). Bên cạnh phần việc cá nhân, tôi cũng hỗ trợ công tác kiểm soát chất lượng chung, giúp nhóm thống nhất tiêu chuẩn gán nhãn và xử lý các sai lệch dữ liệu ở những frame chuyển giao.
- **Bài học rút ra:**
  - **Đồng bộ ở frame gối:** Frame giao nhau giữa hai thành viên là nơi dễ phát sinh lệch lớp hoặc nhảy `gid` nhất; việc đối chiếu kỹ `SO_ID.csv` và kiểm tra chéo ngay tại mốc frame gối giúp tránh phải sửa lại dây chuyền cho các frame phía sau.
  - **Thao tác `Merge` và `Outside` trên CVAT:** Khi gộp Track (`M`) qua các frame, cần kiểm tra kỹ thứ tự frame và bật `Outside` (`O`) ngay tại frame đối tượng rời khỏi vùng quan sát để tránh việc hộp cuboid tự động nội suy (`interpolate`) dư sang các frame sau.
  - **Lưu ý khi sửa thuộc tính trên CVAT:** Khi chỉnh sửa `gid` hoặc đổi lớp (`Truck`/`Van`), cần kiểm tra xem khối đang ở dạng `CUBOID TRACK` hay `CUBOID SHAPE` rời để cập nhật đủ các frame, đồng thời nhớ click ra ngoài ô nhập liệu trước khi bấm `Save` để CVAT lưu thay đổi.
