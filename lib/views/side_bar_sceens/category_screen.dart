
import 'package:app_web/controllers/category_controllers.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class CategoryScreen extends StatefulWidget {
  static const String id = "\category-screen";
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final CategoryController _categoryController = CategoryController();
  late String categoryName;
  dynamic _image;
  dynamic _Bannerimage;

  pickImage() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
    );

    if (result != null) {
      setState(() {
        _image = result.files.first.bytes;
      });
    } 
  }
  pickBannerImage() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
    );

    if (result != null) {
      setState(() {
        _Bannerimage = result.files.first.bytes;
      });
    } 
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              alignment: Alignment.topLeft,
              child: Text(
                'Categories',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(4.0),
            child: Divider(
              color:Colors.grey
            ),
          ),
          Row(
            children: [
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Center(
                  child: _image!=null? Image.memory(_image): Text("Category image"),
                ), 
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  width: 200,
                  child: TextFormField(
                    onChanged: (value){
                      categoryName = value;
                    },
                    validator: (value) {
                      if (value!.isNotEmpty) {
                        return null ;
                      }else{
                      return 'Please enter a category name';
                      }
                    },
                    
                    decoration: InputDecoration(
                      labelText: 'Enter Category Name',
                    ),
                  ),
                ),
              ),
              TextButton(onPressed: (){}, child: Text("Cancel")),
              ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF3C55EF)),
                          onPressed: () async {
                            if(_formKey.currentState!.validate()){
                              _categoryController.uploadCategory(
                                pickedImage: _image,
                                pickedBanner: _Bannerimage,
                                name: categoryName,
                                context: context,
                              );
                              
                            }
                          },
                          child: Text(
                            'Save',
                            style: TextStyle(
                              color: Colors.white,
                              
                            ),
                          ),
                        ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(onPressed: (){pickImage();}, child: Text("Pick image")),
          ),
      
          const Divider(color: Colors.grey,),

          Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Center(
                  child: _Bannerimage!=null? Image.memory(_Bannerimage): Text("Category Banner",style: TextStyle(color: Colors.white)),
                ), 
              ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: ElevatedButton(onPressed: (){pickBannerImage();}, child: Text("Pick Image")),
          ),
          
          const Divider(color: Colors.grey,),
        ],
      ),

    );
  }
}
