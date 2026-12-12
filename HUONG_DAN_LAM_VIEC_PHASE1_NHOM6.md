# Hướng dẫn làm việc Phase 1 — Nhóm 6 người

## 1. Mục tiêu và phạm vi

Phase 1 là gán **cuboid 3D dạng Shape** cho toàn bộ vật hợp lệ trong 25 frame LiDAR + camera của task `P1` trên CVAT 2.81.0. Phase 1 chưa tracking, chưa dùng Track và để trống `gid`.

Mục tiêu chốt trước phút 130:

- Đủ vật nhìn thấy trong ảnh camera, cách xe ghi hình tối đa 40 m và có ít nhất 10 điểm LiDAR.
- Đúng một trong 5 lớp: `Car`, `Van`, `Truck`, `Pedestrian`, `Cyclist`.
- Cuboid ôm sát vật, đáy chạm mặt đường, đúng kích thước và hướng.
- Có bản gốc cá nhân trong `nop_bai/p1/goc/` và bản sau kiểm chéo trong `nop_bai/p1/`.
- Có bản ghép nhóm `nop_bai/p1/nhom.json`, tự kiểm báo `0 lỗi`, commit `Phase 1` và push trước phút 130.

## 2. Thành viên, khúc frame và trách nhiệm

STT là thứ tự làm việc và đồng thời là số trong tên file JSON. Các khúc kề nhau **gối đúng một frame**; người nhận khúc phải làm cả frame đầu và cuối của khúc.

| STT | Thành viên | Khúc Phase 1 | Vai trò chính | Đầu việc bắt buộc |
|---:|---|---:|---|---|
| 1 | HỒ XUÂN HÙNG — Lead | 0–3 | Điều phối, ghép, repo | Fork/public/collaborator; tạo task `P1`; chép các sổ mẫu; chạy `ghep.py`; quản lý commit/push và form Phase 1. |
| 2 | NGUYỄN KHOA MINH | 3–6 | Giữ guideline | Ghi các ca khó, cách chốt và frame minh họa vào `QUYET_DINH.md`; gán đúng khúc; kiểm chéo STT 3. |
| 3 | VŨ THỊ NHUNG | 6–9 | Giữ sổ ID | Chuẩn bị quy ước `gid` cho Phase 2 trong `SO_ID.csv`; trong Phase 1 để trống `gid`; kiểm chéo STT 4. |
| 4 | CAO THỊ THÚY HIỀN | 9–12 | QC | Ghi lỗi kiểm chéo và trạng thái sửa trong `KIEM_CHEO.md`; kiểm chéo STT 5. |
| 5 | NGUYỄN XUÂN ANH | 12–17 | Kiểm hướng/kích thước | Rà hướng, kích thước tại frame gối; tổng hợp các dòng khác biệt sau khi Lead ghép; kiểm chéo STT 6. |
| 6 | NGUYỄN ANH THƯ | 17–24 | Báo cáo | Ghi lại số liệu và tiến độ; chuẩn bị nội dung `group_report.md`; kiểm chéo vòng về STT 1. |

### Nguyên tắc trách nhiệm

- Người giữ vai trò là người cập nhật tài liệu, nhưng **mọi thành viên chịu trách nhiệm cho chất lượng khúc của mình**.
- Chủ khúc tự sửa lỗi do QC phát hiện; người kiểm không tự âm thầm sửa thay.
- STT 1 là đầu mối ghép và nộp, không có nghĩa là làm thay dữ liệu của các thành viên.
- Mọi thay đổi quan trọng phải được thông báo trong nhóm; chỉ dùng một repo fork nhóm public.

## 3. Kế hoạch theo mốc thời gian

