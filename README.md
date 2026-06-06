# 16-Bit x86 Assembly Banking Management System (COAL Project)

## 👥 Developed By: Ayesha Shabbir


## 📌 Project Overview
This project is a hybrid, low-level **Banking Management System** engineered natively in **16-bit x86 Assembly Language (8086 Real Mode)**. 

To overcome modern OS hardware terminal abstractions and default keyboard focus/key-buffer locks (such as Windows 10 Console QuickEdit Mode limitations) during live execution, **Group 2** designed a hybrid bridge architecture. We wrapped the core execution logic inside a **Node.js process-streaming runtime environment**, enabling web-based standard inputs (`stdin`) and outputs (`stdout`) to communicate seamlessly with machine-level registers.

---

## ⚙️ Core Assembly Concepts Implemented

* **Hardware Register Allocation:** Direct manipulation of general-purpose and index registers (`AX`, `BX`, `CX`, `DX`) for executing real-time financial mathematical calculations.
* **Stack Memory Control & State Preservation:** Implementation of strict `PUSH` and `POP` sequences within subroutines to protect parent register states and prevent runtime data corruption.
* **CPU Flag-Based Bounds Checking (Security Validation):** Real-time account balance underflow prevention using the `CMP` (Compare) instruction to evaluate the CPU Status Flags, safely routing execution via conditional jumps (`JL` / `JGE`).
* **Manual Input/Output Encoding:** Low-level algorithmic loops designed to parse raw ASCII keyboard character strings (e.g., character `'5'` = `53` Decimal) into raw binary integers for accurate arithmetic operations.

---

## 🛠️ Tech Stack & Architecture

* **Core Execution Engine:** 16-bit x86 Assembly Language (Compiled via TASM / Simulated via jsdos environment).
* **Asynchronous Process Bridge:** Node.js Runtime Environment (Handling continuous pipeline data streams).
* **User Interface Wrapper:** Modern HTML5, CSS3, and JavaScript Dashboard.

---

## 🚀 Key Advantages of Our Hybrid Approach
1. **Bypasses Terminal Focus Drops:** Resolves the common emulator input freeze bug on modern operating systems.
2. **Abstracts Low-Level Complexity:** Hides raw memory segment mapping from the end-user while maintaining absolute back-end memory control.
3. **Implements Modern System Design:** Demonstrates how Legacy Assembly Frameworks can be migrated and bridged with full-stack web architectures.
