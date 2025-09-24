import 'package:flutter/material.dart';

class DrawerTap extends StatelessWidget {
Function onCliced;

DrawerTap(this.onCliced);

@override
  Widget build(BuildContext context) {
    return  SafeArea(
      child: Container(
        width: MediaQuery.of(context).size.width * .7,
        color: Colors.white,
        child:  Column(
             crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            Container(child: Center(child: Text("News app !",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
                fontSize:18
            ),)),
            color: Colors.green,
            height: MediaQuery.of(context).size.height * .12,),
            InkWell(
              onTap: () {
                onCliced();
              },
              child: Padding(
                padding: EdgeInsets.all(8.0),
                child: Row(children: [
                  Icon(Icons.menu_sharp),
                  SizedBox(width: 20,),
                  Text("Category",
                      style: TextStyle(fontWeight: FontWeight.w800,
                          fontSize:24 )),
                ],),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Row(children: [
                Icon(Icons.settings),
                SizedBox(width: 20,),
                Text("Setting",
                    style: TextStyle(fontWeight: FontWeight.w800,
                        fontSize:24 )),
              ],),
            ),
          ],
        ),
      ),
    );
  }
}
