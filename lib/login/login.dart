import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

    final emailCtrl = TextEditingController();
    final passCtrl = TextEditingController();

    bool _isLoading = false;
    String? _error;

    Future<void> _login() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailCtrl.text.trim(),
        password: passCtrl.text,
    );
    final user = credential.user;
    if (!mounted) return;
    showDialog(
        context: context,
        builder: (_) => AlertDialog(
        title: const Text('Login Success'),
        content: Text('UID: ${user?.uid}\nEmail: ${user?.email}'),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
      ),
    );
    } on FirebaseAuthException catch (e) {
      setState(() {
      _error = e.message;
    });
    } catch (e) {
      setState(() {
      _error = e.toString();
    });
    } finally {
      setState(() {
      _isLoading = false;
    });

    }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: Colors.black,
      appBar: AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.black,
        title: Text("NETFLIX",
          style: TextStyle(
            color: Colors.red,
            fontSize: 30,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10.0),
        child: Column(
            children: [
              SizedBox(height: 180,),
              TextField(
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Arial'
                ),
                controller: emailCtrl,
                decoration: InputDecoration(
                  labelText: 'Email',
                  labelStyle: TextStyle(
                    color: Colors.grey,
                  ),
                  hintText: 'blabla@gmail.com',
                  hintStyle: TextStyle(
                    fontFamily: 'Arial',
                    color: Colors.grey,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.white,
                      width: 4
                    ),
                  ),
                ),
              ),
              SizedBox(height: 15,),
              TextField(
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Arial'
                ),
                controller: passCtrl,
                decoration: InputDecoration(
                  labelText: 'Password',
                  labelStyle: TextStyle(
                    color: Colors.grey,
                  ),
                  hintText: '***********',
                  hintStyle: TextStyle(
                    color: Colors.grey,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.white,
                      width: 4
                    ),
                  ),
                ),
                obscureText: true,
              ),
            SizedBox(height: 20,),
            if(_error != null) ...[
              Text(_error!, 
              style: TextStyle(
                  color: Colors.red,
                ), 
              ),
            ],
            Padding(
              padding: const EdgeInsets.all(1.0),
              child: Container(
                height: 50,
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6)
                    )
                  ),
                  onPressed: _isLoading ? null : _login, 
                  child: _isLoading ? CircularProgressIndicator() : Text('Login', 
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20
                    ),
                  )
                  ),
              ),
            )
            ],
        ),
      ),
    );
  }
}