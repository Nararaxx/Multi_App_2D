import 'package:base_2d3d_kit/presentations/screens/betting/widgets/twod_quick_section_card.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TwodQuickSelectScreen extends StatefulWidget {
  const TwodQuickSelectScreen({super.key});

  @override
  State<TwodQuickSelectScreen> createState() => _TwodQuickSelectScreenState();
}

class _TwodQuickSelectScreenState extends State<TwodQuickSelectScreen> {
  String? selectedBrake;
  String? selectedSpecial;
  String? selectedPatThee;
  String? selectedHteik;
  String? selectedNaut;
  
  final TextEditingController _amountController = TextEditingController();

  final List<String> brakes = ['၀ ဘရိတ်', '၁ ဘရိတ်', '၂ ဘရိတ်', '၃ ဘရိတ်', '၄ ဘရိတ်', '၅ ဘရိတ်', '၆ ဘရိတ်', '၇ ဘရိတ်', '၈ ဘရိတ်', '၉ ဘရိတ်'];
  final List<String> specials = ['ပါဝါ', 'နက္ခတ်', 'ညီအစ်ကို', 'အပူး', 'မူးး', 'စုံစုံ', 'စုံမ', 'မစုံ', 'စုံစုံ', 'မမ'];
  final List<String> patThees = ['၀ ပတ်', '၁ ပတ်', '၂ ပတ်', '၃ ပတ်', '၄ ပတ်', '၅ ပတ်', '၆ ပတ်', '၇ ပတ်', '၈ ပတ်', '၉ ပတ်'];
  final List<String> hteiks = ['၀ ထိပ်', '၁ ထိပ်', '၂ ထိပ်', '၃ ထိပ်', '၄ ထိပ်', '၅ ထိပ်', '၆ ထိပ်', '၇ ထိပ်', '၈ ထိပ်', '၉ ထိပ်'];
  final List<String> nauts = ['၀ နောက်', '၁ နောက်', '၂ နောက်', '၃ နောက်', '၄ နောက်', '၅ နောက်', '၆ နောက်', '၇ နောက်', '၈ နောက်', '၉ နောက်'];

  final List<String> selectedNumbers = ['02', '12', '32', '52', '62', '72', '82', '92', '30', '31', '33', '34', '35', '36', '37', '38', '39'];

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryBlue = Color(0xFF19548E);
    const Color buttonBlue = Color(0xFF0F2C9B);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FA),
      appBar: MyAppbar(
        title: "2D ${"quick_select".tr()}",
        onBackPress: () => context.pop(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          padding: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.blue.shade100, width: 1.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ၁။ ဘရိတ် Section
              TwodQuickSectionCard(
                title: "ဘရိတ်",
                items: brakes,
                selectedItem: selectedBrake,
                onSelected: (val) => setState(() => selectedBrake = (selectedBrake == val) ? null : val),
              ),
              const SizedBox(height: 16),

              // ၂။ အထူး Section
              TwodQuickSectionCard(
                title: "အထူး",
                items: specials,
                selectedItem: selectedSpecial,
                onSelected: (val) => setState(() => selectedSpecial = (selectedSpecial == val) ? null : val),
              ),
              const SizedBox(height: 16),

              // ၃။ ပတ်သီး Section
              TwodQuickSectionCard(
                title: "ပတ်သီး",
                items: patThees,
                selectedItem: selectedPatThee,
                onSelected: (val) => setState(() => selectedPatThee = (selectedPatThee == val) ? null : val),
              ),
              const SizedBox(height: 16),

              // ၄။ ထိပ် Section
              TwodQuickSectionCard(
                title: "ထိပ်",
                items: hteiks,
                selectedItem: selectedHteik,
                onSelected: (val) => setState(() => selectedHteik = (selectedHteik == val) ? null : val),
              ),
              const SizedBox(height: 16),

              // ၅။ နောက် Section
              TwodQuickSectionCard(
                title: "နောက်",
                items: nauts,
                selectedItem: selectedNaut,
                onSelected: (val) => setState(() => selectedNaut = (selectedNaut == val) ? null : val),
              ),
              const SizedBox(height: 20),

              // ၆။ ရွေးချယ်ထားသော ဂဏန်းများ ပြသရန်နေရာ
              if (selectedNumbers.isNotEmpty) ...[
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                  decoration: const BoxDecoration(
                    color: primaryBlue,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                  ),
                  child: Text(
                    "ရွေးချယ်ထားသော ဂဏန်းများ (${selectedNumbers.length})",
                    style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(10),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: primaryBlue),
                    borderRadius: const BorderRadius.vertical(bottom: Radius.circular(8)),
                  ),
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: selectedNumbers.map((num) {
                      return Container(
                        width: 42,
                        height: 32,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.blue.shade200),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          num,
                          style: TextStyle(color: Colors.blue.shade900, fontSize: 13, fontWeight: FontWeight.w500),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 20),
              ],

              // ၇။ ထိုးမည့်ပမာဏ ရိုက်ထည့်ရန် နေရာ
              const Text(
                "ထိုးမည့်ပမာဏ",
                style: TextStyle(color: primaryBlue, fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "ထိုးမည့် ပမာဏ",
                  hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: primaryBlue),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // ၈။ ရွေးကွက်ထည့်မည် ခလုတ်
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonBlue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: const Text(
                  "ရွေးကွက်ထည့်မည်",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}