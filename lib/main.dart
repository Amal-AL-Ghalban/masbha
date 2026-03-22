import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: MyApp()));
}

class MyApp extends StatefulWidget {
  MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int count = 0;
  bool isVisable = true;
  List azeker = [
    " لآ اِلَهَ اِلّا اللّهُ ",
    " لا حَوْلَ وَلا قُوَّةَ إِلا باللَّهِ ",
    "  اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ"

  ];
  List fadel_zeker = [
    "وعن جابر بن عبد الله رضي الله عنه أن رسول الله صلى الله عليه وسلم قال: (أَفضلُ الذِّكرِ لا إله إلا الله، وأفضلُ الدعاءِ الحمدُ لله) رواه ابن ماجه وحسنه الألباني."
        " وعن أبي هريرة رضي الله عنه أن النبي صلى الله عليه وسلم قال: (ما قال عبدٌ لا إله إلا الله قَطّ مخلصاً، إلا فُتِحت له أبوابُ السماء حتى تُفْضيَ إلى العرشِ، ما اجْتَنبَ الكبائرَ) رواه الترمذي وحسنه الألباني. ",
    "  عن أبي ذر قال: قال لي رسول الله صلى الله عليه وسلم ألا أدلك على كنز من كنوز الجنة، قلت بلى يا رسول الله، قال لا حول ولا قوة إلا بالله. رواه أحمد وابن ماجه. "
        " عن حازم بن حرملة قال: مررت بالنبي صلى الله عليه وسلم فقال لي يا حازم أكثر من قول لا حول ولا قوة إلا بالله، فإنها من كنوز الجنة. ",
    " قَالَ الله تَعَالَى: إِنَّ اللَّهَ وَمَلائِكَتَهُ يُصَلُّونَ عَلَى النَّبِيِّ يَا أَيُّهَا الَّذِينَ آمَنُوا صَلُّوا عَلَيْهِ وَسَلِّمُوا تَسْلِيمًا [الأحزاب:56] . ",
  ];

  int index = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "مَسْبَحَة",
            style: TextStyle(
              color: Color(0xffb3c8b9),
              fontSize: 30,
              fontWeight: FontWeight.bold,
              fontFamily: "ElMessiri",
            ),
          ),
          centerTitle: true,
          backgroundColor: Color(0xff634625),
          actions: [
            PopupMenuButton(
              onSelected: (value) {
                setState(() {
                  if (value == "valone") {
                    index = 0;
                  } else if (value == "valtwo") {
                    index = 1;
                  } else if (value == "valthrea") {
                    index = 2;
                  }
                  count = 0;
                });
              },
              menuPadding: EdgeInsets.all(10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              color: Colors.white,
              icon: Icon(Icons.menu),
              iconColor: Color(0xffb3c8b9),
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: "valone",
                  child: SizedBox(
                    width: double.infinity,
                    child: Text(
                      azeker[0],
                      style: TextStyle(fontSize: 20),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ),
                PopupMenuItem(
                  value: "valtwo",
                  child: SizedBox(
                    width: double.infinity,
                    child: Text(
                      azeker[1],
                      style: TextStyle(fontSize: 20),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ),
                PopupMenuItem(
                  value: "valthrea",
                  child: SizedBox(
                    width: double.infinity,
                    child: Text(
                      azeker[2],
                      style: TextStyle(fontSize: 20),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        body: Center(
          child: Container(
            color: Color(0xffd2b595),
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(10),
                  width: 400,
                  height: 300,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Text(
                          azeker[index],
                          style: TextStyle(
                            fontSize: 33,
                            fontWeight: FontWeight.bold,
                            fontFamily: "ElMessiri"
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 30),
                        ElevatedButton(
                          onPressed: () {

                          },
                          child: Text(
                            "فضل الذكر",
                            style: TextStyle(
                              fontSize: 15,
                              color: Color(0xffb3c8b9),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          fadel_zeker[index],
                          style: TextStyle(fontSize: 20, color: Colors.white,
                            fontFamily: "ElMessiri"
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
                Stack(
                  alignment: AlignmentGeometry.center,
                  children: [
                    Image.asset("images/3.png"),
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0xffb3c8b9),
                        borderRadius: BorderRadius.circular(100),
                        border: BoxBorder.all(),
                      ),
                      height: 150,
                      width: 150,
                    ),
                    Column(
                      children: [
                        InkWell(
                          onTap: () {
                            setState(() {
                              count++;
                              print(count);
                            });
                          },
                          child: Text(
                            "$count",
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Text(
                          "تسبيحة",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontFamily: "ElMessiri"
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 40),
                MaterialButton(
                  color: Color(0xffadb5a0),
                  textColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  onPressed: () {
                    showDialog(
                      barrierDismissible: false,
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          // alignment: Alignment.bottomRight,
                          title: Text(
                            "تنبيه",
                            textAlign: TextAlign.right,
                            style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold,fontFamily: "ElMessiri"),
                          ),
                          content: Text(
                            "هل أنت متأكد أنك ترغب في إعادة تعيين عدداد السبحة؟",
                            style: TextStyle(fontSize: 15,),
                            textAlign: TextAlign.right,
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  count = 0;
                                });
                                Navigator.of(context).pop();
                              },
                              child: Text("موافق",
                              style: TextStyle(color: Colors.green),),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: Text("إلغاء"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Text("إعادة ضبط", style: TextStyle(fontSize: 15)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
