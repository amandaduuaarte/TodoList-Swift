# SimpleTodo 📝

A clean, native iOS To-Do List application built to consolidate Swift and SwiftUI fundamentals. This project focuses on **MVVM architecture**, data persistence with **UserDefaults**, and polished UI/UX details like custom icons and launch screens.

## 📱 Features

* **Task Management:** Create, toggle, and delete tasks.
* **Persistence:** Your data is saved locally using `UserDefaults`.
* **Appearance:** Full support for System Dark and Light modes.
* **Custom Branding:** Includes a custom App Icon and a native Launch Screen.
* **Architecture:** Built using the **MVVM (Model-View-ViewModel)** pattern for better separation of concerns.

---

## 🎥 Demos

<table style="width: 100%;">
  <tr>
    <th style="text-align: center;">Light Mode</th>
    <th style="text-align: center;">Dark Mode</th>
  </tr>
  <tr>
    <td style="width: 50%;">
      <video src="https://github.com/user-attachments/assets/707b2f1a-c286-42ec-8cd2-a24d0d2a2cf3" controls muted loop autoplay style="width: 100%; border-radius: 10px;"></video>
    </td>
    <td style="width: 50%;">
      <video src="https://github.com/user-attachments/assets/181aa77d-1877-49b0-8169-60518ff7bf66" controls muted loop autoplay style="width: 100%; border-radius: 10px;"></video>
    </td>
  </tr>
</table>


---

## 🛠 Tech Stack & Concepts

* **Language:** Swift 5
* **Framework:** SwiftUI
* **Architecture:** MVVM
* **Storage:** `UserDefaults` & `JSONEncoder/Decoder`
* **UI Components:** `List`, `Sheet`, `ObservableObject`, `@Published`, and `SwiftUI Shapes`.

### What I learned:
* Implementing **MVVM** in a reactive environment using `ObservableObject`.
* Handling data persistence without complex databases (perfect for small datasets).
* Managing environment variables for Dark/Light mode support.
* Asset Catalog management (AppIcons and LaunchImages).

---

## 🚀 How to Run

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/amandaduuaarte/TodoList-Swift
    ```
2.  **Open in Xcode:**
    Navigate to the project folder and open `ToDoList.xcodeproj`.
3.  **Select a Simulator:**
    Choose any iPhone (e.g., iPhone 15 or 16).
4.  **Run:**
    Press `Cmd + R` to build and run the app.

---

## 📂 Project Structure

* **Models:** Data structures and logic.
* **ViewModels:** Business logic and UI state management.
* **Views:** SwiftUI interfaces.
* **Resources:** Assets, Colors, and LaunchScreen.

---

**Developed by [Your Name]** *React Native Developer exploring the Apple ecosystem.*
