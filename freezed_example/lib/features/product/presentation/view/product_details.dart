import 'package:freezed_example/core/imports/app_imports.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final productId = int.parse(
      GoRouterState.of(context).pathParameters['id']!,
    );
    return Scaffold(
      appBar: AppBar(title: Text('Product Details')),
      body: BlocProvider(
        create: (context) =>
            getIt.get<ProductBloc>()
              ..add(ProductEvent.getSingleProduct(productId)),
        child: BlocBuilder<ProductBloc, ProductState>(
          builder: (context, state) {
            return state.maybeMap(
              orElse: () => Center(child: CircularProgressIndicator()),
              error: (error) => Center(child: Text('Error: ${error.message}')),
              success: (success) {
                final product = success.products.first;
                return Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Image.network(
                                product.image,
                                height: 300,
                                width: 300,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(height: 16),
                            Text(
                              product.title,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              '\$${product.price.toStringAsFixed(2)}',
                              style: TextStyle(fontSize: 20),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Category: ${product.category}',
                              style: TextStyle(fontSize: 16),
                            ),
                            SizedBox(height: 16),
                            Text(
                              product.description,
                              style: TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                context.go('/cart');
                              },
                              child: Text('Go to cart'),
                            ),
                          ),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                _addToCart(context, product);
                              },
                              child: Text('Add to cart'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }

  void _addToCart(BuildContext context, ProductEntity product) {
    getIt<CartsBloc>().add(CartsEvent.addCart(product: product));

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('${product.title} added')));
  }
}
