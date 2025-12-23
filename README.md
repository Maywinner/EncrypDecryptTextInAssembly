# EncrypDecryptTextInAssembly
Text Encryption and Decryption Using 64-Bit Assembly Language
1. Introduction

This project implements a text encryption and decryption system using 64-bit x86 Assembly Language (NASM) on a Linux platform.
The program allows a user to choose between encrypting or decrypting text, enter a secret key, and process the text accordingly using a Caesar cipher algorithm.

The project demonstrates how low-level programs interact directly with the operating system without relying on high-level libraries.

2. Objectives of the Project

To understand assembly language programming

To learn how Linux system calls work internally

To implement a basic encryption/decryption algorithm

To compare low-level programming with high-level languages like C++

3. Tools and Technologies Used

Assembly Language (x86-64)

NASM Assembler

Linux Mint Operating System

Linux System Calls

read

write

exit

4. What This Project Does

The program performs the following operations:

Asks the user whether they want to encrypt or decrypt data

Takes a numeric key (1–9) from the user

Takes a text input

Applies:

Encryption if user selects Encrypt

Decryption if user selects Decrypt

Displays the processed output on the screen

Exits the program safely

5. Logic Used in the Project

The project uses a key-based Caesar Cipher.

Encryption Logic:

Each alphabetic character is shifted forward by the key value

Uppercase and lowercase letters are handled separately

Wrap-around logic is applied

z → a

Z → A

Non-alphabetic characters remain unchanged

Decryption Logic:

Each character is shifted backward using the same key

Wrap-around logic restores original characters

This ensures that encryption and decryption are reversible.

6. Memory Management

The program uses three assembly sections:

.data
Stores initialized data such as messages

.bss
Reserves memory for user input and buffers

.text
Contains the executable instructions

No dynamic memory allocation or external libraries are used.

7. Use of Registers

RAX → system call number and return value

RDI → file descriptor (stdin / stdout)

RSI → memory address

RDX → data length

RBX → buffer pointer

RCX → loop counter

R9B → encryption/decryption key

This shows direct interaction with the CPU.

8. What We Learned From This Project

How assembly programs start and execute

How Linux system calls work internally

How high-level constructs like:

loops

if-else conditions

input/output
are implemented at the machine level

How encryption logic works at a low-level

Importance of register management and memory handling

9. Advantages of This Project

No external libraries required

Direct OS interaction

Fast execution

Good understanding of low-level programming concepts

10. Limitations

Supports only single-digit keys (1–9)

Uses a simple Caesar cipher (not secure for real-world use)

Works only on Linux x86-64 systems

No error handling for invalid input

11. Future Improvements

This project can be enhanced by:

Supporting multi-digit keys (1–25)

Encrypting and decrypting files

Implementing stronger algorithms (XOR, AES)

Adding input validation

Masking key input

Porting to other architectures
