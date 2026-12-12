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
| 2 | NGUYỄN KHOA MINH | 3–6 | Giữ guideline | Ghi ca khó vào `QUYET_DINH.md`, kiểm chéo STT 3; Hiền hỗ trợ tổng hợp và chuẩn hóa quyết định. |
| 3 | VŨ THỊ NHUNG | 6–9 | Giữ sổ ID | Chuẩn bị `SO_ID.csv` cho Phase 2, kiểm chéo STT 4; Hiền kiểm tra danh sách gid trùng/thiếu trước khi ghép. |
| 4 | CAO THỊ THÚY HIỀN | 9–12 | QC và hỗ trợ liên vai | Ghi `KIEM_CHEO.md`, rà `khac_biet*.csv`, hỗ trợ `QUYET_DINH.md` và kiểm tra `SO_ID.csv`; kiểm chéo STT 5. |
| 5 | NGUYỄN XUÂN ANH | 12–17 | Kiểm hướng/kích thước | Rà hình học tại frame gối, kiểm chéo STT 6; Hiền hỗ trợ rà lỗi hình học trong CSV sau ghép. |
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

Script gọi `cvat-cli task create-from-backup`, không lưu mật khẩu/token và dùng được với phiên bản CVAT đang chạy. Sau khi request ở trang **Requests** báo `Finished`, mở task vừa tạo và đổi tên thành `P1`.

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

## 10. Quy trình bàn giao và nộp bài Phase 1 theo phân công

### 10.1 Sản phẩm bắt buộc

Trước khi nộp Phase 1, thư mục phải có đúng các sản phẩm chính:

```text
nop_bai/p1/
  1.json ... 6.json          # bản sau kiểm chéo của từng thành viên
  nhom.json                  # bản cuboid ghép toàn nhóm
  goc/
    1.json ... 6.json        # bản gốc cá nhân trước kiểm chéo
```

Ngoài ra, ở thư mục gốc phải có `TEAM.md`, `QUYET_DINH.md` và `KIEM_CHEO.md`.

### 10.2 Bàn giao theo từng thành viên

| STT | Thành viên | Khúc phụ trách | File phải bàn giao | Việc phải xác nhận |
|---:|---|---:|---|---|
| 1 | HỒ XUÂN HÙNG | `0–3` | `nop_bai/p1/1.json`, `nop_bai/p1/goc/1.json` | Lưu bản gốc, điều phối ghép, chạy tự kiểm, quản lý commit và nộp form. |
| 2 | NGUYỄN KHOA MINH | `3–6` | `nop_bai/p1/2.json`, `nop_bai/p1/goc/2.json` | Gán đủ khúc, kiểm chéo STT 3, cập nhật `QUYET_DINH.md` khi có ca khó. |
| 3 | VŨ THỊ NHUNG | `6–9` | `nop_bai/p1/3.json`, `nop_bai/p1/goc/3.json` | Gán đủ khúc, kiểm chéo STT 4, xác nhận `gid` để trống trong Phase 1. |
| 4 | CAO THỊ THÚY HIỀN | `9–12` | `nop_bai/p1/4.json`, `nop_bai/p1/goc/4.json` | Điều phối QC, ghi `KIEM_CHEO.md`, hỗ trợ Minh/Nhung/Xuân Anh rà quyết định, gid và CSV. |
| 5 | NGUYỄN XUÂN ANH | `12–17` | `nop_bai/p1/5.json`, `nop_bai/p1/goc/5.json` | Kiểm hướng/kích thước tại frame gối, kiểm chéo STT 6; Hiền hỗ trợ rà lỗi hình học sau ghép. |
| 6 | NGUYỄN ANH THƯ | `17–24` | `nop_bai/p1/6.json`, `nop_bai/p1/goc/6.json` | Gán đủ khúc, kiểm chéo STT 1, tổng hợp số liệu cho báo cáo nhóm. |

Các khúc gối nhau tại frame `3`, `6`, `9`, `12`, `17`. Người phụ trách phải giữ lại bản gốc trong `goc/` trước khi sửa theo kiểm chéo.

### 10.3 Các bước nộp theo thứ tự

