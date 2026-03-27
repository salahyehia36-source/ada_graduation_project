import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../screens/place_order.dart';
import 'custom_text.dart';

class ShippingMethod extends StatelessWidget {
  const ShippingMethod({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gap(20),
        //Shipping Method
        CustomText(text: " Shipping Method", color: Colors.black, fontsize: 20),
        Gap(1),
        customContainer("Pickup at store", Icons.keyboard_arrow_down_rounded, true,),
      ],
    );
  }
}
