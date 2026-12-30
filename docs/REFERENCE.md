> Full reference, kept from the earlier README. [Back to README](../README.md)

# HiTechCloud Compute SDK

[![CI](https://github.com/hitechcloudvn/hitechcloud-compute-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-compute-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](../LICENSE)

Manage HiTechCloud cloud servers, VDS, private cloud, OpenClaw and Hermes Agent servers through the User API: list services per product, power actions, VMs, templates, backups and reinstall.

Official SDKs for **HiTechCloud Compute** in 11 languages: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust, Kotlin, Swift, Dart. 71 endpoints in 10 groups, all generated from one manifest so every language behaves the same.

| | |
|---|---|
| API base URL | `https://api.hitechcloud.vn/api` |
| Authentication | `Authorization: Bearer hbuat_... personal access token or JWT` |
| Portal (keys, settings) | <https://my.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/user-api> |
| Products | [/cloud-hermes-agent](https://hitechcloud.vn/cloud-hermes-agent), [/cloud-instances](https://hitechcloud.vn/cloud-instances), [/cloud-server-2026](https://hitechcloud.vn/cloud-server-2026), [/cloud-server-amd-epyc](https://hitechcloud.vn/cloud-server-amd-epyc), [/cloud-server-openclaw](https://hitechcloud.vn/cloud-server-openclaw), [/cloud-vds](https://hitechcloud.vn/cloud-vds), [/dedicated-private-cloud](https://hitechcloud.vn/dedicated-private-cloud), [/hitechcloud-auto-scaling](https://hitechcloud.vn/hitechcloud-auto-scaling), [/hitechcloud-vcloudstack](https://hitechcloud.vn/hitechcloud-vcloudstack), [/vmware-virtualisation](https://hitechcloud.vn/vmware-virtualisation) |
| Laravel package | [hitechcloudvn/hitechcloud-compute-laravel](https://github.com/hitechcloudvn/hitechcloud-compute-laravel) |

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_API_URL` | Base URL or preset name (default `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset used when no base URL is set: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | API key (hbuat_... personal access token or JWT) |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> Create a personal access token at my.hitechcloud.vn (API & MCP). For email/password login with 2FA and automatic refresh use the core User API SDK hitechcloud-sdk.

## OTE sandbox

`ote` (https://ote.hitechcloud.vn/api) is the Operational Test Environment of the User API. Sign in with your own my.hitechcloud.vn credentials or token: read endpoints return your real data, read-only; every write (orders, payments, renewals, cancellations, DNS and infrastructure actions) is simulated in a private sandbox with ids 700000000–799999999 and never touches your real account. Reset the sandbox with `POST /ote/reset` and inspect it with `GET /ote/state` (that is `https://ote.hitechcloud.vn/api/ote/reset` and `/ote/state`); responses carry `X-HiTechCloud-Environment: ote`. Reference: <https://ote.hitechcloud.vn/docs>.

Select it with `HITECHCLOUD_ENV=ote` (or `HITECHCLOUD_API_URL=ote`), or in code:

| Language | Option |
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

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-compute-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-compute-sdk/releases/download/v0.3.0/hitechcloud-compute-0.3.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-compute @ git+https://github.com/hitechcloudvn/hitechcloud-compute-sdk@v0.3.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-compute-sdk/go@v0.3.0` |
| PHP 8.1+ | `composer require hitechcloud/compute-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/compute-sdk)) |
| Java 17+ | download `hitechcloud-compute-0.3.0.jar` from the release (Maven `vn.hitechcloud:hitechcloud-compute:0.3.0` once published) |
| C# / .NET 8 | download `HiTechCloud.Compute.0.3.0.nupkg` from the release (`dotnet add package HiTechCloud.Compute` once published) |
| Ruby 3.1+ | `gem "hitechcloud-compute", git: "https://github.com/hitechcloudvn/hitechcloud-compute-sdk", tag: "v0.3.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-compute` ([crates.io](https://crates.io/crates/hitechcloud-compute)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-compute-kotlin:0.3.0")` from GitHub Packages ([setup](../kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-compute-sdk.git", from: "0.3.0")`, product `HiTechCloudCompute` |
| Dart 3.3+ / Flutter | `hitechcloud_compute: {git: {url: https://github.com/hitechcloudvn/hitechcloud-compute-sdk.git, path: dart, ref: v0.3.0}}` (`dart pub add hitechcloud_compute` once on pub.dev) |

## Quick start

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

Every language folder ([`typescript/`](../typescript/), [`python/`](../python/), [`go/`](../go/), [`php/`](../php/), [`java/`](../java/), [`csharp/`](../csharp/), [`ruby/`](../ruby/), [`rust/`](../rust/), [`kotlin/`](../kotlin/), [`swift/`](../swift/), [`dart/`](../dart/)) has its own README, an example and tests.

## Products

Filter your services by product with `servicesByProduct(key)` (TypeScript), `services_by_product(key)` (Python), `ServicesByProduct(ctx, key)` (Go) or `servicesByProduct(key)` (Kotlin, Swift, Dart); the helpers call `GET /service` and keep the services whose `category_url` belongs to the product.

| Key | Product | Portal categories |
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

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `services` | GET | `/service` | List services |
| `services` | GET | `/service/{id}` | Service details |
| `services` | GET | `/service/{id}/methods` | List service methods |
| `services` | POST | `/service/{id}/cancel` | Cancel Service **(real, billable or irreversible)** |
| `services` | GET | `/service/{id}/label` | Service label |
| `services` | POST | `/service/{id}/label` | Change service label |
| `services` | POST | `/service/{id}/renew` | Manual Service Renew **(real, billable or irreversible)** |
| `services` | GET | `/service/{id}/cycle` | List Billing Cycle |
| `services` | POST | `/service/{id}/cycle` | Change Billing Cycle |
| `cloudVirtualMachine` | GET | `/service/{id}/upgrade` | Upgrade Options |
| `cloudVirtualMachine` | POST | `/service/{id}/upgrade` | Upgrade Request |
| `cloudVirtualMachine` | GET | `/service/{id}/vms` | List VMs |
| `cloudVirtualMachine` | POST | `/service/{id}/vms` | Create VM |
| `cloudVirtualMachine` | GET | `/service/{id}/vms/{vmid}` | Get VM Details |
| `cloudVirtualMachine` | DELETE | `/service/{id}/vms/{vmid}` | Destroy VM **(real, billable or irreversible)** |
| `cloudVirtualMachine` | PUT | `/service/{id}/vms/{vmid}` | Resize VM |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/stop` | Stop VM |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/start` | Start VM |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/reboot` | Reboot VM |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/rebuild` | Rebuild VM **(real, billable or irreversible)** |
| `cloudVirtualMachine` | GET | `/service/{id}/resources` | Resources |
| `cloudVirtualMachine` | GET | `/service/{id}/vms/{vmid}/usage/cpu` | VM Cpu Usage graph |
| `cloudVirtualMachine` | GET | `/service/{id}/vms/{vmid}/usage/net` | VM Bandwidth Usage graph |
| `cloudVirtualMachine` | GET | `/service/{id}/vms/{vmid}/usage/memory` | VM Memory Usage graph |
| `cloudVirtualMachine` | GET | `/service/{id}/vms/{vmid}/images` | List ISO images |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/images` | Mount ISO image |
| `cloudVirtualMachine` | GET | `/service/{id}/templates/{vmid}` | List VM rebuild templates |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/boot` | Boot Order **(real, billable or irreversible)** |
| `cloudVirtualMachine` | POST | `/service/{id}/vms/{vmid}/tuntap` | Enable PXE |
| `virtualizorServices` | POST | `/service/{id}/vms/{vmid}/suspend` | Suspend VM |
| `virtualizorServices` | POST | `/service/{id}/vms/{vmid}/unsuspend` | Unsuspend VM |
| `virtualizorServices` | POST | `/service/{id}/vms/{vmid}/resetpwd` | Reset VM password **(real, billable or irreversible)** |
| `virtualizorServices` | GET | `/service/{id}/vms/{vmid}/rebuild` | List Rebuild templates |
| `virtualizorServices` | POST | `/service/{id}/vms/{vmid}/addsshkey` | Change SSHKEY **(real, billable or irreversible)** |
| `cloudService` | POST | `/service/{id}/vms/{vmid}/shutdown` | Shutdown VM |
| `cloudService` | POST | `/service/{id}/vms/{vmid}/reset` | Reset VM **(real, billable or irreversible)** |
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

Call any other path with the generic `request` method of each client.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"error": ["<code>"]}`.
## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](../sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](../LICENSE)
