import 'package:audioplayers/audioplayers.dart';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/screens/homePage/homePage.dart';
import 'package:curfox/screens/orders/components/methods/commonFunctions.dart';
import 'package:curfox/screens/orders/components/orderAppBar.dart';
import 'package:curfox/screens/orders/orderDelivery.dart';
import 'package:curfox/screens/orders/orderDeliveryPartial.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:lottie/lottie.dart';
import 'package:page_transition/page_transition.dart';

class Scanner extends StatefulWidget {
  const Scanner({Key? key, required this.scanType}) : super(key: key);
  final String scanType;

  @override
  _ScannerState createState() => _ScannerState();
}

class _ScannerState extends State<Scanner> {
  List<String> selectedWaybills = [];
  String selectedStatus = "";
  List<String> actions = [];
  dynamic progress;
  late AudioCache audioPlayer = new AudioCache();

  @override
  void initState() {
    super.initState();
    initActions();
  }

  initActions() {
    List<String> possibleStatuses = ['pickedUp', 'dispatched', 'delivered','delivered-pickup','partiallyDelivered','returned'];
    for (String status in possibleStatuses) {
      actions.add(Constants.orderKeys[status]!);
    }
  }

  buildButtons() {
    return [
      RoundedButton(
        text: 'Start Scanning',
        buttonColor: AppColors.primary,
        horizontalPadding: 45,
        paddingTop: 0,
        borderRadius: 5,
        onPressed: () {
          startScanning();
        },
      ),
      SizedBox(
        height: MediaQuery.of(context).orientation == Orientation.portrait ? 10 : 0,
        width: MediaQuery.of(context).orientation == Orientation.portrait ? 0 : 10,
      ),
      RoundedButton(
        text: 'Clear Waybills',
        buttonColor: AppColors.red['light']!,
        horizontalPadding: 48,
        paddingTop: 0,
        borderRadius: 5,
        onPressed: () {
          setState(() {
            selectedWaybills.clear();
          });
        },
      ),
    ];
  }

  String capitalizeFirstLetter (String? word) {
    return word.toString()[0] + word.toString().toLowerCase().substring(1);
  }

  Future<void> startScanning() async {
    try {
      FlutterBarcodeScanner.getBarcodeStreamReceiver("#ff6666", "Return", false, widget.scanType == 'Barcode Submit' ? ScanMode.BARCODE : ScanMode.QR)!.listen(
        (barcode) {
          if (!selectedWaybills.contains(barcode) && barcode != '-1') {
            audioPlayer.play('audio/beep.mp3');
            setState(() {
              selectedWaybills.add(barcode);
            });
          }
          print(barcode);
        },
      );
    } on PlatformException {
      print('Failed to get platform version.');
    }
    if (!mounted) return;
  }

