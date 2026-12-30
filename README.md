<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud Compute SDK: Power, virtual machines, templates and backups of HiTechCloud Compute from your own code"></p>

# HiTechCloud Compute SDK

**English** · [Tiếng Việt](README.vi.md)

Client libraries for the compute part of the HiTechCloud User API: Cloud Server, Cloud VDS, private cloud and AI agent servers. For developers and operators who script their own servers. You need a my.hitechcloud.vn account with a personal access token; the OTE sandbox is available for practice.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-compute-sdk-en.pptx), [PDF](docs/presentation/hitechcloud-compute-sdk-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="What you can control: Power actions; VM lifecycle; Backups and snapshots; Usage graphs; 11 generated clients; OTE sandbox"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Create a token → Choose OTE → Find the service → Run the action"></p>

## At a glance

[![CI](https://github.com/hitechcloudvn/hitechcloud-compute-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-compute-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Item | Value |
| --- | --- |
| API base URL | `https://api.hitechcloud.vn/api` |
| Authentication | Bearer token: personal access token `hbuat_…`, or a JWT |
| Portal (keys, settings) | <https://my.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/user-api> |
| Products | [/cloud-hermes-agent](https://hitechcloud.vn/cloud-hermes-agent), [/cloud-instances](https://hitechcloud.vn/cloud-instances), [/cloud-server-2026](https://hitechcloud.vn/cloud-server-2026), [/cloud-server-amd-epyc](https://hitechcloud.vn/cloud-server-amd-epyc), [/cloud-server-openclaw](https://hitechcloud.vn/cloud-server-openclaw), [/cloud-vds](https://hitechcloud.vn/cloud-vds), [/dedicated-private-cloud](https://hitechcloud.vn/dedicated-private-cloud), [/hitechcloud-auto-scaling](https://hitechcloud.vn/hitechcloud-auto-scaling), [/hitechcloud-vcloudstack](https://hitechcloud.vn/hitechcloud-vcloudstack), [/vmware-virtualisation](https://hitechcloud.vn/vmware-virtualisation) |
| Laravel package | [hitechcloudvn/hitechcloud-compute-laravel](https://github.com/hitechcloudvn/hitechcloud-compute-laravel) |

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
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-compute-kotlin:0.3.0")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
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

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_API_URL` | Base URL or preset name (default `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset used when no base URL is set: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | Token: personal access token `hbuat_…`, or a JWT |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> Create a personal access token at my.hitechcloud.vn (API & MCP). To sign in with email, password and 2FA, with automatic refresh, use the [User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk).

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

The API follows the platform that runs each service. Read `GET /service/{id}/methods` first to see what one service supports.

| Group | Endpoints | Examples |
| --- | --- | --- |
| `services` | 9 | List services; Service details; List service methods; Cancel Service |
| `cloudVirtualMachine` | 20 | Upgrade Options; Upgrade Request; List VMs; Create VM |
| `virtualizorServices` | 5 | Suspend VM; Unsuspend VM; Reset VM password; List Rebuild templates |
| `cloudService` | 11 | Shutdown VM; Reset VM; List IPs; List IP Pools |
| `fibaCloud` | 3 | Machine Status; Power Action; OS Templates |
| `vCloudStackPublicCloud` | 4 | Rescue VM; Unrescue VM; Console VM; Get VM usage |
| `locationV2` | 4 | Countries List; Get State; Get City; Get City by State Name |
| `openClawManagement` | 2 | Service Status; Restart Service |
| `hiTechCloudProxmox` | 10 | Machine status; Power action; List machines; List addresses |
| `hiTechCloudVirtualizor` | 3 | Machine Status; Power Action; Bandwidth Usage |

All 71 endpoints with paths, and which of them have a real effect: [docs/REFERENCE.md](docs/REFERENCE.md#endpoints). Call any other path with the generic `request` method of each client.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"error": ["<code>"]}`.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)
