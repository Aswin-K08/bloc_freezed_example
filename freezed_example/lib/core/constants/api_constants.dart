enum ApiEndpoint {
  login('/auth/login'),
  products('/products'),
  user('/users'),
  cart('/carts');

  const ApiEndpoint(this.path);
  final String path;
}
