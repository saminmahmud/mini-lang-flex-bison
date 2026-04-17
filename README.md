# MiniPy Language (Flex & Bison)

## 📌 Overview

MiniPy is a simple Python-like programming language built using Flex and Bison.
It is designed as a basic interpreter that can evaluate expressions, store variables, and execute conditional logic.

The goal of this project is to demonstrate how a programming language works internally using lexical analysis (Flex) and parsing (Bison).

---

## 🚀 Features

* Variable assignment (e.g., `a = 10`)
* Integer and Floating-point support
* Arithmetic operations: `+`, `-`, `*`, `/`
* Print function for numbers and strings
* Conditional statements (`if-else`)
* Block execution using `{ }`
* Simple calculator capability

---

## 🧠 Language Syntax

### 🔹 Variable Assignment

```
a = 10
b = 5.5
```

### 🔹 Arithmetic Operations

```
c = a + b
d = a * b
```

### 🔹 Print Statements

```
print(c)
print("Hello World")
```

### 🔹 Conditional Statements

```
if c > 10:
{
    print("Greater")
}
else:
{
    print("Smaller")
}
```

---

## 📂 Example Input (input.txt)

```
a = 10.5
b = 2

c = a + b
print(c)

if c > 10:
{
    print("Greater than 10")
}
else:
{
    print("Less or equal to 10")
}
```

---

## ⚙️ How It Works

### 🔸 Lexical Analysis (Flex)

* Identifies tokens like numbers, identifiers, keywords, operators
* Converts input text into tokens for the parser

### 🔸 Syntax Analysis (Bison)

* Parses tokens based on grammar rules
* Executes actions like calculation, variable storage, and condition checking

---

## ▶️ How to Run

### Step 1

```
flex lexer.l
```

### Step 2

```
bison -d parser.y
```

### Step 3

```
gcc lex.yy.c parser.tab.c -o minipy
```

### Step 4 (Linux/Mac)

```
./minipy < input.txt
```

### Step 4 (Windows)

```
minipy < input.txt
```

### Alternatively, run file directly without input redirection:

```
./run.bat (Linux/Mac)
run.bat (Windows)
```

---

## 🛠️ Technologies Used

* Flex (Lexical Analyzer)
* Bison (Parser Generator)
* C Programming Language

---

## 🎯 Conclusion

This project demonstrates how a simple programming language can be built using Flex and Bison.
It provides a clear understanding of compiler design concepts like tokenization, parsing, and interpretation.

MiniPy can be extended further by adding loops, functions, and advanced data types.
