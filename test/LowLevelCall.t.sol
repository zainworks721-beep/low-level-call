
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ContractA} from "../src/ContractA.sol";
import {ContractB} from "../src/ContractB.sol";

contract LocalTestAssertions {
    function assertTrue(bool condition) internal pure {
        require(condition, "assertTrue failed");
    }

    function assertEq(uint256 actual, uint256 expected) internal pure {
        require(actual == expected, "assertEq failed");
    }

    function assertGt(uint256 actual, uint256 expected) internal pure {
        require(actual > expected, "assertGt failed");
    }
}

contract LowLevelCallTest is LocalTestAssertions {
    ContractA contractA;
    ContractB contractB;

    function setUp() public {
        contractA = new ContractA();
        contractB = new ContractB();
    }

    function test_CallSuccess() public {
        bool success = contractA.callContractB(
            address(contractB),
            100
        );

        assertTrue(success);
        assertTrue(contractA.lastSuccess());
    }

    function test_BStorageIsUpdated() public {
        contractA.callContractB(address(contractB), 100);

        assertEq(contractB.number(), 100);
    }

    function test_ReturnedDataIsDecoded() public {
        contractA.callContractB(address(contractB), 250);

        assertEq(contractA.returnedValue(), 250);
    }

    function test_ReturnedDataIsNotEmpty() public {
        contractA.callContractB(address(contractB), 100);

        assertGt(contractA.returnedData().length, 0);
    }

    function test_AStorageIsNotUpdated() public {
        contractA.callContractB(address(contractB), 100);

        assertEq(contractA.returnedValue(), 100);
        assertEq(contractB.number(), 100);
    }
}
