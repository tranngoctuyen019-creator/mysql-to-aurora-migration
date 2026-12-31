# Migrating a Database from MySQL on EC2 to Amazon Aurora

Đề tài: Migrating a Database from MySQL on EC2 to Amazon Aurora (Group: Databases)

Mã môn học: CLCO332779_01UTExMC · Giảng viên hướng dẫn: TS. Huỳnh Xuân Phụng

## Thành viên và tài khoản GitHub

| Họ tên | MSSV | Tài khoản GitHub | Phụ trách |
| --- | --- | --- | --- |
| Nguyễn Ngọc Minh Thư | 24110347 | [lana2896](https://github.com/lana2896) | MySQL nguồn trên EC2, backup mysqldump, S3, CloudWatch EC2, rollback, chuẩn bị replication |
| Trần Ngọc Tuyên | 24110373 | [tranngoctuyen019-creator](https://github.com/tranngoctuyen019-creator) | Aurora MySQL, restore, đối chiếu dữ liệu, CloudWatch Aurora, replication, cutover |

## Giới thiệu

Chuyển CSDL mẫu Sakila (16 bảng, 7 view, 47.274 dòng) từ MySQL 8.0 trên EC2 sang Amazon Aurora MySQL, bảo đảm không mất dữ liệu, downtime thấp, có giám sát, có phương án rollback và kiểm soát chi phí. Thực hiện trên AWS Academy Learner Lab, vùng us-east-1.

Công nghệ: VPC, EC2, S3, Aurora MySQL 3.10.3, CloudWatch, SNS, AWS CLI, MySQL 8.0, mysqldump, Bash.

## Kiến trúc

![Sơ đồ kiến trúc](KienTruc/S%C6%A1%20%C4%91%E1%BB%93%20ki%E1%BA%BFn%20tr%C3%BAc.png)

- EC2 t2.small chạy MySQL 8.0 trong public subnet; Aurora db.t3.medium (1 writer) trong 2 private subnet.
- Security Group chỉ mở cổng 3306 giữa EC2 và Aurora; Aurora không public.
- S3 lưu bản dump và file SHA-256; CloudWatch và SNS giám sát, gửi cảnh báo qua email.

## Quy trình migration

1. Đếm số dòng 16 bảng trên MySQL nguồn.
2. Backup bằng mysqldump, tạo SHA-256, tải lên S3.
3. Tải từ S3, kiểm tra SHA-256, restore vào Aurora.
4. Đối chiếu số dòng nguồn và Aurora, PASS/FAIL từng bảng.
5. Dựng binlog replication từ MySQL nguồn sang Aurora.
6. Cutover: chặn ghi nguồn, chờ Aurora đồng bộ xong, dừng replication, đối chiếu lại.
7. Nếu lỗi thì rollback, mở ghi lại MySQL nguồn.

## Kết quả

| Lần chạy | Downtime |
| --- | --- |
| Tuần 2, làm tay | 2.391 giây |
| Tuần 3–4, script offline (dump và restore) | 12 giây |
| Tuần 3–4, replication rồi cutover | 2 giây |

- 16 bảng đối chiếu PASS, checksum SHA-256 khớp.
- Tổng chi phí theo billing: $1.42. Toàn bộ tài nguyên đã được xoá sau khi hoàn tất.

## Cấu trúc repo

| Thư mục | Nội dung |
| --- | --- |
| [docs/](docs) | Báo cáo tiến độ tuần 1–4 và báo cáo cuối kỳ |
| [KienTruc/](KienTruc) | Sơ đồ kiến trúc |
| [scripts/](scripts) | Script migration: 01–08 làm tay ở tuần 2; config.sh và 09–20 tự động hoá ở tuần 3 |
| [scripts/KetQua/](scripts/KetQua) | Kết quả và log chạy script |
| [MinhChung/](MinhChung) | Ảnh minh chứng theo tuần |

Mật khẩu được lưu bằng mysql_config_editor, không ghi trong script hay trong repo.

## Báo cáo và video

- [Báo cáo tiến độ tuần 1](docs/B%C3%A1o%20c%C3%A1o%20ti%E1%BA%BFn%20%C4%91%E1%BB%99%20tu%E1%BA%A7n%201.md)
- [Báo cáo tiến độ tuần 2](docs/B%C3%A1o%20c%C3%A1o%20ti%E1%BA%BFn%20%C4%91%E1%BB%99%20tu%E1%BA%A7n%202.md)
- [Báo cáo tiến độ tuần 3](docs/B%C3%A1o%20c%C3%A1o%20ti%E1%BA%BFn%20%C4%91%E1%BB%99%20tu%E1%BA%A7n%203.md)
- [Báo cáo tiến độ tuần 4](docs/B%C3%A1o%20c%C3%A1o%20ti%E1%BA%BFn%20%C4%91%E1%BB%99%20tu%E1%BA%A7n%204.md)
- [Báo cáo cuối kỳ](docs/B%C3%A1o%20c%C3%A1o%20cu%E1%BB%91i%20k%E1%BB%B3.md)
- Video demo: https://drive.google.com/file/d/1J0B689JKzHugY2LzbR9CbiYQ66RwD99Y/view?usp=sharing
