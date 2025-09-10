import 'package:flutter/material.dart';
import 'package:mefn_note_app/router/page_const.dart';
import 'package:mefn_note_app/ui/widgets/custom_button.dart';
import 'package:mefn_note_app/ui/widgets/custom_text_field.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  TextEditingController _usernamecontroller = TextEditingController();
  TextEditingController _emailcontroller = TextEditingController();
  TextEditingController _passwordcontroller = TextEditingController();

  @override
  void dispose() {
    _emailcontroller.dispose();
    _passwordcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign Up"),
      ),
      body: Container(
        margin: EdgeInsets.all(15),
        child: Column(
          children: [
            Center(
                child: Text(
              "Note App",
              style: TextStyle(fontSize: 50),
            )),
            SizedBox(
              height: 50,
            ),
            CustomTextField(
              hint: "UserName",
              controller: _usernamecontroller,
            ),
            SizedBox(
              height: 18,
            ),
            CustomTextField(
              hint: "Email",
              controller: _emailcontroller,
            ),
            SizedBox(
              height: 18,
            ),
            CustomTextField(
              hint: "Password",
              controller: _passwordcontroller,
              obscureText: true,
            ),
            SizedBox(
              height: 18,
            ),
            CustomButton(title: "Sign Up"),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text("Already have an account?"),
                InkWell(
                  onTap: () {
                    Navigator.pushNamedAndRemoveUntil(context, PageConst.signInPage, (route)=>false);
                  },
                  child: Text(
                    "Sign In",
                    style: TextStyle(
                        color: Theme.of(context).colorScheme.inversePrimary),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
