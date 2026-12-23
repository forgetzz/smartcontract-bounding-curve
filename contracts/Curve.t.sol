// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

import {Curve} from "./Curve.sol";
import {KeyToken} from "./KeyToken.sol";
import {FactoryKey} from "./FactoryKey.sol";
import {Test} from "forge-std/Test.sol";
import "forge-std/console.sol";

contract CurveTest is Test {
    Curve curve;
    FactoryKey factory;
    KeyToken token;

    address user = address(1);

    function setUp() public {
        factory = new FactoryKey();
        curve = new Curve(address(factory));

        factory.setCurve(address(curve));

        vm.deal(user, 1000 ether);
    }

    function testBuyToken() public {
        // 🔥 user create token sendiri
        vm.startPrank(user);
        factory.createToken("TestUser", "TSTU");

        address tokenAddr = factory.tokenKreator(user);
        token = KeyToken(tokenAddr);

        uint256 amount = 2;

        uint256 S = 0; // supply awal
        uint256 price = curve.getPrice(S, amount);

        curve.BuyKey{value: price}(user, amount);

        vm.stopPrank();

        assertEq(token.balanceOf(user), amount * 1e18);
    }

    function testSellToken() public {
        // 🔥 user create token sendiri
        vm.startPrank(user);
        factory.createToken("TestUser", "TSTU");

        address tokenAddr = factory.tokenKreator(user);
        token = KeyToken(tokenAddr);

        uint256 amount = 3;

        uint256 S = 0;
        uint256 price = curve.getPrice(S, amount);

        // 1. BUY
        curve.BuyKey{value: price}(user, amount);

        uint256 balanceBefore = token.balanceOf(user);
        console.log("After buy:", balanceBefore / 1e18);

        require(balanceBefore > 0, "Buy failed");

        // 2. SELL
        curve.sellKey(user, 1);

        uint256 balanceAfter = token.balanceOf(user);
        console.log("After sell:", balanceAfter / 1e18);

        // 3. ASSERT
        assertEq(balanceAfter, balanceBefore - 1e18);

        vm.stopPrank();
    }
}