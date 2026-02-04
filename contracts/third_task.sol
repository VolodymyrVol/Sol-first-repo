// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract EducationGrant {
    address public owner;     
    address public student;  
    uint256 public grantAmount;
    bool public isCompleted;   
    bool public isWithdrawn;   

    event FundsDeposited(address sender, uint256 amount);
    event MilestoneCompleted(address student);
    event FundsWithdrawn(address student, uint256 amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    modifier onlyStudent() {
        require(msg.sender == student, "Not student");
        _;
    }

    constructor(address _student, uint256 _grantAmount) payable {
        owner = msg.sender;
        student = _student;
        grantAmount = _grantAmount;
        require(msg.value >= _grantAmount, "Not enough funds deposited");
        emit FundsDeposited(msg.sender, msg.value);
    }

    function confirmSuccess() public onlyOwner {
        isCompleted = true;
        emit MilestoneCompleted(student);
    }

    function withdraw() public onlyStudent {
        require(isCompleted, "Milestone not completed yet");
        require(!isWithdrawn, "Already withdrawn");
        
        isWithdrawn = true;
        payable(student).transfer(grantAmount);
        emit FundsWithdrawn(student, grantAmount);
    }

    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
}