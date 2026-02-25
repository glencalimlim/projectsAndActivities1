const String tableProducts = 'products';
const String columnId = 'id';
const String columnSku = 'sku';
const String columnName = 'name';
const String columnDescription = 'description';
const String columnPrice = 'price';
const String columnDiscountedPrice = 'discountedPrice';
const String columnQuantity = 'quantity';
const String columnManufacturer = 'manufacturer';

class Product {
  final int? id;
  final String sku;
  final String name;
  final String description;
  final double price;
  final double discountedPrice;
  final int quantity;
  final String manufacturer;

  Product({
    this.id,
    required this.sku,
    required this.name,
    required this.description,
    required this.price,
    required this.discountedPrice,
    required this.quantity,
    required this.manufacturer,
  });

  
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map[columnId] as int?,
      sku: map[columnSku] as String,
      name: map[columnName] as String,
      description: map[columnDescription] as String,
      price: (map[columnPrice] as num).toDouble(),
      discountedPrice: (map[columnDiscountedPrice] as num).toDouble(),
      quantity: map[columnQuantity] as int,
      manufacturer: map[columnManufacturer] as String,
    );
  }


  Map<String, dynamic> toMap() {
    return {
      columnId: id,
      columnSku: sku,
      columnName: name,
      columnDescription: description,
      columnPrice: price,
      columnDiscountedPrice: discountedPrice,
      columnQuantity: quantity,
      columnManufacturer: manufacturer,
    };
  }
}

