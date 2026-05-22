import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Toko extends StatefulWidget {
  const Toko({super.key});

  @override
  State<Toko> createState() => _TokoState();
}

class _TokoState extends State<Toko> {
  List data = [];
  bool isLoading = true;

  Future ambilData() async {
    try {
      var response = await http.get(
        Uri.parse("https://dummyjson.com/products"),
      );

      if (response.statusCode == 200) {
        var hasil = json.decode(response.body);

        setState(() {
          data = hasil['products'];
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    ambilData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),

      // ================= APPBAR =================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Toko Online",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: const [
          Icon(Icons.shopping_cart_outlined,
              color: Colors.black),
          SizedBox(width: 15),
        ],
      ),

      // ================= BODY =================
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  // ================= SEARCH =================
                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(15),
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Cari produk...",
                          prefixIcon: Icon(Icons.search),
                          contentPadding:
                              EdgeInsets.symmetric(
                                  vertical: 14),
                        ),
                      ),
                    ),
                  ),

                  // ================= BANNER =================
                  SizedBox(
                    height: 200,
                    child: PageView.builder(
                      itemCount: data.take(5).length,
                      controller:
                          PageController(viewportFraction: 0.9),
                      itemBuilder: (context, index) {
                        var item = data[index];

                        return Container(
                          margin: const EdgeInsets.only(
                            right: 12,
                            bottom: 10,
                          ),
                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.circular(20),
                            image: DecorationImage(
                              image: NetworkImage(
                                  item['thumbnail']),
                              fit: BoxFit.cover,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),

                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(20),
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black54,
                                ],
                              ),
                            ),

                            padding:
                                const EdgeInsets.all(15),

                            alignment:
                                Alignment.bottomLeft,

                            child: Column(
                              mainAxisAlignment:
                                  MainAxisAlignment.end,
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['title'],
                                  style:
                                      const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight:
                                        FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text(
                                  "\$${item['price']}",
                                  style:
                                      const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ================= TITLE =================
                  const Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: 15),
                    child: Text(
                      "Produk Terbaru",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // ================= PRODUCT LIST =================
                  ListView.builder(
                    shrinkWrap: true,
                    physics:
                        const NeverScrollableScrollPhysics(),
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      var item = data[index];

                      return Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 8,
                        ),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),

                        child: Row(
                          children: [

                            // ================= IMAGE =================
                            ClipRRect(
                              borderRadius:
                                  const BorderRadius.horizontal(
                                left: Radius.circular(18),
                              ),
                              child: Image.network(
                                item['thumbnail'],
                                width: 120,
                                height: 120,
                                fit: BoxFit.cover,

                                errorBuilder:
                                    (context, error,
                                        stackTrace) {
                                  return Container(
                                    width: 120,
                                    height: 120,
                                    color: Colors.grey[300],
                                    child: const Icon(
                                      Icons.image,
                                      size: 40,
                                    ),
                                  );
                                },
                              ),
                            ),

                            // ================= INFO =================
                            Expanded(
                              child: Padding(
                                padding:
                                    const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,
                                  children: [

                                    // TITLE
                                    Text(
                                      item['title'],
                                      maxLines: 1,
                                      overflow:
                                          TextOverflow
                                              .ellipsis,
                                      style:
                                          const TextStyle(
                                        fontSize: 17,
                                        fontWeight:
                                            FontWeight
                                                .bold,
                                      ),
                                    ),

                                    const SizedBox(
                                        height: 6),

                                    // DESCRIPTION
                                    Text(
                                      item['description'],
                                      maxLines: 2,
                                      overflow:
                                          TextOverflow
                                              .ellipsis,
                                      style:
                                          TextStyle(
                                        color:
                                            Colors.grey[
                                                700],
                                        fontSize: 13,
                                      ),
                                    ),

                                    const SizedBox(
                                        height: 10),

                                    // RATING
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.star,
                                          color: Colors.orange,
                                          size: 18,
                                        ),
                                        const SizedBox(
                                            width: 4),
                                        Text(
                                          "${item['rating']}",
                                          style:
                                              const TextStyle(
                                            fontWeight:
                                                FontWeight
                                                    .bold,
                                          ),
                                        ),
                                      ],
                                    ),

                                    const SizedBox(
                                        height: 10),

                                    // PRICE + BUTTON
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment
                                              .spaceBetween,
                                      children: [
                                        Text(
                                          "\$${item['price']}",
                                          style:
                                              const TextStyle(
                                            color:
                                                Colors.green,
                                            fontSize: 18,
                                            fontWeight:
                                                FontWeight
                                                    .bold,
                                          ),
                                        ),

                                        ElevatedButton(
                                          onPressed: () {},
                                          style:
                                              ElevatedButton
                                                  .styleFrom(
                                            backgroundColor:
                                                Colors.orange,
                                            shape:
                                                RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      10),
                                            ),
                                          ),
                                          child:
                                              const Text(
                                            "Buy",
                                            style:
                                                TextStyle(
                                              color: Colors
                                                  .white,
                                            ),
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
    );
  }
}