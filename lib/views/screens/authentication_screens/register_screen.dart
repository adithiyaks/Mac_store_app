import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mac_store_app/conrollers/auth_controller.dart';
import 'package:mac_store_app/views/screens/authentication_screens/login_screen.dart';

class RegisterScreen extends StatefulWidget {
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final AuthController _authController = AuthController();
  late String fullname;
  late String email;
  late String password;
  bool isLoading = false;

  registerUser() async {
    setState(() {
      isLoading = true;
    });
    await _authController.signUpUsers(context: context, email: email, fullname: fullname, password: password).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ignore: deprecated_member_use
      // backgroundColor: Colors.white.withOpacity(0.95,),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Create Your Account',
                  style: GoogleFonts.getFont(
                    'Lato',
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.2,
                    fontSize: 23),),
                      
                  Text('To explore world exculsives', 
                  style: GoogleFonts.getFont(
                    'Lato',
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    letterSpacing: 0.2,),),
                  
                  Image.asset('assets/images/Illustration.png',width: 200,height: 200),
                      
                  Align(
                    alignment: Alignment.topLeft,
                    child: Text('Full Name',
                    style: GoogleFonts.getFont(
                      'Nunito Sans',
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.2,
                      ),),
                  ),
                      
                  TextFormField(
                    onChanged: (value) {
                      fullname = value;
                    },
                    validator: (value){
                      if(value == null || value.isEmpty){
                        return 'Please enter your full name';
                      }
                      else{
                        return null;
                      }
                    },
                    decoration: InputDecoration(
                      fillColor: Colors.white,
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10) ),
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      labelText: 'Enter your full name',
                      labelStyle: GoogleFonts.getFont(
                        'Nunito Sans',
                        
                        fontSize: 14,
                        letterSpacing: 0.1,
                      ),
                      
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(9.0),
                        child: Image.asset('assets/icons/user.jpeg',
                          width: 20,
                          height: 20,
                        ),
                      ),
                  )
                  ),
                      
                  SizedBox(height: 20),
              
                  Align(
                    alignment: Alignment.topLeft,
                    child: Text('Email',
                    style: GoogleFonts.getFont(
                      'Nunito Sans',
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.2,
                      ),),
                  ),
                      
                  TextFormField(
                    onChanged: (value) {
                      email = value;
                    },
                    validator: (value){
                      if(value == null || value.isEmpty){
                        return 'Please enter your email';
                      }
                      else if(!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)){
                        return 'Please enter a valid email';
                      }
                      else{
                        return null;
                      }
                    },
                    decoration: InputDecoration(
                      fillColor: Colors.white,
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10) ),
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      labelText: 'Enter your email',
                      labelStyle: GoogleFonts.getFont(
                        'Nunito Sans',
                        
                        fontSize: 14,
                        letterSpacing: 0.1,
                      ),
                      
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(9.0),
                        child: Image.asset('assets/icons/email.png',
                          width: 20,
                          height: 20,
                        ),
                      ),
                  )
                  ),
                      
                  SizedBox(height: 20),
                      
                  Align(
                    alignment: Alignment.topLeft,
                    child: Text('Password',
                    style: GoogleFonts.getFont(
                      'Nunito Sans',
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.2,
                      ),),
                  ),
                      
                  TextFormField(
                    onChanged: (value) {
                      password = value;
                    },
                    validator: (value){
                      if(value == null || value.isEmpty){
                        return 'Please enter your password';
                      }
                      else if(value.length < 6){
                        return 'Password must be at least 6 characters';
                      }
                      else{
                        return null;
                      }
                    },
                    decoration: InputDecoration(
                      fillColor: Colors.white,
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10) ),
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      labelText: 'Enter your password',
                      labelStyle: GoogleFonts.getFont(
                        'Nunito Sans',
                        
                        fontSize: 14,
                        letterSpacing: 0.1,
                      ),
                      
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(9.0),
                        child: Image.asset('assets/icons/password.png',
                          width: 20,
                          height: 20,
                        ),
                      ),
                      suffixIcon: Icon(Icons.visibility)
                  )
                  ),
                  SizedBox(height: 20),
              
                  InkWell(
                    onTap: () async {
                      if (_formKey.currentState!.validate()) {
                        registerUser();
                        // print('Suggcessful validation');
                      }
                      else{
                        print('Validation failed');
                      }
                    },
                    child: Container(
                      width: 319,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFF102DE1),
                            Color(0xCC0D6EFF),
                          ],
                        ),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            left: 278,
                            top: 19,
                            child: Opacity(
                              opacity: 0.5,
                              child: Container(
                                width: 60,
                                height: 60,
                                clipBehavior: Clip.antiAlias,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Color(0xFF103DE5),
                                    width: 12,),
                                  borderRadius: BorderRadius.circular(30),
                                  ),
                              ),
                          ),
                          ),
                                
                          Positioned(
                            left: 311,
                            top: 36,
                            child: Opacity(
                              opacity: 0.3,
                              child: Container(
                                width: 5,
                                height: 5,
                                clipBehavior: Clip.antiAlias,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(3),
                                  ),
                              ),
                          ),
                          ),
                          
                          Positioned(
                            left: 281,
                            top: -10,
                            child: Opacity(
                              opacity: 0.5,
                              child: Container(
                                width: 20,
                                height: 20,
                                clipBehavior: Clip.antiAlias,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  ),
                              ),
                          ),
                          ),  
                                
                          Center(child: isLoading? const CircularProgressIndicator(color : Colors.white): Text('Sign Up',
                          style:GoogleFonts.getFont(
                            'Lato',
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.bold, 
                            ),),
                          ),
                        ],      
                    ),),
                  ),
                SizedBox(height: 20), 
              
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Already have an account?',style: GoogleFonts.roboto(
                        fontWeight: FontWeight.w500,
                        letterSpacing: 1,
                      ),),
                      InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context){
                            return LoginScreen();
                          }));
                        },
                        child: Text('Sign in',style: GoogleFonts.roboto(
                          color: Color(0xFF103DE5),
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),),
                      ),
                    ],
                  ),
                ], 
              ),
            ),
          ),
        ),
      ),
    );
  }
}