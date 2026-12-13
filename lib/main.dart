
import 'package:flutter/material.dart';

void main() {
  runApp(const QuranPlansApp());
}

const green = Color(0xFF087A55);

const surahs = [
  'الفاتحة', 'البقرة', 'آل عمران', 'النساء', 'المائدة',
  'الأنعام', 'الأعراف', 'الأنفال', 'التوبة', 'يونس',
  'هود', 'يوسف', 'الرعد', 'إبراهيم', 'الحجر',
  'النحل', 'الإسراء', 'الكهف', 'مريم', 'طه',
  'الأنبياء', 'الحج', 'المؤمنون', 'النور', 'الفرقان',
  'الشعراء', 'النمل', 'القصص', 'العنكبوت', 'الروم',
  'لقمان', 'السجدة', 'الأحزاب', 'سبأ', 'فاطر',
  'يس', 'الصافات', 'ص', 'الزمر', 'غافر',
  'فصلت', 'الشورى', 'الزخرف', 'الدخان', 'الجاثية',
  'الأحقاف', 'محمد', 'الفتح', 'الحجرات', 'ق',
  'الذاريات', 'الطور', 'النجم', 'القمر', 'الرحمن',
  'الواقعة', 'الحديد', 'المجادلة', 'الحشر', 'الممتحنة',
  'الصف', 'الجمعة', 'المنافقون', 'التغابن', 'الطلاق',
  'التحريم', 'الملك', 'القلم', 'الحاقة', 'المعارج',
  'نوح', 'الجن', 'المزمل', 'المدثر', 'القيامة',
  'الإنسان', 'المرسلات', 'النبأ', 'النازعات', 'عبس',
  'التكوير', 'الانفطار', 'المطففين', 'الانشقاق', 'البروج',
  'الطارق', 'الأعلى', 'الغاشية', 'الفجر', 'البلد',
  'الشمس', 'الليل', 'الضحى', 'الشرح', 'التين',
  'العلق', 'القدر', 'البينة', 'الزلزلة', 'العاديات',
  'القارعة', 'التكاثر', 'العصر', 'الهمزة', 'الفيل',
  'قريش', 'الماعون', 'الكوثر', 'الكافرون', 'النصر',
  'المسد', 'الإخلاص', 'الفلق', 'الناس'
];

const weekdays = [
  'السبت', 'الأحد', 'الإثنين', 'الثلاثاء',
  'الأربعاء', 'الخميس', 'الجمعة'
];

class QuranPlansApp extends StatelessWidget {
  const QuranPlansApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'خطط القرآن الكريم',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: green),
        fontFamily: 'Arial',
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8F6),
      appBar: AppBar(
        title: const Text('خطط القرآن الكريم'),
        centerTitle: true,
        backgroundColor: green,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: green,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'رحلتك مع القرآن الكريم',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'أنشئ خطتك الخاصة للحفظ والمراجعة، '
                  'وتابع تقدمك يومًا بعد يوم.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    height: 1.7,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'ابدأ رحلتك',
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(18),
              leading: const Icon(Icons.add_circle, color: green, size: 38),
              title: const Text(
                'إنشاء خطة جديدة',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
              ),
              subtitle: const Text('حدد السور والمدة وأيام الحفظ'),
              trailing: const Icon(Icons.arrow_back_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CreatePlanPage(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          const MenuCard(
            icon: Icons.calendar_month,
            title: 'جدول الحفظ والمراجعة',
            subtitle: 'تابع مهامك اليومية',
          ),
          const MenuCard(
            icon: Icons.trending_up,
            title: 'متابعة الإنجاز',
            subtitle: 'اعرف تقدمك وما تبقى لك',
          ),
          const MenuCard(
            icon: Icons.menu_book,
            title: 'سجل الحفظ والمراجعة',
            subtitle: 'تابع سجل إنجازاتك',
          ),
        ],
      ),
    );
  }
}

class MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const MenuCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(18),
        leading: Icon(icon, color: green, size: 34),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_back_ios),
      ),
    );
  }
}

class CreatePlanPage extends StatefulWidget {
  const CreatePlanPage({super.key});

  @override
  State<CreatePlanPage> createState() => _CreatePlanPageState();
}

class _CreatePlanPageState extends State<CreatePlanPage> {
  String startSurah = surahs[0];
  String endSurah = surahs[113];