  Future<bool> _onBackPressed() async {
    Navigator.pushReplacement(
      context,
      PageTransition(type: PageTransitionType.topToBottom, duration: Duration(milliseconds: 250), curve: Curves.ease, child: HomePage()),
    );
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onBackPressed,
      child: ProgressHUD(
        child: Builder(
          builder: (context) {
            progress = ProgressHUD.of(context);
            return Scaffold(
              appBar: orderAppBar(context, title: 'Scan Waybills', onBackPressed: _onBackPressed, showHomeIcon: false),
              body: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white,
                      AppColors.blue['bgGradient']!,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          MediaQuery.of(context).orientation == Orientation.portrait
                              ? Container(
                                  width: MediaQuery.of(context).size.width * 0.85,
                                  height: MediaQuery.of(context).size.width * 0.85,
                                  child: Lottie.asset(
                                    'assets/animations/${widget.scanType == 'Barcode Submit' ? 'barcodeScan' : 'QRScan'}.json',
                                  ),
                                )
                              : Container(),
                          SizedBox(
                            height: MediaQuery.of(context).orientation == Orientation.portrait ? 0 : 25,
                          ),
                          Container(
                            height: 50,
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  blurRadius: 12,
                                  offset: Offset(0, 2),
                                ),
                              ],
                              color: selectedWaybills.isEmpty ? AppColors.primary : Colors.white,
                            ),
                            child: selectedWaybills.isEmpty
                                ? Center(
                                    child: Text(
                                      'No Waybills Selected',
                                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                                    ),
                                  )
                                : ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: selectedWaybills.length,
                                    itemBuilder: (context, index) {
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 2),
                                        child: Container(
                                          width: 100,
                                          decoration: BoxDecoration(
                                            color: AppColors.primary,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black.withOpacity(0.3),
                                                blurRadius: 2,
                                                offset: Offset(0, 1),
                                              ),
                                            ],
                                          ),
                                          child: Center(
                                            child: Text(
                                              selectedWaybills[index],
                                              style: TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                          ),
                          Expanded(
                            child: MediaQuery.of(context).orientation == Orientation.portrait
                                ? Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: buildButtons(),
                                  )
                                : Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: buildButtons(),
                                  ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 60,
                      width: MediaQuery.of(context).size.width,
                      padding: EdgeInsets.symmetric(horizontal: 30),
                      decoration: BoxDecoration(
                        color: AppColors.gray['dark'],
                        border: Border.all(width: 1),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          dropdownColor: Colors.white,
                          value: selectedStatus != "" ? selectedStatus : null,
                          selectedItemBuilder: (BuildContext context) {
                            return actions.map<DropdownMenuItem<String>>((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(
                                  value == Constants.orderKeys['delivered-pickup'] ? 'Delivered - Pickup-Rider': value == Constants.orderKeys['partiallyDelivered'] ? 'Partially Delivered' : capitalizeFirstLetter(Constants.orderStatusMap[value]!['name'].toString()),
                                  style: TextStyle(
                                    color: Colors.white,
                                  ),
                                ),
                              );
                            }).toList();
                          },
                          items: actions.map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(
                                value == Constants.orderKeys['delivered-pickup'] ? 'Delivered - Pickup-Rider': value == Constants.orderKeys['partiallyDelivered'] ? 'Partially Delivered' : capitalizeFirstLetter(Constants.orderStatusMap[value]!['name'].toString()),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedStatus = value!;
                            });
                          },
                          hint: Center(child: Text("Select status", style: TextStyle(color: Colors.white))),
                          disabledHint: Text("Disabled"),
                          style: TextStyle(color: Colors.black, fontSize: 19),
                          icon: Icon(Icons.arrow_drop_down_circle, color: Colors.white),
                        ),
                      ),
                    ),
                    // SizedBox(height: 5,),
                    GestureDetector(
                      onTap: () async {
                        if (selectedWaybills.isEmpty) {
                          await showCoolAlert(context, false, 'Please scan waybills first');
                        } else {
                          if (selectedStatus == Constants.orderKeys['delivered'] || selectedStatus == Constants.orderKeys['delivered-pickup'] || selectedStatus == Constants.orderKeys['partiallyDelivered']) {
                            if (selectedWaybills.length > 1) {
                              await showCoolAlert(context, false, 'Multiple waybills cannot be submitted under delivered and partially delivered options');
                            } else {
                              if (selectedStatus == Constants.orderKeys['delivered'] || selectedStatus == Constants.orderKeys['delivered-pickup']) {
                                Navigator.push(context, new MaterialPageRoute(builder: (context) => OrderDelivery(waybillNo: selectedWaybills[0], deliveryKey: selectedStatus, refresh: () {
                                  setState(() {
                                    selectedWaybills.clear();
                                  });
                                })));
                              }else{
                                Navigator.push(context, new MaterialPageRoute(builder: (context) => OrderDeliveryPartial(waybillNo: selectedWaybills[0], refresh: () {
                                  setState(() {
                                    selectedWaybills.clear();
                                  });
                                })));
                              }
                            }
                          } else {
                            updateOrderStatus(context, selectedWaybills, selectedStatus, "Orders updated successfully", progress, otherDetails: {}, onSuccess: () {
                              setState(() {
                                selectedWaybills.clear();
                              });
                            });
                          }
                        }
                      },
                      child: Container(
                        height: 60,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 5,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            "Submit",
                            style: TextStyle(
                              fontSize: 20,
                              color: Color(0xFFf0f0f0),
                              fontFamily: 'OpenSans',
                              fontWeight: FontWeight.w600,
                              shadows: <Shadow>[
                                Shadow(
                                  offset: Offset(0, 0),
                                  blurRadius: 15.0,
                                  color: Colors.black38,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
