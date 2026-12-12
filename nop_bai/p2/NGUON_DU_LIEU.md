# Nguồn dữ liệu Phase 2

- `1.json`, `2.json`, `5.json`, `6.json` được tách từ task chung CVAT 82 trong `nhom_task82_nhap.json`, theo khúc Phase 2 lần lượt **0–3**, **3–6**, **14–17**, **17–24**, bao gồm frame gối.
- Track có thể có keyframe tại đầu khúc được nội suy từ dữ liệu task chung; khúc kết thúc trước frame 24 được thêm keyframe Outside tại frame sau cuối khúc để không kéo dài sang phần khác. Cần kiểm tra hình học và thuộc tính trong CVAT sau khi nhập.
- Các tệp này là bản chuẩn bị/đối chiếu theo `gid` trên máy trưởng nhóm; **không phải bản cá nhân độc lập và không chứng minh đóng góp của từng thành viên**.
- Không sao chép chúng vào `goc/` hoặc trình bày là bản gốc trước kiểm chéo. Cần các bản cá nhân thực tế và xác nhận của Coach nếu dùng dữ liệu task chung thay thế cho tệp cá nhân yêu cầu trong đề.
- `3.json`, `4.json` là bản sau kiểm chéo được tách từ task chung CVAT 82 theo chuẩn nhóm, tương ứng khúc **6–9** và **9–14**. Chúng không còn là nguyên bản xuất từ máy cá nhân. `goc/3.json` và `goc/4.json` vẫn giữ nội dung từ commit thành viên.
- `nhom.json` là kết quả chạy `tools/ghep.py --track` trên sáu tệp sau kiểm chéo, tất cả được tách từ task chung CVAT 82; báo cáo ghép ghi 0 khác biệt. Vì đầu vào cùng nguồn, con số này không chứng minh sáu bản cá nhân độc lập đồng thuận. Cần mở bản ghép để kiểm tra và xác nhận với Coach nếu dùng thay bản cá nhân theo đề.
