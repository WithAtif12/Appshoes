import 'package:flutter/material.dart';

class Productcard extends StatelessWidget {
  final String name;
  final String image;
  final double price;
  final String offerTag;
  final Function onTap;
  const Productcard({super.key,
    required this.name,
    required this.image,
    required this.price, required this.offerTag, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
      onTap();
      },
      child: Card(
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: Image.network(
                  image,fit: BoxFit.cover,
                  height: 120,
                  width: double.maxFinite,
                ),
              ),
              SizedBox(height: 10,),
              Text(name,style: TextStyle(
                fontSize: 16,
              ),overflow: TextOverflow.ellipsis,),
              SizedBox(height: 10,),
              Text('Rs: $price',style: TextStyle(
                fontSize: 16,
              ),
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 10,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(offerTag,style: TextStyle(
                  fontSize: 12,color: Colors.white,
                ),),
              )
            ],
          ),
        ),
      ),
    );
  }
}
