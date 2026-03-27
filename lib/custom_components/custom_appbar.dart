import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../core/colors.dart';

class Custombar extends StatelessWidget implements PreferredSizeWidget {

  const Custombar({super.key, required this.isblack});
 final bool isblack;
  @override
  Size get preferredSize => const Size.fromHeight(80);

  @override
  Widget build(BuildContext context) {
    bool isBlack = isblack;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: AppBar(
        backgroundColor: isBlack ? AppColors.primary : Colors.white,
        elevation: 0,
        centerTitle: true,
        leadingWidth: 25,
        leading: SvgPicture.asset("assets/svg/Menu (1).svg" , color: isBlack ? Colors.white :AppColors.primary ),
        title: SvgPicture.asset("assets/svg/Logo.svg",color: isBlack ? Colors.white :AppColors.primary),
          actions: [
            SvgPicture.asset("assets/svg/Search.svg",color: isBlack ? Colors.white :AppColors.primary),
            Gap(20),
            SvgPicture.asset("assets/svg/shopping bag.svg",color: isBlack ? Colors.white :AppColors.primary),
          ],

      ),
    );
  }

}

