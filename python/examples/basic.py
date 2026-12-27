"""Example: credentials come from HITECHCLOUD_TOKEN."""

from hitechcloud_compute import ApiError, Compute


def main() -> None:
    client = Compute()
    try:
        print(client.services.service())
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
