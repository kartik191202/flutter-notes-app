import 'package:flutter/material.dart';
import 'package:mefn_note_app/router/page_const.dart';
import 'package:mefn_note_app/ui/widgets/custom_button.dart';
import 'package:mefn_note_app/ui/widgets/custom_text_field.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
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
        title: Text("Sign IN"),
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
            CustomButton(title: "Sign In"),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text("Dont have an account?"),
                InkWell(
                  onTap: () {
                  Navigator.pushNamedAndRemoveUntil(context, PageConst.signUpPage, (route)=>false);
                  },
                  child: Text(
                    "Sign Up",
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
