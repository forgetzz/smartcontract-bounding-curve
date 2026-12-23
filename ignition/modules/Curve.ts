import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("CurveModule",(m)=>{
const curve = m.contract("Curve", ["0xc2f63F9ca9D1A7f846b99d86972AC86469842330"]) 

  return {curve}
})