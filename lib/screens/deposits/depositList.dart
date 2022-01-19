import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/infrastructure/models/deposit.dart';
import 'package:curfox/infrastructure/services/financeService.dart';
import 'package:curfox/screens/homePage/homePage.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:curfox/screens/widgets/customAppbar.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:curfox/screens/widgets/noDataComponent.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

class DepositList extends StatefulWidget {
  const DepositList({Key? key}) : super(key: key);

  @override
  _DepositListState createState() => _DepositListState();
}

class _DepositListState extends State<DepositList> {
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey = new GlobalKey<RefreshIndicatorState>();

  bool submitSelected = false;
  List<String> selectedDeposits = [];

  @override
  void initState() {
    super.initState();
  }

  Future<dynamic> _refresh() async {
    setState(() {});
    return false;
  }

  Future<dynamic> _getDeposits() async {
    return FinanceService.fetchDeposits();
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
      child: Scaffold(
        appBar: customAppbar(context, onBackPressed: _onBackPressed),
        body: Builder(
          builder: (BuildContext context) {
            return Container(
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
              child: SingleChildScrollView(

                child: RefreshIndicator(
                key: _refreshIndicatorKey,
                onRefresh: _refresh,
                color: AppColors.primary,
                child: FutureBuilder<dynamic>(
                  future: _getDeposits(),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      if (snapshot.data!.isNotEmpty) {
                        return NotificationListener<OverscrollIndicatorNotification>(
                          onNotification: (overscroll) {
                            overscroll.disallowGlow();
                            return false;
                          },
                          child: ListView.builder(
                              itemCount: snapshot.data!.length + 1,
                              itemBuilder: (BuildContext context, int index) {
                                if (index == 0) {
                                  return  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      submitSelected
                                          ? Container(
                                        margin: EdgeInsets.fromLTRB(0, 0, 20, 10),
                                        child: RoundedButton(
                                          text: "Make Payment",
                                          buttonColor: AppColors.success,
                                          horizontalPadding: !submitSelected ? 30 : 40,
                                          paddingTop: 10,
                                          borderRadius: 10,
                                          onPressed: () async {
                                            if (selectedDeposits.isNotEmpty) {
                                              // return showDialog(
                                              //     context: context,
                                              //     builder: (BuildContext context) {
                                              //
                                              //     });
                                            } else {
                                              await showCoolAlert(context, false, "No deposits selected");
                                            }
                                          },
                                        ),
                                      )
                                          : Container(),
                                      Container(
                                        margin: EdgeInsets.fromLTRB(0, 0, 20, 10),
                                        child: RoundedButton(
                                          text: !submitSelected ? "Select all" : "Cancel",
                                          buttonColor: !submitSelected ? AppColors.primary : AppColors.red['light']!,
                                          horizontalPadding: !submitSelected ? 30 : 37,
                                          paddingTop: 10,
                                          borderRadius: 10,
                                          onPressed: () {
                                            setState(() {
                                              selectedDeposits.clear();
                                              if (!submitSelected) {
                                                for (dynamic deposit in snapshot.data['data']!) {
                                                  selectedDeposits.add(deposit['id'].toString());
                                                }
                                              }
                                              submitSelected = !submitSelected;
                                            });
                                          },
                                        ),
                                      ),
                                    ],
                                  );
                                } else {
                                  String key = snapshot.data![index - 1].status.key;
                                  dynamic status = Constants.orderStatusMap[key]!['name'];
                                  dynamic statusColor = Constants.orderStatusMap[key]!['color'];
                                  String refNo = snapshot.data![index - 1].waybillNo;
                                  return Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      AnimatedContainer(
                                        duration: Duration(milliseconds: 200),
                                        width: submitSelected ? 60 : 0,
                                        child: Center(
                                          child: GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                if (selectedDeposits.contains(waybillNo)) {
                                                  selectedDeposits.remove(waybillNo);
                                                } else {
                                                  selectedDeposits.add(waybillNo);
                                                }
                                              });
                                            },
                                            child: AnimatedContainer(
                                              width: 35,
                                              height: 35,
                                              duration: Duration(milliseconds: 200),
                                              decoration: BoxDecoration(
                                                color: selectedDeposits.contains(waybillNo) ? AppColors.primary : Colors.white,
                                                borderRadius: BorderRadius.circular(5),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.grey.withOpacity(0.3),
                                                    blurRadius: 8,
                                                    offset: Offset(1, 1),
                                                  ),
                                                ],
                                              ),
                                              child: submitSelected
                                                  ? Icon(
                                                Icons.check,
                                                color: selectedDeposits.contains(waybillNo) ? Colors.white : Colors.black,
                                              )
                                                  : Container(),
                                            ),
                                          ),
                                        ),
                                      ),
                                      AnimatedContainer(
                                        duration: Duration(milliseconds: 200),
                                        width: submitSelected ? MediaQuery.of(context).size.width - 60 : MediaQuery.of(context).size.width,
                                        child: Container(
                                          margin: EdgeInsets.only(left: !submitSelected ? 20 : 0, top: 10, right: 20, bottom: 10),
                                          width: double.infinity,
                                          height: 50,
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                Colors.white,
                                                AppColors.blue['bgGradientLight']!,
                                              ],
                                              begin: Alignment.topCenter,
                                              end: Alignment.bottomCenter,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.grey.withOpacity(0.2),
                                                blurRadius: 12,
                                                offset: Offset(0, 2),
                                              ),
                                            ],
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                flex: 3,
                                                child: Padding(
                                                  padding: EdgeInsets.only(left: 20),
                                                  child: Text(
                                                    snapshot.data![index - 1].waybillNo,
                                                    style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 17),
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 2,
                                                child: Container(
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(
                                                    color: statusColor,
                                                    borderRadius: BorderRadius.only(
                                                      topRight: Radius.circular(10),
                                                      bottomRight: Radius.circular(10),
                                                      topLeft: Radius.circular(3),
                                                      bottomLeft: Radius.circular(3),
                                                    ),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      status,
                                                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                                                    ),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                }
                              }),
                        );
                      } else {
                        return NoDataComponent(animationFile: 'emptyBox', text: 'You have no deposits created');
                      }
                    } else {
                      return Padding(
                        padding: const EdgeInsets.fromLTRB(0, 0, 0, 40),
                        child: LoadingIndicator(),
                      );
                    }
                  },
                ),
              ),
              ),
            );
          },
        ),
      ),
    );
  }
}
