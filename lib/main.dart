import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_application_1/chip_widget.dart';
import 'package:flutter_application_1/header_widget.dart';
import 'package:flutter_application_1/pages/login_page.dart';
import 'package:flutter_application_1/quest_widget.dart';
import 'package:flutter_application_1/pages/detail_page.dart'; 

void main() {
  runApp(MaterialApp(
    title: 'Pertemuan 7',
    initialRoute: '/',
    onGenerateRoute: (data){
      if(data.name == "/"){
        if(data.arguments == null || data.arguments is! Map){
          return MaterialPageRoute(builder: (context) => const LoginPage());
        }
      
        final args = Map<String, dynamic>.from(data.arguments as Map);
        return MaterialPageRoute(builder: (context) => HomePage(userData: args));
      }
      return null;
    },
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return HomePage(userData: HashMap(),);
  }
}

class HomePage extends StatefulWidget {
  final Map<String, dynamic> userData;
  const HomePage({super.key, required this.userData,});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Tambahan Data Array sesuai Instruksi
  List<Map<String, dynamic>> quests = [
    {
      "title": "Defeat Monster",
      "rank": "A",
      "reward": "100 Gold",
      "image": "assets/monster.jpg",
      "desc": "Kalahkan monster iblis di desa terdekat.",
      "isTaken": false 
    },
    {
      "title": "Acquiring the Berserker Armor",
      "rank": "AA",
      "reward": "mendapatkan armor",
      "image": "assets/armor.jpg",
      "desc": "Pergi ke hutan penyihir untuk mengklaim armor legendaris.",
      "isTaken": false
    },
    {
      "title": "GRIFFITHHH",
      "rank": "SSS",
      "reward": "balas dendam",
      "image": "assets/Griffith.jpg",
      "desc": "Temukan cascadan hadapi Griffith untuk membalaskan dendam.",
      "isTaken": false
    }
  ];

  @override
  Widget build(BuildContext context) {
    final String name= widget.userData["name"];
    final int level= widget.userData["level"];
    final String rank= widget.userData["rank"];
    final String role= widget.userData["role"];
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'BERSERK',
          style: GoogleFonts.metalMania(
            fontWeight: .bold,
            color: Colors.white, 
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 99, 13, 13),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            HeaderWidget(
              name: name,
              level: level,
              role: role,
              rank: rank
            ),
            SizedBox(height: 8,),
            Row(
              spacing: 8,
              children: [
                ChipWidget(
                  icon: Icons.favorite,
                  label: 'HP : ',
                  value: 100,
                  backgroundColor: Colors.red,
                  borderColor: Colors.red, 
                ),
                ChipWidget(
                  icon: Icons.water_drop_outlined,
                  label: 'MP : ',
                  value: 0,
                  backgroundColor: Colors.blue,
                  borderColor: Colors.blue, 
                ),
                ChipWidget(
                  icon: Icons.shield,
                  label: 'DEF : ',
                  value: 500,
                  backgroundColor: Colors.blueGrey,
                  borderColor: Colors.black, 
                ),
              ],
            ),
            SizedBox( height: 8,),
            Text('Todays Quest', style: TextStyle(
              fontWeight: .bold,
              fontSize: 20
            ),),
            
            Expanded(
              child: ListView.builder(
                itemCount: quests.length,
                itemBuilder: (context, index) {
                  var questData = quests[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: QuestWidget(
                      quest: questData["title"],
                      reward: "Rank: ${questData["rank"]}",
                      icon: questData["isTaken"] ? Icons.check_circle_outline : Icons.circle_outlined,
                      backgroundColor: questData["isTaken"] ? Colors.teal : Colors.blueGrey,
                      onTap: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailPage(questData: questData),
                          ),
                        );

                        if (result == true) {
                          setState(() {
                            quests[index]["isTaken"] = true;
                          });
                        }
                      },
                    ),
                  );
                },
              ),
            )
            
          ],
        ),
      )
    );
  }
}