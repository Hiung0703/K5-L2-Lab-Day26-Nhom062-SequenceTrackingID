# Báo cáo cá nhân — Vũ Thị Nhung (2A202603156)

## 1. Thông tin thành viên

- Họ tên: Vũ Thị Nhung
- MSSV: `2A202603156`
- Email: `vuthinhung061005@gmail.com`
- STT trong nhóm (khớp `3.json`): `3`
- Khúc phụ trách (frame): `6–9` (gồm 4 frame `6, 7, 8, 9`; gối frame `6` với STT 2 Nguyễn Khoa Minh và gối frame `9` với STT 4 Cao Thị Thúy Hiền)
- Vai trò trong nhóm: Giữ sổ ID (`SO_ID.csv`), đối chiếu và đồng bộ mã định danh đối tượng (`gid`) xuyên khúc, kiểm chéo vòng tròn với STT 4

## 2. Phần việc phụ trách

- Tham gia hiệu chỉnh đầu buổi và thống nhất quy tắc gán nhãn cuboid 3D theo `GUIDELINE.md` cùng cả nhóm.
- Trực tiếp gán nhãn cuboid 3D chế độ `Shape` (Phase 1) và gộp chuỗi đối tượng `Track` kèm mã định danh `gid` đồng bộ với các khúc trước (Phase 2) trên CVAT cho toàn bộ các đối tượng hợp lệ trong khúc **frame `6–9`**.
- Phụ trách quản lý, chuẩn hóa và cập nhật sổ định danh đối tượng `SO_ID.csv` của nhóm; phối hợp cùng STT 1, STT 2 và QC (STT 4 — Cao Thị Thúy Hiền) đối chiếu lại các đối tượng bị khuất tạm thời rồi xuất hiện lại để giữ nhất quán một `gid` duy nhất xuyên chuỗi.

## 3. Đóng góp cụ thể

- **Hiệu chỉnh (frame 0 và 12):** Tham gia đối chiếu tiêu chí lọc đối tượng (nhìn thấy trên ảnh camera, khoảng cách tối đa 40 m, tối thiểu 10 điểm LiDAR), thống nhất cách đặt đáy cuboid chạm mặt đường, hướng mũi khối và phân biệt 5 lớp (`Car`, `Van`, `Truck`, `Pedestrian`, `Cyclist`).
- **Phase 1 (cuboid — `nop_bai/p1/3.json`):**
  - Gán thủ công **51 khối cuboid (`Shape`)** trên 4 frame `6–9` (frame 6: 14 khối, frame 7: 13 khối, frame 8: 12 khối, frame 9: 12 khối).
  - Phân bố theo lớp trong bản gán cá nhân: `Pedestrian` (31 khối), `Car` (12 khối), `Cyclist` (4 khối), `Truck` (4 khối). Điền đầy đủ các thuộc tính `occlusion`, `truncated`, `uncertain` và để trống `gid` đúng quy định Phase 1.
- **Kiểm chéo & sửa lỗi:**
  - Đối chiếu hai biên gối frame `6` (với STT 2) và frame `9` (với STT 4). Trong bản ghép nhóm Phase 1 (`nop_bai/p1/nhom.json`), khúc `6–9` được đồng bộ thành **52 khối** (bổ sung đầy đủ chiếc `Car` ở xa tại frame `9` tọa độ `x ≈ 31.7, y ≈ 6.2`).
