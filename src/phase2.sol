// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "./NFT/DonationNFT.sol";
import "./Phase1.sol";

contract Phase2 {
    address public admin;
    address public superAdmin;
    bool public isActive = false;

    Phase1 public phase1;
    DonationNFT public nft;

    mapping(uint256 => uint256) public candidateFunds;

    constructor(address _admin, address phase1Address, address nftAddress) {
        admin = _admin;
        superAdmin = phase1.superAdmin();
        phase1 = Phase1(phase1Address);
        nft = DonationNFT(nftAddress);
    }

    function start() public {
        require(msg.sender == admin || msg.sender == superAdmin, "Il faut etre admin");
        isActive = true;
    }

    function stop() public {
        require(msg.sender == admin || msg.sender == superAdmin, "Il faut etre admin");
        isActive = false;
    }

    function donate(uint256 candidateId) public payable {
        require(isActive, "Phase 2 pas active");
        require(msg.value > 0, "Montant = 0");
        require(candidateId < phase1.getCandidateCount(), "Candidat inexistant");

        payable(superAdmin).transfer(msg.value);
        candidateFunds[candidateId] += msg.value;

        nft.mint(msg.sender, msg.value, candidateId);
    }

    function getFunds(uint256 candidateId) public view returns (uint256) {
        return candidateFunds[candidateId];
    }
}