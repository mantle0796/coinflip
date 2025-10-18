# 🪙 Simple CoinFlip Smart Contract

A minimal Ethereum smart contract that lets players bet ETH on a coin flip.  
If they guess correctly (Heads or Tails), they win double their wager; otherwise, the contract keeps their bet.

---

## 📄 Contract Information
- **Name:** SimpleCoinFlip  
- **Network:** Ethereum (or compatible EVM chain)  
- **Deployed Address:** [`0xc1134B6B4F0CeEdE6CA86b1d8F6c8f690Af57234`](https://etherscan.io/address/0xc1134B6B4F0CeEdE6CA86b1d8F6c8f690Af57234)  
*(Replace with actual explorer link if deployed on a testnet like Sepolia or Polygon.)*

---

## 🚀 Features
- Simple and easy-to-understand Solidity contract  
- Bet ETH directly on Heads or Tails  
- Win double your bet instantly  
- Owner can deposit and withdraw funds  
- Fully transparent and on-chain  

---

## ⚙️ How It Works
1. **Deploy the contract** using Remix or Hardhat.  
2. **Fund the contract** with ETH using the `deposit()` function.  
3. Players call:
   ```solidity
   flip(true);  // Bet on Heads
   flip(false); // Bet on Tails
