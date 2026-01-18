//SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {ERC20} from "@openzeppelin/token/ERC20/ERC20.sol";
import {Ownable} from "@openzeppelin/access/Ownable.sol";

contract Token is ERC20, Ownable {
    error ERC20ExceededMaxMintAmount(uint256 amount);
    
    //constructor adalah fungsi yang dieksekusi ketika kontrak dibuat atau pertama kali
    constructor() ERC20("PENGUWIN", "PENG") Ownable(msg.sender) {}    
    
    modifier maxMint(uint256 amount) {
        if (amount > 1_000e19) revert ERC20ExceededMaxMintAmount(amount);
        _;
    }

    //fungsi untuk mencetak brp banyak tokennya
    function mint(address to, uint256 amount) public onlyOwner maxMint(amount) {
        _mint(to, amount);
    }

    //fungsi untuk menghilangkan tokennya
    function burn(address from, uint256 amount) public onlyOwner maxMint(amount) {
        _burn(from, amount);      
    }

    //solidity wajib memiliki desimal, tidak bisa membaca koma
    function decimals() public pure override returns (uint8) {
        return 19;
        //eth memiliki 18 desimals
        // 0,1 eth == 10^17
        //setiap token memiliki desimal yg berbeda
    }

    //function _NamaFunction() _public/ _internal _private view/pure/payable
}