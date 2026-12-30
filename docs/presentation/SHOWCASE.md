<p align="center"><img src="images/banner-en.png" alt="HiTechCloud Compute SDK"></p>

# HiTechCloud Compute SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Power, virtual machines, templates and backups of HiTechCloud Compute from your own code.

Download: [PowerPoint](hitechcloud-compute-sdk-en.pptx) · [PDF](hitechcloud-compute-sdk-en.pdf)

## Servers as code, not as clicks

| Before | With this project |
| --- | --- |
| Restarting ten servers means ten visits to the portal | A loop over servicesByProduct sends the same action to each service |
| Scripts are tried for the first time on a live server | OTE returns real data for reads and simulates every write |
| The mobile team and the server team read the API differently | Kotlin, Swift and Dart clients follow the same rules as the server ones |
| Error handling means comparing status codes by hand | Errors arrive as types: authentication, not found, rate limit and more |

## What you can control

<img src="images/features-en.png" alt="Power actions; VM lifecycle; Backups and snapshots; Usage graphs; 11 generated clients; OTE sandbox">

## From token to a restarted server

<img src="images/flow-en.png" alt="Create a token → Choose OTE → Find the service → Run the action">

## One manifest, eleven clients

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 71 endpoints |
| Endpoint groups: 10 | services, cloudVirtualMachine, cloudService, fibaCloud, vCloudStackPublicCloud, locationV2 and more |
| hitechcloud-compute-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## From install to first request

1. Create a personal access token at my.hitechcloud.vn (API & MCP)
2. Install the package for your language, see the Install table
3. Set HITECHCLOUD_TOKEN and HITECHCLOUD_ENV=ote
4. Run the example in the examples folder of your language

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

## Limits and duties

- **Methods depend on the platform.** Call serviceMethods first: not every service supports every action
- **Destroy and rebuild are final.** Methods marked as dangerous erase data or cost money in production
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-compute-sdk-en.pdf)
