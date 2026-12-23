# BÁO CÁO TIẾN ĐỘ TUẦN 3

Đề tài: Migrating a Database from MySQL on EC2 to Amazon Aurora (Group: Databases)

Mã môn học: CLCO332779\_01UTExMC

Giảng viên hướng dẫn: TS. Huỳnh Xuân Phụng

Sinh viên thực hiện:

|Họ tên|MSSV|Tài khoản GitHub|
|-|-|-|
|Nguyễn Ngọc Minh Thư|24110347|lana2896|
|Trần Ngọc Tuyên|24110373|tranngoctuyen019-creator|

Link Github: https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration.git

README (tài khoản GitHub của từng thành viên): [README.md](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a120d881d54194024488c75068d5ea4192de7992/README.md)

## 1\. Báo cáo tiến độ tuần 3

|Thành viên|Công việc thực hiện|Thời gian|Minh chứng|
|-|-|-|-|
|Thư|Tạo README ghi tài khoản GitHub, tạo script trên EC2 bằng nano|1 giờ|[README.md](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a120d881d54194024488c75068d5ea4192de7992/README.md) <br> [00 Tao script tren EC2.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a120d881d54194024488c75068d5ea4192de7992/MinhChung/week%203/00%20Tao%20script%20tren%20EC2.jpg)|
|Thư|Tạo user MySQL riêng cho migration, lưu đăng nhập bằng mysql\_config\_editor|1 giờ|[01 Tao user migrator va login-path.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a120d881d54194024488c75068d5ea4192de7992/MinhChung/week%203/01%20Tao%20user%20migrator%20va%20login-path.jpg) <br> [09\_create\_migration\_user.sql](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/22b52c0210917efac006272db64b93732a2c6a8e/scripts/09_create_migration_user.sql)|
|Thư|Script đếm số bảng và số dòng nguồn, xuất CSV|1 giờ|[02 Dem so bang va so dong nguon.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a120d881d54194024488c75068d5ea4192de7992/MinhChung/week%203/02%20Dem%20so%20bang%20va%20so%20dong%20nguon.jpg) <br> [config.sh](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/main/scripts/config.sh) <br> [10\_count\_source.sh](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/22b52c0210917efac006272db64b93732a2c6a8e/scripts/10_count_source.sh)|
|Thư|Script mysqldump có log, kiểm tra file, checksum SHA-256, upload lên S3|2 giờ|[03 Backup mysqldump co log va checksum.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a120d881d54194024488c75068d5ea4192de7992/MinhChung/week%203/03%20Backup%20mysqldump%20co%20log%20va%20checksum.jpg) <br> [11\_backup\_sakila.sh](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/22b52c0210917efac006272db64b93732a2c6a8e/scripts/11_backup_sakila.sh)|
|Thư|Chạy thử quy trình backup → S3, tải về kiểm tra checksum|1 giờ|[04 Kiem thu backup tai tu S3.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a120d881d54194024488c75068d5ea4192de7992/MinhChung/week%203/04%20Kiem%20thu%20backup%20tai%20tu%20S3.jpg) <br> [05 File backup va checksum tren S3.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a120d881d54194024488c75068d5ea4192de7992/MinhChung/week%203/05%20File%20backup%20va%20checksum%20tren%20S3.jpg)|
|Thư|Tạo SNS topic, theo dõi EC2 trên CloudWatch|1 giờ|[06 Tao SNS topic va xac nhan email.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a120d881d54194024488c75068d5ea4192de7992/MinhChung/week%203/06%20Tao%20SNS%20topic%20va%20xac%20nhan%20email.jpg) <br> [06A Xac nhan mail.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a120d881d54194024488c75068d5ea4192de7992/MinhChung/week%203/06A%20Xac%20nhan%20mail.jpg) <br> [07 CloudWatch theo doi EC2.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a120d881d54194024488c75068d5ea4192de7992/MinhChung/week%203/07%20CloudWatch%20theo%20doi%20EC2.jpg)|
|Thư|Tạo CloudWatch Alarm CPU cho EC2, gửi email qua SNS|1 giờ|[08 CloudWatch Alarm CPU EC2.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a120d881d54194024488c75068d5ea4192de7992/MinhChung/week%203/08%20CloudWatch%20Alarm%20CPU%20EC2.jpg) <br> [09 Email canh bao tu SNS.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a120d881d54194024488c75068d5ea4192de7992/MinhChung/week%203/09%20Email%20canh%20bao%20tu%20SNS.jpg)|
|Thư|Chạy lại Rollback Plan bằng script|1 giờ|[10 Rollback Plan bang script.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a120d881d54194024488c75068d5ea4192de7992/MinhChung/week%203/10%20Rollback%20Plan%20bang%20script.jpg) <br> [16\_rollback\_check.sh](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/22b52c0210917efac006272db64b93732a2c6a8e/scripts/16_rollback_check.sh)|
|Thư|Chuẩn bị MySQL nguồn cho replication (binlog, user repl, mở cổng 3306 cho Aurora)|2 giờ|[11 Mo cong 3306 tu Aurora vao EC2.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a120d881d54194024488c75068d5ea4192de7992/MinhChung/week%203/11%20Mo%20cong%203306%20tu%20Aurora%20vao%20EC2.jpg) <br> [12 Chuan bi nguon cho replication.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a120d881d54194024488c75068d5ea4192de7992/MinhChung/week%203/12%20Chuan%20bi%20nguon%20cho%20replication.jpg) <br> [18\_prepare\_source\_replication.sh](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/22b52c0210917efac006272db64b93732a2c6a8e/scripts/18_prepare_source_replication.sh)|
|Thư|Kiểm thử đồng bộ replication khi nguồn vẫn ghi|1 giờ|[13 Kiem thu dong bo replication.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/main/MinhChung/week%203/13%20Kiem%20thu%20dong%20bo%20replication.jpg)|
|Tuyên|Tạo script phía Aurora trên EC2 bằng nano, kiểm tra cú pháp|1 giờ|[00 Tao script tren EC2.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/a120d881d54194024488c75068d5ea4192de7992/MinhChung/week%203/00%20Tao%20script%20tren%20EC2.jpg)|
|Tuyên|Script restore kiểm tra checksum, dùng login-path, ghi log|2 giờ|[14 Restore Aurora kiem tra checksum.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/e9db353f3fb2a57e2aec7c6c43400d047ed1c366/MinhChung/week%203/14%20Restore%20Aurora%20kiem%20tra%20checksum.jpg) <br> [12\_restore\_aurora\_checksum.sh](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/d9b5e5803c8b52bf6577da48dc7cac0e1c5b892b/scripts/12_restore_aurora_checksum.sh)|
|Tuyên|Script đếm số bảng và số dòng trên Aurora, xuất CSV|1 giờ|[15 Dem so bang va so dong Aurora.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/e9db353f3fb2a57e2aec7c6c43400d047ed1c366/MinhChung/week%203/15%20Dem%20so%20bang%20va%20so%20dong%20Aurora.jpg) <br> [13\_count\_aurora.sh](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/d9b5e5803c8b52bf6577da48dc7cac0e1c5b892b/scripts/13_count_aurora.sh)|
|Tuyên|Script đối chiếu tự động, báo PASS/FAIL|1 giờ|[16 Doi chieu tu dong PASS FAIL.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/e9db353f3fb2a57e2aec7c6c43400d047ed1c366/MinhChung/week%203/16%20Doi%20chieu%20tu%20dong%20PASS%20FAIL.jpg) <br> [14\_compare\_counts.sh](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/d9b5e5803c8b52bf6577da48dc7cac0e1c5b892b/scripts/14_compare_counts.sh)|
|Tuyên|Theo dõi Aurora trên CloudWatch (CPU, kết nối, bộ nhớ)|1 giờ|[17 CloudWatch theo doi Aurora.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/e9db353f3fb2a57e2aec7c6c43400d047ed1c366/MinhChung/week%203/17%20CloudWatch%20theo%20doi%20Aurora.jpg)|
|Tuyên|Tạo CloudWatch Alarm cho Aurora, gửi email qua SNS|1 giờ|[18 CloudWatch Alarm Aurora.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/e9db353f3fb2a57e2aec7c6c43400d047ed1c366/MinhChung/week%203/18%20CloudWatch%20Alarm%20Aurora.jpg) <br> [19 Email canh bao Aurora tu SNS.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/e9db353f3fb2a57e2aec7c6c43400d047ed1c366/MinhChung/week%203/19%20Email%20canh%20bao%20Aurora%20tu%20SNS.jpg)|
|Tuyên|Đưa error log của Aurora lên CloudWatch Logs|1 giờ|[20 Error log Aurora tren CloudWatch Logs.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/e9db353f3fb2a57e2aec7c6c43400d047ed1c366/MinhChung/week%203/20%20Error%20log%20Aurora%20tren%20CloudWatch%20Logs.jpg)|
|Tuyên|Chạy lại Downtime Plan bằng script|1 giờ|[21 Downtime Plan bang script.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/e9db353f3fb2a57e2aec7c6c43400d047ed1c366/MinhChung/week%203/21%20Downtime%20Plan%20bang%20script.jpg) <br> [15\_downtime.sh](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/d9b5e5803c8b52bf6577da48dc7cac0e1c5b892b/scripts/15_downtime.sh) <br> [17\_run\_migration.sh](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/d9b5e5803c8b52bf6577da48dc7cac0e1c5b892b/scripts/17_run_migration.sh)|
|Tuyên|Dựng replication từ MySQL nguồn sang Aurora|2 giờ|[22 Thiet lap replication.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/e9db353f3fb2a57e2aec7c6c43400d047ed1c366/MinhChung/week%203/22%20Thiet%20lap%20replication.jpg) <br> [19\_setup\_replication.sh](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/d9b5e5803c8b52bf6577da48dc7cac0e1c5b892b/scripts/19_setup_replication.sh)|
|Tuyên|Cutover gần zero-downtime, ghi lại thời gian thực tế|1 giờ|[23 Cutover gan zero downtime.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/e9db353f3fb2a57e2aec7c6c43400d047ed1c366/MinhChung/week%203/23%20Cutover%20gan%20zero%20downtime.jpg) <br> [20\_cutover.sh](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/d9b5e5803c8b52bf6577da48dc7cac0e1c5b892b/scripts/20_cutover.sh)|

