import 'package:flutter/material.dart';
import '../models/product_data.dart';
import '../widgets/category_radio_group.dart';
import '../widgets/form_fields.dart';
import '../widgets/result_dialog.dart';

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({super.key});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _productNameController = TextEditingController();
  final _productIdController = TextEditingController();
  String _selectedCategory = 'Electronics';

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final productData = ProductData.fromController(
        productName: _productNameController.text,
        productId: _productIdController.text,
        category: _selectedCategory,
      );

      ResultDialog.show(context, productData.toMap());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Registration Form'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomTextFormField(
                controller: _productNameController,
                labelText: 'Product Name',
                prefixIcon: Icons.label,
                validator: (value) =>
                value == null || value.isEmpty ? 'Enter product name' : null,
              ),
              const SizedBox(height: 16),
              CustomTextFormField(
                controller: _productIdController,
                labelText: 'Product ID',
                prefixIcon: Icons.qr_code,
                validator: (value) =>
                value == null || value.isEmpty ? 'Enter product ID' : null,
              ),
              const SizedBox(height: 16),
              CategoryRadioGroup(
                selectedCategory: _selectedCategory,
                onChanged: (value) {
                  setState(() => _selectedCategory = value);
                },
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Submit', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
