class House {
  int id;
  String name;
  double price;

  House(this.id, this.name, this.price);
}

void main() {
  House h1 = House(1, 'Green Villa', 2500000);
  House h2 = House(2, 'Blue Cottage', 1800000);
  House h3 = House(3, 'Sunshine Apartment', 3200000);

  List<House> houses = [h1, h2, h3];

  for (var house in houses) {
    print('ID: ${house.id}, Name: ${house.name}, Price: ${house.price}');
  }
}
