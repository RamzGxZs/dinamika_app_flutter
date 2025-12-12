import 'package:intl/intl.dart';


String formattedDate(String date) {
  final utc = DateTime.parse(date);      // parse ISO string
  final local = utc.toLocal();           // jadi WIB (kalau device di Indonesia)
  return DateFormat("dd MMM yyyy, HH:mm", "id_ID").format(local);
}

