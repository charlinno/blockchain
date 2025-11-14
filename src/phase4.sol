// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "./Phase1.sol";
import "./Phase3.sol";
import "./Phase2.sol";


contract Phase4 {
    address public admin;
    address public superAdmin;
    bool public isActive = false;

    Phase1 public phase1;
    Phase3 public phase3;

    uint256 public winnerId;
    uint256 public winningVotes;
    bool public hasWinner = false;

    constructor(address _admin, address phase1Address, address phase3Address) {
        admin = _admin;
        phase1 = Phase1(phase1Address);
        phase3 = Phase3(phase3Address);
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

    function countVotes() public {
        require(msg.sender == admin, "Il faut etre admin");
        require(isActive, "Phase 4 pas active");
        require(!hasWinner, "Gagnant deja annonce");

        uint256 maxVotes = 0;
        uint256 winner = 0;

        for (uint256 i = 0; i < phase1.getCandidateCount(); i++) {
            uint256 votes = phase3.getVotes(i);
            if (votes > maxVotes) {
                maxVotes = votes;
                winner = i;
            }
        }

        require(winner > 0 || maxVotes > 0, "Aucun vote");

        winnerId = winner;
        winningVotes = maxVotes;
        hasWinner = true;
    }

    function getWinner() public view returns (uint256 id, uint256 votes) {
        require(hasWinner, "Pas de gagnant");
        return (winnerId, winningVotes);
    }
}