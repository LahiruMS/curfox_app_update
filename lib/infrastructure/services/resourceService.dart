import 'package:curfox/infrastructure/models/data/warehouse.dart';
import 'apiService.dart';

class ResourceService {

  static const warehouseResource = '/admin/warehouse';

  static Future<List<Warehouse>> fetchAssignedWarehouses(filterQuery) async {
    final response = await ApiService.get('$warehouseResource/assigned-warehouses?$filterQuery', 200);
    try{
      List data = response["data"];
      return data.map((data) => Warehouse.fromJson(data)).toList();
    } catch(e) {
      return response;
    }
  }
}
