class ListModel {

  final String image;
  final String name;

  ListModel({
    required this.name,
    required this.image,
  });


  static List<ListModel> covers = [

    ListModel(name: "Black collection", image: "assets/images/Rectangle 440.png"),
    ListModel(name: "HAE BY HAEKIM", image: "assets/images/Rectangle 441.png"),
    ListModel(name: "White collection", image: "assets/images/image 20.png"),

  ];

}