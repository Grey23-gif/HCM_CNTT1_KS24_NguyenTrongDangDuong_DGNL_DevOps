# Bài làm DevOps – ShopLite

Họ tên: Nguyễn Trọng Đăng Dương
Mã sinh viên: PTIT-HCM-081
Lớp: K24-CNTT1
Repository: https://github.com/Grey23-gif/HCM_CNTT1_KS24_NguyenTrongDangDuong_DGNL_DevOps

## Pha 1 (không dùng AI) – tự đánh dấu phần đã push trước mốc 1

- [X] 4.1.1 Git  - [X] 4.1.2 Nginx  - [X] 4.1.3 PostgreSQL
- [X] 4.2.1 Dockerfile  - [X] 4.2.2 docker-compose  - [ ] 4.2.3 CI

## Pha 2 (được dùng AI)

### Báo cáo sự cố hệ thống junior/

| # | Hiện tượng (lỗi gì, xem ở đâu) | Nguyên nhân | Cách sửa | Kiểm chứng bằng lệnh nào |
|---|---|---|---|---|
| 1 | Compose build lỗi; API không kết nối được PostgreSQL hoặc lỗi khi DB vừa khởi tạo. Xem [docker-compose.yml](./junior/docker-compose.yml). | Build context `./app` trỏ sai; API dùng cổng `5433` thay vì `5432`; API và PostgreSQL ở hai mạng riêng; `depends_on` chưa chờ DB sẵn sàng. | Đổi build context thành `../app`, đặt `DB_PORT` là `5432`, cho API cùng tham gia mạng `data` với PostgreSQL; thêm healthcheck và đặt API chờ `service_healthy`. | `docker compose --env-file junior\\.env -f junior\\docker-compose.yml up -d --build`<br>`docker compose --env-file junior\\.env -f junior\\docker-compose.yml ps`<br>Kết quả mong đợi: `postgres` và `api` đều `healthy`. |
| 2 | Gọi proxy qua cổng máy `8090` không vào đúng Nginx hoặc API. Xem [docker-compose.yml](./junior/docker-compose.yml) và [default.conf](./junior/nginx/default.conf). | Nginx lắng nghe cổng `80`, nhưng Compose publish cổng container `8080`. | Đổi port mapping thành `8090:80`; giữ proxy tới `api:8080`. | `curl.exe -i http://localhost:8090/api/products`<br>`curl.exe -i http://localhost:8090/actuator/health`<br>Kết quả mong đợi: HTTP `200`; health có `UP` và DB có `UP`. |

### Pipeline phát hành (release.yml): lỗi đã sửa

Trong [release.yml](./.github/workflows/release.yml), sửa runner `ubuntu-lastest` thành `ubuntu-latest`; chạy Gradle test trong thư mục `app`; chỉ đúng Dockerfile ở `app/Dockerfile`; cấp quyền `packages: write`; chuẩn hóa tên owner thành chữ thường. Workflow kiểm tra tag có trỏ tới commit trong lịch sử `main` hay không. Push tag `deploy-*` trước phút 150. Sau khi publish, đổi Package visibility thành **Public** trong GitHub → **Packages** → `shoplite-api` → **Package settings** → **Change visibility**.

Kiểm chứng image sau khi workflow chạy xanh:

```powershell
docker pull ghcr.io/<tài-khoản-chữ-thường>/shoplite-api:deploy-1
