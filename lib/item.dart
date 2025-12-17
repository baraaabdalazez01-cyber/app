import 'package:flutter/material.dart';

class Item extends StatefulWidget {
  const Item({super.key, this.data});
  final data;
  @override
  State<Item> createState() => _Item();
}

class _Item extends State<Item> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 88, 2, 114),
        elevation: 0,
        iconTheme: IconThemeData(
          color: const Color.fromARGB(255, 210, 221, 220),
        ),
        title: Text("world shop"),
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: const Color.fromARGB(255, 255, 255, 255),
        ),
      ),

      body: Container(
        child: Column(
          children: [
            Container(child: Image.asset(widget.data['image'])),
            Text(
              widget.data['name'],
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),

            Text(
              widget.data['id'],
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Container(
              child: Text(
                widget.data['description'],
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
