import 'package:favorites/models/book_model.dart';
import 'package:favorites/models/hobby_model.dart';
import 'package:favorites/models/city_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_providers.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final favoriteCities = favoritesProvider.cities.whereType<CityModel>().where((city) => city.isFavorite).toList();
    final favoriteHobbies = favoritesProvider.hobbies.whereType<HobbyModel>().where((hobby) => hobby.isFavorite).toList();
    final favoriteBooks = favoritesProvider.books.whereType<BookModel>().where((book) => book.isFavorite).toList();
    return Scaffold(
      appBar: AppBar (
        title: Text("Favorites"),
       ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Favorite Cities",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  ),
                ),

              SizedBox(height: 8,),

              SizedBox(
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: favoriteCities.length,
                  itemBuilder: (context, index) {
                    final city = favoriteCities[index];
                    return Card(
                      child: ListTile(
                        title: Text(city.cityName),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.red,),
                          onPressed: () {
                            favoritesProvider.toggleCityFavorite(city.id);
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),

              Divider(thickness: 4, color: Colors.green, height: 12),
                
              Text("Favorite Hobbies",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                )
              ),

              SizedBox(height: 8,),

              SizedBox(
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: favoriteHobbies.length,
                  itemBuilder: (context, index) {
                    final hobby = favoriteHobbies[index];
                    return Card(
                      child: ListTile(
                        title: Text(hobby.hobbyName),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.red,),
                          onPressed: () {
                            favoritesProvider.toggleHobbyFavorite(hobby.id);
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),

              Divider(thickness: 4, color: Colors.green, height: 12),
            
              Text("Favorite Books",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold
                  )
                ),

              SizedBox(height: 8,),

              SizedBox(
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: favoriteBooks.length,
                  itemBuilder: (context, index) {
                    final book = favoriteBooks[index];
                    return Card(
                      child: ListTile(
                        title: Text(book.bookTitle),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.red,),
                          onPressed: () {
                            favoritesProvider.toggleBookFavorite(book.id);
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: 32,),

              ElevatedButton.icon(
                icon: Icon(Icons.delete_forever),
                label: Text("Clear Favorites?"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white
                ),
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
                              foregroundColor: Colors.white
                            ),
                            child: Text("Clear All"),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
                
              SizedBox(height: 16,),

            ],
          ),
        ),
      ),
    );
  }
}