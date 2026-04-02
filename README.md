# Solidity OOP & Modularity - Day 3

This repository demonstrates the use of core Object-Oriented paradigms and code modularity in Solidity through Inheritance and Libraries.

## Task 1: Inheritance (`virtual` & `override`)

Demonstrates polymorphism using a base `Animal` contract.

- **`Animal`**: Contains a `virtual` function `speak()`, allowing child contracts to change its behavior.
- **`Dog` & `Cat`**: Inherit from `Animal` using the `is` keyword and `override` the `speak()` function to return specific strings ("Bark" and "Meow").

## Task 2: Libraries (`library` & `using for`)

Demonstrates how to decouple reusable logic from contract state using standard utility libraries.

- **`MathLib`**: A stateless library containing `internal` functions for safe subtraction (with underflow protection) and multiplication.
- **`Calculator`**: Implements the `using MathLib for uint256` directive, allowing native `uint256` variables to access library functions as extending methods.

## Technology Stack

- **Language:** Solidity ^0.8.20
- **Concepts:** Inheritance, Polymorphism, Libraries, Safe Math
