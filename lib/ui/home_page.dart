import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mefn_note_app/router/page_const.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),

        onPressed: (){
          Navigator.pushNamed(context, PageConst.addNotePage);
        },
      ),
      appBar: AppBar(
        title: Row(
          children: [
            InkWell(
              onTap: (){
              Navigator.pushNamed(context, PageConst.profilePage);
              },
              child: Icon(Icons.person_2_outlined),
            ),

            SizedBox(
              width: 20,
            ),
            Text("My Notes")
          ],
        ),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          Icon(Icons.refresh),
          SizedBox(
            width: 20,
          ),
          Icon(Icons.logout),
        ],
      ),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context,index){
          return Card(
             child: ListTile(
               onTap: (){
                 Navigator.pushNamed(context, PageConst.updateNotePage);
               },
               title: Text("Title"),
               subtitle: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Description"),
                    SizedBox(height: 10,),
                    Text(DateFormat("dd MMMM yyy hh:mm a").format(DateTime.now())),
                  ],
               ),
             ),
          );
        },
      ),
    );
  }
}
