// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract WorkshopCompilcatedBank {

    mapping(address => uint256) public balances;
    address[] accounts;
    uint rate = 3;
    address public owner;

    constructor(){
    owner = msg.sender;
    }

    modifier onlyOwner {
    require(msg.sender == owner);
    _;
}

    function getSystemBalance() public view onlyOwner returns(uint) {
        return address(this).balance;
    }

   

    function deposit() public payable {
        balances[msg.sender] += msg.value;
        accounts.push(msg.sender);
    }

    function withdraw(uint amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        balances[msg.sender] -= amount;
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "Withdraw failed!");
    }

     function calculateInterest(address _accounts) public view returns(uint) {
        uint interestRate = balances[_accounts] * rate/100;
        return interestRate;
    }

     function totalInterestPerYear() public view returns(uint) {
        uint total;
         for (uint256 i=0; i<accounts.length; i++){
    //   address acc = accounts[i]
        
        total += calculateInterest(accounts[i]);
     }
     return total;
    }
}