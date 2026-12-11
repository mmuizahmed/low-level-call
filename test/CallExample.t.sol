// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {ContractA, ContractB} from "../src/CallExample.sol";

contract CallExampleTest is Test {
    ContractA a;
    ContractB b;

    function setUp() public {
        a = new ContractA();
        b = new ContractB();
    }

    function testCallUpdatesBStorage() public {
        (bool success, uint256 result) = a.callSetValue(address(b), 42);

        assertTrue(success);
        assertEq(b.value(), 42);
        assertEq(result, 84);
        assertEq(a.lastReturnValue(), 84);
        assertEq(b.lastCaller(), address(a));
    }

    function testCallThatFailsReturnsFalse() public {
        bool success = a.callFailingFunction(address(b));

        assertFalse(success);
        assertFalse(a.lastSuccess());
    }
}
