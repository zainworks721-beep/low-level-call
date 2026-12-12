
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract ContractA {
    bool public lastSuccess;
    uint256 public returnedValue;
    bytes public returnedData;

    function callContractB(
        address _contractB,
        uint256 _number
    ) public returns (bool) {
        (bool success, bytes memory data) = _contractB.call(
            abi.encodeWithSignature("setNumber(uint256)", _number)
        );

        lastSuccess = success;
        returnedData = data;

        if (success && data.length >= 32) {
            returnedValue = abi.decode(data, (uint256));
        }

        return success;
    }
}
