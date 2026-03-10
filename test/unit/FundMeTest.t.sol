// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;
import {Test, console} from "../../lib/forge-std/src/Test.sol";
import {FundMe} from "../../src/FundMe.sol";
import {DeployFundMe} from "../../script/FundMe.s.sol";

contract FundMeTest is Test {
    FundMe fundMe;
    DeployFundMe deployFundMe;

    address bash;

    uint256 constant SEND_VALUE = 7 ether;

    function setUp() external {
        bash = makeAddr("bash");
        vm.deal(bash, 50 ether);
        deployFundMe = new DeployFundMe();
        fundMe = deployFundMe.run();
    }

    function testOwner() public view {
        console.log(fundMe.getOwner());
        console.log(msg.sender);
        assertEq(fundMe.getOwner(), msg.sender);
    }

    function testGetVersion() public view {
        uint256 version = fundMe.getVersion();
        console.log(version);
        assertEq(version, 4);
    }

    function testFundRevertOnNotEnoughEth() public {
        vm.expectRevert("You need to spend more ETH!");
        fundMe.fund{value: 0.00001 ether}();
    }

    modifier funded() {
        vm.prank(bash);
        fundMe.fund{value: SEND_VALUE}();
        _;
    }

    function testFundAddedToMapping() public funded {
        assertEq(fundMe.getAddressToAmountFunded(bash), SEND_VALUE);
    }

    function testFunderAddedToArray() public funded {
        assertEq(fundMe.getFunders(0), bash);
    }

    function testOnlyOwnerCanWithdraw() public {
        vm.expectRevert();
        vm.prank(bash);
        fundMe.withdraw();
    }

    function testOwnerFundedOnWithdraw() public funded {
        // Arrange
        uint256 ownerBalanceBeforeWithdraw = fundMe.getOwner().balance;
        // console.log(ownerBalanceBeforeWithdraw);

        uint256 gasStart = gasleft();
        // console.log(gasStart);
        //Act
        vm.prank(fundMe.getOwner());
        fundMe.withdraw();

        uint256 gasFinish = gasleft();
        // console.log(gasFinish);
        uint256 gasUsed = gasStart - gasFinish;
        // console.log(gasUsed);

        // Assert
        uint256 ownerBalanceAfterWithdraw = fundMe.getOwner().balance;
        console.log(ownerBalanceAfterWithdraw);
        assertEq(
            ownerBalanceAfterWithdraw - ownerBalanceBeforeWithdraw,
            SEND_VALUE
        );
        assertEq(address(fundMe).balance, 0);
    }
}
