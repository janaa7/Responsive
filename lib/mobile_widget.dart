import 'package:flutter/material.dart';

class MobileWidget extends StatelessWidget {
  const MobileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
        body:
      Column(
        children: [
          SizedBox(height :height * 0.5,
           child:
          ListView.builder(
            itemCount: 2,


              itemBuilder: (context,index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
                child: Container(

                  height: height*0.2,
                  width: double.infinity,
                  decoration:
                  BoxDecoration(
                    color: Colors.deepPurple,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Container(
                    child:


                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row
                        (
                        children: [
                          ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.asset("assets/images/jana.jpg",
                                width: 100,
                                height: 140,)
                          ),
                          SizedBox(width:12),
                          Column(

                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Jana Abdelfattah",style: TextStyle(
                                  fontWeight: FontWeight.bold,fontSize: 18
                              )),
                              Text("Flutter developer",style: TextStyle(
                                  fontWeight: FontWeight.bold,fontSize: 12
                                  ,color: Colors.grey))
                            ],
                          )
                        ],
                      ),
                    ),),
                ),
              );
              }
                ))
        ],
      )
      ,
    );
  }
}
