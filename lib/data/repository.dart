import 'dart:convert';

import 'package:superhero_app/data/model/superhero_response.dart';
import 'package:http/http.dart' as http;

class Repository{

  Future<SuperheroResponse?> fetchSuperheroInfo(String name) async{
      final response = await http.get(Uri.parse("https://superheroapi.com/api/649c2e1b9cd57de61167a0403d34b0ec/search/$name"));

      if(response.statusCode == 200){
        var decodedJson = json.decode(response.body);
        SuperheroResponse superheroResponse = SuperheroResponse.fromJson(decodedJson);
        return superheroResponse;
      }else{
        return null;
      }
  }
}

