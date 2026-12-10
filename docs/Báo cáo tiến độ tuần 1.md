# BÁO CÁO TIẾN ĐỘ TUẦN 1

Đề tài: Migrating a Database from MySQL on EC2 to Amazon Aurora (Group: Databases)

Mã môn học: CLCO332779_01UTExMC

Giảng viên hướng dẫn: TS. Huỳnh Xuân Phụng

Sinh viên thực hiện:

| Họ tên | MSSV |
| --- | --- |
| Nguyễn Ngọc Minh Thư | 24110347 |
| Trần Ngọc Tuyên | 24110373 |

Link Github: https://github.com/tranngoctuyen019-creator/mysql-to-aurora-migration.git
## 1. Mục tiêu và kiến trúc hệ thống

Tuần 1 gồm tìm hiểu kiến thức, thiết kế kiến trúc, vẽ sơ đồ và dựng hạ tầng nền tảng: 1 VPC, 3 subnet, 1 Internet Gateway, 2 route table, 2 Security Group, 1 S3 bucket, tất cả gắn tag Project và Owner. Hạ tầng được tạo bằng AWS Management Console; chưa tạo EC2 và Aurora nên chi phí gần như bằng 0.

Một EC2 chạy MySQL 8.0 tự quản lý (CSDL mẫu Sakila/Employees) nằm trong public subnet us-east-1a; cụm Aurora MySQL provisioned (db.t3.medium) nằm trong private subnet qua DB subnet group phủ hai AZ; S3 bucket lưu bản dump và script. Security Group migration-aurora-sg chỉ cho phép TCP 3306 từ migration-ec2-sg.

| Thành phần | Cấu hình | Lý do thiết kế |
| --- | --- | --- |
| VPC migration-vpc | 10.0.0.0/16, bật DNS hostnames | Cô lập tài nguyên của đề tài. |
| Public subnet | migration-public-subnet 10.0.1.0/24 (1a), tự cấp IP public | EC2 nguồn ra Internet qua IGW để cài MySQL. |
| Private subnet | migration-private-db-1 10.0.11.0/24 (1a); migration-private-db-2 10.0.12.0/24 (1b) | Aurora cần DB subnet group ≥ 2 AZ; không public. |
| IGW và route table | migration-igw; migration-public-rt (local, 0.0.0.0/0 → IGW); migration-private-rt (chỉ local) | Tách đường đi của subnet public và subnet CSDL. |
| Security Group | migration-ec2-sg: SSH 22 từ My IP; migration-aurora-sg: 3306 từ migration-ec2-sg | Chỉ mở cổng cần thiết. |
| S3 | migration-s3-767397912281, chặn public access, SSE-S3 | Lưu dump và script, không công khai. |
## 2. Báo cáo tiến độ tuần 1

| Thành viên | Công việc | Mức độ hoàn thành | Số giờ |
| --- | --- | --- | --- |
| Thư | Nghiên cứu VPC và networking | 100% | 2 giờ |
| Thư | Tạo VPC | 100% | 2 giờ |
| Thư | Tạo 3 subnet | 100% | 2 giờ |
| Thư | Tạo Internet Gateway | 100% | 2 giờ |
| Thư | Tạo route tables | 100% | 2 giờ |
| Thư | Tìm hiểu về migration strategy | 100% | 2 giờ |
| Tuyên | Vẽ sơ đồ kiến trúc tổng quan | 100% | 2 giờ |
| Tuyên | Tìm hiểu IAM trong Learner Lab | 100% | 2 giờ |
| Tuyên | Tìm hiểu và tạo S3 bucket | 100% | 2 giờ |
| Tuyên | Kiểm tra bảo mật S3 | 100% | 2 giờ |
| Tuyên | Tạo Security Group cho EC2/Aurora | 100% | 2 giờ |
| Tuyên | Xây dựng quy tắc Tag và gắn Tag | 100% | 2 giờ |
| Tuyên | Tìm hiểu về downtime plan | 100% | 2 giờ |
## 3. Kế hoạch tuần 2

| Thành viên | Công việc |
| --- | --- |
| Thư | Tạo EC2 (gp3, LabInstanceProfile, migration-ec2-sg) |
| Thư | Cài đặt MySQL 8.0 trên EC2 |
| Thư | Nạp CSDL mẫu Sakila |
| Thư | Viết script mysqldump và đẩy bản dump lên S3 |
| Thư | Kiểm thử MySQL nguồn và kết nối SSH |
| Tuyên | Tạo DB subnet group và parameter group |
| Tuyên | Tạo Aurora MySQL cluster (db.t3.medium) |
| Tuyên | Restore bản dump từ S3 vào Aurora |
| Tuyên | Đối chiếu số dòng giữa nguồn và Aurora |
| Tuyên | Rà soát script do AI sinh và kiểm thử kết nối 3306 |
