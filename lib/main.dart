import 'package:flutter/material.dart';

void main() {
  runApp(const AcademicMonographApp());
}

class AcademicMonographApp extends StatelessWidget {
  const AcademicMonographApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Academic Monograph Structure Guide',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF6C63FF),
        scaffoldBackgroundColor: const Color(0xFF0F111A),
        fontFamily: 'Segoe UI',
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: MonographDashboard(),
      ),
    );
  }
}

class MonographDashboard extends StatelessWidget {
  const MonographDashboard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // پس‌زمینه نوری و دکوراتیو لوکس (اصلاح شده با استفاده از boxShadow)
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF6C63FF).withOpacity(0.15),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF6C63FF).withOpacity(0.15),
                    blurRadius: 100,
                    spreadRadius: 50,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: -50,
            right: -50,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF00B4D8).withOpacity(0.12),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00B4D8).withOpacity(0.12),
                    blurRadius: 90,
                    spreadRadius: 45,
                  ),
                ],
              ),
            ),
          ),

          // محتوای اصلی صفحه
          SafeArea(
            child: CustomScrollView(
              slivers: [
                // هدر جذاب با استایل مدرن
                SliverAppBar(
                  expandedHeight: 180.0,
                  floating: false,
                  pinned: true,
                  backgroundColor: const Color(0xFF0F111A).withOpacity(0.9),
                  elevation: 0,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      padding: const EdgeInsets.all(20),
                      alignment: Alignment.bottomRight,
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Academic Digital Handbook',
                            style: TextStyle(
                              color: Color(0xFF00B4D8),
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'ساختار استاندارد منوگراف',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // لیست سرفصل‌ها و ساختار منوگراف
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _buildStructureCard(
                        context,
                        '۰۱',
                        'بخش مقدماتی و پروپوزال',
                        'شامل عنوان، اصالت تحقیق، اهداف، فرضیه‌ها و اهمیت موضوع تحقیق.',
                        Icons.menu_book_rounded,
                        const Color(0xFF6C63FF),
                      ),
                      _buildStructureCard(
                        context,
                        '۰۲',
                        'فصل اول: کلیات تحقیق',
                        'بیان مسئله، سوالات تحقیق، حدود و ثغور علمی و تعریف واژگان کلیدی.',
                        Icons.analytics_outlined,
                        const Color(0xFFFF7096),
                      ),
                      _buildStructureCard(
                        context,
                        '۰۳',
                        'فصل دوم: ادبیات و پیشینه تحقیق',
                        'مرور کامل بر نظریه‌ها، کتب، مقالات و سوابق کارهای علمی گذشته.',
                        Icons.history_edu_rounded,
                        const Color(0xFF4EA8DE),
                      ),
                      _buildStructureCard(
                        context,
                        '۰۴',
                        'فصل سوم: روش‌شناسی (Methodology)',
                        'جامعه آماری، روش جمع‌آوری اطلاعات، ابزارها و تکنیک‌های تحلیل داده.',
                        Icons.biotech_rounded,
                        const Color(0xFF06D6A0),
                      ),
                      _buildStructureCard(
                        context,
                        '۰۵',
                        'فصل چهارم: یافته‌ها و تحلیل داده‌ها',
                        'نمایش گراف‌ها، جداول آماری و تفسیر منطقی یافته‌های حاصل از تحقیق.',
                        Icons.insert_chart_outlined_rounded,
                        const Color(0xFFFFD166),
                      ),
                      _buildStructureCard(
                        context,
                        '۰۶',
                        'فصل پنجم: نتیجه‌گیری و پیشنهادات',
                        'خلاصه یافته‌ها، پاسخ به سوالات اصلی، محدودیت‌ها و پیشنهادات برای تحقیقات آینده.',
                        Icons.workspace_premium_rounded,
                        const Color(0xFFF72585),
                      ),
                      _buildStructureCard(
                        context,
                        '۰۷',
                        'مراجع و ضمائم (References)',
                        'فهرست منابع به روش استاندارد APA یا Harvard همراه با پرسشنامه‌ها و کدهای استفاده شده.',
                        Icons.polyline_rounded,
                        const Color(0xFF72EFDD),
                      ),
                      const SizedBox(height: 30),
                    ]),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ویجت اختصاصی برای آیتم‌های ساختار کتابچه
  Widget _buildStructureCard(BuildContext context, String number, String title, String description, IconData icon, Color accentColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF151926),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05), width: 1),
        boxShadow: [
          BoxShadow(
            color: accentColor.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('جزئیات "$title" باز شد.'),
                backgroundColor: accentColor.withOpacity(0.8),
                duration: const Duration(seconds: 1),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: accentColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: accentColor, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            number,
                            style: TextStyle(
                              color: accentColor.withOpacity(0.4),
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        description,
                        style: TextStyle(
                          color: Colors.grey.shade400,
                          fontSize: 13,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}