const hre = require("hardhat");

async function main() {
  const NFT = await hre.ethers.getContractFactory("WorkshopNFT");
  const nft = await NFT.deploy("Caraga Workshop NFT", "CWNFT", 100);
  await nft.waitForDeployment();
  console.log("ERC-721 deployed:", await nft.getAddress());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
