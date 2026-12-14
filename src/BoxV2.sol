
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Initializable} from
    "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";

import {UUPSUpgradeable} from
    "@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol";

import {OwnableUpgradeable} from
    "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";

contract BoxV2 is
    Initializable,
    UUPSUpgradeable,
    OwnableUpgradeable
{
    // Existing V1 storage variable
    uint256 public number;

    // New V2 storage variable
    string public message;

    /// @custom:oz-upgrades-unsafe-allow constructor
    constructor() {
        _disableInitializers();
    }

    function initializeV2(
        string memory newMessage
    ) external reinitializer(2) onlyOwner {
        message = newMessage;
    }

    // Existing V1 functionality
    function setNumber(uint256 newNumber) external {
        number = newNumber;
    }

    // New V2 functionality
    function setMessage(
        string memory newMessage
    ) external onlyOwner {
        message = newMessage;
    }

    function _authorizeUpgrade(
        address newImplementation
    ) internal override onlyOwner {}
}
