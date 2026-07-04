// lib/screens/product_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:latihan6/produk/add_product.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import '../model/Product.dart';
import '../service/api_service.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late Product _product;
  bool _isProcessing = false;
  bool _dateFormatInitialized = false;

  @override
  void initState() {
    super.initState();
    _product = widget.product;
    _initializeDateFormat();
  }

  Future<void> _initializeDateFormat() async {
    try {
      await initializeDateFormatting('id_ID', null);
      if (mounted) {
        setState(() {
          _dateFormatInitialized = true;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _dateFormatInitialized = true;
        });
      }
    }
  }

  String _formatDate(DateTime date) {
    if (!_dateFormatInitialized) {
      return '${date.day}/${date.month}/${date.year} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    }
    try {
      return DateFormat('dd MMMM yyyy, HH:mm', 'id_ID').format(date);
    } catch (e) {
      return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute}';
    }
  }

  Future<void> _refreshProduct() async {
    try {
      final refreshedProduct = await ApiService.getProductById(_product.id);
      if (mounted) {
        setState(() {
          _product = refreshedProduct;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal refresh: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _reduceStock() async {
    final quantity = await showDialog<int>(
      context: context,
      builder: (dialogContext) {
        final controller = TextEditingController();
        return AlertDialog(
          title: const Text('Kurangi Stok'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Masukkan jumlah produk yang akan dikurangi:'),
              const SizedBox(height: 16),
              TextField(
                controller: controller,
                decoration: const InputDecoration(
                  labelText: 'Jumlah',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                autofocus: true,
              ),
              const SizedBox(height: 8),
              Text("Stok saat ini: ${_product.stock}"),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, null),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                final value = int.tryParse(controller.text);
                if (value != null && value > 0) {
                  Navigator.pop(dialogContext, value);
                }
              },
              child: const Text('Kurangi'),
            ),
          ],
        );
      },
    );

    if (quantity == null || quantity <= 0) return;

    if (_product.stock < quantity) {
      ScaffoldMessenger.of(context).showSnackBar( 
        SnackBar(
          content: Text('Stok tidak mencukupi! Tersisa: ${_product.stock}'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _isProcessing = true);

    try {
      final updatedProduct = await ApiService.reduceStock(_product.id, quantity);
      if (mounted) {
        setState(() {
          _product = updatedProduct;
          _isProcessing = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isProcessing = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  Future<void> _deleteProduct() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Hapus Produk"),
        content: Text("Yakin hapus \"${_product.name}\"?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Hapus')),
        ],
      ),
    );

    if (confirm != true) return;
    try {
      await ApiService.deleteProduct(_product.id);
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal: $e')));
      }
    }
  }

  Future<void> _navigateToEdit() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddProductScreen(product: _product)),
    );
    if (result == true) await _refreshProduct();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_product.name),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: const Icon(Icons.edit), onPressed: _navigateToEdit),
          IconButton(icon: const Icon(Icons.delete), onPressed: _deleteProduct),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refreshProduct,
        child: _isProcessing || !_dateFormatInitialized
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  children: [_buildProductImage(), _buildProductInfo()],
                ),
              ),
      ),
    );
  }

  Widget _buildProductImage() {
  final imageUrl = _product.imageUrl;

  print('DETAIL IMAGE URL = $imageUrl');

  if (imageUrl.isNotEmpty) {
    return Image.network(
      imageUrl,
      height: 300,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        print('DETAIL IMAGE ERROR = $error');
        return const Icon(
          Icons.broken_image,
          size: 80,
        );
      },
    );
  }

  return Container(
    height: 300,
    color: Colors.grey[200],
    child: const Icon(
      Icons.image_not_supported,
      size: 80,
    ),
  );
}

  Widget _buildProductInfo() {
  return Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // Nama Produk
        Text(
          _product.name,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 8),

        // Harga
        Text(
          _product.formattedPrice,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),

        const SizedBox(height: 16),

        // Stok
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            border: Border.all(
              color: _product.stockColor,
            ),
            borderRadius: BorderRadius.circular(8),
            color: _product.stockColor.withOpacity(0.1),
          ),
          child: Text(
            '${_product.stockStatus} (${_product.stock} pcs)',
            style: TextStyle(
              color: _product.stockColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        const SizedBox(height: 24),

        // DESKRIPSI
        const Text(
          'Deskripsi',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
  _product.descriptions.isNotEmpty
      ? _product.descriptions
      : 'Tidak ada deskripsi',
            style: const TextStyle(
              fontSize: 16,
            ),
          ),
        ),

        const SizedBox(height: 20),

        // CARD INFO PRODUK
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [

                Row(
                  children: [
                    const Icon(
                      Icons.code,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'ID Produk',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '#${_product.id}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const Divider(height: 25),

                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Dibuat',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      _formatDate(_product.createdAt),
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),

                const Divider(height: 25),

                Row(
                  children: [
                    const Icon(
                      Icons.update,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Diperbarui',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      _formatDate(_product.updatedAt),
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 24),

        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton.icon(
            onPressed: _product.stock > 0 ? _reduceStock : null,
            icon: const Icon(Icons.remove_shopping_cart),
            label: const Text(
              'Kurangi Stok',
              style: TextStyle(fontSize: 16),
            ),
          ),
        ),
      ],
    ),
  );
}
}