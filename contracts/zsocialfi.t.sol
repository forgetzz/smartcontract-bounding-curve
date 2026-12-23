// // SPDX-License-Identifier: UNLICENSED
// pragma solidity ^0.8.28;

// import {zsocialfi} from "./zsocialfi.sol";
// import {Test} from "forge-std/Test.sol";
// import {MockERC20} from "./MockERC20.sol";

// contract zsocialfiTest is Test {
//     zsocialfi public myContract;
//     MockERC20 public stakingToken;
//     address owner = address(99);
//     uint256 public amount;

//     function setUp() public {
//         stakingToken = new MockERC20();
//         MockERC20 rewardToken = new MockERC20();

//         myContract = new zsocialfi(
//             address(stakingToken), // staking token
//             address(rewardToken), // reward token
//             1, // time unit
//             1, // numerator
//             1, // denominator
//             0.01 ether, // native fee
//             owner // owner
//         );

//         stakingToken.mint(address(1), 1000);
//     }

//     function testStake() public {
//         address user = address(1);

//         vm.deal(user, 10 ether);
//         vm.startPrank(user);

//         stakingToken.approve(address(myContract), 1000);
//         stakingToken.mint(address(1), 1000);
//         uint256 fee = myContract.nativeFee();

//         myContract.stake{value: fee}(1000);
//         myContract.unstake(1000);
      
//         vm.stopPrank();
//     }
// }
