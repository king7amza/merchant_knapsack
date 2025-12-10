# 🧮 Merchant Knapsack - Flutter + C++ (FFI)

A high-performance Flutter mobile application that solves the **Fractional Knapsack Problem** using native **C++** through **FFI (Foreign Function Interface)**.

This project demonstrates how Flutter can integrate with native C++ code to perform heavy calculations efficiently, making it ideal for performance-critical mobile applications.

---

## 🚀 Features

- Native C++ performance using Flutter FFI
- Solves the Fractional Knapsack optimization problem
- Dynamic supplier allocation
- Budget optimization logic
- Clean Flutter UI
- Cross-platform (Android)

---

## 🛠 Tech Stack

- **Flutter (Dart)**
- **C++**
- **Dart FFI**
- **CMake**
- **Android NDK**

---

## 📦 How It Works

The app sends supplier data (quantity and price) from Flutter to C++ using FFI.  
The C++ engine calculates the optimal way to spend the budget using the **Fractional Knapsack algorithm**, then returns the result back to Flutter with native speed.

---

## 🧠 Algorithm Used

**Fractional Knapsack Algorithm (Greedy Approach)**  
- Sort suppliers by value/price ratio  
- Take full items when possible  
- Take fractional parts when needed  

---

## ▶️ How to Run

```bash
flutter pub get
flutter run
