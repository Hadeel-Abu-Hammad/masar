import 'package:flutter/material.dart';
import 'package:masar/controller/home/confirm_book_controller.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/core/function/valid_input.dart';

class ContactInfoCard extends StatelessWidget {

  final ConfirmBookControllerImp controller;

  const ContactInfoCard({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.validFieldsKey2,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: Colors.grey.shade200),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Contact info", style:  Theme.of(context).textTheme.titleSmall!.copyWith(fontSize: 18.sp, fontWeight: FontWeight.w600)),
              SizedBox(height: 12.hp),
              DropdownButtonFormField<String>(
                validator: (val){
                  return validInput(val!, "age");
                },
                dropdownColor: AppColors.white,
                value: controller.countryCodeController.text,
                items: ['+966', '+971', '+20', '+962'].map((code) => DropdownMenuItem(value: code, child: Text(code, style:  Theme.of(context).textTheme.titleSmall!.copyWith(fontSize: 16, color: AppColors.gray.withOpacity(0.7)),))).toList(),
                onChanged: (val) => controller.countryCodeController.text = val!,
                style: Theme.of(context).textTheme.titleSmall!.copyWith(fontSize: 16.sp, color: AppColors.gray.withOpacity(0.7), fontWeight: FontWeight.w400),
                decoration: InputDecoration(
                    labelText: 'Country/region code',
                    labelStyle:  Theme.of(context).textTheme.titleSmall!.copyWith(fontSize: 18, color: AppColors.black),
                  focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  disabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  errorBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  focusedErrorBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  border: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),

                ),
              ),
              SizedBox(height: 12.hp),
              TextFormField(
                validator: (val){
                  return validInput(val!, "age");
                },
                controller: controller.phoneController,
                cursorHeight: 20.hp,
                cursorColor: AppColors.gray,
                style: Theme.of(context).textTheme.titleSmall!.copyWith(fontSize: 16.sp, color: AppColors.gray.withOpacity(0.7), fontWeight: FontWeight.w400),
                decoration: InputDecoration(
                  labelText: 'Phone number',
                  labelStyle:  Theme.of(context).textTheme.titleSmall!.copyWith(fontSize: 14, color: AppColors.black),
                  focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  disabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  errorBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  focusedErrorBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  border: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                ),
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: 12.hp),
              TextFormField(
                validator: (val){
                  return validInput(val!, "age");
                },
                cursorColor: AppColors.gray,
                cursorHeight: 20.hp,
                style: Theme.of(context).textTheme.titleSmall!.copyWith(fontSize: 16, color: AppColors.gray.withOpacity(0.7), fontWeight: FontWeight.w400),
                controller: controller.emailController,
                decoration: InputDecoration(
                    labelText: 'Email (for booking confirmation)',
                  labelStyle:  Theme.of(context).textTheme.titleSmall!.copyWith(fontSize: 14, color: AppColors.black),
                  focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  disabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  errorBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  focusedErrorBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  border: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 15.hp),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 5.wp, vertical: 10.hp),
                decoration: BoxDecoration(
                  color: Colors.amber.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.amber.shade400),
                ),
                child: Row(
                  children: [
                    SizedBox(width: 8.wp,),
                    Icon(Icons.info_outline, size: 18.wp, color: Colors.amber.shade700),
                    SizedBox(width: 12.wp,),
                    Expanded(
                      child: Text(
                        'Booking confirmation will be sent to this email',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.amber.shade700),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
