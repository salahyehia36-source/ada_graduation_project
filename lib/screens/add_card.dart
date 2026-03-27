import 'package:ada_graduation_project/custom_components/header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:gap/gap.dart';

import '../custom_components/custom_appbar.dart';
import '../custom_components/custom_button.dart';

class AddCard extends StatefulWidget {
  final Map<String, String>? initialData;

  const AddCard({super.key, this.initialData});

  @override
  State<AddCard> createState() => _AddCardState();
}

class _AddCardState extends State<AddCard> {
  String cardNumber = '';
  String expiryDate = '';
  String cardName = '';
  String cvvCode = '';
  bool isShow = false;
  String cardType = 'visa';
  final _Key = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      cardNumber = widget.initialData!['Number'] ?? '';
      expiryDate = widget.initialData!['expiryDate'] ?? '';
      cardName   = widget.initialData!['Name'] ?? '';
      cvvCode    = widget.initialData!['cvv'] ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: Custombar(isblack: false),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Header(title: "Payment Method"),
                Gap(13),
                CreditCardWidget(
                  cardNumber: cardNumber,
                  expiryDate: expiryDate,
                  cardHolderName: cardName,
                  cvvCode: cvvCode,
                  showBackView: isShow,
                  onCreditCardWidgetChange: (v) {},
                  cardBgColor: Colors.black,
                  obscureCardCvv: false,
                  obscureCardNumber: false,
                  isHolderNameVisible: true,
                  width: MediaQuery.of(context).size.width * 0.9,
                  height: 180,
                ),
                CreditCardForm(
                  formKey: _Key,
                  cardNumber: cardNumber,
                  expiryDate: expiryDate,
                  cardHolderName: cardName,
                  cvvCode: cvvCode,
                  onCreditCardModelChange: (onCreditCardModelChange),
                  isCardHolderNameUpperCase: true,
                  obscureCvv: false,
                ),
                Gap(80),
                CustomButton(
                  isSvgg: false,
                  title: "Place Order",
                  onTap: () {
                    if (!_Key.currentState!.validate()) return;
                    final data = {
                      'Number': cardNumber,
                      'expiryDate': expiryDate,
                      'Name': cardName,
                      'cvv': cvvCode,
                      'type': cardType,
                    };
                    Navigator.pop(context, data);
                  },
                ),
                Gap(70),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void onCreditCardModelChange(CreditCardModel data) {
    setState(() {
      cardNumber = data.cardNumber;
      expiryDate = data.expiryDate;
      cardName = data.cardHolderName;
      cvvCode = data.cvvCode;
      isShow = data.isCvvFocused;
      if (cardNumber.startsWith('4')) {
        cardType = 'visa';
      } else if (cardNumber.startsWith('5')) {
        cardType = 'mastercard';
      } else if (cardNumber.startsWith('3')) {
        cardType = 'amex';
      }
    });
  }
}