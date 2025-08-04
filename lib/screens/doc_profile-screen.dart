import 'package:doctor_profile/utils/helper.dart';
import 'package:flutter/material.dart';

class DoctorProfile extends StatelessWidget {
  const DoctorProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorData.blue,
        title: Text('Doctor Profile', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Container(
          padding: Helper.K15padding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Helper.K10Height,
              // img and name
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // image
                  CircleAvatar(
                    backgroundImage: AssetImage(AssetsData.doc_pic),
                    maxRadius: 75,
                    minRadius: 35,
                  ),
                  // Info
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Dr.Sayed Abdeul-Aziz',
                        style: Helper.Ktxtbig.copyWith(
                          color: ColorData.blue,
                          fontSize: 20,
                        ),
                      ),
                      Text('Eye Special'),
                      SizedBox(height: 5),
                      // evaluation
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.orange),
                          Text('3'),
                        ],
                      ),
                      SizedBox(height: 5),
                      // contacts
                      Row(
                        spacing: 10,
                        children: [
                          // num1
                          InkWell(
                            onTap: () {},
                            child: Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: ColorData.box,
                                borderRadius: Helper.Kradius,
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.call),
                                  Text('1', style: Helper.Ktxtbig),
                                ],
                              ),
                            ),
                          ),
                          // num2
                          InkWell(
                            onTap: () {},
                            child: Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: ColorData.box,
                                borderRadius: Helper.Kradius,
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.call),
                                  Text('2', style: Helper.Ktxtbig),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              // about
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // title
                    Text('About', style: Helper.Ktxtbig),
                    Helper.K10Height, // 10 px height
                    Text(
                      'professor of Eye Special - Former Head\nof Deepartemnt of Eye Special, Cairo University',
                      style: Helper.Ktxtsm,
                    ),
                    Helper.K10Height,
                    // info box
                    Container(
                      padding: Helper.K15padding,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: ColorData.box,
                        borderRadius: Helper.Kradius,
                      ),
                      child: Column(
                        spacing: 15,
                        children: [
                          // work place
                          _box_info(
                            text: 'Cleopatra Hostial',
                            icon: Icons.add_box,
                          ),
                          // time
                          _box_info(
                            text: '10 - 19',
                            icon: Icons.watch_later_outlined,
                          ),
                          // location
                          _box_info(
                            text: '2 Gamaa Street, Giza',
                            icon: Icons.location_on,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 5),
              // line
              Container(
                height: 1,
                width: double.infinity,
                color: Colors.black87,
              ),
              // contact info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Helper.K10Height,
                    Helper.K10Height,
                    Text('Contact Info', style: Helper.Ktxtbig),
                    Helper.K10Height,
                    // contact box
                    Container(
                      padding: Helper.K15padding,
                      decoration: BoxDecoration(
                        color: ColorData.box,
                        borderRadius: Helper.Kradius,
                      ),
                      child: Column(
                        spacing: 15,
                        children: [
                          // email
                          _box_info(text: 'dr@6.com', icon: Icons.email),
                          // phone 1
                          _box_info(text: '01032564823', icon: Icons.phone),
                          // Phone 2
                          _box_info(text: '01125466125', icon: Icons.phone),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // buttons
              _nav_button(text: 'Chat With Dr. Sayed', color: ColorData.green),
              Helper.K10Height,
              _nav_button(text: 'Book an Appointment', color: ColorData.blue),
            ],
          ),
        ),
      ),
    );
  }

  InkWell _nav_button({String? text, Color? color}) {
    return InkWell(
      onTap: () {
        //
      },
      child: Container(
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(color: color, borderRadius: Helper.Kradius),
        child: Center(
          child: Text(text!, style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }

  Row _box_info({String? text, IconData? icon}) {
    return Row(
      spacing: 10,
      children: [
        Container(
          padding: EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: ColorData.blue,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 20, color: Colors.white),
        ),
        Text(text!, style: Helper.Ktxtmed),
      ],
    );
  }
}
