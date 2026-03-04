# MIPS Assembly Example Programs

## Overview
This repository contains MIPS assembly programs demonstrating basic to intermediate programming concepts. Each program illustrates topics such as functions, recursion, loops, conditional statements, array manipulation, memory access, and system calls for input/output.

These programs are designed for the **SPIM/MARS simulator** and follow standard MIPS conventions for register usage and stack management.

---

## Table of Contents
1. [Leaf Function Example](#leaf-function-example)
2. [Recursive Factorial](#recursive-factorial)
3. [Call by Reference Swap](#call-by-reference-swap)
4. [String Copy (strcpy)](#string-copy-strcpy)
5. [Function with Five Parameters](#function-with-five-parameters)
6. [Hello World](#hello-world)
7. [Simple Arithmetic in Registers](#simple-arithmetic-in-registers)
8. [Arithmetic Using Memory Variables](#arithmetic-using-memory-variables)
9. [Array Access and Arithmetic](#array-access-and-arithmetic)
10. [Conditional Statements](#conditional-statements)
11. [Loops](#loops)
12. [Switch Statement](#switch-statement)

---

## Leaf Function Example
- **File/Label:** `leaf_example`
- **Purpose:** Calculates `f = (g + h) - (i + j)` and returns the result.
- **Concepts:** Function calls, parameter passing (`$a0`–`$a3`), return value (`$v0`), stack usage.

---

## Recursive Factorial
- **File/Label:** `fact`
- **Purpose:** Computes factorial of `N` recursively.
- **Concepts:** Recursion, conditional branching (`slt`, `bne`), stack storage, system calls.

---

## Call by Reference Swap
- **File/Label:** `swap`
- **Purpose:** Swaps two integers using their memory addresses.
- **Concepts:** Call by reference, memory access (`lw`, `sw`), function call/return.

---

## String Copy (strcpy)
- **File/Label:** `strcpy`
- **Purpose:** Copies a null-terminated string from source to destination.
- **Concepts:** Byte-level memory access (`lb`, `sb`), array traversal, printing strings.

---

## Function with Five Parameters
- **File/Label:** `parm5leaf`
- **Purpose:** Demonstrates function calls with more than four parameters using the stack.
- **Concepts:** Parameter handling, stack usage for extra parameters, local variables, arithmetic.

---

## Hello World
- **Purpose:** Prints `"Hello World"`.
- **Concepts:** System call for printing a string.

---

## Simple Arithmetic in Registers
- **Purpose:** Computes `f = (g + h) - (i + j)` using registers only.
- **Concepts:** Register arithmetic, output using system calls.

---

## Arithmetic Using Memory Variables
- **Purpose:** Computes `f = (g + h) - (i + j)` using memory variables.
- **Concepts:** Loading/storing from memory, stack usage for temporaries.

---

## Array Access and Arithmetic
- **Purpose:** Demonstrates array arithmetic:
  - `g = h + A[8]`
  - `A[12] = h + A[8]`
  - `g = h + A[i]`
- **Concepts:** Array indexing, base + offset calculation, arithmetic with array elements.

---

## How to Run
- Load any program into SPIM or MARS simulator.
- Assemble and run the program.
- Observe outputs in the console.
- Modify registers or memory values to test different scenarios.


