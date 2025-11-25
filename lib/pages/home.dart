import 'package:flutter/material.dart';
import 'package:magrismart/service/widget_support.dart';

import '../model/category_model.dart';
import '../model/cerearl_crops_model.dart';
import '../model/fruit.model.dart';
import '../model/roots_crop_model.dart';
import '../model/vegetable_model.dart';
import '../service/category_data.dart';
import '../service/cereal_crops_data.dart';
import '../service/fruit_data.dart';
import '../service/root_crops_data.dart';
import '../service/vegetable_data.dart';
import 'detail_page.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<CategoryModel> categories = [];
  List<VegetableModel> vegetable= [];
  List<RootCropsModel> rootcrops = [];
  List<FruitModel> fruits = [];
  List<CerealCropsModel> cerealcrops = [];

  String track = "0";

  @override
  void initState() {
    categories = getCategories();
    vegetable = getVegetable();
    rootcrops = getRootCrops();
    fruits = getFruit();
    cerealcrops = getCerealCrops();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(left: 20, top: 50.0, bottom: 1.0),
        child: Column(
          children: [
            // Header with logo and user profile
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      "images/mylogo.png",
                      width: 200.0,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Your digital farmers market",
                      style: AppWidget.SimpleTextFieldStyle(),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(right: 20.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      "images/user.png",
                      width: 60.0,
                      height: 60.0,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 30.0),

            // Search bar
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.only(left: 10.0),
                    margin: EdgeInsets.only(right: 20.0),
                    decoration: BoxDecoration(
                      color: Color(0xFFececf8),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "Search Product...",
                        prefixIcon: Icon(
                          Icons.search,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(right: 10.0),
                  padding: EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    color: Color(0xFF1B5E20),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.search,
                    color: Colors.white,
                    size: 30.0,
                  ),
                ),
              ],
            ),

            SizedBox(height: 20.0),

            // Horizontal category list
            SizedBox(
              height: 70.0,
              child: ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return CategoryTile(
                    categories[index].name!,
                    categories[index].image!,
                    index.toString(),
                  );
                },
              ),
            ),
            SizedBox(height: 20.0),
            track == "0"?
            Expanded(
              child: Container(
                margin: EdgeInsets.only(right: 10.0),
                child: GridView.builder(
                  padding: EdgeInsets.zero,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.6,
                      mainAxisSpacing: 10.0,
                      crossAxisSpacing: 0.0),
                  itemCount: vegetable.length,
                  itemBuilder: (context, index) {
                    return VegeTitle(
                      vegetable[index].name!,
                      vegetable[index].image!,
                      vegetable[index].price!,
                      vegetable[index].description!,
                      vegetable[index].isWeightBased,
                      vegetable[index].pricePerKilo,
                    );
                  },
                ),
              ),
            ): track=="1"?
            Expanded(
              child: Container(
                margin: EdgeInsets.only(right: 10.0),
                child: GridView.builder(
                  padding: EdgeInsets.zero,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.6,
                      mainAxisSpacing: 10.0,
                      crossAxisSpacing: 10.0),
                  itemCount: rootcrops.length,
                  itemBuilder: (context, index) {
                    return VegeTitle(
                      rootcrops[index].name!,
                      rootcrops[index].image!,
                      rootcrops[index].price!,
                      rootcrops[index].description!,
                      true,
                      double.tryParse(rootcrops[index].price!.replaceAll(' per kilo', '')) ?? 0.0,
                    );
                  },
                ),
              ),
            ): track =="2"?
            Expanded(
              child: Container(
                margin: EdgeInsets.only(right: 10.0),
                child: GridView.builder(
                  padding: EdgeInsets.zero,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.6,
                      mainAxisSpacing: 10.0,
                      crossAxisSpacing: 10.0),
                  itemCount: fruits.length,
                  itemBuilder: (context, index) {
                    // Safe way to get pricePerKilo
                    double pricePerKilo = fruits[index].pricePerKilo;
                    if (pricePerKilo <= 0) {
                      // Fallback: try to parse from price string
                      pricePerKilo = double.tryParse(fruits[index].price?.replaceAll(' per kilo', '') ?? '0') ?? 0.0;
                    }
                    return VegeTitle(
                      fruits[index].name ?? 'Unknown Fruit',
                      fruits[index].image ?? 'images/placeholder.png',
                      fruits[index].price ?? 'Price not available',
                      fruits[index].price ?? 'Price not available',
                      true,
                      pricePerKilo,
                    );
                  },
                ),
              ),
            ) : track =="3"?
            Expanded(
              child: Container(
                margin: EdgeInsets.only(right: 10.0),
                child: GridView.builder(
                  padding: EdgeInsets.zero,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.6,
                      mainAxisSpacing: 10.0,
                      crossAxisSpacing: 10.0),
                  itemCount: cerealcrops.length,
                  itemBuilder: (context, index) {
                    double pricePerKilo = cerealcrops[index].pricePerKilo;
                    if (pricePerKilo <= 0) {
                      pricePerKilo = double.tryParse(cerealcrops[index].price?.replaceAll(' per kilo', '') ?? '0') ?? 0.0;
                    }
                    return VegeTitle(
                      cerealcrops[index].name ?? 'Unknown Cereal',
                      cerealcrops[index].image ?? 'images/placeholder.png',
                      cerealcrops[index].price ?? 'Price not available',
                      cerealcrops[index].description ?? 'No description available',
                      true,
                      pricePerKilo,
                    );
                  },
                ),
              ),
            ) :Container(),
          ],
        ),
      ),
    );
  }

  Widget VegeTitle(String name, String image, String price, String description, bool isWeightBased, double pricePerKilo){
    return Container(
      margin: EdgeInsets.only(right: 20.0,),
      padding: EdgeInsets.only(left: 10.0, top: 10.0),
      decoration: BoxDecoration(border: Border.all(color: Colors.black38), borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Image.asset(
              image,
              height: 150, width: 150,
              fit: BoxFit.fill,
            ),
          ),
          SizedBox(height: 10),
          Text(name, style: AppWidget.boldTextFeildStle(),),
          SizedBox(height: 5),
          Text("₱$price", style: AppWidget.priceTextFeildStle(),),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> DetailPage(
                    image: image,
                    name: name,
                    price: price,
                    description: description,
                    isWeightBased: isWeightBased,
                    pricePerKilo: pricePerKilo,
                  )));
                },
                child: Container(
                  height: 50,
                  width: 80,
                  decoration: BoxDecoration(
                      color: Color(0xFF1B5E20),
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(30.0), bottomRight: Radius.circular(20.0))
                  ),
                  child: Icon(Icons.add, color: Colors.white, size: 30.0,),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget CategoryTile(String name, String image, String categoryindex) {
    return GestureDetector(
      onTap: () {
        track = categoryindex;
        setState(() {});
      },

      child: track == categoryindex
          ? Container(
        margin: EdgeInsets.only(right: 20.0, bottom: 10.0),
        child: Material(
          elevation: 3.0,
          borderRadius: BorderRadius.circular(30),
          color: Color(0xffef2b39),
          child: Padding(
            padding: EdgeInsets.only(left: 20.0, right: 20.0),
            child: Row(
              children: [
                Image.asset(
                  image,
                  width: 50.0,
                  height: 50.0,
                  fit: BoxFit.cover,
                ),
                const SizedBox(width: 10.0),
                Text(
                  name,
                  style: AppWidget.whiteTextFieldStyle(),
                ),
              ],
            ),
          ),
        ),
      )
          : Container(
        padding: EdgeInsets.only(left: 20.0, right: 20.0),
        margin: EdgeInsets.only(right: 10.0),
        decoration: BoxDecoration(
          color: Color(0xFFececf8),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            Image.asset(
              image,
              width: 40.0,
              height: 40.0,
              fit: BoxFit.cover,
            ),
            SizedBox(width: 10.0),
            Text(
              name,
              style: AppWidget.SimpleTextFieldStyle(),
            ),
          ],
        ),
      ),
    );
  }
}