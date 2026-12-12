# Đối chiếu Phase 2 với task chuẩn

Nguồn: bản task 82 lưu tại `nop_bai/p2/nhom_task82_nhap.json`, bản STT 3 và 4 từ GitHub. Kết quả là **gợi ý đối chiếu**, không tự xác nhận danh tính vật chỉ theo tọa độ. Bản gốc trong `nop_bai/p2/goc/` giữ nguyên.

- Frame 9, bản STT 3: `gid 6` lớp Car gần khối `gid 6` lớp Van của task chuẩn (khoảng 0,52 m giữa các tâm).
- Frame 14, bản STT 4: `gid 6` lớp Car gần khối `gid 6` lớp Van của task chuẩn (khoảng 0,27 m giữa các tâm).
- Frame 9 (STT 3) và frame 14 (STT 4): người đi bộ `gid 17` trùng tọa độ với `gid 23` trong task chuẩn tại các frame được so sánh. Cần trưởng nhóm xác nhận là cùng vật trước khi thay gid trong bản sau kiểm chéo.
- Xe tải `gid 7`: tâm lệch khoảng 3,04 m ở frame 9 và 1,07 m ở frame 14; cần rà hình học và danh tính trên CVAT.

Khoảng cách chỉ dùng để phát hiện ứng viên; các điểm được lấy từ keyframe gần nhất, không phải phép đối chiếu đầy đủ nội suy hoặc toàn bộ 25 frame. Không sử dụng kết quả này làm kết luận ghép hay xác nhận đã sửa.
