import 'package:ada_graduation_project/custom_components/cart_widget.dart';
import 'package:ada_graduation_project/custom_components/custom_text.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

import '../core/colors.dart';
import '../custom_components/custom_appbar.dart';
import '../custom_components/custom_button.dart';
import '../custom_components/dailog.dart';
import '../custom_components/header.dart';
import '../custom_components/shipping_method.dart';
import 'add_adress.dart';
import 'add_card.dart';

class PlaceOrder extends StatefulWidget {
  const PlaceOrder({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    required this.description,
    required this.qtyyy,
    required this.total,
    this.discountPercent = 0,
    this.promoCode,
  });
  final String image;
  final String name;
  final int price;
  final String description;
  final int qtyyy;
  final int total;
  final int discountPercent;
  final String? promoCode;

  @override
  State<PlaceOrder> createState() => _PlaceOrderState();
}

class _PlaceOrderState extends State<PlaceOrder> {
  dynamic _savedAddress;
  dynamic _savedCard;
  late int selectedQty;

  @override
  void initState() {
    selectedQty = widget.qtyyy;
    super.initState();
  }

  int get discountedPrice {
    final total = widget.price * selectedQty;
    if (widget.discountPercent == 0) return total;
    return total - (total * widget.discountPercent ~/ 100);
  }

  void _openAddAddress(BuildContext context) async {
    final addressData = await Navigator.push(
      context,
      MaterialPageRoute(builder: (c) => AddAddress()),
    );
    if (addressData != null) {
      setState(() => _savedAddress = addressData);
    }
  }

  void _editAddress() async {
    final newAddress = await Navigator.push(
      context,
      MaterialPageRoute(builder: (c) => AddAddress(editData: _savedAddress)),
    );
    setState(() => _savedAddress = newAddress);
  }

  void _opencard() async {
    final cardData = await Navigator.push(
      context,
      MaterialPageRoute(builder: (c) => AddCard(initialData: _savedCard)),
    );
    if (cardData != null) {
      setState(() => _savedCard = cardData);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Custombar(isblack: false),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Header(title: 'checkout'),
              _savedCard != null && _savedAddress != null
                  ? SizedBox.shrink()
                  : CustomText(text: "SHIPPING ADDRESS", color: Colors.black38, fontsize: 16),
              Gap(10),
              Column(
                children: [
                  _savedAddress != null
                      ? GestureDetector(
                    onTap: _editAddress,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: "${_savedAddress['first']} ${_savedAddress['last']}".toUpperCase(),
                                color: Colors.black,
                                fontsize: 18,
                              ),
                              Gap(10),
                              CustomText(text: _savedAddress['address'], color: Colors.black54, fontsize: 16),
                              Gap(10),
                              CustomText(text: "${_savedAddress['city']} , ${_savedAddress['state']}", color: Colors.black54, fontsize: 16),
                              Gap(10),
                              CustomText(text: "${_savedAddress['Zip']}", color: Colors.black54, fontsize: 16),
                              Gap(10),
                              CustomText(text: "${_savedAddress['phone']}", color: Colors.black54, fontsize: 16),
                            ],
                          ),
                        ),
                        Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey),
                      ],
                    ),
                  )
                      : SizedBox.shrink(),
                  Gap(1),
                  _savedAddress == null
                      ? GestureDetector(
                    onTap: () => _openAddAddress(context),
                    child: customContainer("Add shipping adress", Icons.add, false),
                  )
                      : SizedBox.shrink(),
                  Gap(20),
                ],
              ),
              _savedCard != null && _savedAddress != null ? SizedBox.shrink() : ShippingMethod(),
              _savedCard != null && _savedAddress != null
                  ? SizedBox.shrink()
                  : CustomText(text: "select payment method", color: Colors.black, fontsize: 20),
              Gap(20),
              _savedCard != null
                  ? GestureDetector(
                onTap: () => _opencard(),
                child: Column(
                  children: [
                    Divider(color: Colors.grey.shade100),
                    Gap(20),
                    Row(
                      children: [
                        _savedCard['type'] == 'visa'
                            ? SvgPicture.asset("assets/svg/visa.svg", width: 40)
                            : SvgPicture.asset("assets/svg/MasterCard.svg", width: 40),
                        Gap(10),
                        CustomText(
                          text: _savedCard['type'] == 'visa' ? "Visa ending" : "Master Card ending",
                          color: Colors.black,
                        ),
                        Gap(10),
                        CustomText(
                          text: "....${_savedCard['Number'].toString().substring(_savedCard['Number'].length - 2)}",
                          color: Colors.black,
                        ),
                        Spacer(),
                        SvgPicture.asset("assets/svg/Forward.svg"),
                      ],
                    ),
                    Divider(color: Colors.grey.shade100),
                    Gap(20),
                  ],
                ),
              )
                  : GestureDetector(
                onTap: _opencard,
                child: customContainer("Credit Card", Icons.keyboard_arrow_down_rounded, false),
              ),
              Gap(20),
              _savedCard != null && _savedAddress != null
                  ? CartWidget(
                image: widget.image,
                name: widget.name,
                price: widget.price.toString(),
                description: widget.description,
                qty: widget.qtyyy,
                onChanged: (qtyyy) => setState(() => selectedQty = qtyyy),
              )
                  : SizedBox.shrink(),
              Gap(30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(text: "Total", color: AppColors.primary),
                  if (widget.discountPercent > 0) ...[
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "\$ ${widget.price * selectedQty}",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                          Text(
                            "${widget.promoCode} (-${widget.discountPercent}%)",
                            style: TextStyle(color: Colors.green, fontSize: 12),
                          ),
                          CustomText(text: "\$ $discountedPrice", color: Colors.red.shade200),
                        ],
                      ),
                    ),
                  ] else ...[
                    CustomText(text: "\$ $discountedPrice", color: Colors.red.shade200),
                  ],
                ],
              ),
              Gap(20),
              CustomButton(
                isSvgg: true,
                title: "Place Order",
                onTap: () {
                  if (_savedAddress == null && _savedCard == null) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text("Please add a shipping address and payment method first"),
                      backgroundColor: Colors.red,
                    ));
                    return;
                  }
                  if (_savedAddress == null) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text("Please add a shipping address first"),
                      backgroundColor: Colors.red,
                    ));
                    return;
                  }
                  if (_savedCard == null) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text("Please add a payment method first"),
                      backgroundColor: Colors.red,
                    ));
                    return;
                  }
                  showDialog(
                    context: context,
                    builder: (context) => Dialog(child: CustomDailog()),
                  );
                },
              ),
              Gap(70),
            ],
          ),
        ),
      ),
    );
  }
}

Widget customContainer(text, icon, isFree) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 13),
    margin: EdgeInsets.symmetric(vertical: 20),
    decoration: BoxDecoration(
      color: Colors.grey.shade200,
      borderRadius: BorderRadius.circular(100),
    ),
    child: Row(
      children: [
        CustomText(text: text, color: AppColors.primary, fontsize: 16),
        Spacer(),
        isFree ? CustomText(text: 'FREE', color: Colors.black) : SizedBox.shrink(),
        Gap(15),
        Icon(icon),
      ],
    ),
  );
}