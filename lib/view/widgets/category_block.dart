import 'package:flutter/material.dart';

class CategoryBlock extends StatelessWidget {
  const CategoryBlock({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 7),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              height: 70,
              width: 100,
              fit: BoxFit.cover,
              "https://images.pexels.com/photos/35540087/pexels-photo-35540087.jpeg?_gl=1*14vyaw3*_ga*MTUwMTkxMzAwMi4xNzgzNDgxNzM5*_ga_8JE65Q40S6*czE3ODM0ODE3MzgkbzEkZzEkdDE3ODM0ODE3NDIkajU2JGwwJGgw",
            ),
          ),
          Container(
            height: 50,
            width: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.black26,
            ),
          ),
          Positioned(
            left: 30,
            top: 25,
            child: Text("Cars", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}
