import 'dart:convert';

import 'package:curfox/helpers/cacheService.dart';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/infrastructure/services/financeService.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';

class DepositDetailModal extends StatefulWidget {
  const DepositDetailModal({Key? key, required this.selectedWaybills}) : super(key: key);
  final List<String> selectedWaybills;

  @override
  _DepositDetailModalState createState() => _DepositDetailModalState();
}

class _DepositDetailModalState extends State<DepositDetailModal> {
  late Future<dynamic> future;

  @override
  void initState() {
    super.initState();
    future = FinanceService.fetchSelectedWaybillData(widget.selectedWaybills);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10.0))),
        contentPadding: EdgeInsets.zero,
        content: Container(
          height: MediaQuery.of(context).orientation == Orientation.portrait ? 450 : MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.white,
                AppColors.blue['bgGradient']!,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.all(
              Radius.circular(10.0),
            ),
          ),
          child: FutureBuilder(
            future: future,
            builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
              if (snapshot.hasData) {
                return Center(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width,
                          margin: EdgeInsets.fromLTRB(28, 0, 28, 0),
                          child: RoundedButton(
                            text: 'Generate',
                            buttonColor: AppColors.primary,
                            horizontalPadding: 45,
                            borderRadius: 10,
                            onPressed: () async {
                              String? cachedUserData = await CacheService.getUserData();
                              dynamic userData = jsonDecode(cachedUserData!);
                              String res = await FinanceService.createDeposit(widget.selectedWaybills, userData['id']!);
                              if (res == 'Success') {
                                await showCoolAlert(context, true , 'Deposit Generated Successfully');
                              } else {
                                await showCoolAlert(context, false , res);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              } else {
                return LoadingIndicator();
              }
            },
          ),
        ));
  }
}
