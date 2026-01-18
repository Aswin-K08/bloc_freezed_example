import 'package:freezed_example/core/imports/app_imports.dart';

class CartsPage extends StatelessWidget {
  const CartsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController();
    final priceController = TextEditingController();
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: BlocProvider(
        create: (_) => getIt<CartsBloc>()..add(CartsEvent.getCart()),
        child: BlocConsumer<CartsBloc, CartsState>(
          listener: (context, state) {
            state.maybeWhen(
              orElse: () {},
              success: (carts) => scaffoldMessenger.showSnackBar(
                SnackBar(content: Text('Loaded')),
              ),
              error: (message) => scaffoldMessenger.showSnackBar(
                SnackBar(content: Text(message)),
              ),
            );
          },
          builder: (context, state) => Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Expanded(
                  child: state.when(
                    initial: () => const Center(child: Text('Cart is empty')),
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    success: (carts) => carts.isEmpty
                        ? const Center(child: Text('Cart is empty'))
                        : ListView.builder(
                            itemCount: carts.length,
                            itemBuilder: (context, index) => ListTile(
                              title: Text('Cart ${index + 1}'),
                              subtitle: Text(
                                carts[index].product
                                    .map(
                                      (products) =>
                                          '${products.id} - Quantity ${products.quantity} \$${products.price}',
                                    )
                                    .join('\n'),
                              ),
                            ),
                          ),
                    error: (_) => const Center(child: Text('Cart is empty')),
                  ),
                ),
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Product Name'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: priceController,
                  decoration: const InputDecoration(labelText: 'Price'),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: state.maybeWhen(
                    loading: () => null,
                    orElse: () => () {
                      if (nameController.text.isNotEmpty &&
                          priceController.text.isNotEmpty) {
                        final product = ProductEntity(
                          id: 1,
                          title: nameController.text,
                          description: '',
                          price: double.tryParse(priceController.text) ?? 0.0,
                          category: '',
                          image: '',
                        );
                        context.read<CartsBloc>().add(
                          CartsEvent.addCart(product: product),
                        );
                        nameController.clear();
                        priceController.clear();
                      }
                    },
                  ),
                  child: state.maybeWhen(
                    loading: () => const CircularProgressIndicator(),
                    orElse: () => const Text('Add Cart'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
