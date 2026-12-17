# BÁO CÁO TIẾN ĐỘ TUẦN 2

Đề tài: Migrating a Database from MySQL on EC2 to Amazon Aurora (Group: Databases)

Mã môn học: CLCO332779\_01UTExMC

Giảng viên hướng dẫn: TS. Huỳnh Xuân Phụng

Sinh viên thực hiện:

|Họ tên|MSSV|
|-|-|
|Nguyễn Ngọc Minh Thư|24110347|
|Trần Ngọc Tuyên|24110373|

Link Github: https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration.git

## 1\. Báo cáo tiến độ tuần 2

|Thành viên|Công việc thực hiện|Thời gian|Minh chứng|
|-|-|-|-|
|Thư|Tạo EC2 MySQL nguồn|1 giờ|[01 Tao EC2 MySQL nguon.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a17c2501d357501afed4d88b8ea65840e2426c65/MinhChung/week%202/01%20Tao%20EC2%20MySQL%20nguon.jpg)|
|Thư|Gắn tag cho EC2 nguồn|1 giờ|[02 Gan tag cho MySQL nguon.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a17c2501d357501afed4d88b8ea65840e2426c65/MinhChung/week%202/02%20Gan%20tag%20cho%20MySQL%20nguon.jpg)|
|Thư|Kiểm thử kết nối mạng và dung lượng đĩa EC2|1 giờ|[03 Kiem thu ket noi mang va dung luong EC2.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a17c2501d357501afed4d88b8ea65840e2426c65/MinhChung/week%202/03%20Kiem%20thu%20ket%20noi%20mang%20va%20dung%20luong%20EC2.jpg)|
|Thư|Kiểm thử quyền truy cập S3 từ EC2|1 giờ|[04 Test EC2 to S3.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a17c2501d357501afed4d88b8ea65840e2426c65/MinhChung/week%202/04%20Test%20EC2%20to%20S3.jpg)|
|Thư|Cài đặt MySQL Server 8.0|1 giờ|[05 Cai dat MySQL Server thanh cong.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a17c2501d357501afed4d88b8ea65840e2426c65/MinhChung/week%202/05%20Cai%20dat%20MySQL%20Server%20thanh%20cong.jpg)|
|Thư|Import CSDL mẫu Sakila|1 giờ|[06 Import Sakila thanh cong.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a17c2501d357501afed4d88b8ea65840e2426c65/MinhChung/week%202/06%20Import%20Sakila%20thanh%20cong.jpg)|
|Thư|Kiểm thử dữ liệu nguồn trước migration|1 giờ|[07 Kiem thu du lieu MySQL nguon truoc migration.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a17c2501d357501afed4d88b8ea65840e2426c65/MinhChung/week%202/07%20Kiem%20thu%20du%20lieu%20MySQL%20nguon%20truoc%20migration.jpg)|
|Thư|Tạo file backup bằng mysqldump|1 giờ|[08 Tao file backup mysqldump.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/109da291be624674140959d85f5ea43ffc25ea51/MinhChung/week%202/08%20Tao%20file%20backup%20mysqldump.jpg) <br> [03\_backup\_and\_upload.sh](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/824352254c2cea054fcb8c0470ff1314097052dd/scripts/03_backup_and_upload.sh)|
|Thư|Upload bản sao lưu lên S3|1 giờ|[09 Upload backup len S3.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/109da291be624674140959d85f5ea43ffc25ea51/MinhChung/week%202/09%20Upload%20backup%20len%20S3.jpg) <br> [09b File Backup Trong S3 Bucket.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/824352254c2cea054fcb8c0470ff1314097052dd/MinhChung/week%202/09b%20File%20Backup%20Trong%20S3%20Bucket.jpg)|
|Tuyên|Tạo và kiểm tra DB subnet group|1 giờ|[10 Create DB Subnet group.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/fc35361f805dcb279be4bb291378588d18fa5bab/MinhChung/week%202/10%20Create%20DB%20Subnet%20group.jpg) <br> [11 Check aurora DB subnet group.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/fc35361f805dcb279be4bb291378588d18fa5bab/MinhChung/week%202/11%20Check%20aurora%20DB%20subnet%20group.jpg)|
|Tuyên|Kiểm tra Security Group Aurora|1 giờ|[12 Check security group Aurora.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/fc35361f805dcb279be4bb291378588d18fa5bab/MinhChung/week%202/12%20Check%20security%20group%20Aurora.jpg)|
|Tuyên|Tạo Aurora MySQL cluster|1 giờ|[13 Create DB engine va instance class.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/fc35361f805dcb279be4bb291378588d18fa5bab/MinhChung/week%202/13%20Create%20DB%20engine%20va%20instance%20class.jpg) <br> [14 Create DB connectivity va tags.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/fc35361f805dcb279be4bb291378588d18fa5bab/MinhChung/week%202/14%20Create%20DB%20connectivity%20va%20tags.jpg)|
|Tuyên|Kiểm tra writer instance|1 giờ|[15 Check Writer Instance.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/fc35361f805dcb279be4bb291378588d18fa5bab/MinhChung/week%202/15%20Check%20Writer%20Instance.jpg)|
|Tuyên|Kiểm thử kết nối 3306 và đăng nhập Aurora|1 giờ|[16 DNS resolution and TCP 3306.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/fc35361f805dcb279be4bb291378588d18fa5bab/MinhChung/week%202/16%20DNS%20resolution%20and%20TCP%203306.jpg) <br> [17 Log in Aurora MySQL.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/fc35361f805dcb279be4bb291378588d18fa5bab/MinhChung/week%202/17%20Log%20in%20Aurora%20MySQL.jpg) <br> [18 SELECT CURRENT\_USER.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/fc35361f805dcb279be4bb291378588d18fa5bab/MinhChung/week%202/18%20SELECT%20CURRENT_USER.jpg)|
|Tuyên|Restore bản sao lưu từ S3 lên Aurora|1 giờ|[19 Restore MySQL sang Aurora.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/fc35361f805dcb279be4bb291378588d18fa5bab/MinhChung/week%202/19%20Restore%20MySQL%20sang%20Aurora.jpg)|
|Tuyên|Đối chiếu số dòng nguồn và Aurora|1 giờ|[20 Doi chieu du lieu sau migration.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/fc35361f805dcb279be4bb291378588d18fa5bab/MinhChung/week%202/20%20Doi%20chieu%20du%20lieu%20sau%20migration.jpg)|
|Tuyên|Đo downtime thực tế|1 giờ|[21 Do downtime thuc te.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/fc35361f805dcb279be4bb291378588d18fa5bab/MinhChung/week%202/21%20Do%20downtime%20thuc%20te.jpg)|
|Tuyên|Kiểm thử Rollback Plan|1 giờ|[22 Kiem thu Rollback Plan.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/fc35361f805dcb279be4bb291378588d18fa5bab/MinhChung/week%202/22%20Kiem%20thu%20Rollback%20Plan.jpg)|

