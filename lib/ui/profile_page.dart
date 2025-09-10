import 'package:flutter/material.dart';
import 'package:mefn_note_app/ui/widgets/custom_button.dart';
import 'package:mefn_note_app/ui/widgets/custom_text_field.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

  TextEditingController _emailController = TextEditingController();
  TextEditingController _usernameController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _usernameController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Update Profile"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Container(
        margin: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("UserName"),
            SizedBox(
              height: 5,
            ),
            SizedBox(
              height: 5,
            ),
            CustomTextField(hint: "UserName", controller: _usernameController),
            SizedBox(
              height: 5,
            ),
            Text("Email"),
            SizedBox(
              height: 5,
            ),
            AbsorbPointer(
              child: CustomTextField(
                hint: "Email",
                controller: _emailController,
              ),
            ),
            SizedBox(height: 20,),
            CustomButton(title: "Update Profile", onTap: _updateProfile,),
          ],
        ),
      ),
    );
  }

  void _updateProfile() {
  }
}
