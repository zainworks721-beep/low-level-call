
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract ContractB {
    uint256 public number;

    function setNumber(uint256 _number) public returns (uint256) {
        number = _number;
        return number;
    }
}
