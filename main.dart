import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'data.dart';

const green = Color(0xFF0B5D3B), gold = Color(0xFFC9A227);
late SharedPreferences prefs;
Set<String> getSet(String k) => (prefs.getStringList(k) ?? []).toSet();
void toggle(String k, String v) { final s = getSet(k); s.contains(v) ? s.remove(v) : s.add(v); prefs.setStringList(k, s.toList()); }

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  prefs = await SharedPreferences.getInstance();
  runApp(MaterialApp(
    title: "Ensiklopedia Makharijul Huruf",
    debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: green, primary: green, secondary: gold),
      scaffoldBackgroundColor: const Color(0xFFFAFAF5), appBarTheme: const AppBarTheme(backgroundColor: green, foregroundColor: Colors.white)),
    home: const Home()));
}

Widget ar(String t, {double size = 28, Color? c}) => Text(t, textDirection: TextDirection.rtl, textAlign: TextAlign.center,
  style: TextStyle(fontSize: size, height: 1.7, color: c ?? Colors.black87));
void go(BuildContext c, Widget w) => Navigator.push(c, MaterialPageRoute(builder: (_) => w));

class Home extends StatelessWidget {
  const Home({super.key});
  @override
  Widget build(BuildContext c) {
    final items = <List<dynamic>>[
      ["Materi Makharijul Huruf", Icons.record_voice_over, const MakharijPage()],
      ["Materi Sifat Huruf", Icons.tune, const SifatPage()],
      ["Daftar Huruf Hijaiyah", Icons.abc, const LettersPage(false)],
      ["Contoh Pengucapan", Icons.hearing, const LettersPage(true)],
      ["Latihan dan Kuis", Icons.quiz, const QuizPage()],
      ["Evaluasi Pembelajaran", Icons.insights, const EvalPage()],
    ];
    return Scaffold(
      appBar: AppBar(title: const Text("Makharijul Huruf & Sifat Huruf")),
      body: Column(children: [
        Container(width: double.infinity, color: green, padding: const EdgeInsets.only(bottom: 20),
          child: Column(children: [ar("مَخَارِجُ الحُرُوفِ وَصِفَاتُهَا", size: 30, c: gold),
            const Text("Ensiklopedia Hijaiyah (Hafs 'an Ashim)", style: TextStyle(color: Colors.white))])),
        Expanded(child: GridView.count(crossAxisCount: 2, padding: const EdgeInsets.all(14), mainAxisSpacing: 12, crossAxisSpacing: 12,
          children: [for (final i in items) InkWell(onTap: () => go(c, i[2] as Widget),
            child: Card(elevation: 2, child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(i[1] as IconData, size: 40, color: green), const SizedBox(height: 8),
              Padding(padding: const EdgeInsets.all(6), child: Text(i[0] as String, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600)))])))])),
      ]));
  }
}

class MakharijPage extends StatelessWidget {
  const MakharijPage({super.key});
  @override
  Widget build(BuildContext c) {
    const umum = [["Al-Jauf (الجَوْف)", "1 makhraj", "Rongga mulut dan tenggorokan; huruf mad."], ["Al-Halq (الحَلْق)", "3 makhraj", "Tenggorokan; 6 huruf: ء ه ع ح غ خ."],
      ["Al-Lisan (اللِّسَان)", "10 makhraj", "Lidah; 18 huruf."], ["Asy-Syafatan (الشَّفَتَان)", "2 makhraj", "Dua bibir: ف و ب م."], ["Al-Khaisyum (الخَيْشُوم)", "1 makhraj", "Rongga hidung; tempat ghunnah."]];
    return Scaffold(appBar: AppBar(title: const Text("Makharijul Huruf")), body: ListView(padding: const EdgeInsets.all(12), children: [
      const Text("5 Makhraj Umum", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: green)),
      for (final u in umum) ListTile(title: Text(u[0]), subtitle: Text("${u[1]} • ${u[2]}")),
      const Divider(), const Text("17 Makhraj Khusus", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: green)),
      for (var i = 0; i < mk.length; i++) ListTile(leading: CircleAvatar(backgroundColor: gold, child: Text("${i + 1}")),
        title: Text(mk[i].grp), subtitle: Text(mk[i].desc)),
    ]));
  }
}

