// SPDX-license-Indetifier : UNLICESED

// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;
import {KeyToken} from "./KeyToken.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract FactoryKey is Ownable {
    mapping(address => address) public tokenKreator;
    address public curve;

    constructor() Ownable(msg.sender) {}

    function setCurve(address _curve) external onlyOwner {
        require(_curve != address(0), "invalid address");
        curve = _curve;
    }

    function createToken(
        string calldata name,
        string calldata symbol
    ) external {
        require(curve != address(0), "curve belum diset");
        require(tokenKreator[msg.sender] == address(0), "token anda sudah ada");

        KeyToken token = new KeyToken(name, symbol, msg.sender, curve);

        tokenKreator[msg.sender] = address(token);
    }

    function getTokenaddress(address user) public view returns (address) {
        return tokenKreator[user];
    }
}
