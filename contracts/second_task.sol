// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract GrandmaGift {
    address public grandma;
    uint256 public giftAmount;
    address[] public grandchildren;
    mapping(address => uint256) public birthdays;
    mapping(address => bool) public withdrawn;
    
    constructor(address[] memory _kids, uint256[] memory _birthdays) payable {
        grandma = msg.sender;
        require(msg.value > 0 && _kids.length > 0, "Need kids and money");
        giftAmount = msg.value / _kids.length;
        
        for (uint256 i = 0; i < _kids.length; i++) {
            grandchildren.push(_kids[i]);
            birthdays[_kids[i]] = _birthdays[i];
        }
    }
    
    function withdraw() public {
        require(birthdays[msg.sender] != 0, "Not a grandchild");
        require(block.timestamp >= birthdays[msg.sender], "Wait for birthday");
        require(!withdrawn[msg.sender], "Already took gift");
        
        withdrawn[msg.sender] = true;
        payable(msg.sender).transfer(giftAmount);
    }
}