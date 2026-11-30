# Lex and Yacc (Flex and Bison) Programs

This repository contains standard compiler design laboratory programs implemented using **Lex (Flex)** and **Yacc (Bison)**. Each program is organized into its own folder with source code, sample input files, and a dedicated `explanation.txt` detailing code logic and execution instructions.

---

## 📁 Repository Structure

```
lex-yacc-programs/
│
├── README.md
│
├── 1_count_chars_words_lines/
│   ├── count.l               # Lex specification for character/word/line/sentence counting
│   ├── sample.txt            # Sample test input
│   └── explanation.txt       # Detailed breakdown and execution guide
│
├── 2_recognize_verbs/
│   ├── verbs.l               # Lex specification using array lookup to identify verbs
│   ├── sample.txt            # Sample test sentences
│   └── explanation.txt       # Detailed breakdown and execution guide
│
├── 3_parts_of_speech/
│   ├── pos.l                 # Lex specification for multiple parts of speech
│   ├── sample.txt            # Sample test text
│   └── explanation.txt       # Detailed breakdown and execution guide
│
├── 4_simple_calculator/
│   ├── calc.l                # Lexer for arithmetic tokens
│   ├── calc.y                # Yacc parser evaluating arithmetic expressions
│   ├── test_input.txt        # Sample arithmetic test expressions
│   └── explanation.txt       # Detailed breakdown and execution guide
│
└── 5_count_multiple_files/
    ├── count.l               # Lexer returning token categories (w, c, space, newline)
    ├── count.y               # Yacc parser counting across multiple files
    ├── file1.txt             # Sample test file 1
    ├── file2.txt             # Sample test file 2
    ├── file3.txt             # Sample test file 3
    └── explanation.txt       # Detailed breakdown and execution guide
```

---

## 🛠️ Prerequisites & Installation

To compile and run these programs, install **Flex**, **Bison**, and **GCC**.

### Linux / Ubuntu / WSL:
```bash
sudo apt update
sudo apt install flex bison build-essential -y
```

### macOS (using Homebrew):
```bash
brew install flex bison
```

### Windows:
- Install **WinFlexBison** or use **MSYS2** / **MinGW**:
  - Download from: [https://github.com/lexxmark/winflexbison](https://github.com/lexxmark/winflexbison)
  - Alternatively, run inside **WSL (Windows Subsystem for Linux)**.

---

## 🚀 Quick Execution Guide

### 1. Count Characters, Words, Lines, and Sentences
```bash
cd 1_count_chars_words_lines
flex count.l
gcc lex.yy.c -o count
./count
```

### 2. Recognize Verbs in a Sentence
```bash
cd ../2_recognize_verbs
flex verbs.l
gcc lex.yy.c -o verbs
./verbs
```

### 3. Recognize Multiple Parts of Speech
```bash
cd ../3_parts_of_speech
flex pos.l
gcc lex.yy.c -o pos
./pos
```

### 4. Simple Calculator (Lex & Yacc)
```bash
cd ../4_simple_calculator
bison -d calc.y
flex calc.l
gcc calc.tab.c lex.yy.c -o calc
./calc
```

### 5. Count Characters, Words, and Lines across Multiple Files (Lex & Yacc)
```bash
cd ../5_count_multiple_files
yacc -d count.y
lex count.l
gcc y.tab.c lex.yy.c -o count
./count file1.txt file2.txt file3.txt
```

---

## 📝 Program Explanations

Each directory contains an `explanation.txt` file covering:
1. Problem statement.
2. Structure of the Lex / Yacc file (Definitions, Regular Expressions, Actions, Subroutines).
3. Step-by-step compilation commands for Linux, macOS, and Windows.
4. Expected outputs and test execution traces.
