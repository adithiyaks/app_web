import 'package:flutter/material.dart';
import 'package:app_web/global_variables.dart';
import 'package:app_web/models/category.dart';
import 'package:app_web/services/manage_http_response.dart';
import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:http/http.dart' as http;
class CategoryController{
  uploadCategory({required dynamic pickedImage,required dynamic pickedBanner, required String name,required context}) async {
    try {
      final cloudinary = CloudinaryPublic("dwxqi8qxj", "ouzfusdd");

      //Upload image

      CloudinaryResponse imageResponse = await cloudinary.uploadFile(
        CloudinaryFile.fromBytesData(pickedImage, identifier: 'pickedImage',folder: 'categoryImages'),
      );

      String image = imageResponse.secureUrl;

      CloudinaryResponse bannerRespose = await cloudinary.uploadFile(CloudinaryFile.fromBytesData(pickedBanner, identifier: 'pickedBanner',folder:'categoryImages'));
      
      String banner = bannerRespose.secureUrl;

      Category category = Category(
        id:"",
        name: name,
        image: image,
        banner: banner,
      );  
      http.Response response = await http.post(Uri.parse("$uri/api/categories"),
        body: category.toJson(),
        headers: <String,String>{
          "Content-Type": "application/json; charset=UTF-8",
      }
      );
      manageHttpResponse(response: response, context: context, onSuccess:(){
        showSnackbar(context, "Category uploaded successfully");
      } );

    } catch (e) {
      print("Error uploading to cloudinary: $e");
      // Handle the error appropriately, e.g., log it or show a message to the user
      
    }
  }
}
void showSnackbar(BuildContext context, String title) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(title),
    ),
  );
}