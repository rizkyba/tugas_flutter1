import 'package:flutter/material.dart';

void main() {
  runApp(ProfilApp());
}

class ProfilApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: ProfilPage());
  }
}

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  // Fungsi menampilkan pop-up pesan
  void showPopupMessage(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // latar belakang putih
      appBar: AppBar(
        title: Text("Profil Diri"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Gambar profil
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/profil.jpeg'),
            ),
            SizedBox(height: 20),

            // Nama dan info
            Text(
              "Rizky Budi",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              "Mahasiswa Informatika",
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
            SizedBox(height: 30),

            // Tombol-tombol
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Tombol Share
                ElevatedButton.icon(
                  onPressed: () =>
                      showPopupMessage(context, "Share", "Tombol Share"),
                  icon: Icon(Icons.share, color: Colors.white),
                  label: Text("Share", style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(width: 10),

                // Tombol Call
                ElevatedButton.icon(
                  onPressed: () =>
                      showPopupMessage(context, "Call", "Tombol Call"),
                  icon: Icon(Icons.call, color: Colors.white),
                  label: Text("Call", style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(width: 10),

                // Tombol Calculator
                ElevatedButton.icon(
                  onPressed: () => showPopupMessage(
                    context,
                    "Calculator",
                    "Tombol Calculator",
                  ),
                  icon: Icon(Icons.calculate, color: Colors.white),
                  label: Text(
                    "Calculator",
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
