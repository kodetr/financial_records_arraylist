import 'package:financial_records/shared/shared_preferences.dart';
import 'package:financial_records/shared/theme.dart';
import 'package:financial_records/ui/widgets/buttons.dart';
import 'package:financial_records/ui/widgets/forms.dart';
import 'package:financial_records/ui/widgets/snackbar_page.dart';
import 'package:flutter/material.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({Key? key}) : super(key: key);

  void login(BuildContext ctx, String email, String pass) async {
    if (email.isEmpty && pass.isEmpty) {
      SnackBarPage.showToast(ctx, 'Inputan masih kosong!');
    } else {
      String pEmail = await SharedPrefUtils.readEmail();
      String pPass = await SharedPrefUtils.readPassword();

      if (email == pEmail && pass == pPass) {
        Navigator.pushNamedAndRemoveUntil(ctx, '/menu', (route) => false);
      } else {
        SnackBarPage.showToast(ctx, 'Login gagal!');
      }

      // final SharedPreferences prefs = await SharedPreferences.getInstance();

      // final String? usersString = await prefs.getString('users_key');
      // final List<User> users = User.decode(usersString!);

      // for (var data in users) {
      // print('${data.email} - ${data.password}');

      // if (email == data.email && pass == data.password) {
      //   Navigator.pushNamedAndRemoveUntil(ctx, '/menu', (route) => false);

      //   SharedPrefUtils.saveNama(data.nama!);
      //   SharedPrefUtils.saveEmail(data.email!);
      //   SharedPrefUtils.saveTanggalGabung(data.tanggalGabung!);

      // } else {
      //   SnackBarPage.showToast(ctx, 'Login gagal!');
      // }
      // }
    }
  }

  @override
  Widget build(BuildContext context) {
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
            'Sign In & Kembangkan\nKeuangan Anda',
            style: blackTextStyle.copyWith(
              fontSize: 18,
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
                  height: 8,
                ),
                const SizedBox(
                  height: 30,
                ),
                CustomFilledButton(
                  title: 'Sign In',
                  onPressed: () {
                    login(context, emailControler.text, passwordControler.text);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 50,
          ),
          CustomTextButton(
            title: 'Buat akun baru',
            onPressed: () {
              Navigator.pushNamed(context, '/sign-up');
            },
          ),
        ],
      ),
    );
  }
}
