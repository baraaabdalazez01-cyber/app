import 'package:flutter/material.dart';
import 'package:myapp/favourite.dart';
import 'package:myapp/item.dart';
import 'package:myapp/profile.dart';

class are extends StatefulWidget {
  const are({super.key});

  @override
  State<are> createState() => _arestate();
}

class _arestate extends State<are> {
  List<Map<String, dynamic>> favourites = [];
  int val = 0;
  List product = [
    {
      "image": "images/aae.jpeg",
      "name": "house 1",
      "id": "number 1123441",
      "description": "good winter choes lacoste company ",
      "isFav": false,
    },
    {
      "image": "images/ad.jpeg",
      "name": "house 2",
      "id": "number 32545554",
      "description": "rolex watch stell and gold  ",
      "isFav": false,
    },
    {
      "image": "images/ag.jpeg",
      "name": "house 3",
      "id": "number 35959597",
      "description": "winter t-chirt  body size x and xl ",
      "isFav": false,
    },
    {
      "image": "images/ah.jpeg",
      "name": "house 4",
      "id": "number 1123441",
      "description": "good winter choes lacoste company ",
      "isFav": false,
    },
    {
      "image": "images/aq.jpeg",
      "name": "house 5",
      "id": "number 1123441",
      "description": "good winter choes lacoste company ",
      "isFav": false,
    },
    {
      "image": "images/ar.jpeg",
      "name": "house 6",
      "id": "number 1123441",
      "description": "good winter choes lacoste company ",
      "isFav": false,
    },
    {
      "image": "images/as.jpeg",
      "name": "house 7",
      "id": "number 1123441",
      "description": "good winter choes lacoste company ",
      "isFav": false,
    },
    {
      "image": "images/ay.jpeg",
      "name": "house 8",
      "id": "number 1123441",
      "description": "good winter choes lacoste company ",
      "isFav": false,
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.shifting,

        onTap: (value) {
          setState(() {
            val = value;
          });

          if (value == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => FavouritesPage(favourites: favourites),
              ),
            );
          }
          if (value == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Profile()),
            );
          }
        },
        currentIndex: val,
        selectedFontSize: 15,

        selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
        unselectedFontSize: 10,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey[400],
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "home",
            backgroundColor: Colors.white,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: "messages",
            backgroundColor: Colors.white,
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline_sharp),
            label: "favourites",
            backgroundColor: Colors.white,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outlined),
            label: "profile",
            backgroundColor: Colors.white,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
        backgroundColor: Colors.blue[400],
        elevation: 8,
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.miniCenterFloat,

      body: Container(
        alignment: Alignment.topRight,

        margin: EdgeInsets.all(0),
        child: Container(
          padding: EdgeInsets.all(15),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      width: 40,
                      height: 40,
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(40),
                        child: TextFormField(
                          onTap: () {
                            showSearch(
                              context: context,
                              delegate: customsearch(),
                            );
                          },

                          enabled: true,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            fillColor: Colors.grey[200],
                            filled: true,
                            hintText: "Search",
                            hintStyle: TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                            ),
                            prefixIcon: Icon(Icons.search),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: 230,
                  ),
                  itemCount: product.length,
                  scrollDirection: Axis.vertical,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => Item(data: product[index]),
                          ),
                        );
                      },
                      child: Card(
                        child: SizedBox(
                          height: 200,
                          child: Stack(
                            children: [
                              Positioned(
                                top: 10,
                                left: 10,
                                right: 10,
                                child: Image.asset(
                                  product[index]['image'],
                                  fit: BoxFit.fill,
                                  height: 130,
                                ),
                              ),

                              Positioned(
                                bottom: 10,
                                left: 10,
                                right: 10,
                                child: Center(
                                  child: Text(
                                    product[index]['name'],
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                top: 5,
                                right: 5,
                                child: IconButton(
                                  icon: Icon(
                                    product[index]['isFav']
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: Colors.red,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      product[index]['isFav'] =
                                          !product[index]['isFav'];

                                      if (product[index]['isFav']) {
                                        favourites.add(product[index]);
                                      } else {
                                        favourites.remove(product[index]);
                                      }
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class customsearch extends SearchDelegate {
  List username = [
    "wael",
    "basel",
    "mohammad",
    "shady",
    "yaser",
    "mohanad",
    "majed",
  ];
  List? filterlist;
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = "";
        },
        icon: Icon(Icons.close),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },
      icon: Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return Text("result");
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query == "") {
      return ListView.builder(
        itemCount: username.length,
        itemBuilder: (context, i) {
          return InkWell(
            onTap: () {
              showResults(context);
            },
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(18),

                child: Text("${username[i]}", style: TextStyle(fontSize: 16)),
              ),
            ),
          );
        },
      );
    } else {
      filterlist = username
          .where((element) => element.startsWith(query))
          .toList();
      return ListView.builder(
        itemCount: filterlist!.length,
        itemBuilder: (context, i) {
          return InkWell(
            onTap: () {
              showResults(context);
            },
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(18),

                child: Text(
                  "${filterlist![i]}",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          );
        },
      );
    }
  }
}
