# Hardhat 3 : commandes

## Installation
npm init -y
npm install --save-dev hardhat @nomicfoundation/hardhat-toolbox-mocha-ethers ethers typescript
npm install @openzeppelin/contracts dotenv
 npm install @openzeppelin/contracts
npx hardhat --init

## Si le mauvais toolbox s'est installé (Viem / ancien toolbox)
npm uninstall @nomicfoundation/hardhat-toolbox @nomicfoundation/hardhat-toolbox-viem viem

## Utilisation
npx hardhat compile
npx hardhat test
npx hardhat run deployment/scripts/deploy.ts
npx hardhat run deployment/scripts/deploy.ts --network sepolia
npx hardhat verify --help

## Divers
npx hardhat --version
node -v


Compiled 1 Solidity file with solc 0.8.39 (evm target: osaka)