import 'package:flutter/material.dart';
import 'package:flutter01/src/common_widgets/app_logo.dart';
import 'package:flutter01/src/common_widgets/custom_text_field.dart';
import 'package:flutter01/src/common_widgets/primary_button.dart';
import 'package:flutter01/src/constants/app_text_styles.dart';
import 'package:flutter01/src/routing/app_router.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea
        (child: 
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 48.0),
          child: Column(
            
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              //logo y el nombre del app
              const AppLogo(size: 100),
              const SizedBox(height: 16.0),
              const Text(
                'Ecommerce',
                style: AppTextStyles.brandName,
                textAlign: TextAlign.center,

                ),
              const SizedBox(height: 48.0),
              //Formulario Login

              const CustomTextField(label: 'Email'),
              const SizedBox(height: 16.0),
              const CustomTextField(label: 'Password', isPassword: true),
              const SizedBox(height: 32.0),
              PrimaryButton(
                text: 'login', 
                onPressed: (){
                  //usamos el usuario no volver atras
                  Navigator.pushNamedAndRemoveUntil(
                    context, AppRoutes.dashboard,
                    (route) => false,//eliminara todas la rutas anteriores
                  
                     );
                }),
            ],


      ),
    )),
      ),
    );
  }
}