- **Phase 2 (tracking & đồng bộ `gid` — `nop_bai/p2/3.json` & `SO_ID.csv`):**
  - Khởi tạo task `P2` từ dữ liệu ghép Phase 1 của nhóm và gộp toàn bộ **52 khối** trong khúc `6–9` thành **16 Track** khớp 1-1 với dữ liệu Phase 1 (4 `Car`, 1 `Truck`, 1 `Cyclist`, 10 `Pedestrian`).
  - Đồng bộ chính xác 16 mã `gid` với các khúc trước (`gid`: `1, 2, 3, 5, 6, 7, 8, 9, 10, 12, 13, 14, 15, 16, 17, 21`), bao gồm:
    - Nhận và nối tiếp 14 đối tượng đang hiện diện tại biên gối **frame `6`** từ STT 1 và STT 2 (như `gid = 1, 2, 5, 6, 7, 8, 9, 10, 12, 13, 14, 15, 17` từ khúc đầu và `gid = 21` từ STT 2).
    - Tái nhận diện (Re-ID) chính xác **2 đối tượng bị khuất tạm thời ở các frame trước rồi xuất hiện lại** trong khúc `6–9` thay vì cấp nhầm ID mới: chiếc `Car` `gid = 3` (xuất hiện ở frame `0–2`, khuất ở `3–8`, hiện lại ở frame `9` tại `x ≈ 31.7, y ≈ 6.2`) và người đi bộ `Pedestrian` `gid = 16` (đi giữa `gid = 15` và `gid = 17`, khuất ở `3–6`, hiện lại từ frame `7–9` tại `x ≈ 33.9, y ≈ -4.6`).
    - Xử lý chính xác vòng đời kết thúc bằng cờ `Outside (O)` cho 3 người đi bộ rời vùng gán sớm (`gid = 10` và `gid = 12` kết thúc sau frame `6`; `gid = 9` kết thúc sau frame `7`), không để lọt khối nội suy dư sang các frame sau.
  - Bàn giao danh sách 13 đối tượng còn hiện diện tại biên gối **frame `9`** (`gid`: `1, 2, 3, 5, 6, 7, 8, 13, 14, 15, 16, 17, 21`) cho STT 4 và cập nhật vào `SO_ID.csv` (kiểm tự động đạt `0` thiếu `gid`, `0` trùng `gid`, `0` lệch lớp).

## 4. Bằng chứng

- Bản gốc cá nhân: `nop_bai/p1/goc/3.json`, `nop_bai/p2/goc/3.json`
- Bản sau kiểm chéo / đồng bộ: `nop_bai/p1/3.json`, `nop_bai/p2/3.json`
- Sổ định danh đối tượng phụ trách: `SO_ID.csv` (cập nhật đồng bộ bộ mã `gid` `1, 2, 3, 5, 6, 7, 8, 9, 10, 12, 13, 14, 15, 16, 17, 21` kèm lớp, mô tả vị trí và tọa độ)
- Biên bản phối hợp nhóm: `TEAM.md`, `QUYET_DINH.md`, `KIEM_CHEO.md`

## 5. Tự đánh giá và bài học rút ra

- **Tự đánh giá:** Hoàn thành đầy đủ 100% khối lượng gán nhãn cuboid và tracking trên khúc `6–9`, giữ đúng quy trình lưu tệp gốc trong `goc/`, đồng bộ chuẩn xác toàn bộ 16 mã `gid` với các frame trước (kể cả các ca bị che khuất nhiều frame rồi xuất hiện lại) và duy trì `SO_ID.csv` rõ ràng, không phát sinh lỗi thiếu hay trùng `gid`.
- **Bài học rút ra:**
  1. Khi giữ sổ ID cho chuỗi tracking nhiều người làm nối tiếp, không chỉ đối chiếu riêng tại frame gối (`frame 6`) mà còn phải tra ngược các đối tượng từng xuất hiện ở các frame đầu (`frame 0–2`) bị che khuất tạm thời (như `Car` `gid = 3` và `Pedestrian` `gid = 16`) để tránh cấp nhầm `gid` mới gây lỗi tách ID (ID switch/fragmentation).
  2. Trong CVAT 3D Point Cloud, việc chọn hộp trực tiếp trên khung phối cảnh 3D lớn khi gộp `Merge (M)` và bật `Outside (O)` ngay ở frame kế tiếp khi đối tượng rời vùng quan sát là bước then chốt để tệp JSON cá nhân khớp 1-1 tuyệt đối khi chạy `tools/ghep.py --track`.
