<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud Compute"></p>

# Showcase: SDK HiTechCloud Compute

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Bật tắt, máy ảo, template và sao lưu của HiTechCloud Compute ngay trong code của bạn.

Tải về: [PowerPoint](hitechcloud-compute-sdk-vi.pptx) · [PDF](hitechcloud-compute-sdk-vi.pdf)

## Điều khiển máy chủ bằng code, không bằng chuột

| Trước đây | Với dự án này |
| --- | --- |
| Khởi động lại mười máy chủ là mười lần vào cổng quản lý | Một vòng lặp trên servicesByProduct gửi cùng thao tác tới từng dịch vụ |
| Script chạy thử lần đầu ngay trên máy chủ thật | OTE trả dữ liệu thật khi đọc và mô phỏng mọi thao tác ghi |
| Nhóm di động và nhóm máy chủ hiểu API mỗi bên một kiểu | Client Kotlin, Swift, Dart theo cùng quy tắc với client phía máy chủ |
| Xử lý lỗi bằng cách so mã trạng thái từng chỗ | Lỗi có kiểu riêng: xác thực, không tìm thấy, vượt giới hạn và các loại khác |

## Điều khiển được những gì

<img src="images/features-vi.png" alt="Thao tác nguồn; Vòng đời máy ảo; Sao lưu và snapshot; Biểu đồ sử dụng; 11 client sinh tự động; Sandbox OTE">

## Từ token đến máy chủ được khởi động lại

<img src="images/flow-vi.png" alt="Tạo token → Chọn OTE → Tìm dịch vụ → Chạy thao tác">

## Một manifest, mười một client

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 71 endpoint |
| Nhóm endpoint: 10 | services, cloudVirtualMachine, cloudService, fibaCloud, vCloudStackPublicCloud, locationV2 và các nhóm khác |
| hitechcloud-compute-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Từ cài đặt đến yêu cầu đầu tiên

1. Tạo token cá nhân tại my.hitechcloud.vn (API & MCP)
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Đặt HITECHCLOUD_TOKEN và HITECHCLOUD_ENV=ote
4. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/compute-sdk
cargo add hitechcloud-compute

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-compute-sdk
pip install "git+https://$REPO@v0.3.0#subdirectory=python"
go get $REPO/go@v0.3.0

export HITECHCLOUD_TOKEN=hbuat_...
export HITECHCLOUD_ENV=ote   # sandbox, remove for production
```

## Giới hạn và trách nhiệm

- **Thao tác tuỳ nền tảng.** Gọi serviceMethods trước: không phải dịch vụ nào cũng hỗ trợ mọi thao tác
- **Xoá và cài lại là mất dữ liệu.** Các hàm đánh dấu nguy hiểm sẽ xoá dữ liệu hoặc tốn tiền trên môi trường thật
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-compute-sdk-vi.pdf)
