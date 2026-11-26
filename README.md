# Common Package

> Shared Protocol Buffers message and service definitions, with generated Go code, used across the platform's microservices.

<p>
<img src="https://img.shields.io/badge/Go-00ADD8?style=flat-square&logo=go&logoColor=white" alt="Go" />
<img src="https://img.shields.io/badge/Protocol_Buffers-4285F4?style=flat-square&logo=google&logoColor=white" alt="Protocol Buffers" />
</p>

Shared message schemas for the platform, such as completed-order streams and data-service messages, defined in protobuf and compiled to Go so every service speaks the same types.

## Where it fits

Part of Alkemi's distributed market-data platform: a set of Go microservices that collect completed trades from exchange containers, relay them to oracles and a VWAP price index, and settle results on-chain.

```mermaid
flowchart LR
	EX[Exchange containers] -->|completed trades| DR[Data Relay Service]
	SB[Switchboard Service] -. whitelist + service keys .-> DR
	SB -. service keys .-> PI
	DS[Discovery Service] -. relay registry .-> OR
	DR -->|REST / WebSocket| PI[Price Index Service<br/>VWAP]
	DR -->|REST / WebSocket| OR[Oracles / Book-keeper nodes]
	OR -->|settlement votes| SC[(Settlement contract)]
	ADM[Switchboard Dashboard] --> SB
```

## How it works

- `proto-src/` holds the `.proto` sources for consts, messages and services.
- `gen/` holds the generated Go code.
- `generate-proto.sh` regenerates the code and rewrites import paths for Go modules.

## Stack

Go, Protocol Buffers

## Running locally

```bash
./generate-proto.sh
```

## Credits

Built at Alkemi by Raynaldo Rivera (2019).

---
<sub>Part of <a href="https://github.com/warbuxx87">Ryan Breen's</a> work · <a href="https://www.linkedin.com/in/breen-ryan/">LinkedIn</a></sub>
