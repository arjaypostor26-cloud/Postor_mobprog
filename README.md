
# Lab 3A: Profile Screen and Reusable Widgets – BarkadaUp

## Project Description

BarkadaUp is a simple social media application developed using Flutter. It allows users to view posts, interact with posts, check notifications, and view a customizable profile through a bottom navigation bar.

This project builds upon the previous Lab 2A application by adding a profile screen, reusable widgets, and additional image-handling features.

## Features and Enhancements

1. **Customizable Profile Screen**
   - Displays a cover photo and profile picture.
   - Shows the user's name, followers, and following.
   - Includes Follow and Message buttons.
   - Uses Posts, About, and Photos tabs.

2. **Profile Posts**
   - Reuses the PostCard widget from the NewsFeed.
   - Displays posts on the user's profile.
   - Maintains a consistent post design.

3. **About Tab**
   - Displays personal information.
   - Shows the user's school, location, biography, and interests.

4. **Photos Tab**
   - Uses GridView to display photos.
   - Organizes images in a grid layout.

5. **Image Support and Fallback**
   - Supports local asset images and network images.
   - Uses fallback content when an image is empty or cannot be loaded.
   - Applies image handling to the NewsFeed and Notifications screens.

6. **Reusable Widgets**
   - Uses PostCard for displaying posts.
   - Uses CustomInfo for displaying notifications.
   - Uses CustomButton for reusable buttons.

7. **Bottom Navigation**
   - Includes Home, Notifications, Friends, and Profile tabs.
   - Allows users to navigate between different screens.

## Notification Screen

The Notifications screen displays 20 different notifications using a dynamic list. Each notification shows the person's name, description, time, and profile image. It supports both local asset images and network images with fallback handling.

## Lab Discussion

### 1. What challenges did you encounter while completing the activity?

One challenge I encountered was implementing the profile screen and organizing its different sections. I also had difficulties handling local and network images, especially when an image could not be loaded or when an asset path was incorrect.

### 2. How did you solve these challenges?

I solved these challenges by organizing the code into reusable widgets and separate screen files. I used DefaultTabController to manage the profile tabs, GridView to display photos, and Image.asset and Image.network with error handling for images. I also checked and corrected the image paths in the project.

### 3. What did you learn from this activity?

I learned how to create a profile screen with multiple tabs, reuse widgets across different screens, and display photos using GridView. I also learned how to handle local and network images and provide fallback content when images are unavailable.

## Technologies Used

- Flutter
- Dart
- Visual Studio Code
- flutter_screenutil

## Developer

Arjay Postor

## Application Name

BarkadaUp
