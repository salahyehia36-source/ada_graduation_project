import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../custom_components/custom_appbar.dart';
import '../custom_components/custom_button.dart';
import '../custom_components/custom_text.dart';
import '../core/colors.dart';
import 'checkout.dart';

class ProductDetail extends StatefulWidget {
  const ProductDetail({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    required this.description,
  });

  final String image;
  final String name;
  final int price;
  final String description;

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  String selectedSize = 'S';
  int selectedColor = 0;
  bool isWishlisted = false;

  final List<String> sizes = ['S', 'M', 'L'];
  final List<Color> colors = [Colors.black, Colors.brown.shade300, Colors.grey.shade300];

  //  المنتجات اللي مش بتاخد سايز وبتاخد gold/silver
  final List<String> metalProducts = ['Ring', 'Earrings', 'Gold Diamond Ring', 'Gold Bangle'];

  bool get isMetal => metalProducts.contains(widget.name);
  List<Color> get productColors => isMetal
      ? [Color(0xFFD4AF37), Color(0xFFC0C0C0)]
      : colors;
  List<String> get colorLabels => ['Gold', 'Silver'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Custombar(isblack: false),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: 450,
                      color: Colors.grey.shade100,
                      child: Image.asset(widget.image, fit: BoxFit.cover),
                    ),
                    Positioned(
                      bottom: 15,
                      right: 15,
                      child: GestureDetector(
                        onTap: () => setState(() => isWishlisted = !isWishlisted),
                        child: Icon(
                          isWishlisted ? Icons.favorite : Icons.favorite_border,
                          color: isWishlisted ? Colors.red : Colors.black,
                          size: 28,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 15,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(4, (i) => Container(
                          margin: EdgeInsets.symmetric(horizontal: 3),
                          width: i == 0 ? 10 : 6,
                          height: i == 0 ? 10 : 6,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: i == 0 ? Colors.black : Colors.grey.shade400,
                          ),
                        )),
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Gap(10),
                      CustomText(text: widget.name.toUpperCase(), fontsize: 16, color: Colors.black),
                      Gap(5),
                      Text(
                        widget.description,
                        style: TextStyle(fontSize: 14, color: Colors.grey, height: 1.7),
                      ),
                      Gap(10),
                      CustomText(text: "\$ ${widget.price}", fontsize: 22, color: Colors.red.shade300),
                      Gap(20),

                      Row(
                        children: [
                          //  الألوان
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(text: "Color", color: Colors.black, fontsize: 14),
                              Gap(8),
                              Row(
                                children: List.generate(productColors.length, (i) => GestureDetector(
                                  onTap: () => setState(() => selectedColor = i),
                                  child: Column(
                                    children: [
                                      Container(
                                        margin: EdgeInsets.only(right: 8),
                                        width: 28,
                                        height: 28,
                                        decoration: BoxDecoration(
                                          color: productColors[i],
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: selectedColor == i ? Colors.black : Colors.transparent,
                                            width: 2,
                                          ),
                                        ),
                                      ),
                                      //  اسم اللون بيظهر بس للمعدن
                                      if (isMetal) ...[
                                        Gap(4),
                                        Text(
                                          colorLabels[i],
                                          style: TextStyle(fontSize: 10, color: Colors.grey),
                                        ),
                                      ]
                                    ],
                                  ),
                                )),
                              ),
                            ],
                          ),

                          Spacer(),

                          //  السايز بيظهر بس لو مش metal
                          if (!isMetal)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(text: "Size", color: Colors.black, fontsize: 14),
                                Gap(8),
                                Row(
                                  children: sizes.map((size) => GestureDetector(
                                    onTap: () => setState(() => selectedSize = size),
                                    child: Container(
                                      margin: EdgeInsets.only(right: 8),
                                      width: 32,
                                      height: 32,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: selectedSize == size ? Colors.black : Colors.grey.shade200,
                                      ),
                                      child: Center(
                                        child: CustomText(
                                          text: size,
                                          fontsize: 12,
                                          color: selectedSize == size ? Colors.white : Colors.black,
                                        ),
                                      ),
                                    ),
                                  )).toList(),
                                ),
                              ],
                            ),
                        ],
                      ),
                      Gap(100),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              color: Colors.white,
              padding: EdgeInsets.fromLTRB(15, 10, 15, 30),
              child: CustomButton(
                isSvgg: false,
                title: "+ ADD TO BASKET",
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (_) => Checkout(
                      image: widget.image,
                      name: widget.name,
                      price: widget.price,
                      description: widget.description,
                    ),
                  ));
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}