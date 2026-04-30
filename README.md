# Food Ordering App

Flutter frontend for a simple food ordering application.

The app displays dishes from a NestJS backend, shows dish images from the backend, supports category filtering, and allows users to add dishes to a shopping cart.

## Features

- View food menu
- Filter dishes by category
- Load dishes from backend API
- Load images from backend static files
- Add dishes to cart
- Remove dishes from cart
- Place order and clear cart

## Tech Stack

- Flutter
- Dart
- HTTP package
- NestJS backend API

## Backend Requirement

The NestJS backend must be running before starting the Flutter app.

Expected backend endpoints:

```text
GET http://localhost:3000/dishes
