# HiTechCloud Compute — .NET SDK

NuGet package: `HiTechCloud.Compute` (.NET 8).

```csharp
using HiTechCloud.Compute;

var client = new ComputeClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_TOKEN") });
```

Build and test: `dotnet test tests/HiTechCloud.Compute.Tests`. See the repository [README](../README.md) for the full guide.
