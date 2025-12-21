class Product {
  String imgLabel;
  String imageUrl;
  String imgdetail;
  int price;

  Product(this.imageUrl, this.imgLabel, this.imgdetail, this.price);

  static List<Product> samples = [
    Product(
      'assets/images/1.png',
      'Brown Wool Coat',
      'A tailored, long coat made of wool in a camel/brown color. It features a sophisticated Notch Lapel collar, single-button closure, and two flap pockets on the sides. Ideal for a formal or elegant look in cold weather.',
      2000,
    ),
    Product(
      'assets/images/2.png',
      'White Hooded Parka',
      'A padded or insulated parka-style jacket in white, featuring a hood with a light brown/taupe faux fur trim. It has multiple front buttons and large patch pockets. Suitable for very cold conditions.',
      3500,
    ),
    Product(
      'assets/images/3.png',
      'Black Oversized Short-Sleeve Shirt',
      'A black, oversized tunic-length shirt with a classic collar and rolled-up short sleeves. The hem is curved (high-low). Perfect for a casual, minimal, or relaxed fit.',
      1000,
    ),
    Product(
      'assets/images/4.png',
      'Black Straight-Leg Trousers',
      'Simple black long trousers with a straight-leg cut. They appear to be made of a technical or casual fabric, suitable for outdoor activities, sportswear, or a relaxed daily outfit.',
      1300,
    ),
    Product(
      'assets/images/5.png',
      'Black Satin Long Robe',
      'A long black robe or gown made from glossy satin or silk fabric. It features a collar, long sleeves, and pockets. Primarily used as luxurious sleepwear or a lightweight lounge cover-up.',
      100,
    ),
    Product(
      'assets/images/6.png',
      'Olive Green Anti Social Social Club T-shirt',
      'A simple crew-neck, short-sleeve T-shirt in an olive green or military green color. It features a small print of the "ANTI SOCIAL SOCIAL CLUB" logo on the upper chest. A popular item in street fashion.',
      10000,
    ),
  ];
}
