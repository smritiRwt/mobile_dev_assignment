class AppConstants {
  // App Information
  static const String appName = 'E-commerce App';
  static const String appVersion = '1.0.0';
  
  // API Configuration
  static const String apiBaseUrl = 'https://fakestoreapi.com';
  static const int apiTimeout = 30000; // 30 seconds
  
  // API Endpoints
  static const String productsEndpoint = '/products';
  static const String categoriesEndpoint = '/products/categories';
  static const String productEndpoint = '/products';
  
  // Screen Names
  static const String productListScreen = 'Products';
  static const String productDetailScreen = 'Product Details';
  static const String cartScreen = 'Shopping Cart';
  static const String homeScreen = 'Home';
  
  // Navigation
  static const int productsTabIndex = 0;
  static const int cartTabIndex = 1;
  
  // Grid Configuration
  static const int gridCrossAxisCount = 2;
  static const double gridAspectRatio = 0.75;
  static const double gridCrossAxisSpacing = 8.0;
  static const double gridMainAxisSpacing = 8.0;
  
  // Dimensions
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingExtraLarge = 32.0;
  
  static const double marginSmall = 4.0;
  static const double marginMedium = 8.0;
  static const double marginLarge = 16.0;
  static const double marginExtraLarge = 24.0;
  
  static const double borderRadiusSmall = 4.0;
  static const double borderRadiusMedium = 8.0;
  static const double borderRadiusLarge = 12.0;
  static const double borderRadiusExtraLarge = 16.0;
  
  static const double elevationSmall = 2.0;
  static const double elevationMedium = 4.0;
  static const double elevationLarge = 8.0;
  
  // Icon Sizes
  static const double iconSizeSmall = 16.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;
  static const double iconSizeExtraLarge = 48.0;
  
  // Font Sizes
  static const double fontSizeExtraSmall = 10.0;
  static const double fontSizeSmall = 12.0;
  static const double fontSizeMedium = 14.0;
  static const double fontSizeLarge = 16.0;
  static const double fontSizeExtraLarge = 18.0;
  static const double fontSizeTitle = 20.0;
  static const double fontSizeHeading = 24.0;
  
  // Animation Durations
  static const Duration animationDurationShort = Duration(milliseconds: 150);
  static const Duration animationDurationMedium = Duration(milliseconds: 300);
  static const Duration animationDurationLong = Duration(milliseconds: 500);
  
  static const Duration snackBarDuration = Duration(seconds: 2);
  static const Duration snackBarDurationShort = Duration(seconds: 1);
  static const Duration snackBarDurationLong = Duration(seconds: 3);
  
  // Debounce Times
  static const Duration searchDebounceTime = Duration(milliseconds: 300);
  static const Duration apiRetryDelay = Duration(seconds: 1);
  
  // Image Configuration
  static const double productImageHeight = 300.0;
  static const double cartItemImageSize = 80.0;
  static const double placeholderIconSize = 50.0;
  
  // Cart Configuration
  static const int minQuantity = 1;
  static const int maxQuantity = 99;
  static const int defaultQuantity = 1;
  
  // Text Constraints
  static const int productTitleMaxLines = 2;
  static const int productCategoryMaxLines = 1;
  static const int productDescriptionMaxLines = 5;
  static const int cartItemTitleMaxLines = 2;
  
  // Product Categories
  static const List<String> productCategories = [
    'All',
    'electronics',
    'jewelery',
    "men's clothing",
    "women's clothing",
  ];
  
  // Error Messages
  static const String networkErrorMessage = 'Network error. Please check your internet connection.';
  static const String serverErrorMessage = 'Server error. Please try again later.';
  static const String genericErrorMessage = 'An error occurred. Please try again.';
  static const String noProductsMessage = 'No products found';
  static const String emptyCartMessage = 'Your cart is empty';
  static const String emptyCartSubMessage = 'Add some products to get started';
  
  // Success Messages
  static const String addedToCartMessage = 'Added to cart!';
  static const String productInCartMessage = 'Product already in cart';
  static const String orderPlacedMessage = 'Order placed successfully! (Demo)';
  static const String removedFromCartMessage = 'Removed from cart';
  
  // Search Hints
  static const String searchHint = 'Search products...';
  static const String categoryFilterHint = 'Filter by category';
  
  // Button Labels
  static const String addToCartButton = 'Add to Cart';
  static const String checkoutButton = 'Checkout';
  static const String confirmButton = 'Confirm';
  static const String cancelButton = 'Cancel';
  static const String retryButton = 'Retry';
  static const String removeButton = 'Remove';
  static const String updateButton = 'Update';
  static const String clearCartButton = 'Clear Cart';
  
  // Labels
  static const String priceLabel = 'Price';
  static const String quantityLabel = 'Quantity';
  static const String totalLabel = 'Total';
  static const String subtotalLabel = 'Subtotal';
  static const String totalAmountLabel = 'Total Amount';
  static const String descriptionLabel = 'Description';
  static const String categoryLabel = 'Category';
  static const String ratingLabel = 'Rating';
  static const String reviewsLabel = 'reviews';
  static const String inCartLabel = 'In Cart';
  
  // Currency
  static const String currencySymbol = '\$';
  static const int decimalPlaces = 2;
  
  // Validation
  static const int minSearchLength = 2;
  static const double minPriceValue = 0.0;
  static const double maxPriceValue = 999999.99;
  
  // Cache Configuration
  static const Duration cacheExpiration = Duration(hours: 1);
  static const int maxCacheSize = 100;
  
  // Pagination (if needed in future)
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Deep Linking (if needed in future)
  static const String productDetailRoute = '/product';
  static const String cartRoute = '/cart';
  static const String homeRoute = '/home';
  
  // Analytics Events (if needed in future)
  static const String eventProductView = 'product_view';
  static const String eventAddToCart = 'add_to_cart';
  static const String eventRemoveFromCart = 'remove_from_cart';
  static const String eventCheckout = 'checkout';
  static const String eventSearch = 'search';
  static const String eventFilter = 'filter';
  
  // Shared Preferences Keys (if needed in future)
  static const String prefThemeKey = 'app_theme';
  static const String prefLanguageKey = 'app_language';
  static const String prefFirstLaunchKey = 'first_launch';
  static const String prefCartKey = 'cart_data';
  static const String prefFavoritesKey = 'favorites_data';
  
  // Development
  static const bool enableDebugLogs = true;
  static const bool enableAnalytics = false; // Set to true in production
  
  // Performance
  static const int imageCacheSize = 100;
  static const Duration imageCacheDuration = Duration(days: 7);
}
