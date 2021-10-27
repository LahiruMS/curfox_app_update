import 'package:flutter/material.dart';

class Constants {
  static const orderKeys = {
    'pickupPending': 'key_5',
    'pickedUp': 'key_6',
    'dispatched': 'key_7',
    'deliveryPending': 'key_12',
    'delivered': 'key_13',
    'partiallyDelivered': 'key_14',
  };

  static const orderKeyQueryParams = {
    'pickupPending': 'key_5',
    'pickedUp': 'key_6',
    'dispatched': 'key_7',
    'deliveryPending': 'key_12',
    'delivered': 'key_13',
    'partiallyDelivered': 'key_14',
  };

  static const orderStatusRenderMap = {
    'key_5': {'name': 'PENDING', 'color': Colors.grey},
    'key_6': {'name': 'PICKED UP', 'color': Colors.blue},
    'key_7': {'name': 'DISPATCHED', 'color': Colors.red},
    'key_12': {'name': 'PENDING', 'color': Colors.grey},
    'key_13': {'name': 'DELIVERED', 'color': Colors.red},
  };

  static final String pickupPending = "key_6";
  static final String riderPickedUp = "Key_6";
  static final String riderDispatched = "Key_8";

  //DELIVER
  static final String deliveryPending = "key_12";
  static final String deliveryDelivered = "key_13";
  static final String deliveryPartialDelivered = "key_14";
  static final String deliveryReturned = "key_15"; // Return to destination ware house.

  static final String pickedUpRiderDelivered = "key_7";

  static const errorMessages = {'CURFOX-ERROR-DEFAULT': 'Something went wrong, Please try again!'};
}
