// SPDX-License-Identifier: MIT
  pragma solidity ^0.8.18;

  contract BeggingContract {
      address public owner;
      mapping(address => uint256) public donations;
      uint256 public totalDonations;

      event Donation(address indexed donor, uint256 amount);

      constructor() {
          owner = msg.sender;
      }

      modifier onlyOwner() {
          require(msg.sender == owner, "Only owner");
          _;
      }

      function donate() public payable {
          require(msg.value > 0, "Must send ETH");
          donations[msg.sender] += msg.value;
          totalDonations += msg.value;
          emit Donation(msg.sender, msg.value);
      }

      function withdraw() public onlyOwner {
          uint256 balance = address(this).balance;
          require(balance > 0, "No funds");
          payable(owner).transfer(balance);
      }

      function getDonation(address donor) public view returns (uint256) {
          return donations[donor];
      }

      function getBalance() public view returns (uint256) {
          return address(this).balance;
      }
  }