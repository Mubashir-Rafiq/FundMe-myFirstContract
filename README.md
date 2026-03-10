# Foundry FundMe

A small Foundry-based Solidity project demonstrating a FundMe contract, integration tests, and deployment scripts.

## 🔥 What’s Included

- `src/FundMe.sol` — a simple funding contract with price feed integration.
- `script/FundMe.s.sol` — deployment script for the contract.
- `script/Interactions.s.sol` — interaction script to fund the deployed contract.
- `test/` — unit and integration tests using Forge.
- `Makefile` — convenient helper to run tests.

## ✅ Requirements

- [Foundry](https://book.getfoundry.sh/) (forge + cast)
- Node.js (only if you need to install dependencies in `lib/`)

## 🚀 Setup

1. Install Foundry (if not already):

   ```sh
   curl -L https://foundry.paradigm.xyz | bash
   foundryup
   ```

2. Clone and install dependencies:

   ```sh
   git clone <repo-url>
   cd foundry-fund-me
   forge install
   ```

## 🧪 Running Tests

Run all tests:

```sh
forge test
```

Run just the integration test suite:

```sh
forge test --match-path test/integration/InteractionsTest.t.sol
```

Or use the Makefile helper:

```sh
make run-test
```

> Note: `make run-test` uses `SEPOLIA_RPC_URL` from `.env` to run against a fork.

## 🧩 Project Structure

- `src/` — Solidity contracts.
- `script/` — deployment + interaction scripts.
- `test/` — Forge unit & integration tests.
- `lib/` — third‑party libs (e.g., `forge-std`, `foundry-devops`).

## 📌 Common Tasks

### Deploy locally (forge script)

```sh
forge script script/FundMe.s.sol --fork-url <RPC_URL> --broadcast
```

### Fund deployed contract

```sh
forge script script/Interactions.s.sol --fork-url <RPC_URL> --broadcast
```

---

If you want help fixing a specific test failure, drop the failing test name and I can explain how to update it.
