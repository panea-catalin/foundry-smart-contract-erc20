// SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

/*//////////////////////////////////////////////////////////////
                            ERRORS
//////////////////////////////////////////////////////////////*/

/*//////////////////////////////////////////////////////////////
                            IMPORTS
//////////////////////////////////////////////////////////////*/
import {Test} from "forge-std/Test.sol";
import {DeployMyToken} from "../script/DeployMyToken.s.sol";
import {MyToken} from "../src/MyToken.sol";
/*//////////////////////////////////////////////////////////////
                            CONTRACTS
//////////////////////////////////////////////////////////////*/
contract MyTokenTest is Test {
    /*//////////////////////////////////////////////////////////////
                          STATE VARIABLES
    //////////////////////////////////////////////////////////////*/
    MyToken public myToken;
    DeployMyToken public deployer;

    address firstWallet = makeAddr("1st");
    address secondWallet = makeAddr("2nd");

    uint256 public constant STARTING_BALANCE = 100 ether;
    /*//////////////////////////////////////////////////////////////
                            FUNCTIONS
    //////////////////////////////////////////////////////////////*/
    function setUp() public {
        deployer = new DeployMyToken();
        myToken = deployer.run();

        vm.prank(msg.sender);
        myToken.transfer(firstWallet, STARTING_BALANCE);
    }

    function testFirstWalletBalance() public view {
        assertEq(STARTING_BALANCE, myToken.balanceOf(firstWallet));
    }

    function testAllowancesWorks() public {
        uint256 initialAllowance = 1000;

        vm.prank(firstWallet);
        myToken.approve(secondWallet, initialAllowance);

        uint256 transferAmount = 500;

        vm.prank(secondWallet);
        myToken.transferFrom(firstWallet, secondWallet, transferAmount);

        assertEq(myToken.balanceOf(secondWallet), transferAmount);
        assertEq(
            myToken.balanceOf(firstWallet),
            STARTING_BALANCE - transferAmount
        );
    }
    /*//////////////////////////////////////////////////////////////
                              OTHER
    //////////////////////////////////////////////////////////////*/
}
