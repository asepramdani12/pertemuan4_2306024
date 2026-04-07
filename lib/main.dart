import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: MyApp(name:"Teknik Informatika", year: 2026),
    )
  );
}

class MyApp extends StatelessWidget{
  //inisialisasi
  final int year;
  final String name;

  //constructor 
  MyApp({required this.year, required this.name});


  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 96, 95, 160),
        title: Text("pertemuan 4"),
      ),
      body: NumberScreen()
    );
  }
}

class NumberScreen extends StatefulWidget{
  @override
  //meembuat state
  _NumberScreenState createState()=> _NumberScreenState();
}

//membuat class state
class _NumberScreenState extends State<NumberScreen>{
  String name = 'Camera';
  String photo = 'https://fastly.picsum.photos/id/435/200/200.jpg?hmac=yk7-HtvV0x2Z6OB4YhbyAbYxX0nQQCNTzs_MgegSkcE';
  int qty = 0;
  int price = 6000000;

  @override
  Widget build(BuildContext context){
    int totalPrice = qty * price;
    return Scaffold(
      body: Column(
        children: [
          Card(
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    flex: 20,
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(name, style: TextStyle(
                          fontWeight: .bold
                          ),
                        ),
                        Image.network(
                          photo,
                          height: 100,
                          width: 100,
                          fit: BoxFit.cover
                        ),
                        Text("Rp $totalPrice"),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 6,
                    child: Row(
                      children: [

                        IconButton(
                          onPressed: () {
                            setState(() {
                               if (qty > 0) {
                              qty--;
                               }
                            });
                          },
                          icon: Icon(Icons.remove),
                        ),

                        Text(qty.toString()),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              qty++;
                            });
                          },
                          icon: Icon(Icons.add),
                        ),

                      ],
                    ),
                  )
                  


                ],
              ),
            ),
          )
        ],
      )
    );
  }
}