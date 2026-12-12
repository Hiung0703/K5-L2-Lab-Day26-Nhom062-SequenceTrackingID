# Biên bản kiểm chéo

> Biên bản kiểm chéo Phase 2: các trường hợp dưới đây đã được sửa và kiểm tra lại trên CVAT theo xác nhận của trưởng nhóm.

Nhóm người kiểm theo xác nhận của trưởng nhóm: Hồ Xuân Hùng, Nguyễn Xuân Anh và Nguyễn Anh Thư. Chưa xác định người trực tiếp kiểm từng dòng. Khoảng frame dưới đây là khúc được phân công, không khẳng định lỗi xảy ra ở mọi frame trong khoảng.

| Phase | Người kiểm → chủ khúc | Frame | Vật | Vấn đề | Đã sửa |
|---|---|---|---|---|---|
| Phase 2 | Nhóm kiểm; chủ khúc chưa xác nhận | Frame cụ thể chưa xác nhận | Xe lớn, chỉ thấy điểm LiDAR ở đuôi | Khó xác định đầu và chiều dài xe; đã ước lượng cuboid theo guideline và bằng chứng nhìn thấy, theo quyết định #1 trong [QUYET_DINH.md](QUYET_DINH.md). Kích thước là ước lượng. | Đã sửa và kiểm tra lại trên CVAT |
| Phase 2 | Nhóm kiểm → Vũ Thị Nhung | 6–9 (khúc phụ trách; frame lỗi cụ thể chưa xác nhận) | Truck | Cuboid ban đầu chỉ bao phần đuôi và kích thước chưa phù hợp; đã điều chỉnh ước lượng kích thước toàn xe theo guideline và bằng chứng nhìn thấy. | Đã sửa và kiểm tra lại trên CVAT |
| Phase 2 | Nhóm kiểm → Nguyễn Xuân Anh | 14–17 (phân công Phase 2; frame lỗi cụ thể chưa xác nhận) | Truck bị gán thành Van | Vật Truck ban đầu bị gán nhầm lớp Van; đã sửa về lớp Truck theo guideline. | Đã sửa và kiểm tra lại trên CVAT |

## Ghi nhận từ Hiền đã đẩy lên GitHub

Các `gid` trong phần này là số ghi tại thời điểm kiểm tra theo bản của thành viên; cần đối chiếu lại với [SO_ID.csv](SO_ID.csv) chuẩn của nhóm trước khi ghép.

| Phase | Người kiểm → chủ khúc | Frame | Vật | Vấn đề | Đã sửa |
|---|---|---|---|---|---|
| Phase 1 / Phase 2 | Hiền → khúc 10–24 | 10–20 | Xe lớn giữa đường (gid 7 trong bản kiểm) | Lệch lớp giữa các khúc: Truck tại 0–9 và 21–24; Van tại 10–20. | Hiền ghi đã đồng bộ Truck ở 9–14; thời điểm ghi còn chờ kiểm 15–20. Trưởng nhóm sau đó xác nhận đã sửa và rà trên CVAT. |
| Phase 2 | Hiền → bản 4, đối chiếu bản 3 | 9–14 | Car gid 6 và Pedestrian gid 13 trong bản kiểm | Tráo gid tại frame 9 và có khối trùng trước khi chốt. | Hiền ghi đã sửa và đối chiếu frame 9 với bản 3. |
| Phase 2 | Hiền → khúc 9–14 | 10–14 | Pedestrian gid 12 trong bản kiểm | Khuất sau frame 6 và xuất hiện lại; cần giữ cùng gid. | Hiền ghi đã sửa trong bản 4. |

