<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="SDK HiTechCloud Compute: Bật tắt, máy ảo, template và sao lưu của HiTechCloud Compute ngay trong code của bạn"></p>

# SDK HiTechCloud Compute

[English](README.md) · **Tiếng Việt**

Bộ thư viện cho nhóm máy chủ ảo trong User API của HiTechCloud: Cloud Server, Cloud VDS, private cloud và máy chủ chạy AI agent. Dành cho lập trình viên và người vận hành muốn điều khiển máy chủ bằng script. Bạn cần tài khoản my.hitechcloud.vn và token cá nhân; có sandbox OTE để thử trước.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-compute-sdk-vi.pptx), [PDF](docs/presentation/hitechcloud-compute-sdk-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="Điều khiển được những gì: Thao tác nguồn; Vòng đời máy ảo; Sao lưu và snapshot; Biểu đồ sử dụng; 11 client sinh tự động; Sandbox OTE"></p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Tạo token → Chọn OTE → Tìm dịch vụ → Chạy thao tác"></p>

## Thông tin nhanh

[![CI](https://github.com/hitechcloudvn/hitechcloud-compute-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-compute-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Mục | Giá trị |
| --- | --- |
| URL gốc của API | `https://api.hitechcloud.vn/api` |
| Xác thực | Bearer token: token cá nhân `hbuat_…`, hoặc JWT |
| Cổng quản lý (tạo khoá, cấu hình) | <https://my.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/user-api> |
| Sản phẩm | [/cloud-hermes-agent](https://hitechcloud.vn/cloud-hermes-agent), [/cloud-instances](https://hitechcloud.vn/cloud-instances), [/cloud-server-2026](https://hitechcloud.vn/cloud-server-2026), [/cloud-server-amd-epyc](https://hitechcloud.vn/cloud-server-amd-epyc), [/cloud-server-openclaw](https://hitechcloud.vn/cloud-server-openclaw), [/cloud-vds](https://hitechcloud.vn/cloud-vds), [/dedicated-private-cloud](https://hitechcloud.vn/dedicated-private-cloud), [/hitechcloud-auto-scaling](https://hitechcloud.vn/hitechcloud-auto-scaling), [/hitechcloud-vcloudstack](https://hitechcloud.vn/hitechcloud-vcloudstack), [/vmware-virtualisation](https://hitechcloud.vn/vmware-virtualisation) |
| Package Laravel | [hitechcloudvn/hitechcloud-compute-laravel](https://github.com/hitechcloudvn/hitechcloud-compute-laravel) |

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-compute-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-compute-sdk/releases/download/v0.3.0/hitechcloud-compute-0.3.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-compute @ git+https://github.com/hitechcloudvn/hitechcloud-compute-sdk@v0.3.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-compute-sdk/go@v0.3.0` |
| PHP 8.1+ | `composer require hitechcloud/compute-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/compute-sdk)) |
| Java 17+ | tải `hitechcloud-compute-0.3.0.jar` trong release (Maven `vn.hitechcloud:hitechcloud-compute:0.3.0` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.Compute.0.3.0.nupkg` trong release (`dotnet add package HiTechCloud.Compute` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-compute", git: "https://github.com/hitechcloudvn/hitechcloud-compute-sdk", tag: "v0.3.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-compute` ([crates.io](https://crates.io/crates/hitechcloud-compute)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-compute-kotlin:0.3.0")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-compute-sdk.git", from: "0.3.0")`, product `HiTechCloudCompute` |
| Dart 3.3+ / Flutter | `hitechcloud_compute: {git: {url: https://github.com/hitechcloudvn/hitechcloud-compute-sdk.git, path: dart, ref: v0.3.0}}` (`dart pub add hitechcloud_compute` khi đã lên pub.dev) |

## Bắt đầu nhanh

**TypeScript**

```ts
import { Compute } from "hitechcloud-compute";

const client = new Compute({ apiKey: process.env.HITECHCLOUD_TOKEN });
const result = await client.services.service();
```

**Python**

```python
from hitechcloud_compute import Compute

client = Compute()  # reads HITECHCLOUD_* from the environment
result = client.services.service()
```

**Go**

```go
client, err := compute.NewClient(compute.Options{}) // reads HITECHCLOUD_*
result, err := client.Services.Service(ctx)
```

**Kotlin**

```kotlin
val client = Compute() // reads HITECHCLOUD_*
val result = client.services.service() // suspend
```

**Swift**

```swift
let client = try Compute() // reads HITECHCLOUD_*
let result = try await client.services.service()
```

**Dart / Flutter**

```dart
final client = Compute(); // reads HITECHCLOUD_*
final result = await client.services.service();
```

Mỗi thư mục ngôn ngữ ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) có README riêng, một ví dụ và bộ kiểm thử.

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_API_URL` | URL gốc hoặc tên preset (mặc định `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset dùng khi chưa đặt URL gốc: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | Token: token cá nhân `hbuat_…`, hoặc JWT |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

> Tạo token cá nhân tại my.hitechcloud.vn (API & MCP). Nếu cần đăng nhập bằng email, mật khẩu và 2FA, có tự làm mới token, hãy dùng [SDK User API](https://github.com/hitechcloudvn/hitechcloud-sdk).

## Sandbox OTE

`ote` (https://ote.hitechcloud.vn/api) là môi trường thử nghiệm (Operational Test Environment) của User API. Đăng nhập bằng tài khoản hoặc token my.hitechcloud.vn của chính bạn: các endpoint đọc trả dữ liệu thật, chỉ đọc; mọi thao tác ghi (đặt hàng, thanh toán, gia hạn, huỷ, DNS, hạ tầng) được mô phỏng trong sandbox riêng với id 700000000–799999999 và không bao giờ chạm vào tài khoản thật. Đặt lại sandbox bằng `POST /ote/reset`, xem trạng thái bằng `GET /ote/state` (tức `https://ote.hitechcloud.vn/api/ote/reset` và `/ote/state`); phản hồi có header `X-HiTechCloud-Environment: ote`. Tài liệu: <https://ote.hitechcloud.vn/docs>.

Chọn bằng `HITECHCLOUD_ENV=ote` (hoặc `HITECHCLOUD_API_URL=ote`), hoặc trong code:

| Ngôn ngữ | Tuỳ chọn |
|---|---|
| TypeScript | `new Compute({ baseUrl: "ote" })` |
| Python | `Compute(base_url="ote")` |
| Go | `compute.NewClient(compute.Options{BaseURL: "ote"})` |
| PHP | `new ComputeClient(['baseUrl' => 'ote'])` |
| Java | `ClientOptions.builder().baseUrl("ote").build()` |
| C# | `new ComputeClient(new ClientOptions { BaseUrl = "ote" })` |
| Ruby | `HiTechCloudCompute::Client.new(base_url: "ote")` |
| Rust | `Options { base_url: Some("ote".into()), ..Default::default() }` |
| Kotlin | `Compute(ClientOptions(baseUrl = "ote"))` |
| Swift | `Compute(options: ClientOptions(baseURL: "ote"))` |
| Dart | `Compute(ClientOptions(baseUrl: 'ote'))` |

## Sản phẩm

Lọc dịch vụ theo sản phẩm bằng `servicesByProduct(key)` (TypeScript), `services_by_product(key)` (Python), `ServicesByProduct(ctx, key)` (Go) hoặc `servicesByProduct(key)` (Kotlin, Swift, Dart); hàm gọi `GET /service` và giữ các dịch vụ có `category_url` thuộc sản phẩm.

| Khoá | Sản phẩm | Danh mục trên cổng |
|---|---|---|
| `cloud-server-2026` | [Cloud Server 2026](https://hitechcloud.vn/cloud-server-2026) | `cloud-server-2026` |
| `cloud-server-amd-epyc` | [Cloud Server AMD EPYC](https://hitechcloud.vn/cloud-server-amd-epyc) | `cloud-sever-amd-epyc` |
| `cloud-vds` | [Cloud VDS](https://hitechcloud.vn/cloud-vds) | `cloud-vds` |
| `cloud-server-openclaw` | [Cloud Server OpenClaw](https://hitechcloud.vn/cloud-server-openclaw) | `cloud-openclaw-` |
| `cloud-hermes-agent` | [Cloud Hermes Agent](https://hitechcloud.vn/cloud-hermes-agent) | `hermes-agent` |
| `dedicated-private-cloud` | [Dedicated Private Cloud](https://hitechcloud.vn/dedicated-private-cloud) | `dedicated-private-cloud`, `hi-tech-virtual-private-cloud--vdpc-` |
| `vmware-virtualisation` | [VMware Virtualisation](https://hitechcloud.vn/vmware-virtualisation) | `vmware-virtualisation` |
| `auto-scaling` | [Auto Scaling](https://hitechcloud.vn/hitechcloud-auto-scaling) | `auto-scaling` |
| `cloud-instances` | [Cloud Instances](https://hitechcloud.vn/cloud-instances) | `cloud-virtual-machine`, `enterprise-cloud` |
| `vcloudstack` | [vCloudstack](https://hitechcloud.vn/hitechcloud-vcloudstack) | `cloud-virtual-machine` |
| `smart-x-dedicated` | [Smart X-dedicated Server](https://hitechcloud.vn/cloud-server-2026) | `smart-x-dedicated-server` |

## Danh sách endpoint

API theo từng nền tảng chạy dịch vụ. Hãy gọi `GET /service/{id}/methods` trước để biết một dịch vụ hỗ trợ thao tác nào.

| Nhóm | Số endpoint | Ví dụ |
| --- | --- | --- |
| `services` | 9 | Liệt kê dịch vụ; Chi tiết dịch vụ; Liệt kê thao tác mà dịch vụ hỗ trợ; Huỷ dịch vụ |
| `cloudVirtualMachine` | 20 | Tuỳ chọn nâng cấp; Yêu cầu nâng cấp; Liệt kê máy ảo; Tạo máy ảo |
| `virtualizorServices` | 5 | Tạm ngưng máy ảo; Mở lại máy ảo; Đặt lại mật khẩu máy ảo; Liệt kê template cài lại |
| `cloudService` | 11 | Tắt máy ảo; Reset máy ảo; Liệt kê IP; Liệt kê dải IP |
| `fibaCloud` | 3 | Trạng thái máy; Thao tác nguồn; Template hệ điều hành |
| `vCloudStackPublicCloud` | 4 | Bật chế độ cứu hộ; Thoát chế độ cứu hộ; Console máy ảo; Mức sử dụng của máy ảo |
| `locationV2` | 4 | Danh sách quốc gia; Danh sách tỉnh/bang; Danh sách thành phố; Thành phố theo tên tỉnh/bang |
| `openClawManagement` | 2 | Trạng thái dịch vụ; Khởi động lại dịch vụ |
| `hiTechCloudProxmox` | 10 | Trạng thái máy; Thao tác nguồn; Liệt kê máy; Liệt kê địa chỉ |
| `hiTechCloudVirtualizor` | 3 | Trạng thái máy; Thao tác nguồn; Băng thông đã dùng |

Danh sách 71 endpoint kèm đường dẫn và ghi chú thao tác có tác động thật: [docs/REFERENCE.vi.md](docs/REFERENCE.vi.md#danh-sách-endpoint). Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng. Dịch vụ trả lỗi ở dạng `{"error": ["<code>"]}`.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md) · [Nhật ký thay đổi](CHANGELOG.md)
