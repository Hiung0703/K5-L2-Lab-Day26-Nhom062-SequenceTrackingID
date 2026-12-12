# Báo cáo cá nhân — Hồ Xuân Hùng

## 1. Thông tin

- MSHV: 2A202603062; STT: 1; vai trò: trưởng nhóm.
- Khúc phân công: frame 0–3; phụ trách phối hợp, ghép dữ liệu và quản lý repo.

## 2. Công việc và kết quả

- **Phase 1:** thực hiện và rà cuboid tại frame 0–3 và 21–24 theo thông tin đã xác nhận.
- **Phase 2:** trực tiếp gán và rà gid trên task chung CVAT 82; nhóm chọn bảng [SO_ID.csv](../../SO_ID.csv) trên máy trưởng nhóm làm chuẩn.
- **Kiểm chéo:** tham gia nhóm kiểm cùng Nguyễn Xuân Anh và Nguyễn Anh Thư. Các trường hợp xe lớn chỉ thấy đuôi và nhầm lớp Truck/Van được ghi trong [KIEM_CHEO.md](../../KIEM_CHEO.md) và [QUYET_DINH.md](../../QUYET_DINH.md).
- **Ghép:** sáu khúc sau kiểm được tách từ cùng task chung; công cụ ghép tạo 22 Track và báo 0 khác biệt. Vì các khúc cùng nguồn, kết quả này không đo mức đồng thuận của các bản cá nhân độc lập.

## 3. Minh chứng và giới hạn

- Phase 1: [bản cá nhân STT 1](../../nop_bai/p1/1.json) và [bản gốc](../../nop_bai/p1/goc/1.json).
- Phase 2: [khúc 0–3](../../nop_bai/p2/1.json) và [bản ghép nhóm](../../nop_bai/p2/nhom.json). Khúc 0–3 được tách từ task chung, không phải bản gốc cá nhân trước kiểm chéo; nguồn được ghi tại [NGUON_DU_LIEU.md](../../nop_bai/p2/NGUON_DU_LIEU.md).
- `nop_bai/p2/goc/1.json` là bản sao từ khúc task chung sau chỉnh sửa, không phải bản lưu cá nhân trước kiểm chéo.

## 4. Bài học

Khi LiDAR chỉ quét được đuôi xe lớn, kích thước cuboid cần được ước lượng có căn cứ và kiểm tra lại khi có thêm dữ liệu; khi tracking cần lưu bản gốc trước kiểm chéo và đối chiếu gid tại frame gối.
