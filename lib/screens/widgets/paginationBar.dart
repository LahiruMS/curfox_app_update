import 'package:curfox/helpers/colors.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

class PaginationBar extends StatelessWidget {
  const PaginationBar({Key? key, required this.meta, required this.hasNextPage, required this.currentPage, required this.onLeftTap, required this.onRightTap, this.refreshFunction}) : super(key: key);
  final dynamic meta;
  final bool hasNextPage;
  final int currentPage;
  final dynamic onLeftTap;
  final dynamic onRightTap;
  final dynamic refreshFunction;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(0, 15, 0, 15),
      decoration: BoxDecoration(color: AppColors.primary, boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.7), spreadRadius: 0, blurRadius: 6, offset: Offset(-0, -1))]),
      child: Row(
        children: [
          SizedBox(width: 20),
          Text(
            '${meta['from']} to ${meta['to']} of ${meta['total']} entries',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Spacer(),
          Transform.rotate(
            angle: -math.pi,
            child: Opacity(
              opacity: currentPage != 1 ? 1 : 0.6,
              child: GestureDetector(
                onTap: () {
                  if (currentPage != 1) {
                    onLeftTap();
                    refreshFunction();
                  }
                },
                child: Container(
                  width: 30,
                  height: 30,
                  child: Icon(
                    Icons.double_arrow,
                    size: 20,
                  ),
                  decoration: BoxDecoration(shape: BoxShape.circle, color: Color(0xFFe0f2f1)),
                ),
              ),
            ),
          ),
          SizedBox(width: 10),
          Opacity(
            opacity: !hasNextPage ? 0.6 : 1,
            child: GestureDetector(
              onTap: () {
                if (hasNextPage) {
                  onRightTap();
                  refreshFunction();
                }
              },
              child: Container(
                width: 30,
                height: 30,
                child: Icon(
                  Icons.double_arrow,
                  size: 20,
                ),
                decoration: BoxDecoration(shape: BoxShape.circle, color: Color(0xFFe0f2f1)),
              ),
            ),
          ),
          SizedBox(width: 20),
        ],
      ),
    );
  }
}
