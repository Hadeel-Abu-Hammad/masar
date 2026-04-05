import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/core/function/valid_input.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/controller/home/confirm_book_controller.dart';

class DriverInfoCard extends StatelessWidget {

  final ConfirmBookControllerImp controller;

  const DriverInfoCard({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.validFieldsKey1,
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
              Text(
                "Driver's info",
                style:  Theme.of(context).textTheme.titleSmall!.copyWith(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 20.hp),
              DropdownButtonFormField<String>(
                validator: (val){
                  return validInput(val!, "age");
                },
                dropdownColor: AppColors.white,
                value: controller.titleController.text,
                items: [
                  'Mr',
                  'Ms',
                ].map((t) => DropdownMenuItem(value: t, child: Text(t, style: Theme.of(context).textTheme.titleSmall!.copyWith(fontSize: 18.sp, color: AppColors.gray.withOpacity(0.7), fontWeight: FontWeight.w400),))).toList(),
                onChanged: (val) => controller.titleController.text = val!,
                decoration: InputDecoration(
                  labelText: 'Title',
                  focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  disabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  errorBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  focusedErrorBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  border: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  labelStyle: Theme.of(
                    context,
                  ).textTheme.titleSmall!.copyWith(fontSize: 18),
                ),
              ),
              SizedBox(height: 12.hp),
              TextFormField(
                validator: (val){
                  return validInput(val!, "Full name");
                },
                controller: controller.firstNameController,
                cursorColor: AppColors.gray,
                cursorHeight: 20,
                style: Theme.of(context).textTheme.titleSmall!.copyWith(fontSize: 16, color: AppColors.gray.withOpacity(0.7), fontWeight: FontWeight.w400),
                decoration: InputDecoration(
                  labelText: 'First name (as on passport)',
                  labelStyle: Theme.of(
                    context,
                  ).textTheme.titleSmall!.copyWith(fontSize: 14),
                  hintText: 'e.g. John',
                  hintStyle: Theme.of(
                    context,
                  ).textTheme.titleSmall!.copyWith(fontSize: 14, color: AppColors.gray.withOpacity(0.7)),
                  focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  disabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  errorBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  focusedErrorBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  border: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                ),
              ),
              SizedBox(height: 12.hp),
              TextFormField(
                validator: (val){
                  return validInput(val!, "Full name");
                },
                controller: controller.lastNameController,
                cursorColor: AppColors.gray,
                cursorHeight: 20,
                style: Theme.of(context).textTheme.titleSmall!.copyWith(fontSize: 16, color: AppColors.gray.withOpacity(0.7), fontWeight: FontWeight.w400),
                decoration: InputDecoration(
                  labelText: 'Last name (as on passport)',
                  labelStyle: Theme.of(
                    context,
                  ).textTheme.titleSmall!.copyWith(fontSize: 14),
                  hintText: 'e.g. Smith',
                  hintStyle: Theme.of(
                    context,
                  ).textTheme.titleSmall!.copyWith(fontSize: 14, color: AppColors.gray.withOpacity(0.7)),
                  focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  disabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  errorBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  focusedErrorBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  border: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                ),
              ),
              SizedBox(height: 20.hp),
              DropdownButtonFormField<int>(
                dropdownColor: AppColors.white,
                validator: (val){
                  return validInput(val.toString(), "age");
                },
                style: Theme.of(context).textTheme.titleSmall!.copyWith(fontSize: 16.sp, color: AppColors.gray.withOpacity(0.7), fontWeight: FontWeight.w400),
                menuMaxHeight: 300.hp,
                value: controller.driverAge,
                items: List.generate(70, (i) => i + 18)
                    .map(
                      (age) => DropdownMenuItem(value: age, child: Text('$age', style:  Theme.of(context).textTheme.titleSmall!.copyWith(fontSize: 18, color: AppColors.gray.withOpacity(0.7), fontWeight: FontWeight.w400),)),
                    )
                    .toList(),
                onChanged: (val) => controller.driverAge = val!,
                decoration: InputDecoration(
                  labelText: "Driver's Age",
                  labelStyle: Theme.of(
                    context,
                  ).textTheme.titleSmall!.copyWith(fontSize: 18),
                  focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  disabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  errorBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  focusedErrorBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                  border: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                ),
              ),
              SizedBox(height: 12.hp),
            ],
          ),
        ),
      ),
    );
  }
}
