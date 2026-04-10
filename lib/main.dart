//تمرين الجامعة
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("بطاقتي التعليمية "),
          centerTitle: true, //يجعل العنوان في المنتصف
        ),
        body: SafeArea(
          /*
          الفائدة منها :
          تحمي المحتوى من أن يدخل تحت:

شريط الحالة أعلى الجوال
الحواف
النتوءات في بعض الأجهزة
يعني تجعل المحتوى يظهر بشكل آمن داخل الشاشة.
          */
          child: SingleChildScrollView(//حتى لو كان المحتوى طويلًا، المستخدم يستطيع التمرير للأسفل بدل أن يحصل خطأ Overflow.
            child: Padding(
              padding: EdgeInsets.all(16),//هذا يضيف مسافة داخلية مقدارها 16 من كل الجهات حول المحتوى.
              child: Column(
                children: [
                  buildTopRow(),//الصف الاول 
                  Padding(padding: EdgeInsets.all(16)),
                  buildShapesColumn(),//للصف الثاني بداخله العمود 
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Row buildShapesColumn() {
    return Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,//هذا يجعل العناصر تتمركز أفقيًا.
                      mainAxisSize: MainAxisSize.max,//يعني الـ Column تحاول تأخذ أكبر مساحة ممكنة في اتجاهها الرئيسي.
                      children: [
                        Container(
                          color: Colors.yellow.shade300,
                          height: 60,
                          width: 60,
                        ),
                        Padding(padding: EdgeInsets.all(16)),
                        Container(
                          color: Colors.amber.shade300,
                          height: 40,
                          width: 40,
                        ),
                        Padding(padding: EdgeInsets.all(16)),
                        Container(
                          color: Colors.brown.shade300,
                          height: 20,
                          width: 20,
                        ),
                        Divider(),//هذا يرسم خطًا أفقيًا للفصل بين الأجزاء.
                        buildAvatarSection(),// دالة الدائرة
                        Divider(),
                        Text("End of the Line"),
                      ],
                    ),
                  ],
                );
  }

  Row buildAvatarSection() {
    return Row(
                          children: [
                            CircleAvatar(//Widget دائرية غالبًا تستخدم للصور الشخصية، لكن هنا استخدمتها كعنصر دائري
                              backgroundColor: Colors.black,
                              radius: 100,
                              child: Stack(//Stack يسمح لك بوضع عناصر فوق بعضها.
                                children: [
                                  Container(
                                    color: Colors.white,
                                    height: 100,
                                    width: 100,
                                  ),
                                  Container(
                                    color: Colors.green.shade300,
                                    height: 60,
                                    width: 60,
                                  ),
                                  Container(
                                    color: Colors.blue.shade400,
                                    height: 30,
                                    width: 30,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
  }

  Row buildTopRow() {
    return Row(
                  children: [
                    Container(color: Colors.amber, height: 40, width: 40),
                    Padding(padding: EdgeInsets.all(16)),
                    Container(color: Colors.brown, height: 40, width: 150),
                    SizedBox(width: 16),//هذه مسافة أفقية بين العناصر
                    Container(
                      color: Colors.blue.shade200,
                      height: 40,
                      width: 40,
                    ),
                  ],
                );
  }
}
/*
الشكل العام للشجرة 
MaterialApp
└── Scaffold
    ├── AppBar
    │   └── Text
    └── Body
        └── SafeArea
            └── SingleChildScrollView
                └── Padding
                    └── Column
                        ├── Row
                        │   ├── Container
                        │   ├── فراغ
                        │   ├── Container
                        │   ├── فراغ
                        │   └── Container
                        ├── فراغ
                        └── Row
                            └── Column
                                ├── Container
                                ├── فراغ
                                ├── Container
                                ├── فراغ
                                ├── Container
                                ├── Divider
                                ├── Row
                                │   └── CircleAvatar
                                │       └── Stack
                                │           ├── Container
                                │           ├── Container
                                │           └── Container
                                ├── Divider
                                └── Text
*/
/*
الفرق العملي بين method و widget class

اعتبرها قاعدة ثابتة:

Method
عندما يكون الجزء مجرد تقسيم داخلي لنفس الصفحة
Widget class
عندما يكون الجزء:
قابلًا لإعادة الاستخدام
سيكبر لاحقًا
يحتاج parameters واضحة
أو يحتاج state خاصة به
*/