class name {
  String? firstname;
  String? lastname;
  String? fullname;

  name({this.firstname, this.lastname, this.fullname});
  String getFullName() {
    return "$firstname $lastname";
  }
}

void main() {
  name p = name();
  p.firstname = "John";
  p.lastname = "Doe";
  p.fullname = "${p.firstname} ${p.lastname}";
  print(p.getFullName());
}
