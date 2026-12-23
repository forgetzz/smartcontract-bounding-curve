import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("KeyToken", (m) => {
  const contrats = m.contract("KeyToken", [
    "Zsocialmedia", "ZMC",
    "0x8626f6940e2eb28930efb4cef49b2d1f2c9c1199",
    "0xdd2fd4581271e230360230f9337d5c0430bf44c0",
  ]);

  return { contrats };
});
