import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/model/user.dart';
import 'package:flutter_application_1/resurs/string.dart';
import 'package:flutter_application_1/routes/screen_names.dart';
import 'package:flutter_application_1/screens/register/cubit/registeration_cubit.dart';
import 'package:flutter_application_1/utils/imagehandler.dart';
import 'package:flutter_application_1/widget/app_text_field.dart';
import 'package:flutter_application_1/widget/avatar.dart';
import 'package:flutter_application_1/widget/main_button.dal.dart';
import 'package:flutter_application_1/widget/registraionappbar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final TextEditingController _nameLastNametexteditingcontoroler =
      TextEditingController();

  final TextEditingController _homenumbertexteditingcontoroler =
      TextEditingController();

  final TextEditingController _addresstexteditingcontoroler =
      TextEditingController();

  final TextEditingController _postalcodetexteditingcontoroler =
      TextEditingController();

  TextEditingController locationtexteditingcontoroler = TextEditingController();

  final Imagehandler _imagehandler = Imagehandler();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        appBar: RegisterAppBar(size: size),
        body: SafeArea(
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: SizedBox(
              width: double.infinity,
              child: BlocProvider(
                create: (context) => RegisterationCubit(),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    BlocBuilder<RegisterationCubit, RegisterationState>(
                      buildWhen: (previous, current) =>
                          current is PickAndCropImagestate,

                      builder: (context, state) {
                        final cubit = context.read<RegisterationCubit>();
                        return Appavatar(
                          ontab: () =>
                              _showmodalbtsh(cubit: cubit, context: context),
                          img: cubit.imagehandler.getimage,
                        );
                      },
                    ),
                    Apptextfield(
                      label: AppStrings.nameLastName,
                      controller: _nameLastNametexteditingcontoroler,
                      hint: AppStrings.hintAddress,
                    ),
                    Apptextfield(
                      label: AppStrings.homeNumber,
                      controller: _homenumbertexteditingcontoroler,
                      hint: AppStrings.hintHomeNumber,
                    ),
                    Apptextfield(
                      label: AppStrings.address,
                      controller: _addresstexteditingcontoroler,
                      hint: AppStrings.hintAddress,
                    ),
                    Apptextfield(
                      label: AppStrings.postalCode,
                      controller: _postalcodetexteditingcontoroler,
                      hint: AppStrings.hintPostalCode,
                    ),
                    BlocConsumer<RegisterationCubit, RegisterationState>(
                      listener: (context, state) {
                        if (state is PickLocationState) {
                          if (state.geoPoint != null) {
                            locationtexteditingcontoroler.text =
                                '${state.geoPoint?.latitude.toString()} - ${state.geoPoint?.longitude.toString()}';
                          }
                        }
                      },
                      builder: (context, state) {
                        return GestureDetector(
                          onTap: () async {
                            BlocProvider.of<RegisterationCubit>(
                              context,
                            ).PickTheLocation(context);
                          },
                          child: Apptextfield(
                            label: AppStrings.location,
                            controller: locationtexteditingcontoroler,
                            hint: AppStrings.location,
                            prefixicon: Icon(Icons.location_on_outlined),
                          ),
                        );
                      },
                    ),
                    BlocConsumer<RegisterationCubit, RegisterationState>(
                      listener: (context, state) {
                        if (state is OkResponse) {
                          Navigator.pushNamed(context, ScreenNames.mainscreen);
                        }
                      },
                      builder: (context, state) {
                        if (state is LoadingState) {
                          return Center(child: CircularProgressIndicator());
                        } else if (state is ErrorState) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("خطایی رخ داده")),
                          );
                        }
                        return Mainbutton(
                          onPressed: () async {
                            final cubit = context.read<RegisterationCubit>();

                            User user = User(
                              name: _nameLastNametexteditingcontoroler.text,
                              phone: _homenumbertexteditingcontoroler.text,
                              address: _addresstexteditingcontoroler.text,
                              postalcode: _postalcodetexteditingcontoroler.text,
                              lat: cubit.lat,
                              lng: cubit.lng,
                              Image: await MultipartFile.fromFile(
                                cubit.imagehandler.getimage!.path,
                              ),
                            );
                            await BlocProvider.of<RegisterationCubit>(
                              context,
                            ).registeration(user: user);
                          },
                          text: AppStrings.register,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showmodalbtsh({
    required RegisterationCubit cubit,
    required BuildContext context,
  }) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                trailing: IconButton(
                  onPressed: () async => cubit.pickCropImg(
                    sorceimg: ImageSource.camera,
                    context: context,
                  ),
                  icon: Icon(Icons.camera_alt),
                ),
                title: Text(
                  "انتخاب از دوربین",
                  textDirection: TextDirection.rtl,
                ),
              ),
              ListTile(
                trailing: IconButton(
                  onPressed: () async => cubit.pickCropImg(
                    sorceimg: ImageSource.gallery,
                    context: context,
                  ),
                  icon: Icon(Icons.photo_library),
                ),
                title: Text("گالری", textDirection: TextDirection.rtl),
              ),
            ],
          ),
        );
      },
    );
  }
}
