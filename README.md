# Flutter Random Color & Font Size Changer 🎨

A simple and fun Flutter application that demonstrates the use of `StatefulWidget` and `setState()` to dynamically change UI elements. With a single button press, the app randomly changes the color of a container, its associated `AppBar`, and the font size of a descriptive text.

## 🌟 Features

-   **Dynamic Color Change**: Tap the button to generate a random color for the central container and the `AppBar`.
-   **Random Font Size**: The font size of the text label updates to a new random value with each tap.
-   **Real-time UI Updates**: Utilizes `setState()` to instantly reflect changes in the UI.
-   **Clean & Simple UI**: A minimalist layout focused on demonstrating the core functionality.

## 📸 Demo

A quick look at the app in action.

![Screenshot]
<img width="341" height="418" alt="image" src="https://github.com/user-attachments/assets/52c9cd5d-4c5d-4229-b67a-ecfbd029b956" />



## 🚀 Getting Started

To get a local copy up and running, follow these simple steps.

### Prerequisites

You need to have the Flutter SDK installed on your machine. For help, check the official [Flutter installation guide](https://flutter.dev/docs/get-started/install).

### Installation & Run

1.  **Clone the repo**
    ```sh
    git clone https://github.com/tausifkhan89/RandomColors.git
    ```
2.  **Navigate to the project directory**
    ```sh
    cd RandomColors
    ```
3.  **Install dependencies**
    ```sh
    flutter pub get
    ```
4.  **Run the app**
    ```sh
    flutter run
    ```

## ⚙️ Code Explained

The entire logic is contained within the `lib/home_screen.dart` file.

-   **`HomeScreen`**: A `StatefulWidget` is used because the UI needs to be rebuilt when the color and font size change.

-   **`_HomeScreenState`**: The state class for `HomeScreen`.
    -   `_boxColor`: A `Color` variable that holds the current color of the box and `AppBar`. It is initialized to `Colors.blue`.
    -   `_fontSize`: A `double` variable that stores the current font size. It is initialized to `20.0`.

-   **`build()` method**:
    -   Constructs the UI using a `Scaffold`.
    -   The `AppBar`'s `backgroundColor` is bound to the `_boxColor` variable.
    -   The `body` contains a `Column` with:
        -   A `Container` to display the current font size, styled with the `_fontSize` variable.
        -   The main colored `Container`.
        -   An `ElevatedButton` that triggers the `changeColor()` method when pressed.

-   **`changeColor()` method**:
    -   This is the core function where the state change happens.
    -   It is wrapped in a `setState()` call, which notifies Flutter that the state has changed and the UI should be rebuilt.
    -   It uses `Random().nextInt()` to generate random integer values for:
        -   A new font size between 20 and 49 (`Random().nextInt(30) + 20`).
        -   The red, green, and blue channels for the new color (0-255).
    -   A new `Color` is created using `Color.fromARGB()` and assigned to `_boxColor`, and the new font size is assigned to `_fontSize`.