| Thời gian | Việc cần hoàn thành | Người phụ trách | Sản phẩm/điều kiện đạt |
|---|---|---|---|
| 0–10 phút | Mở Docker/CVAT 2.81.0; kiểm tra repo và phân vai | Cả nhóm, Lead điều phối | CVAT mở được tại `localhost:8080`; thống nhất STT/khúc |
| 10–20 | Fork đúng mẫu, public, mời collaborator; tạo `P1`; chép 3 sổ mẫu | Lead + cả nhóm | `TEAM.md`, `QUYET_DINH.md`, `SO_ID.csv`, `KIEM_CHEO.md` ở gốc; task đủ frame 0–24, 5 lớp, chưa có khối |
| 20–40 | Mỗi người gán độc lập frame 0 và 12; so số lượng, lớp, hướng, kích thước | Cả nhóm; Minh chốt guideline | Các bất đồng được ghi vào `QUYET_DINH.md`; thống nhất trước khi làm khúc riêng |
| 40–110 | Gán cuboid Shape trong khúc được giao, gồm frame gối; lưu thường xuyên | Từng thành viên | Đủ khối, đúng lớp; `gid` để trống; xuất `annotations.json` |
| 110–115 | Xuất JSON; giữ bản gốc trước sửa | Từng thành viên | `nop_bai/p1/<STT>.json` và bản y hệt `nop_bai/p1/goc/<STT>.json` |
| 115–120 | Kiểm chéo vòng tròn | Hiền điều phối; từng cặp kiểm | Lỗi có frame/vật/vấn đề/trạng thái trong `KIEM_CHEO.md` |
| 120–126 | Chủ khúc sửa, Lead ghép, xử lý CSV khác biệt | Chủ khúc + Lead + Xuân Anh | `nhom_p1.json` ổn; không sửa bản trong `goc/` |
| 126–128 | Tự kiểm và rà cấu trúc repo | Lead + cả nhóm | `kiem_tra.py --phase 1 --so-nguoi 6` báo `0 lỗi`; không có file cấm |
| 128–130 | Commit và push mốc Phase 1; điền form | Lead; mỗi người xác nhận | Commit có lời nhắn `Phase 1`; push thành công trước phút 130 |

## 4. Chuẩn gán nhãn thống nhất

### 4.1 Điều kiện và lớp

- Chỉ gán vật thấy trong camera, trong phạm vi tối đa 40 m, có từ 10 điểm LiDAR trở lên.
- `Car`: sedan, hatchback, SUV, MPV chở người.
- `Van`: xe thùng kín, minibus nhỏ.
- `Truck`: xe tải, đầu kéo; không gán rơ-moóc rời đỗ không đầu kéo.
- `Pedestrian`: người đứng/đi/chạy và người dắt xe đạp.
- `Cyclist`: người đang ngồi trên xe đạp, gán người + xe thành một khối.
- Không gán bóng phản chiếu, người trong xe hoặc hình trên biển quảng cáo.

### 4.2 Hình học và thuộc tính

- Ôm sát phần thân, không tính gương/ăng-ten; người đi bộ tính cả balô/túi đang mang.
- Đáy cuboid chạm mặt đường; không lơ lửng và không ăn xuống đất.
- Mũi khối hướng về đầu xe hoặc mặt người; nếu không rõ thì đối chiếu frame trước/sau.
- Vật bị che một phần vẫn vẽ theo kích thước thật, không co theo đám điểm.
- Kiểm lần lượt Top, Side, Front rồi mới sang vật tiếp theo.
- Điền `occlusion` là `0/1/2`, `truncated` và `uncertain` đúng quan sát. Phase 1 **không điền `gid`**.
- Kích thước tham khảo và ngưỡng chấm lấy từ [GUIDELINE.md](GUIDELINE.md): sai kích thước không quá 15%, hướng không quá 15°.

## 5. Quy trình thao tác và bàn giao

### 5.1 Tạo task P1 bằng script

