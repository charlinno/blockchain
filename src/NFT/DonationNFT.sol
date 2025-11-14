// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "../../lib/openzeppelin-contracts/contracts/token/ERC721/ERC721.sol";

contract DonationNFT is ERC721 {
    uint256 public tokenCounter = 0;
    address public votingSystem;

    struct Don {
        address donor;
        uint256 amount;
        uint256 candidateId;
    }

    mapping(uint256 => Don) public donations;

    constructor() ERC721("DonateProof", "DONATE") {
        votingSystem = msg.sender;
    }

    function mint(address donor, uint256 amount, uint256 candidateId) public {
        require(msg.sender == votingSystem, "Pas autorise");

        donations[tokenCounter] = Don(donor, amount, candidateId);
        _safeMint(donor, tokenCounter);
        tokenCounter++;
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        return "";
    }
}