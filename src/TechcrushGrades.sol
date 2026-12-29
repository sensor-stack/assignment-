
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

// Import the Actors contract
import {TechcrushActors} from "./TechcrushActor.sol";

contract TechcrushGrades is TechcrushActors {

    // CUSTOM ERRORS
    error StudentCreatedAlready();
    error NotATutor();
    error StudentNotFound();
    error InvalidScore();

    // STUDENT STRUCT
    struct Student {
        string name;
        address student;
        uint256 score;
        bool hasPassed;
        bool studentCreated;
    }

    // STUDENT MAPPING
    mapping(address => Student) private studentFiles;

    // FUNCTION 1: CREATE STUDENT
    function createStudent(
        string memory _name,
        address studentAccount
    ) public {

        // CHECK: Only tutors can create students
        if (m_tutors[msg.sender] == false) {
            revert NotATutor();
        }

        // CHECK: Prevent duplicate student records
        if (studentFiles[studentAccount].studentCreated == true) {
            revert StudentCreatedAlready();
        }

        // EFFECT: Save student information
        studentFiles[studentAccount] = Student({
            name: _name,
            student: studentAccount,
            score: 0,
            hasPassed: false,
            studentCreated: true
        });
    }

    // FUNCTION 2: RECORD STUDENT SCORES
    function recordStudentScores(
        address _student,
        uint256 _score
    ) public {

        // CHECK: Only tutors can record scores
        if (m_tutors[msg.sender] == false) {
            revert NotATutor();
        }

        // CHECK: Student must exist
        if (studentFiles[_student].studentCreated == false) {
            revert StudentNotFound();
        }

        // CHECK: Score cannot exceed 100
        if (_score > 100) {
            revert InvalidScore();
        }

        // EFFECT: Record student's score
        studentFiles[_student].score = _score;

        // AUTOMATICALLY DETERMINE PASS STATUS
        if (_score > 65) {
            studentFiles[_student].hasPassed = true;
        } else {
            studentFiles[_student].hasPassed = false;
        }
    }

    // FUNCTION 3: VIEW OWN GRADE
    function viewGrade()
        public
        view
        returns (uint256 score, bool hasPassed)
    {

        // CHECK: Student record must exist
        if (studentFiles[msg.sender].studentCreated == false) {
            revert StudentNotFound();
        }

        // RETURN STUDENT'S OWN SCORE AND PASS STATUS
        return (
            studentFiles[msg.sender].score,
            studentFiles[msg.sender].hasPassed
        );
    }

    // FUNCTION 4: EXTRA FEATURE - UPDATE STUDENT NAME
    function updateStudentName(
        address _student,
        string memory _newName
    ) public {

        // CHECK: Only tutors can update student names
        if (m_tutors[msg.sender] == false) {
            revert NotATutor();
        }

        // CHECK: Student must exist
        if (studentFiles[_student].studentCreated == false) {
            revert StudentNotFound();
        }

        // EFFECT: Update student name
        studentFiles[_student].name = _newName;
    }

}

