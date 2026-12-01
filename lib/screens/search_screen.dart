import 'package:flutter/material.dart';
import 'package:wisata_candi/data/candi_data.dart';
import 'package:wisata_candi/models/candi.dart';
import 'package:wisata_candi/screens/detail_screen.dart';

class SearchScreen extends StatefulWidget{
  const SearchScreen ({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  // TODO 1. Deklarasikan Variabel
  List<Candi> _filteredCandis = candiList;
  String _searchQuerry = '';
  final TextEditingController _searchController = 
      TextEditingController();

  @override
  Widget build(BuildContext context){
    return Scaffold(
      // TODO 2. Buat appBar berjudul Candi
      appBar: AppBar(title: const Text('Pencarian Candi')),
      // TODO 3. Buat body berupa Column
      body: Column(
        children: [
          // TODO 4. Buat TextField pencarian
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.deepPurple[50],
              ),
              child: TextField(
                controller: _searchController,
                autofocus: false,
                // TODO 6. Implementasi fitur pencarian
                onChanged: (value){
                  setState(() {
                    _searchQuerry = value;
                    _filteredCandis = candiList
                        .where((candi) => candi.name
                          .toLowerCase()
                          .contains(_searchQuerry.toLowerCase()))
                        .toList();
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Cari Candi . . .',
                  prefixIcon: const Icon(Icons.search),
                  // TODO 7. Implementasi pengosongan input
                  suffixIcon: _searchQuerry.isNotEmpty
                    ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: (){
                        _searchController.clear();
                        setState(() {
                          _searchQuerry = '';
                          _filteredCandis = candiList;
                      });
                   },
                  )
                 :null,
                  border: InputBorder.none,
                  focusedBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.deepPurple),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 12),
                  ),
                ),
            ),
          ),
          // TODO 5. Buat ListView hasil pencarian
          Expanded(
            child: ListView.builder(
              itemCount: _filteredCandis.length,
              itemBuilder: (context, index){
                final candi = _filteredCandis[index];
                // TODO 8. GestureDetector dan hero
                return InkWell(
                  onTap: (){
                    Navigator.push(
                      context, 
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(modelCandi: candi)
                      ),
                    );
                  },
                  child: Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          width: 100,
                          height: 100,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              candi.imageAsset,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                candi.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4,),
                              Text(candi.location),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                );
              }
            ),
          )
        ],
      ),
    );
  }
}