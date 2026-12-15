# 🃏 Console Klondike Solitaire (C++)

A classic, interactive **Klondike Solitaire** game built entirely in C++ for the Windows Console. This project features mouse-driven gameplay, custom ASCII card rendering with color coding, dynamic cascading piles, and full adherence to standard Solitaire rules using Object-Oriented Programming (OOP) principles.

---

## ✨ Features

* **🖱️ Full Mouse Input Support:** Click directly on cards and piles inside the Windows terminal to draw, select, and move cards—no tedious coordinate typing required.
* **🎨 Custom Console Graphics:** Renders face-up, face-down, and stacked/cascading cards using Windows API console manipulation (`windows.h`), complete with suit symbols (`♥`, `♦`, `♠`, `♣`) and color formatting.
* **🏗️ Object-Oriented Architecture:** Cleanly separated into modular classes (`PlayingCard`, `Deck`, `PileOfCards`, `Solitaire`, and `ConsoleFunctions`).
* **📏 Automatic Window Sizing:** Automatically configures the Windows console buffer and window dimensions (`100x55`) on launch to prevent visual wrapping or clipping.
* **✅ Complete Rule Enforcement:** Supports all standard Klondike moves:
  * Stock $\rightarrow$ Waste (and recycling Waste back into Stock)
  * Waste $\rightarrow$ Foundation (Home) & Tableau (Playing Piles)
  * Tableau $\rightarrow$ Foundation (Home)
  * Tableau $\rightarrow$ Tableau (including moving multi-card face-up stacks)
  * Foundation (Home) $\rightarrow$ Tableau
  * Automatic win-state detection.

---

## 🛠️ Prerequisites & System Requirements

Because this project relies directly on the **Windows Console API** (`<windows.h>`) for cursor positioning, color attributes, and mouse event detection:

* **Operating System:** Windows 10 / Windows 11
* **Compiler:** Any modern C++ compiler supporting C++17 or later (e.g., **MSVC / Visual Studio**, **MinGW-w64 / g++**).
* **Terminal Note:** For the best mouse-clicking experience, run the compiled executable in the classic **Windows Console Host (`conhost.exe`)**. *(If using Windows Terminal, ensure "QuickEdit Mode" does not intercept your left clicks, or launch the `.exe` directly).*

---

## 🚀 How to Build & Run

### Option 1: Using Visual Studio (Recommended)
1. Create a new **Empty Project (C++)** in Visual Studio.
2. Add all `.h` and `.cpp` files to your project (`Source Files` and `Header Files`).
3. Ensure the C++ Language Standard is set to **ISO C++17** or higher (*Project Properties $\rightarrow$ C/C++ $\rightarrow$ Language*).
4. Build and run (`Ctrl + F5`).

### Option 2: Using g++ (MinGW) via Command Line
Open Command Prompt in the project directory and run:
```bash
g++ -std=c++17 tester.cpp Solitaire.cpp PileOfCards.cpp Deck.cpp PlayingCard.cpp ConsoleFunctions.cpp -o Solitaire.exe
Solitaire.exe
```

---

## 🎮 How to Play

1. **Layout Overview:**
   * **Top-Left:** **Stock Pile** (face-down deck) and **Waste Pile** (drawn cards).
   * **Top-Right:** **4 Foundation (Home) Piles** (build up by suit from Ace to King).
   * **Bottom:** **7 Tableau (Playing) Piles** (build down in alternating colors from King to Ace).

2. **Controls:**
   * **Draw a Card:** Left-click on the **Stock Pile** (top-left). When the Stock is empty, click it again to recycle the Waste pile.
   * **Move a Card or Stack:**
     1. **First Click:** Left-click the card you want to move (from the Waste pile, a Foundation pile, or any face-up card in a Tableau pile).
     2. **Second Click:** Left-click the destination pile (an empty slot, the top card of a Tableau pile, or a Foundation pile).
   * *Note: If you click outside a valid pile, an `"Invalid Move!"` prompt will appear at the top-left until you click a valid target.*

---

## 📂 Project Structure

```text
├── tester.cpp              # Entry point (main function) that initializes and runs the game
├── Solitaire.h / .cpp      # Core game loop, board setup, mouse hit-detection, and move validation
├── PileOfCards.h / .cpp    # Stack-based data structure managing card piles & cascading rendering
├── Deck.h / .cpp           # Standard 52-card deck generation and random card removal
├── PlayingCard.h / .cpp    # Card attributes (rank, suit, color, faceUp) and ASCII card rendering
├── ConsoleFunctions.h/.cpp # Wrapper around Win32 API for mouse events, cursor control, and colors
└── sizeManage.h            # Utility header to resize the console buffer and window dimensions
```

---

## 🧠 Architecture Highlights

* **Dynamic Stack Management (`PileOfCards`):** Implements deep copy constructors and assignment operators (`Rule of Three`) to safely manage dynamically allocated card arrays when transferring multi-card stacks between Tableau columns.
* **Coordinate-Based Hit Detection:** Translates raw mouse click coordinates (`COORD`) into specific pile indices and exact card depths within cascading columns (`(p.y - startPt.y) / 2`).
* **Smart Screen Refreshing:** Tracks the maximum column height across frames to cleanly erase leftover characters when stacks shrink without flickering the entire console screen.

---

## 👤 Author

* **Student ID:** `BCSF25M_521`