import 'package:financial_records/models/catatan.dart';
import 'package:financial_records/shared/shared_preferences.dart';
import 'package:financial_records/shared/theme.dart';
import 'package:financial_records/ui/widgets/buttons.dart';
import 'package:financial_records/ui/widgets/forms.dart';
import 'package:financial_records/ui/widgets/snackbar_page.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  void register(BuildContext ctx, String nama, String email, String pass) async {
    
    var now = DateTime.now();
    var formatter = DateFormat('dd-MM-yyyy');
    String tanggal = formatter.format(now);

    SharedPrefUtils.saveNama(nama);
    SharedPrefUtils.saveEmail(email);
    SharedPrefUtils.savePassword(pass);
    SharedPrefUtils.saveTanggalGabung(tanggal);

    SnackBarPage.showToast(ctx, 'Berhasil simpan!');
    Navigator.pushNamed(ctx, '/sign-in');
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController namaControler = TextEditingController();
    final TextEditingController emailControler = TextEditingController();
    final TextEditingController passwordControler = TextEditingController();

    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
        ),
        children: [
          Container(
            width: 155,
            height: 80,
            margin: const EdgeInsets.only(
              top: 70,
              bottom: 80,
            ),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/financial_records.JPG'),
              ),
            ),
          ),
          Text(
            'Buat akun baru anda',
            style: blackTextStyle.copyWith(
              fontSize: 20,
              fontWeight: semiBold,
            ),
          ),
          const SizedBox(
            height: 30,
          ),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: whiteColor,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // TODO NOTE: NAME INPUT
                CustomFormField(
                  controller: namaControler,
                  title: 'Nama',
                ),
                const SizedBox(
                  height: 16,
                ),
                // TODO NOTE: EMAIL INPUT
                CustomFormField(
                  controller: emailControler,
                  title: 'Alamat Email',
                ),
                const SizedBox(
                  height: 16,
                ),
                // TODO NOTE: PASSWORD INPUT
                CustomFormField(
                  controller: passwordControler,
                  title: 'Password',
                  obscureText: true,
                ),
                const SizedBox(
                  height: 30,
                ),
                CustomFilledButton(
                  title: 'Register',
                  onPressed: () {
                    register(
                      context,
                      namaControler.text,
                      emailControler.text,
                      passwordControler.text,
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 50,
          ),
          CustomTextButton(
            title: 'Sign In',
            onPressed: () {
              Navigator.pushNamed(context, '/sign-in');
              
            },
          ),
        ],
      ),
    );
  }
}
