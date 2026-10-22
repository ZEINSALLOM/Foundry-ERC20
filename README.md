# ERC-20 Token — ManualToken & OurToken

A simple Ethereum token project built with **Solidity** and **Foundry**, demonstrating the fundamentals of token creation, balance management, transfers, and deployment.

The project includes a manually implemented token contract and an ERC-20 token built using OpenZeppelin's audited implementation.

## Overview

This project explores two approaches to creating fungible tokens on Ethereum:

- **ManualToken:** A basic token implementation demonstrating how token balances, supply, and transfers can be managed using Solidity mappings and functions.
- **OurToken:** An ERC-20 token built on OpenZeppelin's ERC20 implementation.
- **DeployOurToken:** A Foundry deployment script that deploys `OurToken` with an initial supply of 1,000 tokens.

## Features

- Token name, symbol, decimals, and total supply.
- Initial token allocation to the deployer.
- Token balance tracking.
- Basic token transfers in `ManualToken`.
- Standard ERC-20 functionality through OpenZeppelin.
- Automated deployment using Foundry scripts.

## Project Structure

```text
.
├── src/
│   ├── ManualToken.sol
│   └── OurToken.sol
├── script/
│   └── DeployOurToken.s.sol
├── test/
│   └── OurTokenTest.t.sol
├── lib/
├── foundry.toml
├── foundry.lock
└── README.md
```

## Smart Contracts

### 1. ManualToken

`ManualToken.sol` demonstrates a simplified token implementation without inheriting from an existing token standard.

**Constructor parameters:**

| Parameter | Description |
|---|---|
| `_name` | Token name |
| `_symbol` | Token ticker symbol |
| `_decimals` | Number of decimal places used to display token amounts |
| `_totalSupply` | Initial token supply in the smallest units |

**How it works:**

- Stores token metadata and total supply.
- Assigns the entire initial supply to the deployer.
- Tracks balances through `balanceOf`.
- Allows holders to transfer tokens using `transfer`.

### 2. OurToken

`OurToken.sol` uses OpenZeppelin's ERC20 contract to provide a standard fungible token implementation.

```solidity
contract OurToken is ERC20 {
    constructor(uint256 initialSupply)
        ERC20("ourtoken", "ot")
    {
        _mint(msg.sender, initialSupply);
    }
}
```

**Token details:**

| Property | Value |
|---|---|
| Name | `ourtoken` |
| Symbol | `ot` |
| Decimals | 18 |
| Initial supply | 1,000 tokens |
| Initial recipient | Deployer |

The token uses OpenZeppelin's standard ERC-20 functionality, including transfers, balance queries, allowances, and `transferFrom`.

The initial supply is passed to `_mint` in the token's smallest units. Since the deployment script uses `1000 ether`, the resulting supply is **1,000 tokens with 18 decimals**.

### 3. DeployOurToken

`DeployOurToken.s.sol` deploys the token using Foundry's scripting system.

```solidity
uint256 public constant INITIAL_SUPPLY = 1000 ether;
```

The `run()` function:

1. Starts broadcasting transactions.
2. Deploys `OurToken` with the initial supply.
3. Stops broadcasting.
4. Returns the deployed contract instance.

## Getting Started

### Prerequisites

Install:

- [Git](https://git-scm.com/)
- [Foundry](https://getfoundry.sh/)

Verify your installation:

```bash
forge --version
cast --version
anvil --version
```

### Installation

Clone your repository:

```bash
git clone https://github.com/ZEINSALLOM/Foundry-ERC20.git
cd Foundry-ERC20
```

Install project dependencies:

```bash
forge install
```

Build the contracts:

```bash
forge build
```

## Testing

Run all project tests:

```bash
forge test
```

For detailed test output:

```bash
forge test -vvvv
```

Recommended tests for `OurToken` include:

- Verifying the token name and symbol.
- Checking the initial total supply.
- Confirming that the deployer receives the initial supply.
- Testing successful transfers.
- Testing transfers with insufficient balances.
- Testing allowance and `transferFrom` behavior.

## Deployment

### Deploy to a Local Anvil Network

Start a local Ethereum development node:

```bash
anvil
```

In another terminal, deploy the token:

```bash
forge script script/DeployOurToken.s.sol:DeployOurToken \
  --rpc-url http://127.0.0.1:8545 \
  --broadcast \
  --private-key <YOUR_LOCAL_ANVIL_PRIVATE_KEY>
```

Use a private key from your local Anvil development environment only. Never expose a real wallet's private key or commit it to Git.

### Deploy to a Configured Network

Configure your RPC endpoint and deployment credentials securely, then run:

```bash
forge script script/DeployOurToken.s.sol:DeployOurToken \
  --rpc-url <YOUR_RPC_URL> \
  --broadcast
```

## ManualToken vs. OurToken

| Feature | ManualToken | OurToken |
|---|---|---|
| Token balances | Manual mapping | OpenZeppelin |
| Transfer functionality | Custom implementation | Standard ERC-20 |
| Allowances | Not implemented | Supported |
| `transferFrom` | Not implemented | Supported |
| Standard compatibility | Partial | ERC-20 |
| Best use | Learning Solidity fundamentals | Building on a standard implementation |

## Security Considerations

- `ManualToken` is intended for learning and experimentation.
- The manual transfer function does not explicitly reject transfers to the zero address.
- The `previousBalance` variable in `ManualToken.transfer()` is unused and can be removed.
- `OurToken` benefits from OpenZeppelin's standard implementation, but the complete application still requires appropriate testing and secure deployment practices.
- Never commit private keys, seed phrases, or sensitive environment files.
- Test thoroughly on a local network or testnet before deploying to a production network.

## Future Improvements

- Add comprehensive unit tests and fuzz tests.
- Add deployment configuration for multiple networks.
- Add a deployment verification workflow.
- Explore token allowances and `transferFrom` in the manual implementation.
- Add CI checks for formatting, compilation, and tests.

## License

The license depends on the project's intended distribution. Choose an appropriate license and ensure the Solidity SPDX identifiers are consistent with it.