Sau khi chuyển CVAT về đúng phiên bản `2.81.0`, chạy PowerShell tại thư mục gốc repo:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\tools\tao_task_p1.ps1
```

Script gọi `cvat-cli task create-from-backup`, không lưu mật khẩu/token và tự dừng nếu server không phải `2.81.0`. Nếu CVAT báo phiên bản khác, không dùng `-AllowOtherVersion` cho bài này; hãy chuyển Docker về tag `v2.81.0`. Sau khi request ở trang **Requests** báo `Finished`, mở task vừa tạo và đổi tên thành `P1`.

1. Mở task `P1`, chọn cuboid và chế độ **Shape**.
2. Làm đúng khúc của mình, kể cả frame gối; không tự ý làm thay toàn chuỗi.
3. Lưu bằng `Ctrl+S` thường xuyên và trước khi backup.
4. Trong CVAT chọn **Backup Task**, giải nén ở ngoài repo; chỉ lấy `annotations.json`.
5. Chép JSON vào `nop_bai/p1/<STT>.json`, sau đó chép nguyên vẹn sang `nop_bai/p1/goc/<STT>.json`.
6. Commit phần cá nhân và báo Lead đã bàn giao. Khi kiểm chéo, chỉ sửa bản ngoài `goc/`.
7. Lead chạy lệnh ghép đủ 6 tệp:

```powershell
python tools/ghep.py nop_bai/p1/1.json nop_bai/p1/2.json nop_bai/p1/3.json nop_bai/p1/4.json nop_bai/p1/5.json nop_bai/p1/6.json --goc cvat/d26_nhom_backup.zip --ra nhom_p1.zip --bao-cao khac_biet_p1.csv
```

8. Xử lý từng dòng trong `khac_biet_p1.csv`; nếu cần sửa CVAT thì xuất lại JSON, cập nhật tệp ngoài `goc/`, ghép lại.
9. Chép `nhom_p1.json` thành `nop_bai/p1/nhom.json`.
10. Chạy tự kiểm:

```powershell
python tools/kiem_tra.py --phase 1 --so-nguoi 6
git status --short
```

11. Chỉ khi báo `0 lỗi` và không có file cấm, Lead commit với message `Phase 1` rồi push.

## 6. Quy trình kiểm chéo vòng tròn

| Người kiểm | Khúc được kiểm | Người sửa |
|---|---|---|
| STT 1 | STT 2 | STT 2 |
| STT 2 | STT 3 | STT 3 |
| STT 3 | STT 4 | STT 4 |
| STT 4 | STT 5 | STT 5 |
| STT 5 | STT 6 | STT 6 |
| STT 6 | STT 1 | STT 1 |

Tập trung vào frame gối `3`, `6`, `9`, `12`, `17` và các vật dễ nhầm. Mỗi lỗi trong `KIEM_CHEO.md` phải có: người kiểm, frame, mô tả vật, loại lỗi, cách sửa, người sửa, trạng thái. Không xóa lịch sử bất đồng.

## 7. Quy định bắt buộc

- Không dùng nhãn có sẵn, KITTI ground truth, mô hình dự đoán hoặc auto-annotation để tạo/sửa cuboid; mọi gán nhãn phải làm tay trên CVAT.
- Không xem hoặc sao chép repo nhóm khác.
- Không sửa `nop_bai/p1/goc/` sau khi đã lưu bản gốc.
- Không sửa `nop_bai/p1/` sau commit mốc `Phase 1`.
- Không commit `nhom_p1.zip`, backup zip sinh ra, dữ liệu giải nén CVAT, `task.json`, `annotations.json` rời, mật khẩu, token hoặc `.env`.
- Giữ nguyên `cvat/d26_nhom_backup.zip` và `data/NOTICE.md`; dữ liệu KITTI chỉ dùng học tập phi thương mại.
- Nếu CVAT/Docker/ghép lỗi: dừng ghi đè, chụp màn hình + lệnh + thông báo lỗi nguyên văn và báo Coach.

## 8. Tiêu chí hoàn thành Phase 1

- [ ] Task `P1` là CVAT 2.81.0, đủ 25 frame, camera, point cloud và 5 lớp.
- [ ] Đã thống nhất frame 0 và 12, ghi ca khó vào `QUYET_DINH.md`.
- [ ] Đủ `1.json`…`6.json` trong `nop_bai/p1/` và bản gốc tương ứng trong `nop_bai/p1/goc/`.
- [ ] `nop_bai/p1/nhom.json` là bản ghép sau xử lý khác biệt.
- [ ] `KIEM_CHEO.md` có biên bản cụ thể; `khac_biet_p1.csv` đã được rà hết.
- [ ] `python tools/kiem_tra.py --phase 1 --so-nguoi 6` báo `0 lỗi`.
- [ ] Commit `Phase 1` đã push trước phút 130; sau đó không sửa `nop_bai/p1/`.
- [ ] Lead đã nộp form Phase 1 với link repo, 7 ký tự đầu commit và `nhom.json`.

## 9. Tài liệu gốc cần tuân thủ

- [README.md](README.md) — tổng quan bài và phân bổ thời gian.
- [GUIDELINE.md](GUIDELINE.md) — quy tắc gán lớp, hình học, thuộc tính.
- [PHOI_HOP.md](PHOI_HOP.md) — chia khúc, đồng thuận, kiểm chéo.
- [HUONG_DAN.md](HUONG_DAN.md) — thao tác CVAT, ghép và nộp.
- [CHECKPOINTS.md](CHECKPOINTS.md) — checkpoint và sản phẩm từng mốc.
- [RUBRIC.md](RUBRIC.md) — tiêu chí 100 điểm.
- [RULES.md](RULES.md) — liêm chính, AI, dữ liệu và bảo mật.
- [SUBMISSION.md](SUBMISSION.md) — cấu trúc repo và quy định nộp.
