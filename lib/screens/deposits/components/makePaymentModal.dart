import 'package:curfox/helpers/colors.dart';
import 'package:curfox/infrastructure/models/payment.dart';
import 'package:curfox/infrastructure/services/resourceService.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:curfox/screens/widgets/customDropdown.dart';
import 'package:curfox/screens/widgets/entryField.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';

class MakePaymentModal extends StatefulWidget {
  const MakePaymentModal({Key? key, required this.selectedDeposits, required this.refresh}) : super(key: key);
  final List<String> selectedDeposits;
  final Function refresh;

  @override
  _MakePaymentModalState createState() => _MakePaymentModalState();
}

class _MakePaymentModalState extends State<MakePaymentModal> {
  final TextEditingController _transactionNoController = new TextEditingController();
  final TextEditingController _remarkController = new TextEditingController();
  late Future<List<Payment>> future;
  dynamic selectedPaymentMethod;

  @override
  void initState() {
    super.initState();
    future = ResourceService.fetchPaymentMethods();
  }

  @override
  void dispose() {
    _transactionNoController.dispose();
    _remarkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10.0))),
        contentPadding: EdgeInsets.zero,
        content: Container(
          height: MediaQuery.of(context).orientation == Orientation.portrait ? 400 : MediaQuery.of(context).size.height,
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
            builder: (BuildContext context, AsyncSnapshot<List<Payment>> snapshot) {
              if (snapshot.hasData) {
                return Center(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        CustomDropdown(
                          selectedValue: selectedPaymentMethod != null ? selectedPaymentMethod : null,
                          itemList: snapshot.data?.map<DropdownMenuItem<String>>((Payment value) {
                            return DropdownMenuItem<String>(
                              value: value.id.toString(),
                              child: Text(
                                value.name,
                                style: TextStyle(color: Colors.black, fontSize: 18),
                              ),
                            );
                          }).toList(),
                          hint: 'Payment Method',
                          onChanged: (value) {
                            setState(() {
                              selectedPaymentMethod = value!;
                            });
                          },
                        ),
                        SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                          child: EntryField(controller: _transactionNoController, obscureText: false, label: 'Transaction Number', hint: 'Transaction Number', borderRadius: 10),
                        ),
                        SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                          child: EntryField(controller: _remarkController, obscureText: false, label: 'Enter remarks', hint: 'Enter remarks', borderRadius: 10),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        RoundedButton(
                            text: 'Make Payment',
                            buttonColor: AppColors.primary,
                            horizontalPadding: 45,
                            onPressed: () async {
                              if (selectedPaymentMethod != null) {
                              } else {
                                await showCoolAlert(context, false, 'Please select a payment method');
                              }
                            }),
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