Ghi chú: việc chạy lại Rollback Plan do Thư thực hiện vì thao tác trên MySQL nguồn; Tuyên phụ trách dựng replication và cutover.


## 2\. Kết quả downtime

|Lần chạy|Cách làm|Downtime|Minh chứng|
|-|-|-|-|
|1|Script, cutover offline (dump và restore)|12 giây|[21 Downtime Plan bang script.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/e9db353f3fb2a57e2aec7c6c43400d047ed1c366/MinhChung/week%203/21%20Downtime%20Plan%20bang%20script.jpg)|
|2|Script, replication rồi cutover|2 giây|[23 Cutover gan zero downtime.jpg](https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration/blob/e9db353f3fb2a57e2aec7c6c43400d047ed1c366/MinhChung/week%203/23%20Cutover%20gan%20zero%20downtime.jpg)|

## 3\. Kế hoạch tuần 4

|Thành viên|Công việc dự kiến|
|-|-|
|Thư|Kiểm thử tổng thể phía nguồn: đếm dữ liệu lần cuối, backup, checksum, upload S3, rollback|
|Thư|Đo thời gian backup, upload S3 và kích thước file backup|
|Thư|Tối ưu chi phí EC2/S3: xem lại loại instance, dừng EC2 khi không dùng, xoá bản backup cũ trên S3|
|Thư|Tổng hợp tài nguyên và chi phí phía EC2/S3|
|Thư|Dọn dẹp tài nguyên phía nguồn: EC2, S3, SNS topic, alarm EC2|
|Thư|Viết phần báo cáo cuối kỳ: MySQL nguồn, backup, rollback, chuẩn bị replication|
|Tuyên|Kiểm thử tổng thể phía Aurora: restore, đối chiếu PASS/FAIL, cutover lần cuối|
|Tuyên|Đo thời gian restore và tổng downtime|
|Tuyên|Tối ưu chi phí Aurora: xem lại instance class, số instance, dừng cluster khi không dùng|
|Tuyên|Tổng hợp CloudWatch, alarm và chi phí Aurora|
|Tuyên|Dọn dẹp tài nguyên Aurora: cluster, snapshot, parameter group, DB subnet group, alarm, log group|
|Tuyên|Viết phần báo cáo cuối kỳ: Aurora, monitoring, downtime, cutover|
|Cả nhóm|Kiểm thử end-to-end lần cuối (EC2 → S3 → Aurora → cutover)|
|Cả nhóm|Hoàn thiện báo cáo cuối kỳ, worklog và số giờ thực hiện|
|Cả nhóm|Quay video demo|
|Cả nhóm|Kiểm tra đủ script và ảnh minh chứng trên GitHub|
|Cả nhóm|Sau demo, xoá tài nguyên chung (VPC, subnet, Internet Gateway, Security Group), kiểm tra không còn tài nguyên tính phí|

