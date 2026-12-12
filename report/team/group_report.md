# Báo cáo nhóm — Day 26

> Bản đang hoàn thiện: các số liệu bất đồng, thông tin hiệu chỉnh và đóng góp cá nhân còn cần nhóm xác nhận.

## 1. Thông tin nhóm

- Nhóm: Nhom062; số thành viên: 6.
- Danh sách, vai trò và phân công dự kiến: [TEAM.md](../../TEAM.md).

## 2. Quy trình và tình trạng

Nhóm thực hiện gán cuboid trong Phase 1 và theo dõi vật thể bằng Track, `gid` trong Phase 2. Trưởng nhóm cho biết nhóm đã kiểm chéo; biên bản chi tiết tại [KIEM_CHEO.md](../../KIEM_CHEO.md) cần được bổ sung từ kết quả kiểm thực tế. Người cấp các `gid` hiện có trong [SO_ID.csv](../../SO_ID.csv) là Hồ Xuân Hùng theo xác nhận của trưởng nhóm.

Kết quả hiệu chỉnh frame 0 và 12, ý kiến khác nhau và quyết định cụ thể: **nhóm cần bổ sung theo ghi nhận thực tế** trong [QUYET_DINH.md](../../QUYET_DINH.md).

## 3. Số liệu bất đồng

Chưa có số liệu ghép đầu và sau sửa được đối chiếu với `khac_biet_p1.csv` và `khac_biet_p2.csv`. Nhóm cần điền số dòng và loại lỗi từ những tệp thực tế; không suy ra số bất đồng từ số đối tượng CVAT.

Lần ghép Phase 2 hiện tại dùng sáu khúc sau kiểm được tách từ cùng task 82: công cụ tạo 22 Track và báo 0 dòng khác biệt. Các đầu vào chung nguồn nên kết quả này không đại diện cho mức đồng thuận giữa sáu bản cá nhân độc lập; cần mở bản ghép trong CVAT để kiểm tra hình học và danh tính.

## 4. Các trường hợp cần nhóm xác nhận

1. Xe lớn chỉ nhìn thấy phần đuôi: ước lượng cuboid theo guideline và bằng chứng nhìn thấy; nhóm xác nhận đã sửa và kiểm tra trên CVAT.
2. Cuboid Truck trong khúc Nhung từng chỉ bao phần đuôi; nhóm xác nhận đã điều chỉnh và kiểm tra trên CVAT.
3. Truck trong khúc Xuân Anh từng bị gán nhầm Van; nhóm xác nhận đã sửa lớp và kiểm tra trên CVAT.

Chi tiết frame cụ thể và người kiểm từng lỗi cần bổ sung khi có bằng chứng. Theo lần kiểm tra kỹ thuật task 82, toàn bộ đối tượng có gid hợp lệ và không có gid trùng đồng thời; điều này không thay thế kiểm tra danh tính và hình học.

## 5. Đóng góp

Phân công theo [TEAM.md](../../TEAM.md); Phase 2: Hiền frame 9–14, Xuân Anh frame 14–17. Từng thành viên xác nhận đóng góp thực tế và minh chứng trong báo cáo cá nhân.

## 6. Bài học và đề xuất

Nên duy trì sổ ID chung, kiểm tra frame gối và lưu bản gốc cá nhân trước khi chỉnh sửa sau kiểm chéo. Nhóm bổ sung bài học và kết luận thực tế của mình.

## 7. Tình trạng hoàn tất

Bản nhóm Phase 2 đã được tạo và cần kiểm tra trực quan. Chưa đủ căn cứ xác nhận bài nộp hoàn chỉnh: còn thiếu một số tệp Phase 1 cá nhân, bản gốc Phase 2 của STT 1, 2, 5, 6 và thông tin báo cáo. Nguồn dữ liệu và giới hạn của bản tách ghi tại [NGUON_DU_LIEU.md](../../nop_bai/p2/NGUON_DU_LIEU.md). Công cụ kiểm tra trên checkout ghi 14 lỗi và 8 cảnh báo; hai lỗi Phase 1 của STT 3 có tệp trên GitHub nhưng chưa đồng bộ vào checkout.
