# Migrating a Database from MySQL on EC2 to Amazon Aurora

Đề tài: Migrating a Database from MySQL on EC2 to Amazon Aurora (Group: Databases)

Mã môn học: CLCO332779_01UTExMC · Giảng viên hướng dẫn: TS. Huỳnh Xuân Phụng

## Thành viên và tài khoản GitHub

| Họ tên | MSSV | Tài khoản GitHub | Phụ trách |
| --- | --- | --- | --- |
| Nguyễn Ngọc Minh Thư | 24110347 | [lana2896](https://github.com/lana2896) | MySQL nguồn trên EC2, backup mysqldump, S3, CloudWatch EC2, rollback |
| Trần Ngọc Tuyên | 24110373 | [tranngoctuyen019-creator](https://github.com/tranngoctuyen019-creator) | Aurora MySQL, restore, đối chiếu dữ liệu, CloudWatch Aurora, cutover |

Mọi commit trong repo được thực hiện từ đúng tài khoản GitHub của thành viên phụ trách phần việc đó.

## Cấu trúc repo

| Thư mục | Nội dung |
| --- | --- |
| docs/ | Báo cáo tiến độ từng tuần |
| KienTruc/ | Sơ đồ kiến trúc |
| scripts/ | Script migration: 01–08 làm tay ở tuần 2; config.sh và 09–20 tự động hoá ở tuần 3 (log, checksum SHA-256, đối chiếu PASS/FAIL, replication, cutover) |
| scripts/KetQua/ | Kết quả và log chạy script |
| MinhChung/ | Ảnh minh chứng theo tuần |
