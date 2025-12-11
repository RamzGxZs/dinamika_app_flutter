import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: content(context),
      
    );
  }

  Center content(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 16,
        children: [
          const Column(
            spacing: 0,
            children: [
              Center(
                child: Text(
                  "Welcome",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Center(
                child: Text(
                  "To Dinamika Sales System",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.only(left: 16, right: 16),
            child: Column(
              spacing: 6,
              children: [
                TextField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.person_outline),
                    labelText: "Username",
                    labelStyle: TextStyle(fontSize: 14),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(),
                    floatingLabelStyle: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                  cursorColor: Colors.grey,
                  onTapOutside: (_) =>
                      FocusScope.of(context).unfocus(), // tap luar
                  textInputAction: TextInputAction.done,
                  onEditingComplete: () => FocusScope.of(
                    context,
                  ).unfocus(), // tekan Done / tutup keyboard
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
