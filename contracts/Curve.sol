// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;
import "./FactoryKey.sol";
import {KeyToken} from "./KeyToken.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

contract Curve is ReentrancyGuard {
    uint256 k = 0.01 ether;
    FactoryKey public factory;

    constructor(address _factory) {
        factory = FactoryKey(_factory);
    }

    event Buy(
        address indexed buyer,
        address indexed user,
        uint256 amount,
        uint256 price
    );

    event Sell(
        address indexed seller,
        address indexed user,
        uint256 amount,
        uint256 refund
    );

    function getPrice(uint256 S, uint256 _n) public view returns (uint256) {
        uint256 cost = k * ((S * _n) + ((_n * (_n - 1)) / 2));
        return cost;
    }

    function showPriceUnit(address user) public view returns (uint256) {
        address tokenAddres = factory.tokenKreator(user);
        uint256 S = KeyToken(tokenAddres).totalSupply() / 1e18;
        return getPrice(S, 1);
    }

    function totalCost(uint256 S) public view returns (uint256) {
        if (S == 0) return 0;
        return k * ((S * (S - 1)) / 2);
    }

    function BuyKey(
        address user,
        uint256 amount
    ) external payable nonReentrant {
        require(amount > 0, "pembelian harus di atas nol");

        address addressToken = factory.tokenKreator(user);
        require(addressToken != address(0), "belum terdaftar");

        uint256 S = KeyToken(addressToken).totalSupply() / 1e18;

        uint256 price = getPrice(S, amount);
        require(msg.value >= price, "tidak cukup duitmu");

        uint256 scaledAmount = amount * 1e18;
        KeyToken(addressToken).mint(msg.sender, scaledAmount);

        if (msg.value > price) {
            (bool success, ) = payable(msg.sender).call{
                value: msg.value - price
            }("");
            require(success, "Refund gagal");
        }

        emit Buy(msg.sender, user, amount, price);
    }

    function sellKey(address user, uint256 _amount) external nonReentrant {
        require(_amount > 0, "GAGAL");
  
        address addressToken = factory.tokenKreator(user);
        require(addressToken != address(0), "belum terdaftar");

        uint256 S = KeyToken(addressToken).totalSupply() / 1e18;
        uint256 scaledAmount = _amount * 1e18;

        require(S >= _amount, "supply tidak cukup");

        require(
            KeyToken(addressToken).balanceOf(msg.sender) >= scaledAmount,
            "Token tidak cukup"
        );

        uint256 refund = totalCost(S) - totalCost(S - _amount);

        // ✅ EFFECT DULU
        KeyToken(addressToken).burn(msg.sender, scaledAmount);

        require(address(this).balance >= refund, "ETH tidak cukup");

        // ⚠️ INTERACTION
        (bool success, ) = payable(msg.sender).call{value: refund}("");
        require(success, "Transfer gagal");

        emit Sell(msg.sender, user, _amount, refund);
    }
}
