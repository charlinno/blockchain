// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Phase1 {
    address public admin;
    address public superAdmin;
    bool public isActive = false;

    struct Candidate {
        address wallet;
        string name;
        uint256 votes;
        uint256 funds;
    }

    Candidate[] public candidates;
    mapping(address => bool) public isCandidatInscrit;

    constructor(address _admin, address _superAdmin) {
        admin = _admin;
        superAdmin = _superAdmin;
    }

    function start() public {
        require(msg.sender == admin || msg.sender == superAdmin, "Il faut etre admin");
        isActive = true;
    }

    function stop() public {
        require(msg.sender == admin || msg.sender == superAdmin, "Il faut etre admin");
        isActive = false;
    }

    function registerCandidate(string memory _name) public {
        require(isActive, "Phase 1 pas active");
        require(!isCandidatInscrit[msg.sender], "Deja inscrit");
        require(bytes(_name).length > 0, "Le candidat doit avoir un nom");

        candidates.push(Candidate(msg.sender, _name, 0, 0));
        isCandidatInscrit[msg.sender] = true;
    }

    function getCandidateCount() public view returns (uint256) {
        return candidates.length;
    }

    function getCandidate(uint256 id) public view returns (Candidate memory) {
        require(id < candidates.length, "Id invalide");
        return candidates[id];
    }
}