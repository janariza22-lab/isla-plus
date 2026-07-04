import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../services/api_service.dart';

class BusinessesScreen extends StatefulWidget {
  const BusinessesScreen({super.key});
  @override
  State<BusinessesScreen> createState() => _BusinessesScreenState();
}

class _BusinessesScreenState extends State<BusinessesScreen> {
  List _businesses = [];
  bool _loading = true;
  String _selected = 'todos';

  final _cats = [
    {'value': 'todos', 'label': '🌊 Todos'},
    {'value': 'restaurante', 'label': '🦞 Comida'},
    {'value': 'hotel', 'label': '🏨 Hoteles'},
    {'value': 'tour', 'label': '⛵ Tours'},
    {'value': 'tienda', 'label': '🛍️ Tiendas'},
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final cat = _selected == 'todos' ? '' : '?category=$_selected';
      final data = await ApiService.get('/businesses$cat');
      setState(() { _businesses = data ?? []; });
    } catch (_) {}
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: CustomScrollView(slivers: [
        SliverAppBar(
          backgroundColor: AppColors.ocean,
          expandedHeight: 120,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            title: const Text('Negocios',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            background: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.ocean, Color(0xFF003F5C), AppColors.dark]))),
          ),
        ),

        SliverToBoxAdapter(child: SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            children: _cats.map((c) {
              final sel = _selected == c['value'];
              return GestureDetector(
                onTap: () { setState(() => _selected = c['value']!); _load(); },
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                  decoration: BoxDecoration(
                    color: sel ? AppColors.tq.withOpacity(0.15) : Colors.white.withOpacity(0.06),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: sel ? AppColors.tq : Colors.white.withOpacity(0.1))),
                  child: Text(c['label']!, style: TextStyle(fontSize: 11,
                    color: sel ? AppColors.tq : Colors.white54,
                    fontWeight: sel ? FontWeight.w600 : FontWeight.normal)),
                ),
              );
            }).toList(),
          ),
        )),

        if (_loading)
          const SliverFillRemaining(
            child: Center(child: CircularProgressIndicator(color: AppColors.tq)))
        else if (_businesses.isEmpty)
          const SliverFillRemaining(
            child: Center(child: Text('No hay negocios',
              style: TextStyle(color: Colors.white38))))
        else
          SliverList(delegate: SliverChildBuilderDelegate(
            (ctx, i) => _BizCard(_businesses[i]),
            childCount: _businesses.length,
          )),
      ]),
    );
  }
}

class _BizCard extends StatelessWidget {
  final Map biz;
  const _BizCard(this.biz);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(14, 0, 14, 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.07))),
      child: Row(children: [
        Container(
          width: 50, height: 50,
          decoration: BoxDecoration(
            color: AppColors.coral.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12)),
          child: const Center(child: Text('🏪', style: TextStyle(fontSize: 22))),
        ),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(biz['name'] ?? '', style: const TextStyle(
            fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
          const SizedBox(height: 3),
          Text(biz['category'] ?? '',
            style: const TextStyle(fontSize: 10, color: Colors.white38)),
          if (biz['address'] != null) ...[
            const SizedBox(height: 4),
            Text('📍 ${biz['address']}',
              style: const TextStyle(fontSize: 9, color: Colors.white30)),
          ],
        ])),
        Text('⭐ ${biz['rating'] ?? 0}',
          style: const TextStyle(fontSize: 11, color: AppColors.gold)),
      ]),
    );
  }
}