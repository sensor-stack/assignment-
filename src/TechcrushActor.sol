
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract TechcrushActors {

    // Organisation address
    address public techCrushORG;

    // Custom errors
    error wrongOrgCaller();
    error tutorAdded();
    error tutorRemoved();

    // Array of tutors
    address[] public arr_tutors;

    // Mapping to check active tutors
    mapping(address => bool) public m_tutors;

    // Constructor
    constructor() {
        techCrushORG = msg.sender;
    }

    // Add a tutor
    function addTutors(address _tutorAccount) public {

        if (msg.sender != techCrushORG) {
            revert wrongOrgCaller();
        }

        if (m_tutors[_tutorAccount] == true) {
            revert tutorAdded();
        }

        m_tutors[_tutorAccount] = true;

        arr_tutors.push(_tutorAccount);
    }

    // Remove a tutor
    function removeTutor(address _tutorAccount) public {
        if (msg.sender != techCrushORG) {
            revert wrongOrgCaller();
        }

        if (m_tutors[_tutorAccount] == false) {
            revert tutorRemoved();
        }

        m_tutors[_tutorAccount] = false;
    }

    // Get the number of tutors ever added
    function getTutorCount() public view returns (uint256) {
        return arr_tutors.length;
    }
}

