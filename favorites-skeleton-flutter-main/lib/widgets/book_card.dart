import 'package:flutter/material.dart';
import 'package:favorites/models/book_model.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_providers.dart';

class BookCard extends StatelessWidget {
  final BookModel book;
  const BookCard({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      margin: EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(
                book.bookTitle, 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
                ),
                SizedBox(width: 16),
              Text(
                book.bookAuthor, 
                style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
          )]
          ),
            Positioned(
              top: 5,
              left: 12,
              right: 12,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      context.read<FavoritesProvider>()
                      .toggleBookFavorite(book.id);
                    },
                      icon: Icon(
                        book.isFavorite ? 
                        Icons.favorite : 
                        Icons.favorite_border),

                  ),
                ],
              ))
        ],
      ),
    );
  }
}