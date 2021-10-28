import 'package:curfox/helpers/colors.dart';

class Constants {
  static final orderKeys = {
    'pickupPending': 'key_5',
    'pickedUp': 'key_6',
    'delivered-pickup': 'key_7',
    'dispatched': 'key_8',
    'deliveryPending': 'key_12',
    'delivered': 'key_13',
    'partiallyDelivered': 'key_14',
    'returned': 'key_15',
  };

  static final orderStatusRenderMap = {
    'key_5': {'name': 'PENDING', 'color': AppColors.gray['dark']},
    'key_6': {'name': 'PICKED UP', 'color': AppColors.primary},
    'key_7': {'name': 'DELIVERED', 'color': AppColors.primary},
    'key_8': {'name': 'DISPATCHED', 'color': AppColors.red['light']},
    'key_12': {'name': 'PENDING', 'color': AppColors.gray['dark']},
    'key_13': {'name': 'DELIVERED', 'color': AppColors.primary},
    'key_14': {'name': 'PARTIAL', 'color': AppColors.orange['light']},
    'key_15': {'name': 'RETURNED', 'color': AppColors.red['light']},
  };

  static final errorMessages = {'CURFOX-ERROR-DEFAULT': 'Something went wrong, Please try again!'};
}
