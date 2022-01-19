import 'package:intl/intl.dart';
import 'constants.dart';

convertAndNotifyError(dynamic error){
  if (error['message'] == null)
    return Constants.errorMessages['CURFOX-ERROR-DEFAULT']!;
  if (error['message'].runtimeType == String)
    return error['message'];
  if (error['message'].runtimeType == [].runtimeType){
    String firstKey = '';
    error['message'].forEach((key, value) {
      if (firstKey == '') {
        firstKey = key;
      }
    });
    return error['message'][firstKey]['error'];
  }
}

numberWithCommas(num){
  dynamic formatter = NumberFormat('#,##,000.00');
  return formatter.format(num);
}