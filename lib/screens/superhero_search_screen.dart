import 'package:flutter/material.dart';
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
                  _superInfo = repository.fetchSuperheroInfo(text);
                });
              },
            ),
          ),
          FutureBuilder(future: _superInfo, builder: (context, snapshot){
            if(snapshot.connectionState == ConnectionState.waiting){
              return CircularProgressIndicator();
            }else if(snapshot.hasError){
              return Text('Error: ${snapshot.error}');
            }else if(snapshot.hasData){
              var superheroList = snapshot.data?.results;
              return Expanded(
                
                child: ListView.builder(itemCount:superheroList?.length ?? 0, itemBuilder: (context, index){
                  if(superheroList != null){
                    return Text(superheroList[index].name);
                  }else{
                    return Text('No hay datos');
                  }
                }),
              );
            }else{
              return Text('No hay resultados');
            }
          })
        ],
      ),
    );
  }
}