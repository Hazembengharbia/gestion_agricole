
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:g_agricole/pages/home.dart';
import 'package:g_agricole/pages/profilAgriculteur.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

GlobalKey navig = GlobalKey();
class navigationAgriculteur extends StatefulWidget {
  const navigationAgriculteur({Key? key}) : super(key: key);

  @override
  State<navigationAgriculteur> createState() => _navigationAgriculteurState();
}

class _navigationAgriculteurState extends State<navigationAgriculteur> {

  int indexSe =0;
  final List <Widget>screen = [
  home1(),
  profil()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
    body: Stack(
      children: [
        screen.elementAt(indexSe),
        Padding(
           padding: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 8),
           child: Align(
           alignment: Alignment(0.0, 0.97),
           child: ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(30)),
                
                
                child: Container(
                  decoration: BoxDecoration(),
                  height: 53,
                  width: 230,
                  child:   GNav(
                    key: navig,
                  rippleColor: Color.fromARGB(255, 254, 213, 151),
                  hoverColor: Color.fromARGB(255, 254, 213, 151),
                  gap: 0,
                  backgroundColor: Color.fromARGB(255, 7, 169, 66).withOpacity(0.5),
                  activeColor: Colors.white,
                  iconSize: 21,
                  
                  tabBackgroundGradient:  LinearGradient(colors: [
                        Color.fromARGB(181, 4, 115, 24),
                             Color.fromARGB(255, 140, 232, 158),
                  ]),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  duration: Duration(milliseconds: 400),
                  
                  color: Color.fromARGB(255, 9, 206, 74),
                  tabs: [
                    GButton(
                      icon: Icons.home,
                      text: ' Home',
                       backgroundColor: Color.fromARGB(255, 239, 242, 242),
                    ),
                  
                   
                    GButton(
                      icon:Icons.person,
                      text: ' Profil',
                      backgroundColor: Color.fromARGB(255, 236, 238, 238),
                      
                    ),
                  ],
                 selectedIndex: indexSe,
                  onTabChange: (index) {
                    setState(() {
                    indexSe= index;
                    });
              },
                  ),
                ),
                
           ),
           ),
        ),
             
      ]
    
      ),
    );
    
    
    
  }
}