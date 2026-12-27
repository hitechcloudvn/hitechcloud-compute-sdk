# hitechcloud-compute (Ruby)

Official Ruby SDK for HiTechCloud Compute. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-compute", git: "https://github.com/hitechcloudvn/hitechcloud-compute-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/compute"

client = HiTechCloudCompute::Client.new # reads HITECHCLOUD_API_URL, HITECHCLOUD_TOKEN
```

Errors inherit from `HiTechCloudCompute::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
