import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:shoes/model/user/product.dart';
class Productdescription extends StatefulWidget {
  const Productdescription({super.key});

  @override
  State<Productdescription> createState() => _ProductdescriptionState();
}

class _ProductdescriptionState extends State<Productdescription> {
  @override
  Widget build(BuildContext context) {
    Product product = Get.arguments['data'];
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Product Details'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:  CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: Image.network(
                product.image ?? '',fit: BoxFit.cover,
                width: double.maxFinite,
                height: 200,
              ),
            ),
            SizedBox(height: 20,),
            Text(product.name?? '' ,style: TextStyle(
              fontSize: 24,fontWeight: FontWeight.bold,
            ),),
            SizedBox(height: 20,),
            Text(product.description??'',style: TextStyle(
              fontSize: 18,height: 1.5,
            ),),
            SizedBox(height: 20,),
            Text('Rs: ${product.price?? ''}',style: TextStyle(
              fontSize: 20,color: Colors.green,fontWeight: FontWeight.bold,
            ),),
            SizedBox(height: 20,),
            TextField(
              maxLines: 3,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                labelText: 'Enter your billing address',
              ),
            ),
            SizedBox(height: 50,),
            SizedBox(
              height: 45,
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.indigoAccent,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Center(
                    child: Text('Buy Now',style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
