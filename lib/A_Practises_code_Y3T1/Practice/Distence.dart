class Distence {
  final _cms;

  const Distence(this._cms);
  Distence.fromCms(double cms) : _cms = cms;
  Distence.fromMs(double ms) : _cms = ms * 100;
  Distence.fromKms(double km) : _cms = km * 100000;

  //Operator

  Distence operator +(Distence other) {
    return Distence(this._cms + other._cms);
  }

  //getter
  double get cms => _cms;
  double get ms => _cms * 100;
  double get kms => _cms / 100000;
}

void main() {
  Distence d1 = Distence.fromMs(3000);
  Distence d2 = Distence.fromKms(6);
  Distence d3 = Distence.fromCms(900000);

  Distence d4 = d2 + d3;
  print(d4.kms);
}

// names contractor
