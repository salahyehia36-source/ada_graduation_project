import 'package:ada_graduation_project/custom_components/custom_appbar.dart';
import 'package:ada_graduation_project/models/list_model.dart';
import 'package:ada_graduation_project/screens/product_detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ionicons/ionicons.dart';

import '../core/colors.dart';
import '../custom_components/custom_text.dart';
import '../models/product_model.dart';
import 'checkout.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: Custombar(isblack: true),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 160,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    top: 10,
                    left: 0,
                    right: 0,
                    child: SvgPicture.asset(
                      "assets/text/10.svg",
                      width: double.infinity,
                      height: 170,
                    ),
                  ),
                  Positioned(
                    top: 40,
                    left: 0,
                    right: 0,
                    child: SvgPicture.asset("assets/text/October.svg"),
                  ),
                  Positioned(
                    top: 85,
                    left: 0,
                    right: 0,
                    child: SvgPicture.asset("assets/text/Collection.svg"),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                children: [
                  Image.asset("assets/images/image 20.png"),
                  Gap(20),
                  GridView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: ProductModel.products.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 0,
                      crossAxisSpacing: 15,
                      childAspectRatio: 0.53,
                    ),
                    itemBuilder: (context, index) {
                      final item = ProductModel.products[index];
                      return GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProductDetail(
                              image: item.image,
                              name: item.name,
                              price: item.price,
                              description: item.description,
                            ),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(item.image),
                            Gap(10),
                            CustomText(text: item.name),
                            CustomText(
                              text: item.description,
                              color: Colors.grey,
                            ),
                            Gap(9),
                            CustomText(
                              text: "\$ ${item.price?.toString() ?? '0'}",
                              color: Colors.red.shade200,
                              fontsize: 20,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  Gap(5),
                  CustomText(
                    text: "You are also like".toUpperCase(),
                    fontsize: 26,
                  ),
                  Gap(40),
                  Image.asset("assets/images/line.png", width: 190),
                  Gap(10),
                  SizedBox(
                    height: 400,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: ListModel.covers.length,
                      itemBuilder: (context, index) {
                        final item = ListModel.covers[index];
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.asset(
                                item.image,
                                height: 350,
                                fit: BoxFit.cover,
                              ),
                              Gap(10),
                              CustomText(text: item.name),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Ionicons.logo_twitter, color: Colors.white),
                          Gap(15),
                          Icon(Ionicons.logo_instagram, color: Colors.white),
                          Gap(15),
                          Icon(Ionicons.logo_youtube, color: Colors.white),
                        ],
                      ),
                      Gap(20),
                      Image.asset("assets/images/line.png", width: 190),
                      Gap(20),
                      CustomText(
                        text:
                            "support@openui.design \n        +60 825 876 \n 08:00 - 22:00 - Everyday",
                        max: 3,
                        height: 2.5,
                      ),
                      Gap(20),
                      Image.asset(
                        "assets/images/line.png",
                        width: 190,
                        color: Colors.white,
                      ),
                      Gap(20),
                      CustomText(
                        text: "About     Contact      Blog",
                        max: 3,
                        height: 2.5,
                      ),
                      Gap(20),
                      Container(
                        width: double.infinity,
                        color: Colors.grey.shade400,
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 30.0, top: 10),
                          child: Center(
                            child: CustomText(
                              max: 3,
                              height: 2.5,
                              text: "Copyright© OpenUI All Rights Reserved.",
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
