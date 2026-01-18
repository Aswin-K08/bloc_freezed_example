import 'package:freezed_example/core/imports/app_imports.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: BlocProvider(
        create: (context) => getIt<ProductBloc>(),
        child: BlocConsumer<ProductBloc, ProductState>(
          listener: (context, state) {
            state.when(
              initial: () {},
              loading: () {},
              success: (products) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('Products loaded')));
              },
              error: (message) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(message)));
              },
            );
          },
          builder: (context, state) {
            return state.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              initial: () => Center(
                child: ElevatedButton(
                  onPressed: () {
                    context.read<ProductBloc>().add(
                      const ProductEvent.getProducts(),
                    );
                  },
                  child: const Text('Get Products'),
                ),
              ),
              success: (products) => ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return ListTile(
                    onTap: () {
                      context.go('/products/${product.id}');
                    },
                    leading: Image.network(
                      product.image,
                      width: 50,
                      height: 50,
                    ),
                    title: Text(product.title),
                    subtitle: Text(product.description),
                    trailing: Text('\$${product.price}'),
                  );
                },
              ),
              error: (message) => const SizedBox.shrink(),
            );
          },
        ),
      ),
    );
  }
}
