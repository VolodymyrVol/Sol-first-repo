// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract EmergencyFund {
    address public owner;
    uint256 public requiredApprovals = 2;
    
    struct Request {
        address requester;
        uint256 amount;
        uint256 approvals;
        bool executed;
    }
    
    Request[] public requests;
    mapping(address => bool) public isMember;
    
    event RequestCreated(uint256 id, address requester, uint256 amount);
    event Approved(uint256 id, address approver);
    event Released(uint256 id, address recipient, uint256 amount);
    
    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }
    
    modifier onlyMember() {
        require(isMember[msg.sender], "Not member");
        _;
    }
    
    constructor() {
        owner = msg.sender;
        isMember[msg.sender] = true;
    }
    
    function join() public payable {
        require(msg.value > 0, "Send ETH to join");
        isMember[msg.sender] = true;
    }
    
    function createRequest(uint256 amount) public onlyMember {
        require(amount > 0 && address(this).balance >= amount, "Invalid amount");
        requests.push(Request({
            requester: msg.sender,
            amount: amount,
            approvals: 0,
            executed: false
        }));
        emit RequestCreated(requests.length - 1, msg.sender, amount);
    }
    
    function approve(uint256 requestId) public onlyOwner {
        Request storage req = requests[requestId];
        require(!req.executed, "Already executed");
        req.approvals++;
        emit Approved(requestId, msg.sender);
        
        if (req.approvals >= requiredApprovals) {
            req.executed = true;
            payable(req.requester).transfer(req.amount);
            emit Released(requestId, req.requester, req.amount);
        }
    }
}