class SifatPage extends StatelessWidget {
  const SifatPage({super.key});
  Widget tile(S s) => ExpansionTile(title: Text("${s.id}  ${s.ar}"), children: [ListTile(
    title: Text(s.def), subtitle: Text("Cara: ${s.how}\nHuruf: ${s.chars}\nLawan: ${s.lawan}"))]);
  @override
  Widget build(BuildContext c) => Scaffold(appBar: AppBar(title: const Text("Sifat-Sifat Huruf")), body: ListView(children: [
    const Padding(padding: EdgeInsets.all(12), child: Text("A. Sifat yang memiliki lawan", style: TextStyle(fontWeight: FontWeight.bold, color: green, fontSize: 18))),
    ...sifat.where((s) => s.pair).map(tile),
    const Padding(padding: EdgeInsets.all(12), child: Text("B. Sifat yang tidak memiliki lawan", style: TextStyle(fontWeight: FontWeight.bold, color: green, fontSize: 18))),
    ...sifat.where((s) => !s.pair).map(tile),
    const Padding(padding: EdgeInsets.all(12), child: Text("Catatan: klasifikasi mengikuti rujukan umum tajwid Hafs 'an Ashim; mohon diverifikasi guru/pakar sebelum dipublikasikan.", style: TextStyle(fontSize: 12))),
  ]));
}

class LettersPage extends StatefulWidget {
  final bool harakat; const LettersPage(this.harakat, {super.key});
  @override State<LettersPage> createState() => _LP();
}
class _LP extends State<LettersPage> {
  String q = ""; bool fav = false;
  @override
  Widget build(BuildContext c) {
    final f = getSet("fav");
    final list = letters.where((l) => (l.ch + l.name.toLowerCase()).contains(q.toLowerCase()) && (!fav || f.contains(l.ch))).toList();
    return Scaffold(appBar: AppBar(title: Text(widget.harakat ? "Contoh Pengucapan" : "Daftar Huruf"),
      actions: [IconButton(icon: Icon(fav ? Icons.favorite : Icons.favorite_border), onPressed: () => setState(() => fav = !fav))]),
      body: Column(children: [
        Padding(padding: const EdgeInsets.all(10), child: TextField(decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: "Cari huruf atau nama", border: OutlineInputBorder()),
          onChanged: (v) => setState(() => q = v))),
        Expanded(child: ListView(children: [for (final l in list) ListTile(
          leading: SizedBox(width: 56, child: ar(l.ch, size: 36)),
          title: Text(l.name),
          subtitle: widget.harakat ? ar("${l.ch}َ  –  ${l.ch}ِ  –  ${l.ch}ُ", size: 24) : Text("Makhraj: ${mk[l.m - 1].grp}"),
          trailing: getSet("done").contains(l.ch) ? const Icon(Icons.check_circle, color: green) : null,
          onTap: () async { await Navigator.push(c, MaterialPageRoute(builder: (_) => Detail(l))); setState(() {}); })])),
      ]));
  }
}

class Detail extends StatefulWidget { final L l; const Detail(this.l, {super.key}); @override State<Detail> createState() => _D(); }
class _D extends State<Detail> {
  @override
  Widget build(BuildContext c) {
    final l = widget.l, fav = getSet("fav").contains(l.ch), done = getSet("done").contains(l.ch);
    Widget row(String k, String v) => ListTile(title: Text(k, style: const TextStyle(color: green, fontWeight: FontWeight.bold)), subtitle: Text(v));
    return Scaffold(appBar: AppBar(title: Text("Huruf ${l.name}"), actions: [
      IconButton(icon: Icon(fav ? Icons.favorite : Icons.favorite_border), onPressed: () => setState(() => toggle("fav", l.ch)))]),
      body: ListView(children: [
        Container(color: green.withOpacity(.08), padding: const EdgeInsets.all(16), child: ar(l.ch, size: 96, c: green)),
        row("Nama", l.name),
        row("Makhraj (no. ${l.m} dari 17)", mk[l.m - 1].desc),
        row("Kelompok", mk[l.m - 1].grp),
        row("Sifat huruf", sifatOf(l).join("، ")),
        ListTile(title: const Text("Pengucapan", style: TextStyle(color: green, fontWeight: FontWeight.bold)), subtitle: ar("${l.ch}َ – ${l.ch}ِ – ${l.ch}ُ", size: 32)),
        ListTile(title: const Text("Contoh kata", style: TextStyle(color: green, fontWeight: FontWeight.bold)), subtitle: ar(l.words)),
        ListTile(title: Text("Contoh ayat (QS. ${l.ref})", style: const TextStyle(color: green, fontWeight: FontWeight.bold)), subtitle: ar(l.ayat)),
        if (l.ch == "ء" || l.ch == "ا") const ListTile(subtitle: Text("Hamzah (ء) keluar dari pangkal tenggorokan dan bisa berharakat; alif mad (ا) selalu sukun, keluar dari Al-Jauf.")),
        if (l.ch == "ق") const ListTile(subtitle: Text("Qaf: Jahr, Syiddah, Isti'la, Infitah, Ishmat, dan Qalqalah (bukan Ithbaq).")),
        if (l.ch == "ن" || l.ch == "م") const ListTile(subtitle: Text("Ghunnah nun/mim keluar dari Al-Khaisyum (makhraj 17).")),
        Padding(padding: const EdgeInsets.all(12), child: FilledButton.icon(icon: Icon(done ? Icons.check : Icons.school),
          label: Text(done ? "Sudah dipelajari" : "Tandai sudah dipelajari"), onPressed: () => setState(() => toggle("done", l.ch)))),
      ]));
  }
}

