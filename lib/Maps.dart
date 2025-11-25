main() {
  var map_name ={
    'key1':'value1',
    'key2': 3,
    'key3': 2.0,
    'key4': true
  };
map_name['key1'] = 'AMIT';
  print(map_name);
  //print(map_name['key1']);  for getting specific key value
  
  var mapname = Map();
  mapname['key1']='value1';
  mapname['key2']= 3;
  mapname['key3']= 2.0;
  mapname['key4']= true;
  print(mapname.isNotEmpty);
  print(map_name.isEmpty);
  print(map_name.length);
  print(map_name.values);
  print(map_name.runtimeType);
  print(map_name.containsValue('key1'));
}
