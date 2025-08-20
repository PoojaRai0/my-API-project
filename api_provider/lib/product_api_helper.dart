import 'dart:convert';
import 'dart:math';

import 'package:api_provider/product_model.dart';
import 'package:http/http.dart' as http;
class ProductApiHelper {
  static Future<List<ProductModel>?> getAllProductData()async{
    var response=await http.get(Uri.parse("https://fakestoreapi.com/products"));
    if(response.statusCode==200){
      var resBody=response.body;//getting data from api in string format.

      List<dynamic>jsonBody=jsonDecode(resBody);//converting json string format to list.

      var convertModel=jsonBody.map((type)=>ProductModel.jsonModel(type),).toList();//problem.

      return convertModel;
    }
    return null;
  }

  static Future<ProductModel?> postAllProductData(Map<String,dynamic>data)async{
    var response=await http.post(Uri.parse("https://fakestoreapi.com/products"),body: data);
    if(response.statusCode==201){
      var resBody=response.body;//getting data from api in string format.

    dynamic jsonBody=jsonDecode(resBody);//converting json string format to list.

      var convertModel=ProductModel.jsonModel(jsonBody);//problem.

      return convertModel;
    }
    return null;
  }


  static Future<ProductModel?> updateProductApiData(Map<String,dynamic>data)async{
    var response=await http.put(Uri.parse("https://fakestoreapi.com/products/${data['id']}"),body: data);
    if(response.statusCode==200){
      var resBody=response.body;//getting data from api in string format.

    dynamic jsonBody=jsonDecode(resBody);//converting json string format to list.

      var convertModel=ProductModel.jsonModel(jsonBody);//problem.

      return convertModel;
    }
    return null;
  }
  static Future<String?>deleteProductApi(int id)async{
    var response=await http.delete(Uri.parse("https://fakestoreapi.com/products/$id"));
    if(response.statusCode==200){
      return "success";
    }
    return null;
  }


}