class QuizPage extends StatefulWidget { const QuizPage({super.key}); @override State<QuizPage> createState() => _Q(); }
class _Q extends State<QuizPage> {
  List<Q>? qs; int i = 0, score = 0, lv = 0; int? picked;
  void start(int l) { final all = buildQuiz().where((q) => q.lv == l).toList()..shuffle(); setState(() { lv = l; qs = all.take(10).toList(); i = 0; score = 0; picked = null; }); }
  @override
  Widget build(BuildContext c) {
    const names = ["Mudah", "Sedang", "Sulit"];
    if (qs == null) return Scaffold(appBar: AppBar(title: const Text("Latihan dan Kuis")), body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      for (var l = 0; l < 3; l++) Padding(padding: const EdgeInsets.all(8), child: FilledButton(onPressed: () => start(l), child: Text("Tingkat ${names[l]}")))])));
    if (i >= qs!.length) {
      final k = "best$lv"; if (score > (prefs.getInt(k) ?? 0)) prefs.setInt(k, score);
      return Scaffold(appBar: AppBar(title: const Text("Hasil")), body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
        Text("Skor: $score / ${qs!.length}", style: const TextStyle(fontSize: 28)), FilledButton(onPressed: () => setState(() => qs = null), child: const Text("Kembali"))])));
    }
    final q = qs![i];
    return Scaffold(appBar: AppBar(title: Text("Soal ${i + 1}/${qs!.length}")), body: ListView(padding: const EdgeInsets.all(16), children: [
      Text(q.q, style: const TextStyle(fontSize: 18)),
      for (var j = 0; j < q.o.length; j++) Card(color: picked == null ? null : j == q.a ? Colors.green.shade100 : j == picked ? Colors.red.shade100 : null,
        child: ListTile(title: Text(q.o[j]), onTap: picked != null ? null : () => setState(() { picked = j; if (j == q.a) score++; }))),
      if (picked != null) ...[Padding(padding: const EdgeInsets.all(8), child: Text("Pembahasan: ${q.exp}")),
        FilledButton(onPressed: () => setState(() { i++; picked = null; }), child: const Text("Lanjut"))],
    ]));
  }
}

class EvalPage extends StatelessWidget {
  const EvalPage({super.key});
  @override
  Widget build(BuildContext c) {
    final d = getSet("done").length;
    return Scaffold(appBar: AppBar(title: const Text("Evaluasi Pembelajaran")), body: ListView(padding: const EdgeInsets.all(16), children: [
      Text("Huruf dipelajari: $d / ${letters.length}", style: const TextStyle(fontSize: 18)),
      LinearProgressIndicator(value: d / letters.length, minHeight: 10, color: green),
      const SizedBox(height: 16),
      for (var l = 0; l < 3; l++) ListTile(title: Text("Skor terbaik ${["Mudah", "Sedang", "Sulit"][l]}"), trailing: Text("${prefs.getInt("best$l") ?? 0}/10")),
      Text("Favorit: ${getSet("fav").join("  ")}"),
    ]));
  }
}
