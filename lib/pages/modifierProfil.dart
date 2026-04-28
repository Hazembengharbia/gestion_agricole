
import 'package:g_agricole/utils/global.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:g_agricole/pages/login.dart';
import 'package:g_agricole/services/Agriculteur_services.dart';

ServAgriculteur _authServiceAgriculteur = ServAgriculteur();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;


  TextEditingController emailCtr = TextEditingController();
  TextEditingController nomCtr = TextEditingController();
  TextEditingController prenomCtr = TextEditingController();
  TextEditingController adressCtr = TextEditingController(); 
  TextEditingController motpasseCtr = TextEditingController();
final _regisKey = GlobalKey<FormState>();
class ModifierProfile extends StatefulWidget {
   ModifierProfile({super.key});
  User user = _firebaseAuth.currentUser!;

  @override
  State<ModifierProfile> createState() => _ModifierProfileState();
}

class _ModifierProfileState extends State<ModifierProfile> {

   bool isEmailcorrect = false;
  bool isNomCorrect = false;
  bool isPrenomCorrect = false;
  bool isAdreesCorrect = false;
  bool isMotpasseCorrect = false;
  String? selectedValue;
 final List<String> items = [
  ' Nabeul',
  ' Souse',
  ' Bizert',
  
];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Color.fromARGB(255, 37, 162, 62),
      appBar: AppBar(backgroundColor: Color(0xFF0C6E30),
       title: Text("Modifier Profile",style: TextStyle(color:Color.fromARGB(255, 255, 255, 255)),),centerTitle: true,
                 actions: [
          IconButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => loginScreen()),
                    (route) => false);
              },
              icon: Icon(Icons.logout,
              color: Color.fromARGB(255, 255, 255, 255),))
        ],
      shadowColor: Colors.transparent,),
    
      body:  Container(
        child:SingleChildScrollView(
            physics: BouncingScrollPhysics(), 
          child: Stack(
            children: [
              Column(
                children: [
                  Container(
                              height: 130,
                                 decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors:[
                                        
                                        Color.fromARGB(255, 254, 255, 254),
Color.fromARGB(255, 173, 238, 173),
                                        
                                      ] ),
                                      // borderRadius: BorderRadius.only(
                                      //   bottomLeft: Radius.circular(90)
                                      // )
                                      ),
                                      
                                ),
                  StreamBuilder(
                      stream: FirebaseFirestore.instance
                          .collection('Agriculteur')
                          .doc(widget.user.uid)
                          .snapshots(),
                    builder: (context, AsyncSnapshot snapshot) {
                      if(snapshot.hasData) {
                        emailCtr.text= snapshot.data!['email'];
                        nomCtr.text= snapshot.data!['nom'];
                        prenomCtr.text= snapshot.data!['prenom'];
                        
                        return 
                     
    
                 Container (
                   height: 480,
                    decoration: BoxDecoration(
                   color: Colors.white),
                 
                  
                child:  Column(
                    children: [
                      
                       SizedBox(height: 107,),

                      Form(
                    key: _regisKey,
                    child: Column(
                       children: [
                         
                          Padding(
                           padding: EdgeInsets.symmetric(horizontal: 35, ),
                            child: Container(
                              height: 50,
                              child: TextFormField(
                               controller:nomCtr,
                               
                                 validator: (value) {
                                    if (value!.isEmpty) {
                                      return 'Name cannot be empty';
                                        }
                                        if (!RegExp(
                                             r'^[a-z- A-Z]+$')
                                                .hasMatch(value)) {
                                                   return 'Please enter correct name';
                                                     }else
                                                      return null;
                                                        },
                                                        style: TextStyle(
                                  color: Color.fromARGB(198, 11, 223, 25),
                                  fontWeight: FontWeight.w500,
                                ),
                         decoration: InputDecoration(
                                  labelText: "Nom",
                                  hintText: "Nom d'tilisateur",
                                    labelStyle: TextStyle(
                                  color: Color.fromARGB(255, 93, 215, 107),
                                  
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                   
                                  ),
                                  suffixIcon:
                                   isNomCorrect == false ?
                                   Icon(Icons.close_sharp,
                                  color: Colors.transparent,)
                                  : Icon(Icons.done,
                                  color: Colors.green,),
                                  prefixIcon:  Padding(
                                    padding: const EdgeInsets.only(left: 2),
                                    child: SizedBox(
                                      width: 70,
                                    child: Icon(
                                          Icons.person,
                                          size: 26,
                                          color: Color.fromARGB(198, 11, 223, 25),
                                        
                                         ),
                                    ),
                                  ),
                                  hintStyle: TextStyle(
                                    color: Color.fromARGB(255, 93, 215, 126),
                                     
                                    fontWeight: FontWeight.w400,
                                    fontSize: 15),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      
                                      color:Color.fromARGB(255, 93, 215, 126),
                                      width: 2 ),
                                  ),
                                  floatingLabelStyle: TextStyle(
                                    color: Color.fromARGB(255, 93, 215, 126),
                                    fontWeight: FontWeight.w400,
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                   borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                     color:Color.fromARGB(255, 93, 215, 126),
                                      width: 2
                                    )
                                  )
                      
                                ),
                                 ),
                                 
                         ),
                            ),
                          
                        
                         SizedBox(height: 20,),
                         Padding(
                           padding: EdgeInsets.symmetric(horizontal: 35, ),
                            child: Container(
                              height: 50,
                              child: TextFormField(
                      controller:prenomCtr,
                       validator: (value) {
                               if (value!.isEmpty) {
                                return 'Name cannot be empty';
                                                                  }
                                  if (!RegExp(
                                   r'^[a-z- A-Z]+$')
                                     .hasMatch(value)) {
                                      return 'Please enter correct name';
                                      }else
                                       return null;
                                     },
                          style: TextStyle(
                                  color: Color.fromARGB(198, 11, 223, 25),
                                  fontWeight: FontWeight.w500,
                                ),            
                         decoration: InputDecoration(
                                  labelText: "Prénom",
                                  hintText: "Prénom d'utilisateur",
                                    labelStyle: TextStyle(
                                  color: Color.fromARGB(255, 93, 215, 128),
                                  
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                   
                                  ),
                                  suffixIcon:
                                  isPrenomCorrect == false ?
                                   Icon(Icons.close_sharp,
                                  color: Colors.transparent,)
                                  : Icon(Icons.done,
                                  color: Colors.green,),
                                  prefixIcon:  Padding(
                                    padding: const EdgeInsets.only(left: 2),
                                    child: SizedBox(
                                      width: 70,
                                    child: Icon(
                                          Icons.person,
                                          size: 26,
                                          color: Color.fromARGB(198, 11, 223, 25),
                                        
                                         ),
                                    ),
                                  ),
                                 
                                 
                                  hintStyle: TextStyle(
                                    color: Color.fromARGB(255, 93, 215, 126),
                                     
                                    fontWeight: FontWeight.w400,
                                    fontSize: 15),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      
                                      color:Color.fromARGB(255, 93, 215, 126),
                                      width: 2 ),
                                  ),
                                  floatingLabelStyle: TextStyle(
                                    color: Color.fromARGB(255, 93, 215, 126),
                                    fontWeight: FontWeight.w400,
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                   borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      color:Color.fromARGB(255, 93, 215, 126),
                                      width: 2
                                     )
                                  )
                      
                                
                                   
                                            
                         ),
                            ),
                          
                         
                         
                            ),
                         ),
                         SizedBox(height: 20,),
                          Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 35, ),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                         height: 50,
                                        child: TextFormField(
                                          controller:emailCtr,
                                            onChanged: (value){
                                            setState(() {
                                              isEmailcorrect=RegExp(
                                          r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))+$')
                                      .hasMatch(value);
                                             /* print(val + " " + isEmail(val).toString());*/
                                            });
                                          },
                                   validator: (value) {
                                if (value!.isEmpty){
                                  return 'Mail cannot be empty ';
                                }
                                if (!RegExp(
                                          r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))+$')
                                      .hasMatch(value)) {
                                        return 'Please enter valid mail';
                                      }
                             return null;
                                 },
                                       style: TextStyle(
                                  color: Color.fromARGB(198, 6, 198, 83),
                                  fontWeight: FontWeight.w500,
                                ),
                                decoration: InputDecoration(
                                 
                                  labelStyle: TextStyle(
                                  color: Color.fromARGB(255, 93, 215, 126),
                                  
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                   
                                  ),
                                  suffixIcon:
                                   isEmailcorrect == false ?
                                   Icon(Icons.close_sharp,
                                  color: Colors.transparent,)
                                  : Icon(Icons.done,
                                  color: Colors.green,),
                                  prefixIcon:  Padding(
                                    padding: const EdgeInsets.only(left: 2),
                                    child: SizedBox(
                                      width: 70,
                                    child: Icon(
                                          Icons.person,
                                          size: 26,
                                          color: Color.fromARGB(255, 7, 201, 59),
                                        
                                         ),
                                    ),
                                  ),
                                 
                                  labelText: "Email",
                                  
                                  hintText: "nom@gmail.com",
                                  hintStyle: TextStyle(
                                    color: Color.fromARGB(255, 93, 215, 126),
                                     
                                    fontWeight: FontWeight.w400,
                                    fontSize: 15),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      
                                      color:Color.fromARGB(255, 93, 215, 126),
                                      width: 2 ),
                                  ),
                                  floatingLabelStyle: TextStyle(
                                    color: Color.fromARGB(255, 93, 215, 126),
                                    fontWeight: FontWeight.w400,
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                   borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      color:isEmailcorrect == false 
                                      ? Color.fromARGB(128, 255, 17, 0)
                                      : Colors.green,
                                      width: 2)
                                  )
                      
                                ),
                                             
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 20,),
                         Padding(padding: EdgeInsets.symmetric(horizontal: 35, ),
                                    child: Container(
                            height: 50,
                            child:  DropdownButtonHideUnderline(
                                           child: DropdownButton2(
                          
                                
                                 hint: Row(
                                  children: const [
                                    
                                    SizedBox(
                                      width: 47,
                                      child:  Icon(
                                     Icons.location_city_sharp,
                                      size: 26,
                                      color: Color.fromARGB(198, 12, 219, 50),
                                      
                                    ),
                                    ),
                                    SizedBox(
                                      width: 11,
                                    ),
                                    Text(
                                        'Ville',
                                        style:  TextStyle(
                          color: Color.fromARGB(255, 255, 255, 255),
                          fontWeight: FontWeight.w400,
                                          ),
                                       
                                    ),
                                  ],
                                ),
                                items: items
                                        .map((item) =>
                                        DropdownMenuItem<String>(
                          value: item,
                          child: Row(
                            children: [
                               SizedBox(
                                      width: 50,
                                      child: Container(
                                       child:  Icon(
                                     Icons.location_city_sharp,
                                      size: 26,
                                      color: Color.fromARGB(198, 17, 209, 52),
                                     
                                    ),
                                       
                                    ),
                                    ),
                              Text(
                                item,
                                style: const TextStyle(
                                  
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                                        ))
                                        .toList(),
                                value: selectedValue,
                                isExpanded: false,
                                onChanged: (value) {
                                  setState(() {
                                    global.selectedsubject = value as String;
                                    selectedValue =value as String;
                                  });
                                },
                                icon: const Icon(
                                  Icons.arrow_drop_down,
                                  size: 30,
                                ),
                                iconSize: 14,
                                
                                iconDisabledColor: Colors.grey,
                                buttonHeight: 50,
                                buttonWidth: 300,
                                buttonPadding: const EdgeInsets.only(left: 14, right: 14),
                                buttonDecoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                   color:Color.fromARGB(255, 93, 215, 126),
                                  border: Border.all(
                                    color:Color.fromARGB(255, 93, 215, 126),
                                    
                                  ),
                                  
                                ),
                                buttonElevation: 2,
                                itemHeight: 40,
                                itemPadding: const EdgeInsets.only(left: 14, right: 14),
                                dropdownMaxHeight: 200,
                                dropdownWidth: 200,
                                dropdownPadding: null,
                                dropdownDecoration: BoxDecoration(
                                  
                                  borderRadius: BorderRadius.circular(14),
                                   gradient: LinearGradient(
                                              begin: Alignment.topLeft,
                                              end: Alignment.bottomRight,
                                              colors: [
                                               
                                                Color.fromARGB(255, 126, 241, 149),
                                     Color.fromARGB(255, 8, 181, 54),
                                    
                                    
                                              ]
                                            ),
                                    
                                              
                                            
                                ),
                                dropdownElevation: 8,
                                scrollbarRadius: const Radius.circular(40),
                                scrollbarThickness: 6,
                                scrollbarAlwaysShow: true,
                                offset: const Offset(0, -8),
                              ),
                              
                                         ),
                                         
                                      ),
                                    ),
                         
                       ]
                    ),
                      
                       
                      ),
                  
                   SizedBox(height: 30,),
                     
  
                      Row(
                        children: [
                           
                           SizedBox(width: 20,),
                          Container(
                            height: 50,
                            width: 150,
                            decoration: BoxDecoration(
                            gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                         
                                          Color.fromARGB(255, 126, 241, 155),
                               Color.fromARGB(198, 17, 228, 52),
            
            
                                        ]
                                      ),
                             borderRadius: BorderRadius.circular(4),
                              boxShadow: [
                                        BoxShadow(
                                          color: Color.fromARGB(220, 24, 207, 7),
                                          blurRadius: 10.0,
                                          offset: Offset(0, 5)
                                        ),
                                         BoxShadow(
                                          color: Colors.white,
                                          blurRadius: 10.0,
                                          offset: Offset(-10, 0)
                                        ),
                                         BoxShadow(
                                         color: Colors.white,
                                          blurRadius: 10.0,
                                          offset: Offset(10, 0)
                                        )
                                      ]
                            ),
                            child: CupertinoButton(
                               
                               
                                      
                              child: const Text('Modifier',
                              style: TextStyle(
                        color: Colors.white,
                                                  fontSize:20,
                                                 fontWeight: FontWeight.w400
                                               ),), 
                              onPressed: () async{
                              snapshot.data!.reference.update({
                                "nom":nomCtr.text,
                                "email":emailCtr.text,
                                "prenom":prenomCtr.text,
                                
                                
                              }).whenComplete(() => Navigator.pop(context));
                                }
                                ),
                          ),
                          SizedBox(width: 20,),
                           Container(
                            height: 50,
                            width: 150,
                            decoration: BoxDecoration(
                           color: Color.fromARGB(255, 220, 224, 224),
                              borderRadius: BorderRadius.circular(4),
                              boxShadow: [
                                        BoxShadow(
                                           color: Color.fromARGB(255, 151, 153, 153),
                                          blurRadius: 10.0,
                                          offset: Offset(0, 5)
                                        ),
                                         BoxShadow(
                                          color: Colors.white,
                                          blurRadius: 10.0,
                                          offset: Offset(-10, 0)
                                        ),
                                         BoxShadow(
                                         color: Colors.white,
                                          blurRadius: 10.0,
                                          offset: Offset(10, 0)
                                        )
                                      ]
                            ),
                            child: CupertinoButton(
                               
                               
                                      
                              child: const Text('Cancel',
                             style: TextStyle(
                        color: Colors.white,
                                                  fontSize:20,
                                                 fontWeight: FontWeight.w400
                                               ),), 
                              onPressed: () async{
                       Navigator.pop(context);
                      
                      }
                                ),
                          ),
                                            ],
                                          ),
                        
   
                    ],
                   
    
    )
                  );

                                           
                        
                    
                      
                   
  
  
    
                    } else {
                         return Center(
                                child: SizedBox(
                                  height: 43,
                                  width: 43,
                                  
                                ),
                              );
                    }
                    }
                  )
                
            
                  
                ] 
              ),
               Positioned(
                left: 103,
                top: 45,
                child:  Container(
                  height:150 ,
                  width: 150,
                  decoration: BoxDecoration(
                    
                  gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors:[
                              
                              Color.fromARGB(255, 12, 221, 33),
                              Color.fromARGB(255, 96, 208, 124),
                              
                            ] ),
                  shape: BoxShape.circle,
                   boxShadow: [
                                          BoxShadow(
                                            color: Color(0xFF5DCDD7),
                                            blurRadius: 10.0,
                                            offset: Offset(0, 5)
                                          ),
                                           BoxShadow(
                                            color: Color.fromARGB(121, 255, 255, 255),
                                            blurRadius: 10.0,
                                            offset: Offset(-10, 0)
                                          ),
                                           BoxShadow(
                                           color: Color.fromARGB(115, 255, 255, 255),
                                            blurRadius: 10.0,
                                            offset: Offset(10, 0)
                                          )
                                        ]
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: 10,),
                      Image.asset("assets/famer.png", height: 120,width: 120,),
                    ],
                  )
                  )
                  )
            ]
          )
                  ),
                  ),
                  );

                    }
  }