
import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height * 0.20,
      child: Stack(
        children: [
          Image.asset('assets/icons/searchBanner.jpeg',width: MediaQuery.of(context).size.width,fit: BoxFit.cover,),

          Positioned(
            left: 28,
            top: 55,
            child: SizedBox(
              width: 250,
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Enter text',
                  hintStyle: TextStyle(
                    color: Color(0xFF7F7F7F),
                    fontSize: 14,
                  ),
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  prefixIcon: Image.asset('assets/icons/searc1.png'),
                  suffixIcon: Image.asset('assets/icons/cam.png'),
                  filled: true,
                  fillColor: Colors.grey.shade200,

                ),
              )),
          ),

          Positioned(
            left: 280,
            top: 70,
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: () {},
                overlayColor: MaterialStateProperty.all(
                  const Color(0x0c7f7f),
                  ),
                child: Ink( 
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/icons/bell.png'),
                    ),
                  ),
                ),
            ),
            )),

            Positioned(
            left: 319,
            top: 69,
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: () {},
                overlayColor: MaterialStateProperty.all(
                  const Color(0x0c7f7f),
                  ),
                child: Ink( 
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/icons/message.png'),
                    ),
                  ),
                ),
            ),
            )),
        ],
          ),

    );

  }
}