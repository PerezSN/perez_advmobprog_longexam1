String get host {
  try {
   
    final val = const String.fromEnvironment('HOST', defaultValue: '');
    return val.isNotEmpty ? val : 'https://dummyjson.com';
  } catch (_) {
    return 'https://dummyjson.com';
  }
}