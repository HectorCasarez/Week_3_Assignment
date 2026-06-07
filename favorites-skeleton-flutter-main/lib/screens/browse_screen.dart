import 'package:flutter/material.dart';
import 'package:favorites/widgets/city_card.dart';
import 'package:favorites/widgets/hobby_card.dart';
import 'package:favorites/widgets/book_card.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_providers.dart';

enum ContentCategory {
  cities,
  hobbies,
  books
}

class BrowseScreen extends StatefulWidget {
  const BrowseScreen({super.key});

  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  ContentCategory selectedCategory = ContentCategory.cities;
  String searchText = "";

  String get searchHint => "Search ${selectedCategory.name}";

  @override
  Widget build(BuildContext context) {

    final favoritesProvider = Provider.of<FavoritesProvider>(context);

    return Scaffold(
      body: SafeArea(child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            SegmentedButton(
              segments: [
                ButtonSegment(
                  value: ContentCategory.cities, 
                  label: Text("Cities")),
                ButtonSegment(
                  value: ContentCategory.hobbies, 
                  label: Text("Hobbies")),
                ButtonSegment(
                  value: ContentCategory.books, 
                  label: Text("Books")),
              ],
              selected: {selectedCategory},
              onSelectionChanged: (selection) {
                setState(() {
                  selectedCategory = selection.first;
                });
              },
            ),

            SizedBox(height: 16,),

            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: searchHint,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchText = value.toLowerCase();
                });
                },
                ),

            SizedBox(height: 16,),

            Expanded(
              child: 
                Builder(
                  builder: (context) {
                    switch (selectedCategory) {
                      case ContentCategory.cities:
                            final filteredCity = favoritesProvider.cities
                              .where((city) => city.cityName.toLowerCase().contains(searchText))
                              .toList();
                            return ListView.builder(
                              itemCount: filteredCity.length,
                              itemBuilder: (context, cityIndex) {
                                final city = filteredCity[cityIndex];
                                return CityCard(city: city);
                              }
                            );
                      case ContentCategory.hobbies:
                            final filteredHobbies = favoritesProvider.hobbies
                              .where((hobby) => hobby.hobbyName.toLowerCase().contains(searchText))
                              .toList();
                            return ListView.builder(
                              itemCount: filteredHobbies.length,
                              itemBuilder: (context, hobbyIndex) {
                                final hobby = filteredHobbies[hobbyIndex];
                                return HobbyCard(hobby: hobby);
                              }
                            );
                      case ContentCategory.books:
                            final filteredBooks = favoritesProvider.books
                              .where((book) => book.bookTitle.toLowerCase().contains(searchText))
                              .toList();
                            return ListView.builder(
                              itemCount: filteredBooks.length,
                              itemBuilder: (context, bookIndex) {
                                final book = filteredBooks[bookIndex];
                                return BookCard(book: book);
                              }
                            );
                    }
                  }),

            )

          ],
        ),
          )
          )
    );
  }
}