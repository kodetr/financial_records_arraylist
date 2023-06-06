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

class AddFinancialPage extends StatefulWidget {
  const AddFinancialPage({super.key});

  @override
  State<AddFinancialPage> createState() => _AddFinancialPageState();
}

enum TipeTransaksi { pengeluaran, pemasukan }

class _AddFinancialPageState extends State<AddFinancialPage> {
  final TextEditingController tanggalControler = TextEditingController();
  final TextEditingController jumlahControler = TextEditingController();
  final TextEditingController catatanControler = TextEditingController();

  List<Catatan> catatanItems = [];

  void save(
    BuildContext ctx,
    String tanggal,
    String kategori,
    String tipeTransaksi,
    int jumlah,
    String catatan,
  ) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String id = const Uuid().v1();

    catatanItems.add(
      Catatan(
        id: id,
        tanggal: tanggal,
        tipeTransaksi: tipeTransaksi,
        kategori: kategori,
        jumlah: jumlah,
        catatan: catatan,
      ),
    );

    final String encodedData = Catatan.encode(catatanItems);
    await prefs.setString('catatan_key', encodedData);

    if (tipeTransaksi.contains('pengeluaran')) {
      int saldo = await SharedPrefUtils.readSaldo() - jumlah;
      SharedPrefUtils.saveSaldo(saldo);

      int pengeluaran = await SharedPrefUtils.readPengeluaran() + jumlah;
      SharedPrefUtils.savePengeluaran(pengeluaran);
    } else {
      int saldo = await SharedPrefUtils.readSaldo() + jumlah;
      SharedPrefUtils.saveSaldo(saldo);

      int pemasukan = await SharedPrefUtils.readPemasukan() + jumlah;
      SharedPrefUtils.savePemasukan(pemasukan);
    }

    SnackBarPage.showToast(ctx, 'Berhasil disimpan!');
    // Navigator.pushNamed(ctx, '/menu');
  }

  final formKey = GlobalKey<FormState>();
  TipeTransaksi? group = TipeTransaksi.pengeluaran;
  String kategori = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catatan Keuangan'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: blackColor),
          onPressed: () => Navigator.pushNamed(context, '/menu'),
        ),
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
          ),
          children: [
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
                  CustomFormField(
                    controller: tanggalControler,
                    title: 'Tanggal',
                    readOnly: true,
                    onTap: () async {
                      DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2101));

                      if (pickedDate != null) {
                        String formatDate =
                            DateFormat('dd MMMM yyyy').format(pickedDate);

                        setState(() {
                          tanggalControler.text = formatDate;
                        });
                      }
                    },
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  Text(
                    'Tipe Transaksi',
                    style: blackTextStyle.copyWith(
                      fontWeight: medium,
                    ),
                  ),
                  ListTile(
                    title: Text(
                      'Pengeluaran',
                      style: blackTextStyle.copyWith(
                        fontWeight: regular,
                      ),
                    ),
                    leading: Radio<TipeTransaksi>(
                      value: TipeTransaksi.pengeluaran,
                      groupValue: group,
                      onChanged: (value) {
                        setState(() {
                          group = value;
                        });
                      },
                    ),
                  ),
                  ListTile(
                    title: Text(
                      'Pemasukan',
                      style: blackTextStyle.copyWith(
                        fontWeight: regular,
                      ),
                    ),
                    leading: Radio<TipeTransaksi>(
                      value: TipeTransaksi.pemasukan,
                      groupValue: group,
                      onChanged: (value) {
                        setState(() {
                          group = value;
                        });
                      },
                    ),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  Text(
                    'Kategori',
                    style: blackTextStyle.copyWith(
                      fontWeight: medium,
                    ),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  InputDecorator(
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(15.0),
                        ),
                      ),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        hint: kategori == ''
                            ? Text(
                                '- Pilih -',
                                style: blackTextStyle.copyWith(
                                  fontWeight: medium,
                                ),
                              )
                            : Text(
                                kategori,
                                style: blackTextStyle.copyWith(
                                  fontWeight: medium,
                                ),
                              ),
                        isDense: true,
                        isExpanded: true,
                        items: [
                          'Gajian',
                          'Bonus',
                          'Hiburan',
                          'Tagihan',
                          'Lain-Lain',
                        ].map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(
                              value,
                              style: blackTextStyle.copyWith(
                                fontWeight: medium,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            kategori = value.toString();
                          });
                        },
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  CustomFormField(
                    controller: jumlahControler,
                    title: 'Jumlah',
                    inputType: TextInputType.number,
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  CustomFormField(
                    controller: catatanControler,
                    title: 'Catatan',
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  CustomFilledButton(
                    title: 'Simpan',
                    onPressed: () {
                      if (kategori.isEmpty &&
                          tanggalControler.text.isEmpty &&
                          jumlahControler.text.isEmpty &&
                          catatanControler.text.isEmpty) {
                        SnackBarPage.showToast(
                            context, 'Inputan masih kosong!');
                      } else {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              title: const Text('Info'),
                              content: const Text('Yakin ingin simpan!'),
                              actions: [
                                TextButton(
                                  child: const Text("Batal"),
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                ),
                                TextButton(
                                  child: const Text("Simpan"),
                                  onPressed: () {
                                    save(
                                        context,
                                        tanggalControler.text,
                                        kategori,
                                        group.toString().split('.').last,
                                        int.parse(jumlahControler.text),
                                        catatanControler.text);

                                        Navigator.pop(context);
                                  },  
                                )
                              ],
                            );
                          },
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
