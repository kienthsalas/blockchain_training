# Deploy the dApp

The frontend is a static Vite application. Smart contracts are deployed separately by each participant from the browser through their connected OKX Wallet.

## Deploy the website with Vercel

1. Push this repository to GitHub.
2. Import `rjaysolamo/caraga-evm-TOKEN` into Vercel.
3. Use these project settings:
   - Framework preset: Vite
   - Build command: `npm run build`
   - Output directory: `dist`
   - Install command: `npm install`
4. Deploy. No wallet private key or RPC secret is needed for the browser dApp.
5. Open the deployed URL, connect OKX Wallet, and switch to Ethereum Sepolia.

The build compiles the Solidity contracts and bundles their ABI and bytecode into the static frontend. Do not deploy the website before the build completes.

## Participant flow

1. Open the workshop dApp URL.
2. Connect OKX Wallet.
3. Confirm Ethereum Sepolia (chain ID `11155111`).
4. Get Sepolia test ETH from a faucet.
5. Fill in the token or NFT collection form and submit.
6. Review the transaction details in OKX Wallet and confirm.
7. Copy the contract address or open the Etherscan link.
8. For NFTs, upload an image and metadata JSON to IPFS, then use the metadata URI in the mint form.

## Important

The dApp does not custody funds and does not request private keys. Contract deployments and NFT mints are signed by the participant's wallet. Use test ETH only.