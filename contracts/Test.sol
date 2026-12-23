// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract MyToken is ERC20, Ownable {

    uint256 public immutable maxSupply;
    bool public mintBurnPaused;

    constructor(uint256 _maxSupply) 
        ERC20("MyToken", "MTK") 
        Ownable(msg.sender) 
    {
        maxSupply = _maxSupply;
    }

    
    function mint(uint256 amount) external onlyOwner {
        require(!mintBurnPaused, "Mint paused");
        require(totalSupply() + amount <= maxSupply, "Exceeds max supply");

        _mint(owner(), amount);
    }


    function burn(uint256 amount) external onlyOwner {
        require(!mintBurnPaused, "Burn paused");

        _burn(owner(), amount);
    }


    function setMintBurnPaused(bool _status) external onlyOwner {
        mintBurnPaused = _status;
    }
}