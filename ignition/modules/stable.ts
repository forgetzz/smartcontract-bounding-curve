import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("StablePaymentModule", (m) => {
  const stablePayment = m.contract("StablePayment", [
    "0x8626f6940e2eb28930efb4cef49b2d1f2c9c1199",
  ]);

  return { stablePayment };
});