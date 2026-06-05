// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.18;

contract ManualToken {
    string public name;
    string public symbol;
    uint8 public decimals;
    uint256 public totalSupply;

    mapping(address => uint256) public balanceOf;

    constructor(
        string memory _name,
        string memory _symbol,
        uint8 _decimals,
        uint256 _totalSupply
    ) {
        name = _name;
        symbol = _symbol;
        decimals = _decimals;
        totalSupply = _totalSupply;
        balanceOf[msg.sender] = _totalSupply; // Assign all tokens to the contract deployer
    }
    /*function name() public view returns (string memory) {
        return name;
    }*/
   /* function totalSupply() public view returns (uint256) {
        return totalSupply;
    }*/
   /* function decimals() public view returns (uint8) {
        return decimals;
    }*/
   /* function balanceOf(address _owner) public view returns (uint256 balance) {
        return balanceOf[_owner];
    }*/

    function transfer(address _to, uint256 _value) public returns (bool success) {
        uint256 previousBalance = balanceOf[msg.sender];       
        require(balanceOf[msg.sender] >= _value, "Insufficient balance");
        balanceOf[msg.sender] -= _value;
        balanceOf[_to] += _value;
        return true;
    }
}