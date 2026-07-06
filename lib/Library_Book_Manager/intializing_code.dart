import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Library Book Manager',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: AddSampleBooksPage(),
    );
  }
}

class AddSampleBooksPage extends StatelessWidget {
  final CollectionReference books = FirebaseFirestore.instance.collection('books');

  void addSampleBooks(BuildContext context) async {
    List<Map<String, dynamic>> sampleBooks = [
      {
        'code_number': 'B123',
        'title': 'Harry Potter and the Sorcerer\'s Stone',
        'author': 'J.K. Rowling',
        'genre': 'Fantasy',
        'price': 29.99,
        'quantity': 5,
      },
      {
        'code_number': 'B124',
        'title': '1984',
        'author': 'George Orwell',
        'genre': 'Dystopian',
        'price': 19.99,
        'quantity': 3,
      },
      {
        'code_number': 'B125',
        'title': 'The Hobbit',
        'author': 'J.R.R. Tolkien',
        'genre': 'Fantasy',
        'price': 39.99,
        'quantity': 2,
      },
      {
        'code_number': 'B126',
        'title': 'Murder on the Orient Express',
        'author': 'Agatha Christie',
        'genre': 'Mystery',
        'price': 14.99,
        'quantity': 4,
      },
      {
        'code_number': 'B127',
        'title': 'The Great Gatsby',
        'author': 'F. Scott Fitzgerald',
        'genre': 'Classic Literature',
        'price': 24.99,
        'quantity': 6,
      },
      {
        'code_number': 'B128',
        'title': 'To Kill a Mockingbird',
        'author': 'Harper Lee',
        'genre': 'Classic Literature',
        'price': 22.99,
        'quantity': 7,
      },
      {
        'code_number': 'B129',
        'title': 'A Brief History of Time',
        'author': 'Stephen Hawking',
        'genre': 'Science',
        'price': 34.99,
        'quantity': 4,
      },
      {
        'code_number': 'B130',
        'title': 'The 7 Habits of Highly Effective People',
        'author': 'Stephen R. Covey',
        'genre': 'Self-Help',
        'price': 18.99,
        'quantity': 8,
      },
      {
        'code_number': 'B131',
        'title': 'Dune',
        'author': 'Frank Herbert',
        'genre': 'Science Fiction',
        'price': 27.99,
        'quantity': 5,
      },
      {
        'code_number': 'B132',
        'title': 'Brave New World',
        'author': 'Aldous Huxley',
        'genre': 'Dystopian',
        'price': 21.99,
        'quantity': 3,
      },
    ];

    for (var book in sampleBooks) {
      await books.doc(book['code_number']).set(book, SetOptions(merge: true));
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Sample books added successfully!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Sample Books')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => addSampleBooks(context),
          child: Text('Add Sample Books'),
        ),
      ),
    );
  }
}
