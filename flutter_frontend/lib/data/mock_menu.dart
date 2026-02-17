enum Category { antipasti, primi, secondi, dolci, vini }

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imagePath;
  final Category category;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imagePath,
    required this.category,
  });
}

const List<Product> menuItems = [
  Product(
    id: '1',
    name: 'Bruschetta al Pomodoro',
    description: 'Ripe tomatoes, fresh basil, garlic, extra virgin olive oil on rustic bread.',
    price: 12.00,
    imagePath: 'assets/images/bruschetta.jpg',
    category: Category.antipasti,
  ),
  Product(
    id: '2',
    name: 'Carpaccio di Pesce Spada',
    description: 'Delicate swordfish carpaccio, citrus vinaigrette, pink peppercorns, arugula.',
    price: 18.50,
    imagePath: 'assets/images/carpaccio.jpg',
    category: Category.antipasti,
  ),
  Product(
    id: '4',
    name: 'Spaghetti alle Vongole',
    description: 'Fresh pasta with clams, garlic, olive oil, and a touch of chili.',
    price: 18.50,
    imagePath: 'assets/images/vongole.jpg',
    category: Category.primi,
  ),
  Product(
    id: '5',
    name: 'Risotto ai Frutti di Mare',
    description: 'Creamy carnaroli rice with a selection of fresh local seafood.',
    price: 22.00,
    imagePath: 'assets/images/risotto.jpg',
    category: Category.primi,
  ),
  Product(
    id: '7',
    name: 'Grigliata Mista di Pesce',
    description: 'Mixed grill of the catch of the day, served with roasted vegetables.',
    price: 28.00,
    imagePath: 'assets/images/grigliata.jpg',
    category: Category.secondi,
  ),
  Product(
    id: '9',
    name: 'Tiramisù della Nonna',
    description: 'Classic homemade tiramisu with savory, espresso, and mascarpone cream.',
    price: 8.00,
    imagePath: 'assets/images/tiramisu.jpg',
    category: Category.dolci,
  ),
];
