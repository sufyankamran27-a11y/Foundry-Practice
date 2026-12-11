# Foundry Practice

A beginner-friendly Foundry project containing a Solidity 0.8.24 Counter, Foundry tests, a deployment script for local Anvil and Sepolia, OpenZeppelin Contracts dependencies for future practice, and a GitHub Actions workflow.

## Project structure

```text
src/Counter.sol                 Counter contract
test/Counter.t.sol              Unit and negative tests
script/Deploy.s.sol             Main local/Sepolia deployment script
script/Counter.s.sol            Original forge-init sample script
lib/forge-std/                  Foundry testing and scripting utilities
lib/openzeppelin-contracts/     OpenZeppelin Contracts v5.7.0
lib/openzeppelin-contracts-upgradeable/  OpenZeppelin Upgradeable v5.7.0
.github/workflows/test.yml      CI build, format, and test checks
.env.example                    Placeholder configuration only
foundry.toml                    Compiler, optimizer, remappings, Sepolia RPC
remappings.txt                  Import aliases
```

## Counter contract

`Counter.sol` has a public `counter` variable. `increment()` adds one, `decrement()` subtracts one and reverts at zero, and `reset()` sets it back to zero. The counter is intentionally simple so the project can serve as a starting point for Solidity development.

## Install and verify

Install [Foundry](https://book.getfoundry.sh/getting-started/installation), open a terminal in this folder, then run:

```powershell
forge build
forge test -vvv
forge fmt --check
```

The tests cover the initial value, increment, repeated increments, decrement, decrement-at-zero revert, and reset behavior.

## Run Anvil locally

Start a local node in terminal 1:

```powershell
anvil
```

Anvil prints local development accounts and starts at `http://127.0.0.1:8545` by default. These accounts and their keys are for local testing only. Never use them on a public network.

In terminal 2, from this project folder, simulate and then deploy locally using an unlocked Anvil account:

```powershell
forge script script/Deploy.s.sol:Deploy --rpc-url http://127.0.0.1:8545 --unlocked --sender 0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266
forge script script/Deploy.s.sol:Deploy --rpc-url http://127.0.0.1:8545 --unlocked --sender 0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266 --broadcast
```

## Prepare a Sepolia deployment

The project does not contain a real `.env` file. If one is not already present, make a local copy of the placeholders:

```powershell
if (-not (Test-Path .env)) { Copy-Item .env.example .env }
```

Set `SEPOLIA_RPC_URL` to your RPC endpoint and `PRIVATE_KEY` to a dedicated testnet wallet key inside `.env`. Do not paste secrets into Solidity, commit `.env`, or share it. `.gitignore` excludes `.env` and private-key file extensions, while allowing `.env.example`.

Foundry loads `.env` for `vm.envOr`. First simulate the Sepolia deployment:

```powershell
forge script script/Deploy.s.sol:Deploy --rpc-url sepolia
```

Only after reviewing the target network, simulation, deployer address, and testnet balance, broadcast it:

```powershell
forge script script/Deploy.s.sol:Deploy --rpc-url sepolia --broadcast
```

The script deploys `Counter` and prints its address. No Sepolia deployment is performed as part of this project setup.

## GitHub Actions

`.github/workflows/test.yml` runs formatting, build, and tests on pushes and pull requests. It checks out Git submodules recursively so the pinned Foundry and OpenZeppelin dependencies are available in CI.

## Dependencies

- `forge-std` for `Test`, `Script`, and Foundry cheatcodes.
- OpenZeppelin Contracts v5.7.0 and Contracts Upgradeable v5.7.0 are installed and remapped for future exercises; the simple Counter does not need to import them.

See the [Foundry Book](https://book.getfoundry.sh/) for more commands and reference material.
