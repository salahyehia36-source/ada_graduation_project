import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../custom_components/custom_appbar.dart';
import '../custom_components/custom_button.dart';
import '../custom_components/custom_text.dart';
import '../custom_components/header.dart';
import '../core/colors.dart';

class PromoCode extends StatefulWidget {
  final String? initialCode;

  const PromoCode({super.key, this.initialCode});

  @override
  State<PromoCode> createState() => _PromoCodeState();
}

class _PromoCodeState extends State<PromoCode> {
  final _controller = TextEditingController();
  String? _message;
  bool _isValid = false;


  final Map<String, int> _validCodes = {
    "FASHION10": 10,
    "SAVE20": 20,
    "ADA50": 50,
  };

  @override
  void initState() {
    super.initState();
    if (widget.initialCode != null) {
      _controller.text = widget.initialCode!;
      _isValid = true;
      final discount = _validCodes[widget.initialCode!] ?? 0;
      _message = "Promo code applied! $discount% off";
    }
  }

  void _applyPromo() {
    final code = _controller.text.trim().toUpperCase();
    if (_validCodes.containsKey(code)) {
      setState(() {
        _isValid = true;
        _message = "Promo code applied! ${_validCodes[code]}% off";
      });
    } else {
      setState(() {
        _isValid = false;
        _message = "Invalid promo code, try again.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Custombar(isblack: false),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Header(title: "Promo Code"),
            Gap(30),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _message == null
                      ? Colors.grey.shade300
                      : _isValid
                      ? Colors.green
                      : Colors.red,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      textCapitalization: TextCapitalization.characters,
                      decoration: InputDecoration(
                        hintText: "Enter promo code",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: _applyPromo,
                    child: CustomText(
                      text: "Apply",
                      color: AppColors.primary,
                      fontsize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Gap(10),
            if (_message != null)
              CustomText(
                text: _message!,
                color: _isValid ? Colors.green : Colors.red,
                fontsize: 13,
              ),
            Spacer(),
            CustomButton(
              isSvgg: false,
              title: "Confirm",
              onTap: () {
                if (_isValid) {
                  final code = _controller.text.trim().toUpperCase();

                  Navigator.pop(context, {
                    'code': code,
                    'discount': _validCodes[code],
                  });
                } else {
                  _applyPromo();
                }
              },
            ),
            Gap(70),
          ],
        ),
      ),
    );
  }
}