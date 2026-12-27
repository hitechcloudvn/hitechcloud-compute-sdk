# hitechcloud-compute (Rust)

Official Rust SDK for HiTechCloud Compute. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-compute = { git = "https://github.com/hitechcloudvn/hitechcloud-compute-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_compute::{Client, Options};

# async fn run() -> Result<(), hitechcloud_compute::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_API_URL, HITECHCLOUD_TOKEN
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
