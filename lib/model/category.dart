
class CategoryModel{
  int? id;
  String name;

  CategoryModel(dynamic data):
      id=data['id'],
     name=data['name'];

  CategoryModel.fromMap(Map<String,dynamic> data):
        id=data['id'],
        name=data['name'];

  Map<String,dynamic> toMap()=>{'name':name};


}