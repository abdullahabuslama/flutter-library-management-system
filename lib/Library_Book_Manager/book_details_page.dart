import 'package:flutter/material.dart';

class BookDetailsPage extends StatelessWidget {
  final Map<String, dynamic> book;

  BookDetailsPage(this.book);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Book Details',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue[700],
      ),
      body: Column(
        children: [



          Padding(
            padding: EdgeInsets.all(16.0),
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              elevation: 5,
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [


                    SizedBox(height: 15),

                    Center(
                      child: Text(
                        book['title'] ?? 'Untitled Book',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue[800]),
                        textAlign: TextAlign.center,
                      ),
                    ),

                    SizedBox(height: 15),

                    buildDetailRow('Code:', book['code_number'] ?? 'N/A'),
                    buildDetailRow('Author:', book['author'] ?? 'Unknown'),
                    buildDetailRow('Genre:', book['genre'] ?? 'Unknown'),
                    buildDetailRow('Price:', '\$${(book['price'] ?? 0).toStringAsFixed(2)}'),
                    buildDetailRow('Quantity:', book['quantity']?.toString() ?? '0'),
                  ],

                ),
              ),
            ),
          ),

          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                'assets/images/books.jpg',
                height: 300,
                width: 300,
                fit: BoxFit.cover,
              ),
            ),
          ),

        ],
      ),
    );
  }

  Widget buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Text(label, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
          SizedBox(width: 10),
          Expanded(
            child: Text(value, style: TextStyle(fontSize: 18), overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }
}
