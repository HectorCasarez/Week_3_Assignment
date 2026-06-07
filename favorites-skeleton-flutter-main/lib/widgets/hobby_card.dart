import 'package:flutter/material.dart';
import 'package:favorites/models/hobby_model.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_providers.dart';

class HobbyCard extends StatelessWidget {
  final HobbyModel hobby;
  const HobbyCard({super.key, required this.hobby});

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
                hobby.hobbyIcon, 
                style: TextStyle(fontSize: 32)
                ),
                SizedBox(width: 16),
              Text(
                hobby.hobbyName, 
                style: TextStyle(fontSize: 18),
          )]
          ),
            Positioned(
              top: 5,
              left: 12,
              right: 12,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:[
                  IconButton(
                    onPressed: () {
                      context.read<FavoritesProvider>()
                      .toggleHobbyFavorite(hobby.id);
                    },
                      icon: Icon(
                        hobby.isFavorite ? 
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