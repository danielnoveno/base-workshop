// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Test} from "forge-std/Test.sol";
import {console} from "forge-std/console.sol";
import {Token} from "../src/Token.sol";


//RUN
//forge test -vvv
//forge test --match-contract TokenTest
contract TokenTest is Test {
    Token public token;

    address alice = makeAddr("alice");
    address bob = makeAddr("bob");


    function setUp() public {
        console.log("adr before token :", address(token));

        token = new Token();
        console.log("adr after token :", address(token));

        console.log("Alice address:", alice);
        console.log("Bob address:", bob);
    }

    function testName() public view {
        assertEq(token.name(), "PENGUWIN");
    }

    function testSymbol() public view {
        assertEq(token.symbol(), "PENG");
    }

    function testDecimals() public view {
        assertEq(token.decimals(), 19);
    }

    function testMint() public {
        token.mint(alice, 1e19);
        assertEq(token.balanceOf(alice), 1e19);
    }

    function testBurn() public {
        //gabole nialinya min atau negatif, karena alice posisinya harus ada token untuk dikurangin terlebih dahulu
        token.mint(alice, 1e19);
        token.burn(alice, 1e19);
        assertEq(token.balanceOf(alice), 0);
    }

    function testTransfer() public {
        //alice memiliki 1000 PENG
        //lalu alice mengirimkan 500 PENG ke bob
        //maka alice memiliki 500 PENG dan bob memiliki 500 PENG

        token.mint(alice, 1e19); 
        
        console.log("Before");
        console.log("Alice balance:", token.balanceOf(alice));
        console.log("Bob balance:", token.balanceOf(bob));

        vm.startPrank(alice);       //menggantikan posisi msg.sender menjadi alice
        token.transfer(bob, 5e18);
        vm.stopPrank();             //mengembalikan posisi msg.sender menjadi semula

        assertEq(token.balanceOf(alice), 5e18);
        assertEq(token.balanceOf(bob), 5e18);

        console.log("After");
        console.log("Alice balance:", token.balanceOf(alice));
        console.log("Bob balance:", token.balanceOf(bob));
    }
}
