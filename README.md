# E-Shop: Flutter E-Commerce App

A Flutter shopping app with authentication, product browsing, cart and
checkout, built on a REST API with JSON parsing.

[▶ Watch the demo video](https://youtu.be/K8S6xJVQtMc)

## Features

- **Authentication**: login with token stored locally
- **Home**: auto-play banner slider, categories, popular and new products
- **Browse**: all products with search, sort by price, and category filter
- **Product details**
- **Favorites**: save and view favorite products
- **Cart**: add, remove, change quantity, live total
- **Checkout**: form validation, payment method selection, order summary
- **Orders**: order history and order success page
- **Notifications**: in-app notifications with unread badge
- **Error handling**: loading states and retry on network failure

## Tech Stack

- Flutter and Dart
- REST API with `http`
- JSON parsing with `fromJson` models
- Local storage with `shared_preferences`
- State updates with `ListenableBuilder` / `ChangeNotifier` services

## API

Data comes from [DummyJSON](https://dummyjson.com). Orders and payments are
simulated and not sent to a real backend.

## Screenshots

<p align="center">
  <img src="assets/screenshots/login.png" width="200" />
  <img src="assets/screenshots/home.png" width="200" />
  <img src="assets/screenshots/product.png" width="200" />
  <img src="assets/screenshots/product_detail.png" width="200" />
</p>
<p align="center">
  <img src="assets/screenshots/cart.png" width="200" />
  <img src="assets/screenshots/checkout.png" width="200" />
  <img src="assets/screenshots/favorite.png" width="200" />
  <img src="assets/screenshots/profile.png" width="200" />
</p>

## Getting Started

**Prerequisites:** Flutter SDK installed ([guide](https://docs.flutter.dev/get-started/install)).

```bash
git clone https://github.com/thimsitha2005-hash/e-commerce-shop-app.git
cd e-commerce-shop-app
flutter pub get
flutter run
```

**Test account**

- Username: `emilys`
- Password: `emilyspass`

## Download

Android APK: see the [Releases](https://github.com/thimsitha2005-hash/e-commerce-shop-app/releases) page.

## Project Structure

```
lib/
  config/     app configuration and preferences
  model/      data models (Product, Category, Order, app notification)
  routes/     named route definitions
  services/   API, auth, cart, order, notification services, favorite services, payment service, product services
  views/      screens
  widgets/    reusable widgets (banner slider, product items, product search delegate, search sort bar, favorite button)
  main.dart   app entry point
```

## Possible Improvements

- Real backend for orders and payments
- State management with Provider or Riverpod
- Unit and widget tests
- Dark theme

## Author

Your Name · [GitHub](https://github.com/thimsitha2005-hash)