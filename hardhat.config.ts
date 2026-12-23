import hardhatToolboxMochaEthersPlugin from "@nomicfoundation/hardhat-toolbox-mocha-ethers";
import { configVariable, defineConfig } from "hardhat/config";
import "@nomicfoundation/hardhat-ethers";

export default defineConfig({
  plugins: [hardhatToolboxMochaEthersPlugin],
  solidity: {
    profiles: {
      default: {
        version: "0.8.28",
      },
      production: {
        version: "0.8.28",
        settings: {
          optimizer: {
            enabled: true,
            runs: 200,
          },
        },
      },
    },
  },
  networks: {
    hardhatMainnet: {
      type: "edr-simulated",
      chainType: "l1",
    },
    hardhatOp: {
      type: "edr-simulated",
      chainType: "op",
    },

   polygon: {
  type: "http",
  chainType: "l1",
  url: "https://rpc.ankr.com/polygon/f9d1c446b1b511e754f4c106ec21e7694615b7158f44d500658d7d2c84410841",
  accounts: ["0337ea0a8b786481ff4f12f54dce7531893dff4c17bb9d094f840d8e2c321721"],
},

  },

  
  verify: {
    etherscan: {
      apiKey: "82TCMI6TKGID5WUXGDDEUP88NE2GTA6R89",
    },
  },
});
