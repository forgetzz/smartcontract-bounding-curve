# ZSocialFi – Smart Contract Bonding Curve

This repository contains the smart contracts for **ZSocialFi**, a Web3 social finance platform that implements a **Bonding Curve mechanism** for token pricing and trading.

The bonding curve mechanism enables dynamic token pricing based on supply and demand, allowing token prices to adjust algorithmically as users buy and sell tokens.

## Project Overview

This project is built using Hardhat and Solidity to develop, test, and deploy the smart contracts powering ZSocialFi's bonding curve system.

Key components include:

- **Bonding Curve Mechanism** – Algorithmic token pricing based on token supply.
- **Buy & Sell Functions** – Smart contract functions for purchasing and selling tokens.
- **Automated Pricing** – Token prices dynamically adjust according to the bonding curve formula.
- **Smart Contract Security** – Validation and protection for transaction execution.
- **Blockchain Integration** – Ethereum-compatible smart contract architecture.

## Tech Stack

- Solidity
- Hardhat 3
- TypeScript
- Ethers.js
- Mocha
- Ethereum

## Getting Started

### Installation

Clone the repository and install dependencies:

```bash
git clone https://github.com/forgetzz/zsocialfi-bonding-curve.git
cd zsocialfi-bonding-curve
npm install
```

### Compile Contracts

```bash
npx hardhat compile
```

### Running Tests

Run all tests:

```bash
npx hardhat test
```

Run Solidity tests:

```bash
npx hardhat test solidity
```

Run TypeScript integration tests:

```bash
npx hardhat test mocha
```

## Deployment

The smart contracts can be deployed to a local development network or a supported Ethereum-compatible network.

### Local Deployment

```bash
npx hardhat ignition deploy ignition/modules/Counter.ts
```

### Testnet Deployment

Configure your deployment account using Hardhat Keystore:

```bash
npx hardhat keystore set SEPOLIA_PRIVATE_KEY
```

Deploy to Sepolia:

```bash
npx hardhat ignition deploy --network sepolia ignition/modules/Counter.ts
```

## Bonding Curve Concept

ZSocialFi uses a bonding curve model to determine token prices algorithmically.

The price of a token is determined by its circulating supply and the bonding curve pricing function.

This mechanism provides:

- Deterministic token pricing.
- Automated buy and sell execution.
- Supply-based price discovery.
- On-chain transaction transparency.

## Development Status

This project is under active development.

Contract functionality, testing coverage, and deployment configurations may evolve as the ZSocialFi ecosystem develops.

## License

MIT