## 2\. Kế hoạch tuần 3

|Thành viên|Công việc dự kiến|
|-|-|
|Thư|Tạo user MySQL riêng cho migration, lưu đăng nhập bằng mysql\_config\_editor|
|Thư|Nâng cấp script mysqldump: dừng khi lỗi, kiểm tra file, ghi log|
|Thư|Tạo checksum SHA-256 cho bản sao lưu, upload kèm lên S3|
|Thư|Viết script đếm số bảng và số dòng nguồn, xuất CSV|
|Thư|Theo dõi EC2 nguồn trên CloudWatch|
|Thư|Tạo CloudWatch Alarm CPU cho EC2, gửi email qua SNS|
|Thư|Chạy thử quy trình backup → S3 bằng script|
|Tuyên|Nâng cấp script restore: kiểm tra checksum, dùng login-path, ghi log|
|Tuyên|Viết script đếm số bảng và số dòng trên Aurora, xuất CSV|
|Tuyên|Viết script đối chiếu tự động, báo PASS/FAIL|
|Tuyên|Theo dõi Aurora trên CloudWatch (CPU, kết nối, bộ nhớ)|
|Tuyên|Tạo CloudWatch Alarm cho Aurora, gửi email qua SNS|
|Tuyên|Kiểm tra error log của Aurora trên CloudWatch Logs|
|Tuyên|Chạy lại Downtime Plan bằng script, so sánh với tuần 2|
|Tuyên|Chạy lại Rollback Plan sau khi tích hợp script|

## 3\. AI hỗ trợ

|Mục|Nội dung|
|-|-|
|Công cụ|Claude (Claude Opus, Claude Sonnet)|
|Prompt|Đề tài di chuyển CSDL từ MySQL trên EC2 sang Amazon Aurora; tuần 1 đã có hạ tầng và tài liệu, tuần 2 phải có code migration (mysqldump, restore lên Aurora, đối chiếu số dòng):<br>- Tuần 2 cần làm những gì, hướng dẫn từng bước trên AWS Learner Lab.<br>- Giải thích các lỗi gặp phải khi tạo Aurora và kết nối từ EC2.<br>- Hai người dùng chung một tài khoản AWS thì đặt tag thế nào.|
|AI tạo ra|1. Các bước thực hiện: tạo EC2 chạy MySQL 8.0, nạp Sakila, mysqldump lên S3, tạo Aurora trong private subnet, restore từ EC2 qua cổng 3306, đối chiếu số dòng.<br>2. Lệnh cho từng bước: mysqldump bỏ DEFINER, restore qua SSL, truy vấn đếm dòng 16 bảng, so sánh bằng diff, đo downtime, rollback.<br>3. Giải thích các tuỳ chọn cấu hình: --single-transaction để dump nhất quán không khoá bảng, --set-gtid-purged=OFF và bỏ DEFINER vì user admin của Aurora không có quyền SUPER, log\_bin\_trust\_function\_creators = 1 để tạo được function và trigger.<br>4. Giải thích cấu hình bảo mật: Aurora không public, Security Group chỉ mở 3306 từ migration-ec2-sg, kết nối Aurora bắt buộc SSL.<br>5. Cách xử lý lỗi: Learner Lab chặn Aurora Serverless, chọn nhầm loại parameter group, CloudShell không kết nối được Aurora, rule Security Group cho EC2 Instance Connect.<br>6. Quy ước tag Name, Project, Owner khi hai người dùng chung một tài khoản AWS.|
|Sinh viên đã sửa|- Bỏ bộ script tự động AI đề xuất ban đầu, tự gõ từng lệnh trên EC2 rồi lưu lại các lệnh đã chạy thành file trong scripts/.<br>- Dùng t2.small thay cho t3.small; quy ước tag Owner theo người phụ trách tài nguyên.<br>- Tạo lại DB cluster parameter group migration-aurora-cluster-pg2, chọn Provisioned db.t3.medium sau khi bị Learner Lab chặn.|



