typedef MdblistSort = ({String key, bool descending});

class MdblistShelf {
  const MdblistShelf(this.id, this.name, {this.home = false, this.discover = false});

  static const watchlist = MdblistShelf('watchlist', 'MDBList');

  final String id;
  final String name;
  final bool home;
  final bool discover;
  String get homeRowId => 'home.mdblist:$id';

  static bool isValidId(String id) =>
      id == watchlist.id ||
      RegExp(r'^(?:external:)?[1-9][0-9]{0,17}$').hasMatch(id) ||
      RegExp(r'^official:(?:movie|show):[a-z0-9][a-z0-9-]{0,149}$').hasMatch(id);

  static MdblistShelf? fromJson(Object? value) {
    if (value is! Map || value['id'] is! String || value['name'] is! String) return null;
    final id = value['id'] as String;
    final name = (value['name'] as String).trim();
    if (!isValidId(id) || name.isEmpty) return null;
    final home = value['home'] == true;
    final discover = value['discover'] == true;
    return home || discover ? MdblistShelf(id, name, home: home, discover: discover) : null;
  }

  Map<String, Object> toJson() => {'id': id, 'name': name, 'home': home, 'discover': discover};
}
