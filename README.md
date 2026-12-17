# NextGenBiz E-Commerce App

A Flutter-based e-commerce application developed as part of the Flutter Developer Practical Interview Task.

The application allows users to browse products, search and filter products by category, view product details, manage
their shopping cart, place orders, and view order history.

## Features

### Authentication

- Login using API authentication.
- Form validation for login fields.
- Registration screen with user feedback.
- Persistent login session using SharedPreferences.

### Home & Products

- Fetch products from FakeStoreAPI.
- Display products in a responsive layout.
- Search products by name.
- Filter products by category.
- View detailed product information.
- Display product images, descriptions and prices.

### Shopping Cart

- Add products to cart.
- Increase or decrease product quantities.
- Remove products from cart.
- Calculate subtotal and total amount.
- Persist cart items locally.

### Checkout

- Enter delivery information.
- Validate checkout form fields.
- Review order details.
- Place orders.
- Display order confirmation and order ID.

### Order History

- View previously placed orders.
- Display order details and delivery information.
- Store order history locally.

### Bottom Navigation

- Home
- Cart
- Orders

## Technology Stack

| Technology           | Purpose                        |
|----------------------|--------------------------------|
| Flutter              | Cross-platform UI development  |
| Dart                 | Programming language           |
| Cubit / Flutter Bloc | State management               |
| Dio                  | API integration                |
| FakeStoreAPI         | Product and authentication API |
| SharedPreferences    | Local data storage             |
| Equatable            | State comparison               |
| Cached Network Image | Product image loading          |

## API Integration

The application uses FakeStoreAPI.

**Base URL:** https://fakestoreapi.com

| Endpoint                        | Purpose                  |
|---------------------------------|--------------------------|
| `/auth/login`                   | User authentication      |
| `/products`                     | Fetch all products       |
| `/products/categories`          | Fetch product categories |
| `/products/{id}`                | Fetch product details    |
| `/products/category/{category}` | Fetch category products  |

**Note:** FakeStoreAPI does not provide a real user registration endpoint. The registration screen currently provides a
demonstration success message; it does not create a new account.

Checkout and order history are handled locally in the application rather than through a backend order API.

## Project Structure

```text
lib/
├── main.dart
├── app/
│   ├── app.dart
│   └── app_routes.dart
├── core/
│   ├── api/
│   │   ├── api_endpoints.dart
│   │   └── dio_client.dart
│   ├── storage/
│   │   └── preference_service.dart
│   ├── utils/
│   │   ├── app_colors.dart
│   │   ├── app_strings.dart
│   │   └── validators.dart
│   └── widgets/
│       ├── common_button.dart
│       ├── common_textfield.dart
│       ├── common_loader.dart
│       └── common_appbar.dart
├── models/
├── services/
├── features/
│   ├── auth/
│   ├── home/
│   ├── product_details/
│   ├── cart/
│   ├── checkout/
│   └── orders/
└── shared/
    ├── bottom_navigation.dart
    └── bottom_navigation_screen.dart
```

## Installation & Setup

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or VS Code
- Android Emulator or Physical Device
- Internet connection

### 1. Clone the repository

```bash
git clone <repository-url>
```

### 2. Navigate to the project

```bash
cd ecommerce_practical
```

### 3. Install dependencies

```bash
flutter pub get
```

### 4. Run the application

```bash
flutter run
```

## State Management

The application uses Cubit from Flutter Bloc for managing application state.

Separate Cubits are used for:

- Authentication
- Product listing
- Shopping cart
- Checkout
- Order management

This keeps the UI and business logic organized and maintainable.

## Local Storage

SharedPreferences is used for:

- Authentication session
- Shopping cart data
- Order history
- Checkout information

## Error Handling

The application handles:

- API loading states
- API errors
- Empty product lists
- Empty shopping cart
- Form validation errors
- Product image loading failures

## Future Improvements

- Implement real user registration.
- Add payment gateway integration.
- Connect checkout and order history to a backend.
- Add automated unit and widget tests.
- Improve offline product caching.

## Author

**Jinal Lathiya**

Flutter Developer

---

**Project:** NextGenBiz E-Commerce Practical Task  
**Platform:** Flutter (Android & iOS)
