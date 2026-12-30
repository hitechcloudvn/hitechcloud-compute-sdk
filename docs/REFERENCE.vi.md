> Tài liệu đầy đủ, giữ từ README trước đây. [Về README](../README.vi.md)

# SDK HiTechCloud Compute

[![CI](https://github.com/hitechcloudvn/hitechcloud-compute-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-compute-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](../LICENSE)

Quản lý Cloud Server, Cloud VDS, private cloud, máy chủ OpenClaw và Hermes Agent của HiTechCloud qua User API: lọc dịch vụ theo sản phẩm, bật/tắt, máy ảo, template, sao lưu, cài lại.

Bộ SDK chính thức cho **HiTechCloud Compute** bằng 11 ngôn ngữ: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust, Kotlin, Swift, Dart. Gồm 71 endpoint trong 10 nhóm, sinh từ cùng một manifest nên mọi ngôn ngữ hoạt động giống nhau.

| | |
|---|---|
| URL gốc của API | `https://api.hitechcloud.vn/api` |
| Xác thực | `Authorization: Bearer hbuat_... personal access token or JWT` |
| Cổng quản lý (tạo khoá, cấu hình) | <https://my.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/user-api> |
| Sản phẩm | [/cloud-hermes-agent](https://hitechcloud.vn/cloud-hermes-agent), [/cloud-instances](https://hitechcloud.vn/cloud-instances), [/cloud-server-2026](https://hitechcloud.vn/cloud-server-2026), [/cloud-server-amd-epyc](https://hitechcloud.vn/cloud-server-amd-epyc), [/cloud-server-openclaw](https://hitechcloud.vn/cloud-server-openclaw), [/cloud-vds](https://hitechcloud.vn/cloud-vds), [/dedicated-private-cloud](https://hitechcloud.vn/dedicated-private-cloud), [/hitechcloud-auto-scaling](https://hitechcloud.vn/hitechcloud-auto-scaling), [/hitechcloud-vcloudstack](https://hitechcloud.vn/hitechcloud-vcloudstack), [/vmware-virtualisation](https://hitechcloud.vn/vmware-virtualisation) |
| Package Laravel | [hitechcloudvn/hitechcloud-compute-laravel](https://github.com/hitechcloudvn/hitechcloud-compute-laravel) |

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_API_URL` | URL gốc hoặc tên preset (mặc định `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset dùng khi chưa đặt URL gốc: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | Khoá API (hbuat_... personal access token or JWT) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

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
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-compute-kotlin:0.3.0")` từ GitHub Packages ([cấu hình](../kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-compute-sdk.git", from: "0.3.0")`, product `HiTechCloudCompute` |
| Dart 3.3+ / Flutter | `hitechcloud_compute: {git: {url: https://github.com/hitechcloudvn/hitechcloud-compute-sdk.git, path: dart, ref: v0.3.0}}` (`dart pub add hitechcloud_compute` khi đã lên pub.dev) |

Ví dụ nhanh cho từng ngôn ngữ có trong [README.vi.md](../README.vi.md#bắt-đầu-nhanh) và thư mục `examples/` của mỗi ngôn ngữ.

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

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `services` | GET | `/service` | Liệt kê dịch vụ |
| `services` | GET | `/service/{id}` | Chi tiết dịch vụ |
| `services` | GET | `/service/{id}/methods` | Liệt kê thao tác mà dịch vụ hỗ trợ |
| `services` | POST | `/service/{id}/cancel` | Huỷ dịch vụ **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/label` | Nhãn dịch vụ |
| `services` | POST | `/service/{id}/label` | Đổi nhãn dịch vụ |
| `services` | POST | `/service/{id}/renew` | Gia hạn dịch vụ thủ công **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/cycle` | Liệt kê chu kỳ thanh toán |
| `services` | POST | `/service/{id}/cycle` | Đổi chu kỳ thanh toán |
| `cloudVirtualMachine` | GET | `/service/{id}/upgrade` | Tuỳ chọn nâng cấp |
| `cloudVirtualMachine` | POST | `/service/{id}/upgrade` | Yêu cầu nâng cấp |
| `cloudVirtualMachine` | GET | `/service/{id}/vms` | Liệt kê máy ảo |
| `cloudVirtualMachine` | POST | `/service/{id}/vms` | Tạo máy ảo |
| `cloudVirtualMachine` | GET | `/service/{id}/vms/{vmid}` | Chi tiết máy ảo |
| `cloudVirtualMachine` | DELETE | `/service/{id}/vms/{vmid}` | Xoá máy ảo **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `cloudVirtualMachine` | PUT | `/service/{id}/vms/{vmid}` | Đổi cấu hình máy ảo |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/stop` | Dừng máy ảo |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/start` | Bật máy ảo |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/reboot` | Khởi động lại máy ảo |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/rebuild` | Cài lại máy ảo **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `cloudVirtualMachine` | GET | `/service/{id}/resources` | Tài nguyên |
| `cloudVirtualMachine` | GET | `/service/{id}/vms/{vmid}/usage/cpu` | Biểu đồ CPU của máy ảo |
| `cloudVirtualMachine` | GET | `/service/{id}/vms/{vmid}/usage/net` | Biểu đồ băng thông của máy ảo |
| `cloudVirtualMachine` | GET | `/service/{id}/vms/{vmid}/usage/memory` | Biểu đồ bộ nhớ của máy ảo |
| `cloudVirtualMachine` | GET | `/service/{id}/vms/{vmid}/images` | Liệt kê ảnh ISO |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/images` | Gắn ảnh ISO |
| `cloudVirtualMachine` | GET | `/service/{id}/templates/{vmid}` | Liệt kê template cài lại máy ảo |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/boot` | Thứ tự khởi động **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/tuntap` | Bật PXE |
| `virtualizorServices` | POST | `/service/{id}/vms/{vmid}/suspend` | Tạm ngưng máy ảo |
| `virtualizorServices` | POST | `/service/{id}/vms/{vmid}/unsuspend` | Mở lại máy ảo |
| `virtualizorServices` | POST | `/service/{id}/vms/{vmid}/resetpwd` | Đặt lại mật khẩu máy ảo **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `virtualizorServices` | GET | `/service/{id}/vms/{vmid}/rebuild` | Liệt kê template cài lại |
| `virtualizorServices` | POST | `/service/{id}/vms/{vmid}/addsshkey` | Đổi khoá SSH **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `cloudService` | POST | `/service/{id}/vms/{vmid}/shutdown` | Tắt máy ảo |
| `cloudService` | POST | `/service/{id}/vms/{vmid}/reset` | Reset máy ảo **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `cloudService` | GET | `/service/{id}/vms/{vmid}/ips` | Liệt kê IP |
| `cloudService` | GET | `/service/{id}/vms/{vmid}/ippool` | Liệt kê dải IP |
| `cloudService` | POST | `/service/{id}/vms/{vmid}/ippool/{pool}` | Cấp IP |
| `cloudService` | GET | `/service/{id}/networks` | Liệt kê mạng khả dụng |
| `cloudService` | GET | `/service/{id}/vms/{vmid}/interfaces` | Liệt kê card mạng của máy ảo |
| `cloudService` | POST | `/service/{id}/vms/{vmid}/interfaces` | Thêm card mạng |
| `cloudService` | GET | `/service/{id}/vms/{vmid}/interfaces/{iface}` | Xem card mạng |
| `cloudService` | PUT | `/service/{id}/vms/{vmid}/interfaces/{iface}` | Cập nhật card mạng |
| `cloudService` | DELETE | `/service/{id}/vms/{vmid}/interfaces/{iface}` | Gỡ card mạng |
| `fibaCloud` | GET | `/service/{id}/fibacloud/status` | Trạng thái máy |
| `fibaCloud` | POST | `/service/{id}/fibacloud/power` | Thao tác nguồn |
| `fibaCloud` | GET | `/service/{id}/fibacloud/templates` | Template hệ điều hành |
| `vCloudStackPublicCloud` | POST | `/service/{id}/vms/{vmid}/rescue` | Bật chế độ cứu hộ |
| `vCloudStackPublicCloud` | POST | `/service/{id}/vms/{vmid}/unrescue` | Thoát chế độ cứu hộ |
| `vCloudStackPublicCloud` | GET | `/service/{id}/vms/{vmid}/console` | Console máy ảo |
| `vCloudStackPublicCloud` | GET | `/service/{id}/vms/{vmid}/usage` | Mức sử dụng của máy ảo |
| `locationV2` | GET | `/location_v2/countries` | Danh sách quốc gia |
| `locationV2` | GET | `/location_v2/{code}/state` | Danh sách tỉnh/bang |
| `locationV2` | GET | `/location_v2/state/{id}/city` | Danh sách thành phố |
| `locationV2` | GET | `/location_v2/state/city/{name}` | Thành phố theo tên tỉnh/bang |
| `openClawManagement` | GET | `/service/{id}/openclawmanagement/status` | Trạng thái dịch vụ |
| `openClawManagement` | POST | `/service/{id}/openclawmanagement/restart` | Khởi động lại dịch vụ |
| `hiTechCloudProxmox` | GET | `/service/{id}/htcpve/status` | Trạng thái máy |
| `hiTechCloudProxmox` | POST | `/service/{id}/htcpve/power` | Thao tác nguồn |
| `hiTechCloudProxmox` | GET | `/service/{id}/htcpve/vms` | Liệt kê máy |
| `hiTechCloudProxmox` | GET | `/service/{id}/htcpve/ips` | Liệt kê địa chỉ |
| `hiTechCloudProxmox` | POST | `/service/{id}/htcpve/rdns` | Đặt reverse DNS |
| `hiTechCloudProxmox` | GET | `/service/{id}/htcpve/backups` | Liệt kê bản sao lưu |
| `hiTechCloudProxmox` | POST | `/service/{id}/htcpve/backups` | Tạo bản sao lưu |
| `hiTechCloudProxmox` | GET | `/service/{id}/htcpve/snapshots` | Liệt kê snapshot |
| `hiTechCloudProxmox` | POST | `/service/{id}/htcpve/snapshots` | Tạo snapshot |
| `hiTechCloudProxmox` | GET | `/service/{id}/htcpve/usage` | Băng thông đã dùng |
| `hiTechCloudVirtualizor` | GET | `/service/{id}/htcvz/status` | Trạng thái máy |
| `hiTechCloudVirtualizor` | POST | `/service/{id}/htcvz/power` | Thao tác nguồn |
| `hiTechCloudVirtualizor` | GET | `/service/{id}/htcvz/bandwidth` | Băng thông đã dùng |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](../sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](../LICENSE)
