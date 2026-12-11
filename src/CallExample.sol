// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ContractB {
    uint256 public value;
    address public lastCaller;

    function setValue(uint256 _value) public returns (uint256) {
        value = _value;
        lastCaller = msg.sender;
        return _value * 2;
    }

    function alwaysReverts() public pure returns (uint256) {
        revert("B says no");
    }
}

contract ContractA {
    bool public lastSuccess;
    uint256 public lastReturnValue;

    function callSetValue(address b, uint256 _value) public returns (bool, uint256) {
        bytes memory data = abi.encodeWithSignature("setValue(uint256)", _value);
        (bool success, bytes memory returnData) = b.call(data);
        lastSuccess = success;
        uint256 result = 0;
        if (success && returnData.length > 0) {
            result = abi.decode(returnData, (uint256));
            lastReturnValue = result;
        }
        return (success, result);
    }

    function callFailingFunction(address b) public returns (bool) {
        bytes memory data = abi.encodeWithSignature("alwaysReverts()");
        (bool success,) = b.call(data);
        lastSuccess = success;
        return success;
    }
}
