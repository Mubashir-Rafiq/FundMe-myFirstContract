// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;
import {Test, console} from "../../lib/forge-std/src/Test.sol";
import {FundMe} from "../../src/FundMe.sol";
import {DeployFundMe} from "../../script/FundMe.s.sol";
import {FundFundMe} from "../../script/Interactions.s.sol";

contract InteractionsTest is Test {
    FundMe fundMe;
    DeployFundMe deployFundMe;
    address public bash;

    function setUp() public {
        bash = makeAddr("bash");
        vm.deal(bash, 50 ether);

        deployFundMe = new DeployFundMe();
        fundMe = deployFundMe.run();
    }

    function testFundersIntegration() public {
        // Arrange
        FundFundMe fundFundMe = new FundFundMe();

        // Act
        fundFundMe.run(address(fundMe), bash);

        // Assert
        address funder = fundMe.getFunders(0);
        assertEq(bash, funder);
    }
}