1. **Mỗi thành viên xuất dữ liệu:** dùng `Backup Task` trong CVAT, lấy `annotations.json`, không dùng CVAT XML/COCO/YOLO.
2. **Đặt file cá nhân:** đổi tên thành `<STT>.json`, chép bản y hệt vào `nop_bai/p1/goc/<STT>.json`.
3. **Báo bàn giao:** gửi vào nhóm tên file, số cuboid, frame đã làm và xác nhận `gid` đang để trống.
4. **Kiểm chéo vòng:** STT 1 kiểm STT 2, STT 2 kiểm STT 3, …, STT 6 kiểm STT 1; chủ khúc tự sửa lỗi.
5. **Lead ghép:** chạy `tools/ghep.py` với đủ 6 file, đọc `khac_biet_p1.csv`, xử lý từng dòng và ghép lại sau khi sửa.
6. **Tạo file nhóm:** chép kết quả ghép cuối thành `nop_bai/p1/nhom.json`; không dùng file ghép chưa xử lý CSV.
7. **Tự kiểm:** chạy:

   ```powershell
   python tools/kiem_tra.py --phase 1 --so-nguoi 6
   ```

   Chỉ được nộp khi công cụ báo `0 lỗi`.

8. **Kiểm tra Git:** chạy `git status --short`; không được có `data/`, `task.json`, backup zip, file giải nén CVAT, `.env`, token hoặc mật khẩu trong phần chuẩn bị commit.
9. **Commit mốc Phase 1:** Lead commit với message chính xác `Phase 1` và push lên repo public.
10. **Nộp form:** Lead tải `nop_bai/p1/nhom.json`, nhập mã 7 ký tự đầu của commit `Phase 1`, link repo và thông tin thành viên.
11. **Xác nhận sau nộp:** cả nhóm mở repo ở cửa sổ ẩn danh; kiểm tra file `nhom.json` tồn tại, tải được và dung lượng dưới 10 MB.

### 10.4 Checklist xác nhận trước khi bấm Submit

- [ ] Đủ `1.json` đến `6.json`.
- [ ] Đủ `goc/1.json` đến `goc/6.json` và bản gốc không bị sửa.
- [ ] `nhom.json` có đủ frame `0–24`, đúng 5 class và chưa có `gid`.
- [ ] `QUYET_DINH.md` có quyết định từ bước hiệu chỉnh frame 0 và 12.
- [ ] `KIEM_CHEO.md` có lỗi cụ thể và trạng thái sửa.
- [ ] `khac_biet_p1.csv` đã được xử lý hết.
- [ ] `kiem_tra.py --phase 1 --so-nguoi 6` báo `0 lỗi`.
- [ ] Commit `Phase 1` đã push; ghi đúng 7 ký tự đầu vào form.
- [ ] File tải lên form là `nop_bai/p1/nhom.json`, không phải backup `.zip`.

## 11. Hướng dẫn triển khai Phase 2 — Tracking và `gid`

Phase 2 bắt đầu **sau khi Phase 1 đã được chốt**. Không mở lại hoặc sửa dữ liệu trong `nop_bai/p1/`.

### 11.1 Chuẩn bị task P2

1. Mọi thành viên chạy `git pull origin main`.
2. Lead tạo lại backup ghép Phase 1 bằng đủ 6 file cá nhân và `tools/ghep.py`.
3. Trong CVAT chọn **Tasks → Create from backup**, tải `nhom_p1.zip`.
4. Đổi tên task mới thành `P2`.
5. Kiểm tra task P2 có đủ frame `0–24`, 5 class và cuboid Phase 1.

### 11.2 Phân công Phase 2

| STT | Thành viên | Khúc frame | Trách nhiệm Phase 2 |
|---:|---|---|---|
| 1 | HỒ XUÂN HÙNG | `0–3` | Gộp Track khúc đầu, cấp `gid` đầu tiên, giữ `SO_ID.csv`, ghép và quản lý repo. |
| 2 | NGUYỄN KHOA MINH | `3–6` | Nhận `gid` ở frame gối, cấp số mới, ghi ca khó; Hiền hỗ trợ tổng hợp quyết định. |
| 3 | VŨ THỊ NHUNG | `6–9` | Nhận/gán `gid` theo `SO_ID.csv`, kiểm tra Track; Hiền rà trùng/thiếu gid. |
| 4 | CAO THỊ THÚY HIỀN | `9–14` | QC Track, `KIEM_CHEO.md`, rà `khac_biet_p2.csv` và hỗ trợ kiểm ID/hình học. |
| 5 | NGUYỄN XUÂN ANH | `14–17` | Kiểm kích thước, hướng và màu Instance; Hiền hỗ trợ xử lý lỗi hình học trong CSV. |
| 6 | NGUYỄN ANH THƯ | `17–24` | Gộp Track khúc cuối, kiểm chéo STT 1 và tổng hợp số liệu báo cáo. |

Phase 2 dùng khúc riêng này, **không thay đổi** khúc Phase 1 đã nộp. Các frame gối Phase 2 là `3`, `6`, `9`, `14`, `17`.

