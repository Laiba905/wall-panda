import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:wall_panda/view/widgets/category_block.dart';
import 'widgets/custom_app_bar.dart';
import 'widgets/search_bar.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // app bar
      appBar: AppBar(
        centerTitle: true,
        elevation: 0.0,
        backgroundColor: Colors.white,
        title: CustomAppBar(word1: "Wall", word2: "Panda"),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            Stack(
              children: [
                Image.network(
                    height: 150,
                    width: MediaQuery.of(context).size.width,
                    fit: BoxFit.cover,
                    "https://images.pexels.com/photos/3218443/pexels-photo-3218443.jpeg?_gl=1*103cfei*_ga*MTUwMTkxMzAwMi4xNzgzNDgxNzM5*_ga_8JE65Q40S6*czE3ODM0ODczOTckbzMkZzEkdDE3ODM0ODg0MjAkajU5JGwwJGgw"
                ),

                Container(
                  height: 150,
                  width: MediaQuery.of(context).size.width,
                  color: Colors.black38,
                ),
                
                Positioned(
                  left: 150,
                  top: 40,
                  child: Column(
                    children: [
                      Text("Category", style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w400)),
                      Text("Mountains", style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                
                
              ],
            ),

            SizedBox(height: 20),

            // wallpapers
            Container(
              margin: EdgeInsets.symmetric(horizontal: 10),
              height: MediaQuery.of(context).size.height,
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 13,
                  mainAxisSpacing: 10,
                  mainAxisExtent: 400,
                ),
                physics: BouncingScrollPhysics(),
                itemCount: 16,
                itemBuilder: ((context, index) => Container(
                  height: 500,
                  width: 50,

                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      fit: BoxFit.cover,
                      "https://images.pexels.com/photos/33740278/pexels-photo-33740278.jpeg?_gl=1*1t7ovdo*_ga*MTUwMTkxMzAwMi4xNzgzNDgxNzM5*_ga_8JE65Q40S6*czE3ODM0ODczOTckbzMkZzEkdDE3ODM0ODc0MTUkajQyJGwwJGgw",
                    ),
                  ),
                )),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
