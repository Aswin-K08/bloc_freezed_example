enum BaseUrlEnum {
  local('https://fakestoreapi.com'),
  dev('https://fakestoreapi.com'),
  prod('https://fakestoreapi.com');

  const BaseUrlEnum(this.value);
  final String value;
}

enum HttpMethod { get, post, put, delete }
