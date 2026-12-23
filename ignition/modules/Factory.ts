import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("FactoryKey", (m) => {
  const counter = m.contract("FactoryKey");

  return { counter };
});
