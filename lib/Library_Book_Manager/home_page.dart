import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'add_book_page.dart';
import 'book_details_page.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double totalPrice = 0.0;
  List<Map<String, dynamic>> booksList = [];

  @override
  void initState() {
    super.initState();
    listenToBooks();
  }

  void listenToBooks() {
    FirebaseFirestore.instance.collection('books').snapshots().listen((querySnapshot) {
      if (!mounted) return; // Prevents state updates if widget is removed

      double tempTotal = 0.0;
      List<Map<String, dynamic>> tempList = [];

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        tempTotal += (data['price'] ?? 0) * (data['quantity'] ?? 0);
        tempList.add({...data, 'id': doc.id});
      }

      setState(() {
        totalPrice = tempTotal;
        booksList = tempList;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Library Collection',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue[700],
      ),
      body: Column(
        children: [
          Expanded(
            child: booksList.isEmpty ? Center(
              child: Text(
                'No books available. Add a new book!',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            )
                : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                child: ListView.builder(
                  itemCount: booksList.length,
                  itemBuilder: (context, index) {
                    final book = booksList[index];
                    return Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: Card(
                        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        elevation: 4,
                        child: ListTile(
                          leading: Icon(Icons.menu_book, color: Colors.blue, size: 40), // Book icon added
                          title: Text(
                            book['title'] ?? 'Untitled Book',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            'Code: ${book['code_number']} | Price: \$${book['price']}',
                            style: TextStyle(fontSize: 16, color: Colors.green),
                          ),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => BookDetailsPage(book)),
                          ),
                        ),
                      ),
                    );

                  },
                ),
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              'Total Price: \$${totalPrice.toStringAsFixed(2)}',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue[800]),
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[700],
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AddBookPage()),
              ),
              child: Text('Add Book', style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}
