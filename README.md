Flutter Random Color & Font Size Changer 🎨
A simple and fun Flutter application that demonstrates the use of StatefulWidget and setState() to
dynamically change UI elements. With a single button press, the app randomly changes the color of a
container, its associated AppBar, and the font size of a descriptive text.

🌟 Features
Dynamic Color Change: Tap the button to generate a random color for the central container and the
AppBar.

Random Font Size: The font size of the text label updates to a new random value with each tap.

Real-time UI Updates: Utilizes setState() to instantly reflect changes in the UI.

Clean & Simple UI: A minimalist layout focused on demonstrating the core functionality.

📸 Screenshot
Here's a glimpse of the app in action. The color and font size will be different every time you
press the button!

🚀 Getting Started
To get a local copy up and running, follow these simple steps.

Prerequisites
Flutter SDK: Installation Guide

A code editor like VS Code or Android Studio.

Installation
Clone the repo

Bash

git clone https://github.com/tausifkhan89/RandomColors.git
Navigate to the project directory

Bash

cd RandomColors
Install dependencies

Bash

flutter pub get
Run the app

Bash

flutter run
⚙️ Code Overview
The entire logic is contained within the home_screen.dart file.

HomeScreen: A StatefulWidget because the UI elements (color and font size) need to change based on
user interaction.

_HomeScreenState: The state class for HomeScreen.

_boxColor: A Color variable that holds the current color of the box and AppBar. Initialized to
Colors.blue.

_fontSize: A double variable that stores the current font size. Initialized to 20.0.

build() method:

Constructs the UI using a Scaffold.

The AppBar's backgroundColor is bound to the _boxColor variable.

The body contains a Column with:

A Container displaying the text Font size is: $_fontSize, styled with the _fontSize variable.

The main Container whose color is also bound to _boxColor.

An ElevatedButton that triggers the changeColor() method when pressed.

changeColor() method:

This is the core function where the magic happens!

It's wrapped in a setState() call, which tells Flutter to rebuild the widget and reflect the new
state.

It uses Random().nextInt() to generate random integer values for:

A new font size between 20 and 49.

RGB color channels (0-255).

A new Color is created using Color.fromARGB() and assigned to _boxColor.