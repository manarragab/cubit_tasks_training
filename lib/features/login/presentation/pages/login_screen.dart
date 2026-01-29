import 'package:flutter/material.dart';
import 'package:flutter_app/core/di/injection_container.dart';
import 'package:flutter_app/core/res/common-widgets/custm_button.dart';
import 'package:flutter_app/core/res/configuration/image/custom_image.dart';
import 'package:flutter_app/core/res/configuration/text_field/text_field.dart';
import 'package:flutter_app/core/res/router/cubit_router.dart';
import 'package:flutter_app/core/routes/app_routes.dart';
import 'package:flutter_app/features/login/presentation/cubit/login_cubit.dart';
import 'package:flutter_app/features/login/presentation/cubit/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);  
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
       create: (context) => getIt<LoginCubit>()..pressCheckbox()  ,
      child: Builder(
        builder: (context) {
          return
         Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            title: const Text('Login Screen'),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
            child: ListView(
              children: [
                Text("To Explore Our All The Features Please Login Now " , style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold
                ),),
                SizedBox(height: 40,),  
            CustomTextField.nameTextField(
             //controller: _usernameController,
             
              (val) {}),
            SizedBox(height: 20,),
            CustomTextField.emailTextField(
             //controller: _usernameController,
             
              (val) {}),
              SizedBox(height: 20,),
            
              CustomTextField.passwordTextField(
                changeVisible: () => {},
                isVisible: true,
             //controller: _usernameController,
             
              (val) {}),
              SizedBox(height: 20,),
             Row(
              
              children: [
                
                BlocBuilder<LoginCubit, LoginState>(builder: (context, state) {
                  bool value = false;
                  if(state is RememberMe ){
value = state.isChecked;
                  }
                  return Checkbox(
                    value: value,
                    onChanged: (val) {
                       context.read<LoginCubit>().pressCheckbox();
                    },
                  );
                }),
        
              Text("Remember Me"),
        Spacer(),
            GestureDetector(
              onTap: (){},
              child: Text("Forget Password?")),
        
             ],),
        
             SizedBox(height: 40,),
            MainButton(onPressed: (){
              CustomNavigator.push(context, AppRoutes.users ); 
        
        
            }, title: "Login",
            backgroundColor: Colors.deepPurple,
            radius: 20,
            ),
            SizedBox(height: 20,),
           Row(
          children: [
        Expanded(
          child: Divider(),
        ),
        const SizedBox(width: 10),
        const Text("OR"),
        const SizedBox(width: 10),
        Expanded(
          child: Divider(),
        ),
          ],
        )
        ,
            SizedBox(height: 30,),
        
        MainButton(onPressed: (){},  
        titleWidget: Row(children: [
         CustomImage.asset("assets/svg/google.svg" , width: 25 , height: 25) , SizedBox(width: 10,
        ), Text("Login with Google" , style: TextStyle(color: Colors.black),)
        ],),
         title: "Login with Google",
        
            backgroundColor: Colors.white,
            radius: 10,
              ),
        
        SizedBox(height: 20,),
        
        MainButton(onPressed: (){
         }, 
          titleWidget: Row(children: [
             CustomImage.asset("assets/svg/facebook.svg" , width: 25 , height: 25) , SizedBox(width: 10,), 
             Text("Login with Facebook" , style: TextStyle(color: Colors.black),)
          ])
          ,  backgroundColor: Colors.white,
            radius: 10,
              ),
        SizedBox(height: 30,),
              TextButton(
                onPressed: (){},
                child: Text("Don't have an account? Sign Up")
              )
              
              ],
            ),
          ),
        );
        }
      ),
    );
  }
}