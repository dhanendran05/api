import 'package:flutter/material.dart';
import '../model/user.dart';
import '../service/user_api.dart';


class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
    List <User> users = [];

  @override
  void initState() {
    super.initState();
    fetchUsers();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Rest API Call ")
      ),
      body : ListView.builder(
        itemCount: users.length,
        itemBuilder: (context,index){
          final user = users[index];

        return ListTile(

          title: Text(user.fullName),
          subtitle: Text(user.location.postcode),
        );
      }),
    );
  }

  Future <void> fetchUsers() async{ {
    final response  = await UserApi.fetchUsers();
    setState(() {
      users = response;
    });
  }
}
}


