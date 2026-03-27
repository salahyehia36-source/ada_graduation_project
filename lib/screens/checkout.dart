import 'package:ada_graduation_project/core/colors.dart';
import 'package:ada_graduation_project/custom_components/cart_widget.dart';
import 'package:ada_graduation_project/custom_components/custom_button.dart';
import 'package:ada_graduation_project/custom_components/custom_text.dart';
import 'package:ada_graduation_project/custom_components/header.dart';
import 'package:ada_graduation_project/screens/place_order.dart';
import 'package:ada_graduation_project/screens/promo_code.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import '../custom_components/custom_appbar.dart';

class Checkout extends StatefulWidget {
  const Checkout({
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
  State<Checkout> createState() => _CheckoutState();
}

class _CheckoutState extends State<Checkout> {
  int selectedQty = 1;
  String? _appliedPromo;
  int _discountPercent = 0;


  int get discountedPrice {
    final total = widget.price * selectedQty;
    if (_discountPercent == 0) return total;
    return total - (total * _discountPercent ~/ 100);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Custombar(isblack: false),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          children: [
            Header(title: 'checkout'),
            CartWidget(
              image: widget.image,
              name: widget.name,
              price: widget.price.toString(),
              description: widget.description,
              qty: selectedQty,
              onChanged: (v) {
                setState(() {
                  selectedQty = v;
                });
              },
            ),
            Gap(20),
            promo(),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(text: "Est. Total", color: AppColors.primary),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    //  السعر القديم مشطوب لو في خصم
                    if (_discountPercent > 0)
                      Text(
                        "\$ ${widget.price * selectedQty}",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    CustomText(text: "\$ $discountedPrice", color: Colors.red.shade200),
                  ],
                ),
              ],
            ),
            Gap(20),
            CustomButton(
              isSvgg: true,
              title: "Checkout",
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (c) {
                  return PlaceOrder(
                    image: widget.image,
                    name: widget.name,
                    price: widget.price,
                    description: widget.description,
                    qtyyy: selectedQty,
                    total: widget.price * selectedQty,
                    discountPercent: _discountPercent,
                    promoCode: _appliedPromo,
                  );
                }));
              },
            ),
            Gap(70),
          ],
        ),
      ),
    );
  }

  Widget promo() {
    return Column(
      children: [
        Gap(20),
        Divider(),
        Gap(20),
        GestureDetector(
          onTap: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PromoCode(initialCode: _appliedPromo),
              ),
            );

            if (result != null) {
              setState(() {
                _appliedPromo = result['code'];
                _discountPercent = result['discount'];
              });
            }
          },
          child: Row(
            children: [
              SvgPicture.asset("assets/svg/Voucher.svg", width: 29),
              Gap(20),
              CustomText(
                text: _appliedPromo ?? "ADD Promo Code",
                color: _appliedPromo != null ? Colors.green : AppColors.primary,
              ),
              if (_appliedPromo != null) ...[
                Spacer(),
                Icon(Icons.check_circle, color: Colors.green, size: 20),
              ]
            ],
          ),
        ),
        Gap(20),
        Divider(),
        Gap(20),
        Row(
          children: [
            SvgPicture.asset("assets/svg/Door to Door Delivery.svg", width: 25),
            Gap(20),
            CustomText(text: "Delivery", color: AppColors.primary),
            Spacer(),
            CustomText(text: "FREE", color: AppColors.primary),
            Gap(5),
          ],
        ),
        Gap(10),
        Divider(),
      ],
    );
  }
}