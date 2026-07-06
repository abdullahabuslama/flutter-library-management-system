import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddBookPage extends StatelessWidget {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController codeController = TextEditingController();
  final TextEditingController authorController = TextEditingController();
  final TextEditingController genreController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();

  final CollectionReference books = FirebaseFirestore.instance.collection('books');

  void addBookToFirebase(BuildContext context) {
    String title = titleController.text.trim();
    String code = codeController.text.trim();
    String author = authorController.text.trim();
    String genre = genreController.text.trim();
    String priceText = priceController.text.trim();
    String quantityText = quantityController.text.trim();

    if (title.isEmpty || code.isEmpty || author.isEmpty || genre.isEmpty || priceText.isEmpty || quantityText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please fill all fields"), backgroundColor: Colors.red),
      );
      return;
    }

    double? price = double.tryParse(priceText);
    int? quantity = int.tryParse(quantityText);

    if (price == null || quantity == null || price < 0 || quantity < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Invalid price or quantity"), backgroundColor: Colors.red),
      );
      return;
    }

    books.doc(code).set({
      'title': title,
      'code_number': code,
      'author': author,
      'genre': genre,
      'price': price,
      'quantity': quantity,
    }, SetOptions(merge: true)).then((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Book Added Successfully"), backgroundColor: Colors.green),
      );

      titleController.clear();
      codeController.clear();
      authorController.clear();
      genreController.clear();
      priceController.clear();
      quantityController.clear();

      Navigator.pop(context);
    }).catchError((error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to add book: $error"), backgroundColor: Colors.red),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add New Book", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.blue[700],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              buildTextField(titleController, 'Title'),
              buildTextField(codeController, 'Code Number'),
              buildTextField(authorController, 'Author'),
              buildTextField(genreController, 'Genre'),
              buildTextField(priceController, 'Price', TextInputType.number),
              buildTextField(quantityController, 'Quantity', TextInputType.number),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => addBookToFirebase(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[700],
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: Text('Add Book', style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTextField(TextEditingController controller, String label, [TextInputType type = TextInputType.text]) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          filled: true,
          fillColor: Colors.grey[200],
        ),
      ),
    );
  }
}
