// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "./NFT/VoteNFT.sol";
import "./Phase1.sol";
import "./Phase2.sol";

contract Phase3 {
    address public superAdmin;
    address public admin;
    bool public isActive = false;

    Phase1 public phase1;
    VotingNFT public nft;

    enum Gender { NONE, MALE, FEMALE }

    struct Voter {
        bool hasVoted;
        uint256 candidateChoix;
        Gender gender;
    }

    mapping(address => Voter) public voters;
    mapping(uint256 => uint256) public candidateVotes;

    uint256 public maleCount = 0;
    uint256 public femaleCount = 0;
    uint256 public otherCount = 0;

    constructor(address _admin, address phase1Address, address nftAddress) {
        admin = _admin;
        phase1 = Phase1(phase1Address);
        nft = VotingNFT(nftAddress);
        superAdmin = Phase2.superAdmin();
    }

    function start() public {
        require(msg.sender == admin || msg.sender == superAdmin, "Il faut etre admin");
        isActive = true;
    }

    function stop() public {
        require(msg.sender == admin || msg.sender == superAdmin, "Il faut etre admin");
        isActive = false;
    }

    function vote(uint256 candidateId, Gender gender) public {
        require(isActive, "Phase 3 pas active");
        require(!voters[msg.sender].hasVoted, "Deja vote");
        require(candidateId < phase1.getCandidateCount(), "Candidat inexistant");

        voters[msg.sender].hasVoted = true;
        voters[msg.sender].candidateChoix = candidateId;
        voters[msg.sender].gender = gender;

        candidateVotes[candidateId]++;

        if (gender == Gender.MALE) {
            maleCount++;
        } else if (gender == Gender.FEMALE) {
            femaleCount++;
        }

        nft.mint(msg.sender);
    }

    function getVotes(uint256 candidateId) public view returns (uint256) {
        return candidateVotes[candidateId];
    }

    function getStats() public view returns (uint256 male, uint256 female, uint256 other) {
        return (maleCount, femaleCount, otherCount);
    }

    function getPercent() public view returns (uint256 malePercent, uint256 femalePercent) {
        uint256 total = maleCount + femaleCount + otherCount;
        if (total == 0) return (0, 0);
        malePercent = (maleCount * 100) / total;
        femalePercent = (femaleCount * 100) / total;
    }
}