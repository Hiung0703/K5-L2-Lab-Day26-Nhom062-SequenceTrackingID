# Biên bản kiểm chéo

> Kiểm theo vòng: STT 1 → 2 → 3 → 4 → 5 → 6 → 1. Chủ khúc tự sửa lỗi; người kiểm ghi đủ frame, vật, vấn đề và trạng thái.

| Phase | Người kiểm → chủ khúc | Frame | Vật | Vấn đề | Đã sửa |
|---|---|---|---|---|---|
| Phase 1 / Phase 2 | STT 4 (Hiền) → Khúc `10–24` | 10–20 | Xe lớn giữa đường (`gid = 7`) | Lệch lớp giữa các khúc trong `nop_bai/p1/nhom.json`: frame `0–9` và `21–24` là `Truck`, frame `10–20` là `Van` | Đã đồng bộ về `Truck` trên khúc `9–14`; chờ STT 5, 6 kiểm lại `15–20` |
| Phase 2 | STT 4 (Hiền) → STT 4 (tự kiểm `4.json` & đối chiếu STT 3) | 9–14 | `Car` (`gid = 6`) và `Pedestrian` (`gid = 13`) | Tráo `gid` giữa `Car` và `Pedestrian` tại frame `9` và dư khối đè trùng trước khi chốt | Đã sửa; đối chiếu `nop_bai/p2/3.json` tại frame `9` đạt 0 dòng khác biệt |
| Phase 2 | STT 4 (Hiền) → Khúc `9–14` | 10–14 | `Pedestrian` lẻ lề phải (`gid = 12`) | Khuất sau frame `6` và xuất hiện lại từ frame `10`; cần nối lại đúng `gid = 12` từ `SO_ID.csv` thay vì cấp ID mới | Đã sửa về `gid = 12` trong `nop_bai/p2/4.json` |