  final yearsController = TextEditingController(text: '0');
  final monthsController = TextEditingController(text: '6');
  final daysController = TextEditingController(text: '0');

  final selectedDays = <String>{'السبت', 'الإثنين', 'الأربعاء'};

  @override
  void dispose() {
    yearsController.dispose();
    monthsController.dispose();
    daysController.dispose();
    super.dispose();
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 22, bottom: 10),
      child: Text(
        title,
        style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget numberField(String label, TextEditingController controller) {
    return Expanded(
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }

  void createPlan() {
    final startIndex = surahs.indexOf(startSurah);
    final endIndex = surahs.indexOf(endSurah);

    final years = int.tryParse(yearsController.text) ?? 0;
    final months = int.tryParse(monthsController.text) ?? 0;
    final days = int.tryParse(daysController.text) ?? 0;

    if (endIndex < startIndex) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('سورة النهاية يجب أن تأتي بعد سورة البداية')),
      );
      return;
    }

    if (years < 0 || months < 0 || days < 0 ||
        (years == 0 && months == 0 && days == 0)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('أدخل مدة صحيحة للخطة')),
      );
      return;
    }

    if (selectedDays.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('اختر يومًا واحدًا على الأقل للحفظ')),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تم إعداد الخطة'),
        content: Text(
          'من سورة $startSurah إلى سورة $endSurah\n'
          'المدة: $years سنة، $months شهر، $days يوم\n'
          'أيام الحفظ: ${selectedDays.join('، ')}\n\n'
          'هذه معاينة أولية، وسيضاف حفظ الخطة والجدول التفصيلي في الخطوة التالية.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('حسنًا'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8F6),
      appBar: AppBar(
        title: const Text('إنشاء خطة جديدة'),
        backgroundColor: green,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'خصص خطة حفظ القرآن الكريم حسب وقتك وقدرتك.',
            style: TextStyle(fontSize: 16, height: 1.7),
          ),
          sectionTitle('أولًا: نطاق الحفظ'),
          DropdownButtonFormField<String>(
            value: startSurah,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'سورة البداية',
              border: OutlineInputBorder(),
              filled: true,
              fillColor: Colors.white,
            ),
            items: surahs.map((s) {
              return DropdownMenuItem(value: s, child: Text(s));
            }).toList(),
            onChanged: (value) {
              if (value != null) setState(() => startSurah = value);
            },
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            value: endSurah,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'سورة النهاية',
              border: OutlineInputBorder(),
              filled: true,
              fillColor: Colors.white,
            ),
            items: surahs.map((s) {
              return DropdownMenuItem(value: s, child: Text(s));
            }).toList(),
            onChanged: (value) {
              if (value != null) setState(() => endSurah = value);
            },
          ),
          sectionTitle('ثانيًا: مدة الخطة'),
          const Text('أدخل المدة التي تريد إتمام الحفظ خلالها.'),
          const SizedBox(height: 12),
          Row(
            children: [
              numberField('سنوات', yearsController),
              const SizedBox(width: 8),
              numberField('أشهر', monthsController),
              const SizedBox(width: 8),
              numberField('أيام', daysController),
            ],
          ),
          sectionTitle('ثالثًا: أيام الحفظ'),
          const Text('اختر الأيام التي تريد تخصيصها للحفظ:'),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: weekdays.map((day) {
              final selected = selectedDays.contains(day);
              return FilterChip(
                label: Text(day),
                selected: selected,
                selectedColor: const Color(0xFFB9E4D1),
                onSelected: (value) {
                  setState(() {
                    if (value) {
                      selectedDays.add(day);
                    } else {
                      selectedDays.remove(day);
                    }
                  });
                },
              );
            }).toList(),
          ),
          sectionTitle('رابعًا: نظام الخطة'),
          Card(
            child: const ListTile(
              leading: Icon(Icons.menu_book, color: green),
              title: Text('حفظ ومراجعة معًا'),
              subtitle: Text('سيتم إعداد تفاصيل المراجعة في الخطوة التالية'),
            ),
          ),
          const SizedBox(height: 25),
          SizedBox(
            height: 55,
            child: ElevatedButton.icon(
              onPressed: createPlan,
              icon: const Icon(Icons.check_circle_outline),
              label: const Text(
                'إنشاء الخطة',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: green,
                foregroundColor: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 25),
        ],
      ),
    );
  }
}