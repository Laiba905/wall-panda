import 'package:flutter/material.dart';
import 'package:wall_panda/view/widgets/category_block.dart';
import 'widgets/custom_app_bar.dart';
import 'widgets/search_bar.dart';

class Searchscreen extends StatelessWidget {
  const Searchscreen({super.key});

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
            // search bar
            Container(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 10,
                vertical: 10,
              ),
              child: CustomSearchBar(),
            ),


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
