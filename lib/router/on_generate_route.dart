import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mefn_note_app/router/page_const.dart';
import 'package:mefn_note_app/ui/add_note_page.dart';
import 'package:mefn_note_app/ui/profile_page.dart';
import 'package:mefn_note_app/ui/sign_up_page.dart';
import 'package:mefn_note_app/ui/update_note_page.dart';

import '../ui/sign_in_page.dart';

class OnGenerateRoute {
  static Route<dynamic> route(RouteSettings settings) {
    final args = settings.arguments;

    switch (settings.name) {
      case PageConst.signUpPage :{
        return materialPageBuilder(widget: SignUpPage());
      }
      case PageConst.signInPage :{
        return materialPageBuilder(widget: SignInPage());
      }

      case PageConst.profilePage:{
      return materialPageBuilder(widget: ProfilePage());
      }

      case PageConst.addNotePage: {
      return materialPageBuilder(widget: AddNotePage());
      }

      case PageConst.updateNotePage: {
        return materialPageBuilder(widget: UpdateNotePage());
      }

      default :  return materialPageBuilder(widget: ErrorPage());
    }
  }
}

class ErrorPage extends StatelessWidget {
  const ErrorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("error"),
      ),
      body: Center(
        child: Text("error"),
      ),
    );
  }
}





MaterialPageRoute materialPageBuilder({required Widget widget}){
return MaterialPageRoute(builder: (_)=> widget);
}