import 'package:api_provider/product_api_helper.dart';
import 'package:api_provider/product_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProductProvider with ChangeNotifier {
  var titleController=TextEditingController();
  var priceController=TextEditingController();
  var descriptionController=TextEditingController();
  var categoryController=TextEditingController();
  var imageController=TextEditingController();
  List<ProductModel>productList=[];
  getProduct()async{
    var products=await ProductApiHelper.getAllProductData();
    if(products!=null){
      productList.clear();
      productList.addAll(products);
      notifyListeners();
    }
  }
  addProduct(BuildContext context)async{
    var data={
      "title":titleController.text,
      "price":priceController.text,
      "description":descriptionController.text,
      "category":categoryController.text,
      "image":imageController.text,
    };
    var response=await ProductApiHelper.postAllProductData(data);
    if(response!=null){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Data added successfully")));
      getProduct();
    }
  }
}