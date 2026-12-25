# Monindo Homebrew tap

Command-line tools of Monindo for macOS on Apple Silicon.

| Tool | Command to install | Description |
|---|---|---|
| [bacnet](https://github.com/monindo/bacnet-cli) | `brew install monindo/tap/bacnet` | Discover, read, write and simulate BACnet devices |
| [ethip](https://github.com/monindo/ethip-cli) | `brew install monindo/tap/ethip` | Find, read, write and simulate EtherNet/IP devices |
| [modbus](https://github.com/monindo/modbus-cli) | `brew install monindo/tap/modbus` | Read, write, scan and simulate Modbus devices |
| [s7](https://github.com/monindo/s7comm-cli) | `brew install monindo/tap/s7` | Read, write and simulate SIMATIC S7 CPUs |

Each tool brings its own Java runtime. You need the Apple Command Line Tools (`xcode-select --install`).

Update a tool with `brew update` and `brew upgrade <tool>`, for example `brew upgrade ethip`.
