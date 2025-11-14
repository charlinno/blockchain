// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "../../lib/openzeppelin-contracts/contracts/token/ERC721/ERC721.sol";

contract VotingNFT is ERC721 {
    uint256 public tokenCounter = 0;
    address public votingSystem;

    mapping(address => bool) public hasVoted;

    constructor() ERC721("VoteProof", "VOTE") {
        votingSystem = msg.sender;
    }

    function mint(address voter) public {
        require(msg.sender == votingSystem, "Pas autorise");
        require(!hasVoted[voter], "Deja vote");

        _safeMint(voter, tokenCounter);
        hasVoted[voter] = true;
        tokenCounter++;
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        return "";
    }
}