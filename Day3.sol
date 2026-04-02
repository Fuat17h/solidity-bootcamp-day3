// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/* ==========================================
 * TASK 1: INHERITANCE
 * ========================================== */

 // Animal
 // Base contract demonstrating the 'virtual' keyword for extensible methods.
 
contract Animal {
    function speak() public pure virtual returns (string memory) {
        return "I am an animal";
    }
}


// Dog
 // Inherits from Animal and overrides the speak method.

contract Dog is Animal {
    function speak() public pure override returns (string memory) {
        return "Bark";
    }
}


 //Cat
 // Inherits from Animal and overrides the speak method.

contract Cat is Animal {
    function speak() public pure override returns (string memory) {
        return "Meow";
    }
}


/* ==========================================
 * TASK 2: LIBRARY
 * ========================================== */


 // MathLib
 // A stateless library providing reusable mathematical operations.

library MathLib {
    function sub(uint256 a, uint256 b) internal pure returns (uint256) {
        // Professional safeguard against underflow
        require(a >= b, "MathLib: Subtraction underflow");
        return a - b;
    }

    function multiply(uint256 a, uint256 b) internal pure returns (uint256) {
        return a * b;
    }
}


 // Calculator
 // Consumes the MathLib library for secure and modular calculations.
 
contract Calculator {
    // Attaches the library functions to the uint256 type
    using MathLib for uint256;

    function subtractNumbers(uint256 a, uint256 b) public pure returns (uint256) {
        // Can be called directly on the variable (a.sub(b)) or via the library (MathLib.sub(a, b))
        return a.sub(b); 
    }

    function multiplyNumbers(uint256 a, uint256 b) public pure returns (uint256) {
        return a.multiply(b);
    }
}