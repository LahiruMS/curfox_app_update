class Constants {
  static const orderKeys = {
    'pickupPending': 'key_6',
    'pickedUp': 'key_7',
    'dispatched': 'key_8',
    'deliveryPending': 'key_13',
    'delivered': 'key_14',
  };

  static const orderStatusRenderMap = {
    'key_6': 'PENDING',
    'key_7': 'PICKED UP',
    'key_8': 'DISPATCHED',
    'key_13': 'PENDING',
    'key_14': 'DELIVERED',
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
