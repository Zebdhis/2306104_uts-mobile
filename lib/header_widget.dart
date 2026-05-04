import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HeaderWidget extends StatelessWidget {
  final String name;
  final String rank;
  final String role;
  final int level;

  const HeaderWidget({
    super.key,
    required this.name,
    required this.rank,
    required this.role,
    required this.level,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Color.fromARGB(255, 161, 29, 29), Colors.black]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundImage: AssetImage('assets/Berserk.jpg'),
              ),
              Positioned(
                right: 15,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.black,
                  ),
                  child: Text(
                    'Level $level',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 10,
                      fontWeight: .bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                    fontWeight: .bold,
                  ),
                ),
                Text(
                  role,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                    fontWeight: .bold,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 24
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8)
            ),
            child: Text(rank, style: GoogleFonts.bubblegumSans(textStyle: TextStyle(fontSize: 48, color: Colors.white))),
          )
        ],
      ),
    );
  }
}