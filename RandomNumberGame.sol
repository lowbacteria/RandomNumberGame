/**
 *Submitted for verification at basescan.org on 2025-09-18
*/

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomNumberGame {

    // Structure to store player's address and their number
    struct Player {
        uint256 number;
        bool hasPlayed;
    }

    address public owner; // Contract owner
    address public winner; // Current winner
    uint256 public highestNumber; // The highest generated number
    mapping(address => Player) public players; // Mapping to store players

    // Events to notify a new player or a winner
    event NewPlayer(address indexed player);
    event NewWinner(address indexed winner, uint256 number);

    // Modifier to ensure only the owner can call certain functions
    modifier onlyOwner() {
        require(msg.sender == owner, "Only the owner can perform this action");
        _;
    }

    // Constructor
    constructor() {
        owner = msg.sender; // The address that deploys the contract becomes the owner
        highestNumber = 0;   // The highest number starts at 0
    }

    // Function to generate a random number and associate it with the user's address
    function playGame() public {
        require(!players[msg.sender].hasPlayed, "You have already played.");

        // Generate a random number based on the user's address
        uint256 randomNumber = uint256(keccak256(abi.encodePacked(block.timestamp, msg.sender, block.difficulty))) % 1000;

        // Associate this number with the user
        players[msg.sender] = Player(randomNumber, true);

        // Check if the user has the highest number
        if (randomNumber > highestNumber) {
            highestNumber = randomNumber;
            winner = msg.sender; // Update the winner
            emit NewWinner(winner, highestNumber); // Emit an event for the new winner
        }

        emit NewPlayer(msg.sender); // Emit an event for a new player
    }

    // Function to get a player's score
    function getPlayerScore(address player) public view returns (uint256) {
        return players[player].number;
    }

    // Function to get the current winner
    function getWinner() public view returns (address) {
        return winner;
    }

    // Function to get the current highest number
    function getHighestNumber() public view returns (uint256) {
        return highestNumber;
    }
}
