const hre = require("hardhat");

async function main() {
  const VCRegistry = await hre.ethers.getContractFactory("VCRegistry");
  const registry = await VCRegistry.deploy();
  await registry.waitForDeployment();

  console.log("✅ VCRegistry deployed to:", await registry.getAddress());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
