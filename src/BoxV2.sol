// SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

import {UUPSUpgradeable} from "@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol";
// import {Initializable} from "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";
// import {OwnableUpgradeable} from "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";

contract BoxV2 is UUPSUpgradeable {
    uint256 public number;

    // No need
    // constructor() {
    //     _disableInitializers();
    // }

    // function initialize(uint256 _number) public initializer {
    //     __Ownable_init(msg.sender); // owner = msg.sender
    //     __UUPSUpgradeable_init();
    // }

    function getNumber() external view returns (uint256) {
        return number;
    }

    function version() external pure returns (uint256) {
        return 2;
    }

    function setNumber(uint256 _number) external {
        number = _number;
    }

    function _authorizeUpgrade(address _newImplementation) internal override {
        // __UUPSUpgradeable_upgradeTo(_newImplementation);
    }
}
