class ProductModel {
  final String image;
  final String name;
  final int price;
  final String description;

  ProductModel({
    required this.image,
    required this.name,
    required this.price,
    required this.description,
  });


  static List<ProductModel> products = [

    ProductModel(
      image: "assets/img_product/Rectangle 344.png",
      name: "Dress Turkey",
      price: 110,
      description: "Elegant Turkish dress with a soft, flowy silhouette and long sleeves for a modest yet stylish look. Made from lightweight fabric for all-day comfort, featuring subtle details that add a touch of sophistication. Perfect for both casual outings and special occasions.",
    ),
    ProductModel(
      image: "assets/img_product/Rectangle 345.png",
      name: "Shoes",
      price: 100,
      description: "Stylish and versatile shoes designed for both comfort and everyday wear. Crafted with quality materials and a modern look, they’re perfect for casual outfits or dressing up your style effortlessly.",
    ),
    ProductModel(
      image: "assets/img_product/Rectangle 346.png",
      name: "Earrings",
      price: 40,
      description: "Elegant earrings with a refined, stylish design that enhances any look. Lightweight and comfortable, perfect for everyday wear or adding a touch of elegance to special occasions.",
    ),
    ProductModel(
      image: "assets/img_product/Rectangle 347.png",
      name: "Ring",
      price: 120,
      description: "Elegant ring with a timeless design that adds a subtle touch of sophistication. Crafted with fine details, perfect for everyday wear or special occasions.",
    ),
    ProductModel(
      image: "assets/img_product/Rectangle 348.png",
      name: "Gold Diamond Ring",
      price: 200,
      description: "Elegant gold ring adorned with sparkling diamonds, designed to add a luxurious and timeless touch. Perfect for special occasions or elevating your everyday style with refined elegance.",
    ),
    ProductModel(
      image: "assets/img_product/Rectangle 349.png",
      name: "Gold Bangle",
      price: 140,
      description: "Elegant gold bangle with a timeless design that adds a touch of luxury and femininity. Perfect for stacking or wearing alone, ideal for both everyday wear and special occasions.",
    ),

  ];

}