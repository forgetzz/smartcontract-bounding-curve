// SPDX-license-Indetifer: UNLICENSED

// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract KeyToken is ERC20 {
    address public owner;
    address public curve;

    constructor(
        string memory _name,
        string memory _symbol,
        address _owner,
        address _curve
    ) ERC20(_name, _symbol) {
        owner = _owner;
        curve = _curve;
    }

    modifier onlyCurve() {
        require(msg.sender == curve, "Not Curve");
        _;
    }

    function mint(address to, uint256 amount) external onlyCurve {
        _mint(to, amount);
    }

    function burn(address from, uint256 amount) external onlyCurve {
        _burn(from, amount);
    }
}
