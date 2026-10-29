import 'package:flutter/material.dart';
import 'package:weather_app/widgets/city_list.dart';

// The SearchScreen widget allows users to search for a city by name and add it to their list of saved locations.
class SearchScreen extends StatefulWidget {
  const SearchScreen({ super.key });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchController = TextEditingController();
  String query = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Ajouter une ville"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              textInputAction: TextInputAction.search,
              onSubmitted: (value) {
                setState(() {
                  // Update the query state when the user submits the search
                  query = value;
                });
              },
              decoration: InputDecoration(
                labelText: "Nom de la ville",
                suffixIcon: IconButton(
                  icon: Icon(Icons.search),
                  onPressed:() {
                    setState(() {
                      // Update the query state when the search button is pressed
                      query = searchController.text;
                    }
                    );
                  },
                ),
              ),
            ),
            Expanded(
              child: CityList(key: ValueKey(query), query: query),
            ),
          ],
        ),
      ),
    );
  }
}