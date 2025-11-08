# TODO: Add Search Bar and Local Email+Password Authentication

## Step 1: Update Dependencies
- [x] Add shared_preferences to pubspec.yaml for local storage.

## Step 2: Create Authentication Service
- [x] Create lib/auth_service.dart: Handle local user storage, signup, login, logout using shared_preferences.

## Step 3: Create Authentication Screens
- [x] Create lib/login_screen.dart: Screen for email/password login.
- [x] Create lib/signup_screen.dart: Screen for email/password signup.

## Step 4: Update Main App
- [x] Modify lib/main.dart: Check login state on startup, route to LoginScreen if not logged in, else HomeScreen.

## Step 5: Update HomeScreen
- [x] Add search bar (TextField) to HomeScreen for filtering entries by title/content.
- [x] Add logout button to app bar.

## Step 6: Followup
- [x] Run flutter pub get.
- [x] Test authentication flow.
- [x] Test search functionality.
