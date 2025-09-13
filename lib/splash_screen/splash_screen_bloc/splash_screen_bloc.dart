import 'dart:async';
import 'dart:convert';


import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

import '../../network/network_class.dart';
import '../../network/network_response.dart';
import '../../network/web_urls.dart';
import '../model/get_refresh_token.dart';

part 'splash_screen_event.dart';
part 'splash_screen_state.dart';

class SplashScreenBloc extends Bloc<SplashScreenEvent, SplashScreenState> {
     

  SplashScreenBloc({required BuildContext context}) : _context = context,super( SplashScreenState()) {
    on<SplashScreenEvent>((event, emit) async {
      // TODO: implement event handler
      await Future.delayed(const Duration(
          seconds: 2)); // This is to simulate that above checking process

      // await Future.delayed(const Duration(seconds: 3)); // This is to simulate that above checking process
      emit(Loaded());
    });
  }
  final BuildContext _context;
  String? id;
  String? refreshToken;
  late GetRefreshData _getRefreshData;
  final EncryptedSharedPreferences encryptedSharedPreferences =
    EncryptedSharedPreferences();







  
  }
