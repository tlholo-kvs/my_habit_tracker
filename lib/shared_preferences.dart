// I will be using local storage for now, so that we won't need auth. This will be necessary as well in the end to store some infor offline ina  cache

import 'package:shared_preferences/shared_preferences.dart';

//I will save the list of todo items as a list of strings in shared preferences. Each string will be a JSON representation of a todo item.