import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shoes/controller/home_controller.dart';
import 'package:shoes/pages/productdescription.dart';
import 'package:shoes/widgets/dropdownbutton.dart';
import 'package:shoes/widgets/multi_drop_down.dart';
import 'package:shoes/widgets/productcard.dart';
class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (ctrl){
      return RefreshIndicator(
        onRefresh: () async{
          ctrl.fetchProducts();
        },
          child: Scaffold(
body: Column(
   children: [
     SizedBox(height: 30,),
     SizedBox(
       height: 50,
     child: ListView.builder(
       itemCount: ctrl.productCategories.length,
         scrollDirection: Axis.horizontal,
         itemBuilder: (context,index){
         return InkWell(
           onTap: (){
             ctrl.filterByCategory(ctrl.productCategories[index].name ?? '');
           },
           child: Padding(
             padding: const EdgeInsets.all(5.0),
             child: Chip(label: Text(
               ctrl.productCategories[index].name ?? 'Error'
             )),
           ),
         );
         }),),
     Row(
        children: [
          Flexible(
              child: DropdownButt(
              items: ['Rs: Low to High', 'Rs: High to low'],
              selectedItemText: 'Sort',
              onSelected: (selected){
                ctrl.sortByPrice(ascending: selected == 'Rs: Low to High' ? true : false);
              }
          )),
          Flexible(
              child:MultiSelectDropDown(
                  items: ['Sneakers','Adidas','Puma','Clark','Pajama'],
                  onSelectionChanged: (selectedItems){
                    ctrl.fetchByBrand(selectedItems);
                  }
              )
          ),
        ],
     ),
     Expanded(
         child: GridView.builder(
           itemCount: ctrl.productShowInUI.length,
             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                 crossAxisCount: 2,
               crossAxisSpacing: 8,
               mainAxisSpacing: 8,
               childAspectRatio: 0.7,
             ),
             itemBuilder: (context,index){
             return Productcard(
                 name: ctrl.productShowInUI[index].name??'No Name',
                 image: ctrl.productShowInUI[index].image??'url',
                 price: ctrl.productShowInUI[index].price??00,
                 offerTag: '25 % off',
                 onTap: (){
                   Get.to(Productdescription(),arguments: {'data': ctrl.productShowInUI[index]});
                 }
             );
             }
         )
     )
   ],
),
          ),

      );
    });
  }
}
