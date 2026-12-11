// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {Test} from "forge-std/Test.sol";
import {Counter} from "../src/Counter.sol";

contract CounterTest is Test {
    Counter internal counter;

    function setUp() public {
        counter = new Counter();
    }

    function testStartsAtZero() public view {
        assertEq(counter.counter(), 0);
    }

    function testIncrement() public {
        counter.increment();
        assertEq(counter.counter(), 1);
    }

    function testIncrementMultipleTimes() public {
        counter.increment();
        counter.increment();
        counter.increment();
        assertEq(counter.counter(), 3);
    }

    function testDecrementAfterIncrement() public {
        counter.increment();
        counter.decrement();
        assertEq(counter.counter(), 0);
    }

    function testDecrementAtZeroReverts() public {
        vm.expectRevert(abi.encodeWithSignature("Error(string)", "Counter: already zero"));
        counter.decrement();
    }

    function testResetClearsCounter() public {
        counter.increment();
        counter.increment();
        counter.increment();

        counter.reset();

        assertEq(counter.counter(), 0);
    }

    function testResetAtZeroIsSafe() public {
        counter.reset();
        assertEq(counter.counter(), 0);
    }
}
