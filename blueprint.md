# Application Blueprint

## Overview

This document outlines the project's style, design, features, and the plan for the current requested changes. This application will be a Flutter-based chat client that interacts with a local Ollama AI model, featuring a futuristic user interface.

## Project Outline

### Style and Design
*   **Aesthetics:** A modern, futuristic design inspired by sci-fi interfaces.
*   **Theme:** A dark theme will be the primary focus, using a palette of dark blues, blacks, and vibrant, neon-like accent colors (such as cyan or electric purple) to create a high-contrast, tech-focused look.
*   **Typography:** The `google_fonts` package will be used to implement a clean, technical-style font like 'Orbitron' or 'Exo 2' to enhance the futuristic feel.
*   **UI Components:**
    *   **Chat Bubbles:** Custom-styled chat bubbles with sharp angles, subtle gradients, or a slight glow effect to distinguish them from standard messaging apps.
    *   **Navigation:** A sleek `BottomNavigationBar` with custom icons to switch between the Chat and Settings screens.
    *   **Input Fields:** A styled text input field that matches the overall theme.
*   **Icons:** Use of modern, minimalist icons.

### Features
*   **Chat Interface:** A real-time chat screen where users can send and receive messages from the AI model.
*   **Model Selection:** A settings screen allowing the user to select which Ollama model to use (initially supporting 'gemma3:1b').
*   **API Integration:** The app will communicate with the local Ollama API endpoint (`http://localhost:11434/api/chat`).
*   **State Management:** The `provider` package will be used to manage the application's state, including the chat history and user settings.

## Current Plan

**Request:** Build a Flutter application for a user to chat with a local Ollama model. The app needs a chat screen and a settings screen for model selection, all wrapped in a futuristic design.

**Steps:**

1.  **Add Dependencies:** Add `http` (for API calls), `provider` (for state management), and `google_fonts` (for custom fonts) to `pubspec.yaml`.
2.  **Establish Project Structure:**
    *   Create a `screens` folder for `chat_screen.dart` and `settings_screen.dart`.
    *   Create a `providers` folder for `chat_provider.dart` and `settings_provider.dart`.
    *   Create a `services` folder for `ollama_service.dart`.
    *   Create a `models` folder for `chat_message.dart`.
3.  **Implement State Management:**
    *   Set up `SettingsProvider` to manage the selected model.
    *   Set up `ChatProvider` to manage the list of messages and the interaction with `OllamaService`.
4.  **Develop API Service:**
    *   Create the `OllamaService` to handle POST requests to the Ollama endpoint. It will manage the request/response structure.
5.  **Build the UI:**
    *   **`main.dart`:** Configure `MultiProvider`, set up the main app structure with a `BottomNavigationBar`, and implement the futuristic dark theme.
    *   **`settings_screen.dart`:** Design the settings page with a dropdown for model selection.
    *   **`chat_screen.dart`:** Build the WhatsApp-like chat interface with the futuristic design, including custom message bubbles and the text input area.
6.  **Integrate and Test:** Connect the UI with the providers and the API service. Ensure messages are sent and received correctly and that the UI updates accordingly. Address potential CORS issues for web if they arise.

