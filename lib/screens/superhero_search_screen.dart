import 'package:flutter/material.dart';
import 'package:superhero_app/data/model/superhero_detail_response.dart';
import 'package:superhero_app/data/model/superhero_response.dart';
import 'package:superhero_app/data/repository.dart';

class SuperheroSearchScreen extends StatefulWidget {
  const SuperheroSearchScreen({super.key});

  @override
  State<SuperheroSearchScreen> createState() => _SuperheroSearchScreenState();
}

class _SuperheroSearchScreenState extends State<SuperheroSearchScreen> {
  Future<SuperheroResponse?>? _superInfo;
  Repository repository = Repository();
  bool isTextEmpty = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Superhero Search'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Busca un superheroe',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (text) {
                setState(() {
                  isTextEmpty = text.isEmpty;
                  _superInfo = repository.fetchSuperheroInfo(text);
                });
              },
            ),
          ),
          bodyList(isTextEmpty)
        ],
      ),
    );
  }

  FutureBuilder<SuperheroResponse?> bodyList(bool isTextEmpty) {
    return FutureBuilder(future: _superInfo, builder: (context, snapshot){
          if(isTextEmpty){
            return Text('Ingresa el nombre de un superhéroe para buscar');
          }
          if(snapshot.connectionState == ConnectionState.waiting){
            return CircularProgressIndicator();
          }else if(snapshot.hasError){
            return Text('Error: ${snapshot.error}');
          }else if(snapshot.hasData){
            var superheroList = snapshot.data?.results;
            return Expanded(
              child: ListView.builder(itemCount:superheroList?.length ?? 0, itemBuilder: (context, index){
                if(superheroList != null){
                  return itemSuperhero(superheroList[index]);
                }else{
                  return Text('No hay datos');
                }
              }),
            );
          }else{
            return Text('No hay resultados');
          }
        });
  }

  Padding itemSuperhero(SuperheroDetailResponse item) => Padding(
    padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 8.0),
    child: Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 3),
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16.0),
            child: Image.network(item.url,
             height: 250,
             width: double.infinity,
             fit: BoxFit.cover, 
             alignment: Alignment(0,-0.6))
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(item.name, style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
          ),
        ],
      ),
    ),
  );
}