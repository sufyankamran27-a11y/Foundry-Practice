// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

/// @title Counter
/// @notice A simple counter for practicing Solidity and Foundry.
contract Counter {
    uint256 public counter;

    /// @notice Increase the counter by one.
    function increment() external {
        counter += 1;
    }

    /// @notice Decrease the counter by one; zero cannot be decremented.
    function decrement() external {
        require(counter > 0, "Counter: already zero");
        counter -= 1;
    }

    /// @notice Set the counter back to zero.
    function reset() external {
        counter = 0;
    }
}
