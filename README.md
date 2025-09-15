# E-Commerce Flutter App

A modern Flutter e-commerce application that integrates with the Fake Store API to display products organized by categories.

## Features

- **Product Display**: Browse products in a beautiful grid layout
- **Category Filtering**: Filter products by categories using horizontal scrollable chips
- **Search Functionality**: Search products by title
- **Product Details**: View detailed product information with images, prices, and ratings
- **Authentication**: Firebase authentication for user login/signup
- **Responsive Design**: Modern UI with green theme matching the design inspiration
- **Image Caching**: Efficient image loading with cached network images

## API Integration

The app integrates with the following Fake Store API endpoints:
- `https://fakestoreapi.com/products/categories` - Get all product categories
- `https://fakestoreapi.com/products` - Get all products
- `https://fakestoreapi.com/products/category/{category}` - Get products by category
- `https://fakestoreapi.com/products/{id}` - Get specific product by ID

## Project Structure

```
lib/
├── models/
│   └── product.dart              # Product and Rating model classes
├── services/
│   └── api_service.dart          # API service for HTTP requests
├── providers/
│   └── product_provider.dart     # State management with ChangeNotifier
├── screens/
│   ├── products_screen.dart      # Main products listing screen
│   └── product_details_screen.dart # Product details screen
├── widgets/
│   ├── product_card.dart         # Reusable product card widget
│   └── category_filter.dart      # Category filter widget
└── main.dart                     # App entry point with Firebase setup
```

## Dependencies

- `flutter`: Core Flutter framework
- `firebase_core`: Firebase core functionality
- `firebase_auth`: Firebase authentication
- `cloud_firestore`: Firebase Firestore database
- `http`: HTTP requests for API calls
- `cached_network_image`: Efficient image loading and caching
- `provider`: State management
- `cupertino_icons`: iOS-style icons

## Getting Started

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd demo_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase** (if using Firebase features)
   - Add your Firebase configuration files
   - Update `firebase_options.dart` with your project settings

4. **Run the app**
   ```bash
   flutter run
   ```

## Usage

### Authentication
- The app starts with a login/signup screen
- Users can create new accounts or sign in with existing credentials
- Firebase authentication handles user management

### Product Browsing
- After authentication, users see the main products screen
- Products are displayed in a 2-column grid layout
- Each product card shows:
  - Product image
  - Product title
  - Category
  - Price
  - Rating
  - "Add to Cart" button

### Category Filtering
- Horizontal scrollable category chips at the top
- "All" category shows all products
- Selecting a category filters products accordingly

### Search
- Search bar allows users to search products by title
- Real-time filtering as you type
- Clear button to reset search

### Product Details
- Tap any product card to view detailed information
- Detailed screen shows:
  - Large product image
  - Full product title
  - Category badge
  - Price and rating
  - Complete description
  - "Add to Cart" and "Buy Now" buttons

## Design Features

- **Green Theme**: Consistent green color scheme throughout the app
- **Modern UI**: Clean, card-based design with proper spacing
- **Responsive Layout**: Adapts to different screen sizes
- **Loading States**: Proper loading indicators and error handling
- **Image Caching**: Efficient image loading with placeholder and error states

## Future Enhancements

- Shopping cart functionality
- Wishlist feature
- User profile management
- Order tracking
- Payment integration
- Push notifications
- Offline support

## API Endpoints Used

1. **Categories**: `GET /products/categories`
   - Returns list of all product categories

2. **All Products**: `GET /products`
   - Returns all products with complete details

3. **Products by Category**: `GET /products/category/{category}`
   - Returns products filtered by specific category

4. **Single Product**: `GET /products/{id}`
   - Returns detailed information for a specific product

## Error Handling

The app includes comprehensive error handling:
- Network connectivity issues
- API response errors
- Image loading failures
- Authentication errors
- User-friendly error messages with retry options

## Performance Optimizations

- Image caching for better performance
- Efficient state management with Provider
- Lazy loading of product images
- Optimized grid layout for smooth scrolling

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License.
