import 'package:flutter/material.dart';
import '../../../helpers/colors.dart';
import '../../widgets/roundedButton.dart';
import '../depositOrderList.dart';

class GenerateDepositButton extends StatelessWidget {
  const GenerateDepositButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width:270,
      margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
      child: RoundedButton(
        text: "Generate Deposit",
        buttonColor:AppColors.green['dark']!,
        horizontalPadding: 20,
        paddingTop: 10,
        borderRadius: 5,
        onPressed: () async {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => DepositOrderList()));
        },
      ),
    );
  }
}
