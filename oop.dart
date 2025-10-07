void main() {
  print('=== OOP Shopping Cart System ===\n');
  
  // Create different types of products
  PhysicalProduct laptop = PhysicalProduct(
    'LP001',
    'Gaming Laptop',
    1299.99,
    2.5,
    'Electronics'
  );
  
  DigitalProduct ebook = DigitalProduct(
    'EB001',
    'Dart Programming Guide',
    29.99,
    15.5,
    'PDF'
  );
  
  ServiceProduct warranty = ServiceProduct(
    'WR001',
    'Extended Warranty',
    149.99,
    24,
    'On-site'
  );
  
  // Create a customer with private account details
  Customer customer = Customer('John Doe', 'john.doe@email.com');
  customer.setPassword('SecurePass123');
  customer.setPaymentInfo('**** **** **** 1234');
  
  print('Customer: ${customer.getName()}');
  print('Email: ${customer.getEmail()}');
  print('Membership Level: ${customer.getMembershipLevel()}\n');
  
  // Add items to cart
  ShoppingCart cart = ShoppingCart(customer);
  cart.addItem(laptop);
  cart.addItem(ebook);
  cart.addItem(warranty);
  
  print('=== Shopping Cart ===');
  cart.displayCart();
  
  // Apply customer-specific discount
  print('\n=== Applying Member Discount ===');
  cart.applyMemberDiscount();
  
  // Process checkout
  print('\n=== Checkout Process ===');
  cart.checkout();
  
  // Demonstrate polymorphism with different product types
  print('\n=== Product Information (Polymorphism Demo) ===');
  List<Product> products = [laptop, ebook, warranty];
  
  for (var product in products) {
    print('\n${product.getName()}:');
    product.displayProductInfo();
    print('Shipping Details: ${product.getShippingDetails()}');
  }
  
  // Demonstrate customer loyalty system
  print('\n=== Loyalty System ===');
  customer.addLoyaltyPoints(150);
  print('Loyalty Points: ${customer.getLoyaltyPoints()}');
  customer.upgradeMembership();
  print('New Membership: ${customer.getMembershipLevel()}');
}

// ===== ABSTRACTION =====
// Abstract base class defining common product behavior
abstract class Product {
  String _id;
  String _name;
  double _price;
  
  Product(this._id, this._name, this._price);
  
  // Abstract methods that must be implemented by subclasses
  String getProductType();
  String getShippingDetails();
  double calculateShippingCost();
  
  // Concrete methods available to all products
  String getId() => _id;
  String getName() => _name;
  double getPrice() => _price;
  
  void setPrice(double newPrice) {
    if (newPrice >= 0) {
      _price = newPrice;
    }
  }
  
  // Method that can be overridden (polymorphism)
  void displayProductInfo() {
    print('  ID: $_id');
    print('  Name: $_name');
    print('  Price: \$${_price.toStringAsFixed(2)}');
    print('  Type: ${getProductType()}');
  }
}

// ===== INHERITANCE & POLYMORPHISM =====
// Subclass 1: Physical Products
class PhysicalProduct extends Product {
  double _weight;
  String _category;
  
  PhysicalProduct(String id, String name, double price, this._weight, this._category)
      : super(id, name, price);
  
  double getWeight() => _weight;
  String getCategory() => _category;
  
  @override
  String getProductType() => 'Physical Product';
  
  @override
  String getShippingDetails() {
    return 'Standard shipping (3-5 days), Weight: ${_weight}kg';
  }
  
  @override
  double calculateShippingCost() {
    // $5 base + $2 per kg
    return 5.0 + (_weight * 2.0);
  }
  
  @override
  void displayProductInfo() {
    super.displayProductInfo();
    print('  Category: $_category');
    print('  Weight: ${_weight}kg');
    print('  Shipping Cost: \$${calculateShippingCost().toStringAsFixed(2)}');
  }
}

// Subclass 2: Digital Products
class DigitalProduct extends Product {
  double _fileSize; // in MB
  String _format;
  
  DigitalProduct(String id, String name, double price, this._fileSize, this._format)
      : super(id, name, price);
  
  double getFileSize() => _fileSize;
  String getFormat() => _format;
  
  @override
  String getProductType() => 'Digital Product';
  
  @override
  String getShippingDetails() {
    return 'Instant download available after purchase';
  }
  
  @override
  double calculateShippingCost() {
    return 0.0; // No shipping cost for digital products
  }
  
  @override
  void displayProductInfo() {
    super.displayProductInfo();
    print('  Format: $_format');
    print('  File Size: ${_fileSize}MB');
    print('  Delivery: Instant Download');
  }
}

// Subclass 3: Service Products
class ServiceProduct extends Product {
  int _durationMonths;
  String _serviceType;
  
  ServiceProduct(String id, String name, double price, this._durationMonths, this._serviceType)
      : super(id, name, price);
  
