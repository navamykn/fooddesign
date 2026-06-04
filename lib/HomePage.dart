import 'package:flutter/material.dart';

import 'Database.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: Icon(Icons.arrow_back,color:Colors.white),
        title: Text(
          "Cuisines",
           style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        actions: [Icon(Icons.more_vert,color: Colors.white)]
      ),
      body: GridView.builder(
        itemCount: Database.itemList.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
           crossAxisCount: 2,crossAxisSpacing: 10, mainAxisSpacing: 10),
        itemBuilder: (context,index ){
          return Container(
            color: Colors.black,
            child: Column(
              children:[
                Container(
                  height: 190,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      image: AssetImage(
                        Database.itemList[index]["image"]!),
                        fit: BoxFit.cover)),
                        ),
                        SizedBox(height: 5),
                Text(Database.itemList[index]["title"]!,style: TextStyle(color: Colors.white)),
                Text(Database.itemList[index]["places"]!,style: TextStyle(color: Colors.grey),),
              ],
            ));
       }));
  }
}

