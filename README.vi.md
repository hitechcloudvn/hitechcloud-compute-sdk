> [English](README.md) | **Tiếng Việt**

# SDK HiTechCloud Compute

[![CI](https://github.com/hitechcloudvn/hitechcloud-compute-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-compute-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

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
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-compute-kotlin:0.3.0")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-compute-sdk.git", from: "0.3.0")`, product `HiTechCloudCompute` |
| Dart 3.3+ / Flutter | `hitechcloud_compute: {git: {url: https://github.com/hitechcloudvn/hitechcloud-compute-sdk.git, path: dart, ref: v0.3.0}}` (`dart pub add hitechcloud_compute` khi đã lên pub.dev) |

Ví dụ nhanh cho từng ngôn ngữ có trong [README.md](README.md#quick-start) và thư mục `examples/` của mỗi ngôn ngữ.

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
| `services` | GET | `/service` | List services |
| `services` | GET | `/service/{id}` | Service details |
| `services` | GET | `/service/{id}/methods` | List service methods |
| `services` | POST | `/service/{id}/cancel` | Cancel Service **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/label` | Service label |
| `services` | POST | `/service/{id}/label` | Change service label |
| `services` | POST | `/service/{id}/renew` | Manual Service Renew **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/cycle` | List Billing Cycle |
| `services` | POST | `/service/{id}/cycle` | Change Billing Cycle |
| `cloudVirtualMachine` | GET | `/service/{id}/upgrade` | Upgrade Options |
| `cloudVirtualMachine` | POST | `/service/{id}/upgrade` | Upgrade Request |
| `cloudVirtualMachine` | GET | `/service/{id}/vms` | List VMs |
| `cloudVirtualMachine` | POST | `/service/{id}/vms` | Create VM |
| `cloudVirtualMachine` | GET | `/service/{id}/vms/{vmid}` | Get VM Details |
| `cloudVirtualMachine` | DELETE | `/service/{id}/vms/{vmid}` | Destroy VM **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `cloudVirtualMachine` | PUT | `/service/{id}/vms/{vmid}` | Resize VM |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/stop` | Stop VM |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/start` | Start VM |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/reboot` | Reboot VM |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/rebuild` | Rebuild VM **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `cloudVirtualMachine` | GET | `/service/{id}/resources` | Resources |
| `cloudVirtualMachine` | GET | `/service/{id}/vms/{vmid}/usage/cpu` | VM Cpu Usage graph |
| `cloudVirtualMachine` | GET | `/service/{id}/vms/{vmid}/usage/net` | VM Bandwidth Usage graph |
| `cloudVirtualMachine` | GET | `/service/{id}/vms/{vmid}/usage/memory` | VM Memory Usage graph |
| `cloudVirtualMachine` | GET | `/service/{id}/vms/{vmid}/images` | List ISO images |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/images` | Mount ISO image |
| `cloudVirtualMachine` | GET | `/service/{id}/templates/{vmid}` | List VM rebuild templates |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/boot` | Boot Order **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/tuntap` | Enable PXE |
| `virtualizorServices` | POST | `/service/{id}/vms/{vmid}/suspend` | Suspend VM |
| `virtualizorServices` | POST | `/service/{id}/vms/{vmid}/unsuspend` | Unsuspend VM |
| `virtualizorServices` | POST | `/service/{id}/vms/{vmid}/resetpwd` | Reset VM password **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `virtualizorServices` | GET | `/service/{id}/vms/{vmid}/rebuild` | List Rebuild templates |
| `virtualizorServices` | POST | `/service/{id}/vms/{vmid}/addsshkey` | Change SSHKEY **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `cloudService` | POST | `/service/{id}/vms/{vmid}/shutdown` | Shutdown VM |
| `cloudService` | POST | `/service/{id}/vms/{vmid}/reset` | Reset VM **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `cloudService` | GET | `/service/{id}/vms/{vmid}/ips` | List IPs |
| `cloudService` | GET | `/service/{id}/vms/{vmid}/ippool` | List IP Pools |
| `cloudService` | POST | `/service/{id}/vms/{vmid}/ippool/{pool}` | Allocate IPs |
| `cloudService` | GET | `/service/{id}/networks` | List available networks |
| `cloudService` | GET | `/service/{id}/vms/{vmid}/interfaces` | List VM Network Interfaces |
| `cloudService` | POST | `/service/{id}/vms/{vmid}/interfaces` | Add Network Interface |
| `cloudService` | GET | `/service/{id}/vms/{vmid}/interfaces/{iface}` | Get Network Interfaces |
| `cloudService` | PUT | `/service/{id}/vms/{vmid}/interfaces/{iface}` | Update Network Interface |
| `cloudService` | DELETE | `/service/{id}/vms/{vmid}/interfaces/{iface}` | Remove Network Interface |
| `fibaCloud` | GET | `/service/{id}/fibacloud/status` | Machine Status |
| `fibaCloud` | POST | `/service/{id}/fibacloud/power` | Power Action |
| `fibaCloud` | GET | `/service/{id}/fibacloud/templates` | OS Templates |
| `vCloudStackPublicCloud` | POST | `/service/{id}/vms/{vmid}/rescue` | Rescue VM |
| `vCloudStackPublicCloud` | POST | `/service/{id}/vms/{vmid}/unrescue` | Unrescue VM |
| `vCloudStackPublicCloud` | GET | `/service/{id}/vms/{vmid}/console` | Console VM |
| `vCloudStackPublicCloud` | GET | `/service/{id}/vms/{vmid}/usage` | Get VM usage |
| `locationV2` | GET | `/location_v2/countries` | Countries List |
| `locationV2` | GET | `/location_v2/{code}/state` | Get State |
| `locationV2` | GET | `/location_v2/state/{id}/city` | Get City |
| `locationV2` | GET | `/location_v2/state/city/{name}` | Get City by State Name |
| `openClawManagement` | GET | `/service/{id}/openclawmanagement/status` | Service Status |
| `openClawManagement` | POST | `/service/{id}/openclawmanagement/restart` | Restart Service |
| `hiTechCloudProxmox` | GET | `/service/{id}/htcpve/status` | Machine status |
| `hiTechCloudProxmox` | POST | `/service/{id}/htcpve/power` | Power action |
| `hiTechCloudProxmox` | GET | `/service/{id}/htcpve/vms` | List machines |
| `hiTechCloudProxmox` | GET | `/service/{id}/htcpve/ips` | List addresses |
| `hiTechCloudProxmox` | POST | `/service/{id}/htcpve/rdns` | Set reverse DNS |
| `hiTechCloudProxmox` | GET | `/service/{id}/htcpve/backups` | List backups |
| `hiTechCloudProxmox` | POST | `/service/{id}/htcpve/backups` | Create backup |
| `hiTechCloudProxmox` | GET | `/service/{id}/htcpve/snapshots` | List snapshots |
| `hiTechCloudProxmox` | POST | `/service/{id}/htcpve/snapshots` | Create snapshot |
| `hiTechCloudProxmox` | GET | `/service/{id}/htcpve/usage` | Bandwidth usage |
| `hiTechCloudVirtualizor` | GET | `/service/{id}/htcvz/status` | Machine Status |
| `hiTechCloudVirtualizor` | POST | `/service/{id}/htcvz/power` | Power Action |
| `hiTechCloudVirtualizor` | GET | `/service/{id}/htcvz/bandwidth` | Bandwidth Usage |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)
