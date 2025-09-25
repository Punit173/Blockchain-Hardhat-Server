// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract VCRegistry {
    mapping(bytes32 => uint256) public anchoredAt;

    event Anchored(bytes32 indexed vcHash, address indexed by, uint256 at);

    function anchor(bytes32 vcHash) external {
        require(anchoredAt[vcHash] == 0, "Already anchored");
        anchoredAt[vcHash] = block.timestamp;
        emit Anchored(vcHash, msg.sender, block.timestamp);
    }

    function isAnchored(bytes32 vcHash) external view returns (bool, uint256) {
        uint256 t = anchoredAt[vcHash];
        return (t != 0, t);
    }
}
