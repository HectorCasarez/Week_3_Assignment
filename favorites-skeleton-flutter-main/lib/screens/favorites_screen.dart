import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_providers.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Favorites"),
      ),
      body: Column(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
              Text("Favorite Cities",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold
              )),
              SizedBox(height: 8,),
              ...favoritesProvider.cities
              .where((city) => city.isFavorite)
              .map((city) => Text(city.cityName))
            ],
          ),
        ),
        Divider(thickness: 4, color: Colors.green, height: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Favorite Hobbies",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold
              )),
              SizedBox(height: 8,),
              ...favoritesProvider.hobbies
              .where((hobby) => hobby.isFavorite)
              .map((hobby) => Text(hobby.hobbyName))
            ],
          ),
        ),
        Divider(thickness: 4, color: Colors.green, height: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Favorite Books",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold
              )),
              SizedBox(height: 8,),
              ...favoritesProvider.books
              .where((book) => book.isFavorite)
              .map((book) => Text(book.bookTitle))
            ],
          ),
        ),
      ],
      ),
          ),
    SizedBox(height: 32,),

    ElevatedButton.icon(
      icon: Icon(Icons.delete_forever),
      label: Text("Clear Favorites?"),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red,
        foregroundColor: Colors.white),
      onPressed: () {
        showDialog(
          context: context, 
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text("Clear All Favorites?"),
              content: Text("Are you sure you want to clear all favorites?"),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  }, 
                  child: Text("Cancel"),
                  ),
                ElevatedButton(
                  onPressed: () {
                    favoritesProvider.clearFavorites();
                    Navigator.of(context).pop();
                  }, 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white),
                  child: Text("Clear All"),),
              ],

            );
          },
        );
      },
    ),
    SizedBox(height: 16,),
    ],
    ),
    );
  }
}