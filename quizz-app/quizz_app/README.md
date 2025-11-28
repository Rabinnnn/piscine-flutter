# Quizz app
Quiz app is a fully functional, stateful mobile quiz application built with Flutter. It allows users to test their knowledge by selecting a category and answering a series of True or False questions. The application uses only standard Dart and Flutter packages.

## Features
- Diverse Categories: Users can select from five different quiz categories (e.g., History, Culture, Math, Geography, etc.).

- Comprehensive Quizzes: Each category features a minimum of 10 unique True or False questions.

- Intuitive Category Selection: The main screen displays categories in a grid list with appropriate names and images.

- Question View: Upon selection, the quiz starts, showing the category image, the current question, and "True" and "False" buttons.

- Instant Feedback: After answering, the app provides immediate visual feedback (e.g., changing button color) to indicate if the answer was correct or incorrect.

- Score Summary: At the end of the 10 questions, the user is presented with a Score View detailing the number of correct and incorrect answers.

- Easy Navigation: A button on the Score View allows the user to easily return to the Categories page to start a new quiz.

## Project Structure and Data Models
The app's data structure is built around two core models: Question and Category.

1. Models
The models are defined as follows:

- models/Question.dart

```bash
class Question {
  String question; // The text of the question
  bool answer;     // The correct answer (true or false)

  Question(this.question, this.answer);
}
```
- models/Category.dart

```bash
class Category {
  String name;           // Display name of the category (e.g., "History")
  String imageUrl;       // URL or local asset path for the category image
  List<Question> questions; // List of Question objects for this category

  Category(this.name, this.imageUrl, this.questions);
}
```
2. Views and Routing
The application utilizes simple routing between three main screens:

- Categories Page (Main Route): Displays the grid of available categories.

- Detailed View (Second Route): The core quiz interface, displaying the current question, image, and T/F buttons. This is a stateful widget to manage the current question index, score, and immediate feedback.

- Score View (Third Route): Displays the final results and a button to return to the Categories Page.

## Key Technical Implementations
State Management: The quiz logic (tracking the current question, updating the score, and managing user feedback) is handled using StatefulWidget logic within the DetailedView.

1. UI Components:

- The Categories Page uses a GridView.builder to display the categories efficiently.

- The quiz buttons and feedback mechanisms are implemented using standard Flutter widgets (ElevatedButton, Container, etc.).

- Navigation: The app uses Flutter's standard Navigator for routing between the main screens.

## Bonus Features (Planned Enhancements)
The following features are available for future implementation to enhance the user experience:

- Question-Specific Images: Display a unique, relevant image for each question to provide visual context.

- Question Timer: Implement a timer for each question. If the user fails to answer within the time limit, the quiz automatically moves to the next question.

- Difficulty Levels: Introduce a mechanism to select between Easy, Medium, and Hard difficulty levels, with corresponding question sets for each.

- Leaderboard: Create a persistent leaderboard to track and display the top scores among users.

- Question Shuffling: Implement logic to randomly shuffle the question order within a category for increased replayability.