### 11.3 Cách gộp cuboid thành Track

Trong task `P2`, mỗi thành viên chỉ thao tác trên khúc được giao:

1. Với vật xuất hiện ở từ 2 frame trở lên, nhấn `M` hoặc chọn **Merge**.
2. Chọn cuboid của cùng một vật lần lượt qua tất cả frame vật xuất hiện trong khúc.
3. Nhấn `M` để hoàn tất. Kiểm tra bảng Objects đã chuyển thành `CUBOID TRACK`.
4. Vật chỉ xuất hiện một frame ở biên khúc thì giữ `CUBOID SHAPE`; vẫn điền `gid`.
5. Nếu vật bị che hoàn toàn nhưng còn trong scene, giữ cùng Track, bật **Occluded** bằng `Q` hoặc `/` ở frame nội suy.
6. Khi vật rời vùng quan sát, bật **Outside** bằng `O`.
7. Không dùng **Group (`G`)** thay cho Track.
8. Bật **Color by → Instance**, tua toàn bộ khúc để phát hiện đổi màu bất thường.

### 11.4 Quy tắc cấp `gid`

- `gid` là số nguyên dương liên tiếp: `1`, `2`, `3`…
- Một vật ngoài đời chỉ có một `gid` từ lúc xuất hiện đến lúc kết thúc.
- Không đổi class hoặc kích thước tùy tiện trong cùng một Track.
- STT 1 cấp các `gid` mới đầu tiên và ghi ngay vào [SO_ID.csv](SO_ID.csv).
- Thành viên tiếp theo phải nhận diện vật ở frame gối và giữ nguyên `gid` trước khi cấp số mới.
- Mỗi dòng `SO_ID.csv` ghi: `gid`, `lop`, mô tả nhận dạng, frame đầu, frame cuối, người cấp.
- Nếu không chắc vật quay lại là vật cũ, không tự nối; ghi ca đó vào [QUYET_DINH.md](QUYET_DINH.md) để nhóm chốt.

### 11.5 Xuất và bàn giao Phase 2

Mỗi thành viên lưu bằng `Ctrl+S`, chọn **Backup Task**, chờ request `Finished`, lấy `annotations.json` và bàn giao:

```text
nop_bai/p2/<STT>.json
nop_bai/p2/goc/<STT>.json
```

Bản trong `goc/` phải được chép trước khi sửa theo kiểm chéo. Không commit backup `.zip`, `data/`, `task.json` hoặc dữ liệu giải nén CVAT.

### 11.6 Lead ghép, QC và chốt Phase 2

Lead chạy:

```powershell
python tools/ghep.py `
  nop_bai/p2/1.json `
  nop_bai/p2/2.json `
  nop_bai/p2/3.json `
  nop_bai/p2/4.json `
  nop_bai/p2/5.json `
  nop_bai/p2/6.json `
  --goc cvat/d26_nhom_backup.zip `
  --ra nhom_p2.zip `
  --bao-cao khac_biet_p2.csv `
  --track
```

Sau khi ghép:

1. Xử lý hết dòng trong `khac_biet_p2.csv`.
2. Kiểm tra các lỗi: thiếu `gid`, khác `gid`, một `gid` cho hai vật, một `gid` có nhiều class.
3. Mở `nhom_p2.zip` trong CVAT và tua đủ 25 frame với **Color by → Instance**.
4. Kiểm tra đặc biệt frame nối `3`, `6`, `9`, `12`, `17`.
5. Chép kết quả thành `nop_bai/p2/nhom.json`.
6. Chạy:

   ```powershell
   python tools/kiem_tra.py --phase 2 --so-nguoi 6
   ```

7. Chỉ commit khi công cụ báo `0 lỗi`.

### 11.7 Checklist hoàn thành Phase 2

- [ ] Task P2 được tạo từ kết quả Phase 1 đã ghép.
- [ ] Đủ `nop_bai/p2/1.json` đến `6.json`.
- [ ] Đủ `nop_bai/p2/goc/1.json` đến `6.json`.
- [ ] Tất cả vật đủ điều kiện đã được gộp Track hoặc giữ Shape 1-frame đúng quy định.
- [ ] `SO_ID.csv` có đầy đủ `gid` và không trùng vật/class.
- [ ] Không còn lỗi trong `khac_biet_p2.csv`.
- [ ] `nop_bai/p2/nhom.json` đã được tua kiểm đủ 25 frame.
- [ ] `tools/kiem_tra.py --phase 2 --so-nguoi 6` báo `0 lỗi`.
- [ ] Báo cáo nhóm và báo cáo cá nhân đã cập nhật đóng góp Phase 2.
