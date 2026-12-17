String? remoteQrAddress(String value) {
  final uri = Uri.tryParse(value);
  if (uri == null ||
      uri.scheme != 'luroka' ||
      uri.host != 'remote' ||
      uri.userInfo.isNotEmpty ||
      uri.hasPort ||
      uri.hasQuery ||
      uri.hasFragment ||
      uri.pathSegments.length != 1) {
    return null;
  }
  final address = uri.pathSegments.single;
  final match = RegExp(r'^(\d{1,3})\.(\d{1,3})\.(\d{1,3})\.(\d{1,3}):(\d{1,5})$').firstMatch(address);
  if (match == null) return null;
  final octets = [for (var index = 1; index <= 4; index++) int.parse(match[index]!)];
  if (octets.any((octet) => octet > 255)) return null;
  final port = int.parse(match[5]!);
  if (port == 0 || port > 65535) return null;
  final [first, second, ...] = octets;
  if (first != 10 &&
      !(first == 192 && second == 168) &&
      !(first == 172 && second >= 16 && second <= 31) &&
      !(first == 100 && second >= 64 && second <= 127)) {
    return null;
  }
  return '${octets.join('.')}:$port';
}
