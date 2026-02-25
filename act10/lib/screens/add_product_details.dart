import 'package:act10/helper/db_helper.dart';
import 'package:act10/model/product.dart';
import 'package:flutter/material.dart';


class ProductAddScreen extends StatefulWidget {
  final Product? product;
  const ProductAddScreen({super.key, this.product});

  @override
  State<ProductAddScreen> createState() => _ProductAddScreenState();
}

class _ProductAddScreenState extends State<ProductAddScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController sku;
  late TextEditingController name;
  late TextEditingController desc;
  late TextEditingController _price;
  late TextEditingController discountedPrice;
  late TextEditingController quantity;
  late TextEditingController manufacturer;

  @override
  void initState() {
    super.initState();
    final p = widget.product;

    sku = TextEditingController(text: p?.sku ?? '');
    name = TextEditingController(text: p?.name ?? '');
    desc = TextEditingController(text: p?.description ?? '');
    _price = TextEditingController(
      text: p != null ? p.price.toStringAsFixed(2) : '',
    );
    discountedPrice = TextEditingController(
      text: p != null ? p.discountedPrice.toStringAsFixed(2) : '',
    );
    quantity = TextEditingController(
      text: p != null ? p.quantity.toString() : '',
    );
    manufacturer = TextEditingController(
      text: p?.manufacturer ?? '',
    );
  }

  @override
  void dispose() {
    sku.dispose();
    name.dispose();
    desc.dispose();
    _price.dispose();
    discountedPrice.dispose();
    quantity.dispose();
    manufacturer.dispose();
    super.dispose();
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Required' : null;

  String? _number(String? v, {bool integer = false}) {
    if (v == null || v.isEmpty) return 'Required';
    return integer
        ? (int.tryParse(v) == null ? 'Must be a whole number.' : null)
        : (double.tryParse(v) == null ? 'Must be a valid number.' : null);
  }

  Future<void> _confirmAndSave() async {
    if (!_formKey.currentState!.validate()) return;

    final bool? ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(widget.product == null ? 'Add Product' : 'Update Product'),
        content: const Text('Save changes?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (ok == true) _saveProduct();
  }

  void _saveProduct() async {
    final price = double.tryParse(_price.text) ?? 0.0;
    final discounted =
        double.tryParse(
          discountedPrice.text.isEmpty
              ? _price.text
              : discountedPrice.text,
        ) ??
        price;
    final qty = int.tryParse(quantity.text) ?? 0;

    final p = Product(
      id: widget.product?.id,
      sku: sku.text.trim(),
      name: name.text.trim(),
      description: desc.text.trim(),
      price: price,
      discountedPrice: discounted,
      quantity: qty,
      manufacturer: manufacturer.text.trim(),
    );

    if (widget.product == null) {
      await DatabaseHelper.instance.insertProduct(p);
    } else {
      await DatabaseHelper.instance.updateProduct(p);
    }

    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.product != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(editing ? 'Edit Product' : 'New Product'),
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: name,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Name'),
                validator: _required,
              ),
               SizedBox(height: 10),
              TextFormField(
                controller: sku,
                decoration: const InputDecoration(
                 border: OutlineInputBorder(), 
                  labelText: 'SKU'),
                validator: _required,
              ),
               SizedBox(height: 10),
              TextFormField(
                controller: desc,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Description'),
                maxLines: 2,
                validator: _required,
              ),
               SizedBox(height: 10),
              TextFormField(
                controller: manufacturer,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Manufacturer'),
                validator: _required,
              ),
               SizedBox(height: 10),
              TextFormField(
                controller: _price,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Price (₱)',
                  prefixText: '₱',
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: _number,
              ),
               SizedBox(height: 10),
              TextFormField(
                controller: discountedPrice,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Discounted Price (₱)',
                  prefixText: '₱',
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) return null;
                  final val = double.tryParse(v);
                  if (val == null) return 'Must be a valid number';
                  if (val > (double.tryParse(_price.text) ?? 0)) {
                    return 'Cannot exceed original price';
                  }
                  return null;
                },
              ),
               SizedBox(height: 10),
              TextFormField(
                controller: quantity,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Quantity'),
                keyboardType: TextInputType.number,
                validator: (v) => _number(v, integer: true),
              ),
               SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _confirmAndSave,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: editing
                        ? Colors.orange
                        : Colors.orange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                  ),
                  child: Text(
                    editing ? 'UPDATE PRODUCT' : 'ADD PRODUCT',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
