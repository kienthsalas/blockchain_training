# Caraga Token Studio

A beginner-friendly EVM workshop dApp for deploying ERC-20 tokens and ERC-721 NFTs to **Ethereum Sepolia** using an OKX Wallet.

## Features

- Connect an OKX Wallet browser extension.
- Verify the connected wallet is on Ethereum Sepolia (chain ID `11155111`).
- Deploy a fixed-supply ERC-20 token with a custom name, symbol, and supply.
- Deploy an ERC-721 NFT collection.
- Mint NFTs to a recipient using an IPFS or HTTPS metadata URI.
- View deployed contracts and mint transactions on Sepolia Etherscan.

## Technology

- Solidity 0.8.28
- OpenZeppelin Contracts 5
- Hardhat 2 and ethers 6
- Vite and TypeScript
- OKX Wallet injected EIP-1193 provider

## Requirements

- Node.js 20 or newer
- npm
- VS Code
- OKX Wallet browser extension
- Sepolia test ETH

## Setup

1. Clone the repository and install dependencies:

   ```bash
   git clone https://github.com/rjaysolamo/caraga-evm-TOKEN.git
   cd caraga-evm-TOKEN
   npm install
   ```

2. Compile the smart contracts:

   ```bash
   npm run compile
   ```

3. Start the dApp:

   ```bash
   npm run dev
   ```

4. Open the local URL printed by Vite, connect OKX Wallet, and select **Ethereum Sepolia**.
5. Get Sepolia test ETH from a reputable Sepolia faucet. Test ETH has no real monetary value.
6. Deploy a token or NFT collection, approve the transaction in OKX Wallet, and wait for confirmation.

## Ethereum Sepolia network details

| Setting | Value |
| --- | --- |
| Network name | Ethereum Sepolia |
| RPC URL | `https://ethereum-sepolia-rpc.publicnode.com` |
| Chain ID | `11155111` |
| Currency symbol | `ETH` |
| Block explorer | https://sepolia.etherscan.io/ |

The browser dApp uses the RPC configured in the connected wallet. If OKX Wallet does not already list Sepolia, add the network using the values above.

## Creating an NFT

The NFT mint form expects a metadata URI. Upload an image and a JSON metadata file to an IPFS pinning service first. Example metadata:

```json
{
  "name": "My First Caraga NFT",
  "description": "Created during the Caraga EVM Workshop.",
  "image": "ipfs://YOUR_IMAGE_CID"
}
```

Use the JSON file's URI (for example, `ipfs://YOUR_METADATA_CID/metadata.json`) in the mint form. The contract stores the URI; it does not upload files to IPFS.

## Upload NFT files with Pinata

Use [Pinata](https://app.pinata.cloud/) to upload and pin your NFT image and metadata to IPFS.

1. Open [Pinata](https://app.pinata.cloud/) and create an account or sign in.
2. In the Pinata dashboard, upload your NFT image.
3. Copy the image's IPFS CID.
4. Create a JSON metadata file using the example above. Replace `YOUR_IMAGE_CID` with the image CID:

   ```json
   {
     "name": "My First Caraga NFT",
     "description": "Created during the Caraga EVM Workshop.",
     "image": "ipfs://YOUR_IMAGE_CID"
   }
   ```

5. Upload the JSON metadata file to Pinata and copy its IPFS CID.
6. In the dApp's NFT mint form, enter the metadata URI:

   ```text
   ipfs://YOUR_METADATA_CID
   ```

Keep both files pinned in Pinata so NFT marketplaces and wallets can retrieve the image and metadata. The dApp only stores the metadata URI on-chain; it does not upload or pin files for you.

## Optional: deploy contracts from the terminal

The dApp deploys contracts directly from the connected OKX Wallet. Hardhat deployment is also available for instructors.

1. Copy `.env.example` to `.env`.
2. Set `SEPOLIA_RPC_URL` to an RPC endpoint and `DEPLOYER_PRIVATE_KEY` to a dedicated test wallet key.
3. Keep `.env` private. Never use a wallet holding real assets.

```bash
npm run deploy:sepolia
```

## Security notes

- Use Sepolia test ETH only.
- Never paste a seed phrase or private key into the website.
- Never commit `.env` or a real private key.
- The ERC-20 contract mints its fixed initial supply to the deploying wallet; it has no owner mint function.
- Only the NFT collection owner can mint NFTs.
- Review the contract source before deploying to any network.

## License

MIT