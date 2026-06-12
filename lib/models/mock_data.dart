import 'product.dart';


// Local mock data — no API or database needed
const List<Product> mockProducts = [
  Product(
    id: '1',
    name: 'iPhone 15 Pro',
    description: 'Apple iPhone 15 Pro with A17 Pro chip, titanium design, and a 48MP triple-camera system.',
    price: 999.99,
    imageUrl: 'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/iphone-15-pro-finish-select-202309-6-1inch-bluetitanium?wid=640&hei=528&fmt=p-jpg',
    category: 'Electronics',
  ),
  Product(
    id: '2',
    name: 'MacBook Pro 14"',
    description: 'Apple MacBook Pro with M3 Pro chip, Liquid Retina XDR display, and up to 18 hours battery.',
    price: 1999.99,
    imageUrl: 'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/mbp14-spacegray-select-202310?wid=640&hei=528&fmt=jpeg',
    category: 'Electronics',
  ),
  Product(
    id: '3',
    name: 'AirPods Pro',
    description: 'Active Noise Cancellation, Transparency mode, and immersive Spatial Audio.',
    price: 249.99,
    imageUrl: 'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/MQD83?wid=640&hei=528&fmt=jpeg',
    category: 'Electronics',
  ),
  Product(
    id: '4',
    name: 'Samsung 4K TV 55"',
    description: 'Crystal UHD 4K Smart TV with HDR, built-in Alexa, and a sleek bezel-less design.',
    price: 649.99,
    imageUrl: 'https://images.samsung.com/is/image/samsung/p6pim/levant/ua55cu8000uxzn/gallery/levant-crystal-uhd-cu8000-ua55cu8000uxzn-536841634',
    category: 'Electronics',
  ),

  // Clothing
  Product(
    id: '5',
    name: 'Classic White T-Shirt',
    description: 'Premium 100% cotton white t-shirt. Comfortable, breathable, and perfect for everyday wear.',
    price: 29.99,
    imageUrl: 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=640',
    category: 'Clothing',
  ),
  Product(
    id: '6',
    name: 'Slim Fit Jeans',
    description: 'Modern slim fit jeans made from high-quality denim. Available in multiple sizes.',
    price: 59.99,
    imageUrl: 'https://images.unsplash.com/photo-1542272604-787c3835535d?w=640',
    category: 'Clothing',
  ),
  Product(
    id: '7',
    name: 'Running Sneakers',
    description: 'Lightweight and durable running shoes with extra cushioning for long-distance comfort.',
    price: 89.99,
    imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=640',
    category: 'Clothing',
  ),

  // Books
  Product(
    id: '8',
    name: 'Clean Code',
    description: 'A handbook of agile software craftsmanship by Robert C. Martin. A must-read for every developer.',
    price: 34.99,
    imageUrl: 'https://m.media-amazon.com/images/I/41xShlnTZTL._SX376_BO1,204,203,200_.jpg',
    category: 'Books',
  ),
  Product(
    id: '9',
    name: 'The Pragmatic Programmer',
    description: 'Your journey to mastery. A timeless guide to software development best practices.',
    price: 39.99,
    imageUrl: 'https://m.media-amazon.com/images/I/41as+WafrFL._SX376_BO1,204,203,200_.jpg',
    category: 'Books',
  ),
  Product(
    id: '10',
    name: 'Flutter in Action',
    description: 'A comprehensive guide to building beautiful cross-platform apps with Flutter and Dart.',
    price: 44.99,
    imageUrl: 'https://images.manning.com/360/480/resize/book/5/f5a0044-5e84-44c5-af04-619e63b7021e/Windmill-Flutter-HI.png',
    category: 'Books',
  ),

  // Home
  Product(
    id: '11',
    name: 'Desk Lamp LED',
    description: 'Modern LED desk lamp with adjustable brightness and color temperature. USB charging port included.',
    price: 45.99,
    imageUrl: 'https://images.unsplash.com/photo-1623039405147-547794f92e9e?w=640',
    category: 'Home',
  ),
  Product(
    id: '12',
    name: 'Coffee Maker',
    description: 'Programmable 12-cup coffee maker with built-in grinder and thermal carafe.',
    price: 79.99,
    imageUrl: 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=640',
    category: 'Home',
  ),
];

// Get all unique categories from the product list
const List<String> allCategories = [
  'Electronics',
  'Clothing',
  'Books',
  'Home'
];