  int getDuration() => _durationMonths;
  String getServiceType() => _serviceType;
  
  @override
  String getProductType() => 'Service Product';
  
  @override
  String getShippingDetails() {
    return 'Service activation within 24 hours';
  }
  
  @override
  double calculateShippingCost() {
    return 0.0; // No shipping for services
  }
  
  @override
  void displayProductInfo() {
    super.displayProductInfo();
    print('  Service Type: $_serviceType');
    print('  Duration: $_durationMonths months');
    print('  Activation: Within 24 hours');
  }
}

// ===== ENCAPSULATION =====
// Customer class with private data and controlled access
class Customer {
  String _name;
  String _email;
  String? _password; // Private sensitive data
  String? _paymentInfo; // Private sensitive data
  int _loyaltyPoints = 0;
  String _membershipLevel = 'Bronze';
  
  Customer(this._name, this._email);
  
  // Getters for controlled read access
  String getName() => _name;
  String getEmail() => _email;
  int getLoyaltyPoints() => _loyaltyPoints;
  String getMembershipLevel() => _membershipLevel;
  
  // Setters with validation for controlled write access
  void setPassword(String password) {
    if (password.length >= 8) {
      _password = password;
      print('Password set successfully');
    } else {
      print('Password must be at least 8 characters');
    }
  }
  
  bool validatePassword(String password) {
    return _password == password;
  }
  
  void setPaymentInfo(String paymentInfo) {
    // In real application, this would be encrypted
    _paymentInfo = paymentInfo;
    print('Payment information saved securely');
  }
  
  String getPaymentInfo() {
    // Return masked version for security
    return _paymentInfo != null ? '****' : 'No payment method';
  }
  
  void addLoyaltyPoints(int points) {
    _loyaltyPoints += points;
    print('Added $points loyalty points. Total: $_loyaltyPoints');
  }
  
  void upgradeMembership() {
    if (_loyaltyPoints >= 500 && _membershipLevel == 'Bronze') {
      _membershipLevel = 'Silver';
      print('Congratulations! Upgraded to Silver membership');
    } else if (_loyaltyPoints >= 1000 && _membershipLevel == 'Silver') {
      _membershipLevel = 'Gold';
      print('Congratulations! Upgraded to Gold membership');
    } else {
      print('Not enough points for upgrade');
    }
  }
  
  double getMembershipDiscount() {
    switch (_membershipLevel) {
      case 'Silver':
        return 0.05; // 5% discount
      case 'Gold':
        return 0.10; // 10% discount
      default:
        return 0.0; // No discount for Bronze
    }
  }
}

// Shopping Cart class
class ShoppingCart {
  Customer _customer;
  List<Product> _items = [];
  double _subtotal = 0.0;
  double _discount = 0.0;
  double _shippingCost = 0.0;
  
  ShoppingCart(this._customer);
  
  void addItem(Product product) {
    _items.add(product);
    _subtotal += product.getPrice();
    _shippingCost += product.calculateShippingCost();
    print('Added: ${product.getName()} - \$${product.getPrice().toStringAsFixed(2)}');
  }
  
  void removeItem(String productId) {
    _items.removeWhere((item) {
      if (item.getId() == productId) {
        _subtotal -= item.getPrice();
        _shippingCost -= item.calculateShippingCost();
        return true;
      }
      return false;
    });
  }
  
  void displayCart() {
    print('\nItems in cart:');
    for (var item in _items) {
      print('  - ${item.getName()}: \$${item.getPrice().toStringAsFixed(2)}');
    }
    print('\nSubtotal: \$${_subtotal.toStringAsFixed(2)}');
    print('Shipping: \$${_shippingCost.toStringAsFixed(2)}');
  }
  
  void applyMemberDiscount() {
    double discountRate = _customer.getMembershipDiscount();
    _discount = _subtotal * discountRate;
    print('${_customer.getMembershipLevel()} Member Discount (${(discountRate * 100).toStringAsFixed(0)}%): -\$${_discount.toStringAsFixed(2)}');
  }
  
  double calculateTotal() {
    return _subtotal - _discount + _shippingCost;
  }
  
  void checkout() {
    double total = calculateTotal();
    
    print('Subtotal: \$${_subtotal.toStringAsFixed(2)}');
    print('Discount: -\$${_discount.toStringAsFixed(2)}');
    print('Shipping: \$${_shippingCost.toStringAsFixed(2)}');
    print('─────────────────────────');
    print('Total: \$${total.toStringAsFixed(2)}');
    print('\nProcessing payment with: ${_customer.getPaymentInfo()}');
    print('Order confirmed for ${_customer.getName()}!');
    
    // Award loyalty points (1 point per dollar spent)
    int points = total.round();
    _customer.addLoyaltyPoints(points);
  }
}