## 4\. AI hỗ trợ

|Mục|Nội dung|
|-|-|
|Công cụ|Claude (Claude Opus)|
|Prompt|Dựa trên nhận xét của giảng viên (link đủ script, README ghi tài khoản Git, log và checksum cho file dump, CloudWatch Alarm gửi SNS, cutover gần zero-downtime):<br>- Hướng dẫn làm tuần 3 đúng các yêu cầu trên.<br>- Giải thích từng lệnh và các lỗi gặp phải khi chạy trên EC2 và CloudWatch.|
|AI tạo ra|1. Bộ script tuần 3 (config.sh, 09–20): dừng khi lỗi, ghi log, kiểm tra file dump, checksum SHA-256, đối chiếu PASS/FAIL, ghi mốc downtime T0–T3.<br>2. Cách lưu đăng nhập bằng mysql\_config\_editor để script không chứa mật khẩu; user migrator chỉ có quyền đọc và dump.<br>3. Các bước tạo SNS topic, CloudWatch Alarm cho EC2 và Aurora, kiểm thử bằng set-alarm-state, xuất error log Aurora lên CloudWatch Logs.<br>4. Quy trình replication binlog từ MySQL nguồn sang Aurora (mysql.rds\_set\_external\_source, rds\_start\_replication) và cutover.<br>5. Bảng chia việc 9/9 và bảng lỗi thường gặp.|
|Sinh viên đã sửa|- Không clone script từ GitHub; tự tạo từng file trên EC2 bằng nano, chạy xong mới đưa lên repo.<br>- Để script chung trong thư mục scripts/, không chia thư mục theo tuần.<br>- Chia lại việc cho đều 2 người, chuyển Rollback sang Thư.<br>- Giữ chỗ trống mật khẩu trong 09\_create\_migration\_user.sql, chỉ thay khi chạy bằng sed.<br>- Lưu lại login-path aurora vì bản cũ có mật khẩu rỗng.|

