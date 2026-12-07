class Mk { final String grp, desc; const Mk(this.grp, this.desc); }
// 17 makhraj khusus (indeks 0..16 = nomor 1..17)
const mk = [
  Mk("Al-Jauf", "Rongga mulut dan tenggorokan: tempat keluar huruf mad (alif setelah fathah, wau sukun setelah dhammah, ya sukun setelah kasrah)."),
  Mk("Al-Halq", "Pangkal tenggorokan (aqshal halq): hamzah dan ha."),
  Mk("Al-Halq", "Tengah tenggorokan (wasath al-halq): 'ain dan ha (ح)."),
  Mk("Al-Halq", "Ujung tenggorokan dekat mulut (adnal halq): ghain dan kha."),
  Mk("Al-Lisan", "Pangkal lidah paling belakang bertemu langit-langit lunak atas: qaf."),
  Mk("Al-Lisan", "Pangkal lidah sedikit di depan makhraj qaf, bertemu langit-langit: kaf."),
  Mk("Al-Lisan", "Tengah lidah bertemu langit-langit tengah: jim, syin, ya (non-mad)."),
  Mk("Al-Lisan", "Pangkal tepi lidah (salah satu/kedua sisi) bertemu geraham atas: dhad."),
  Mk("Al-Lisan", "Tepi lidah (ujung sisi) bertemu gusi atas sekitar gigi depan sampai taring: lam."),
  Mk("Al-Lisan", "Ujung lidah bertemu gusi atas (di bawah makhraj lam): nun."),
  Mk("Al-Lisan", "Ujung lidah bertemu gusi atas, agak masuk ke punggung lidah (sedikit di belakang nun): ra."),
  Mk("Al-Lisan", "Ujung lidah bertemu pangkal gigi seri atas: tha, dal, ta."),
  Mk("Al-Lisan", "Ujung lidah mendekati ujung gigi seri bawah: shad, sin, zai."),
  Mk("Al-Lisan", "Ujung lidah bertemu ujung gigi seri atas: zha, dzal, tsa."),
  Mk("Asy-Syafatan", "Perut bibir bawah bertemu ujung gigi seri atas: fa."),
  Mk("Asy-Syafatan", "Dua bibir: wau (bibir dibulatkan, tidak rapat), ba dan mim (bibir dirapatkan)."),
  Mk("Al-Khaisyum", "Pangkal hidung: tempat ghunnah (dengung) pada nun dan mim, misalnya yang bertasydid atau idgham/ikhfa."),
];
const groups = ["Al-Jauf", "Al-Halq", "Al-Lisan", "Asy-Syafatan", "Al-Khaisyum"];

class L {
  final String ch, name, words, ayat, ref; final int m; // m = nomor makhraj (1..17)
  const L(this.ch, this.name, this.m, this.words, this.ayat, this.ref);
}
const letters = [
  L("ء","Hamzah",2,"أَمْرٌ، سَأَلَ، مَاءٌ","أَنْعَمْتَ عَلَيْهِمْ","Al-Fatihah:7"),
  L("ا","Alif (mad)",1,"بَابٌ، كِتَابٌ، قَالَ","رَبِّ الْعَالَمِينَ","Al-Fatihah:2"),
  L("ب","Ba",16,"بَيْتٌ، كَبِيرٌ، رَبٌّ","بِسْمِ اللَّهِ","Al-Fatihah:1"),
  L("ت","Ta",12,"تَمْرٌ، تَابَ، بَيْتٌ","تَبَّتْ يَدَا","Al-Lahab:1"),
  L("ث","Tsa",14,"ثَوْبٌ، ثَلَاثَةٌ، كَثِيرٌ","إِنَّا أَعْطَيْنَاكَ الْكَوْثَرَ","Al-Kautsar:1"),
  L("ج","Jim",7,"جَمَلٌ، رَجُلٌ، تَاجٌ","إِذَا جَاءَ نَصْرُ اللَّهِ","An-Nasr:1"),
  L("ح","Ha",3,"حَمْدٌ، رَحِيمٌ، صَبَاحٌ","الْحَمْدُ لِلَّهِ","Al-Fatihah:2"),
  L("خ","Kha",4,"خَبَرٌ، أَخٌ، خَلَقَ","خَلَقَ الْإِنسَانَ","Ar-Rahman:3"),
  L("د","Dal",12,"دَرْسٌ، وَلَدٌ، مَسْجِدٌ","مَالِكِ يَوْمِ الدِّينِ","Al-Fatihah:4"),
  L("ذ","Dzal",14,"ذَهَبٌ، ذِكْرٌ، هَذَا","صِرَاطَ الَّذِينَ","Al-Fatihah:7"),
  L("ر","Ra",11,"رَبٌّ، قَمَرٌ، بَرَكَةٌ","رَبِّ الْعَالَمِينَ","Al-Fatihah:2"),
  L("ز","Zai",13,"زَيْتٌ، عَزِيزٌ، خُبْزٌ","إِذَا زُلْزِلَتِ الْأَرْضُ","Az-Zalzalah:1"),
  L("س","Sin",13,"سَلَامٌ، مَسْجِدٌ، شَمْسٌ","سَبِّحِ اسْمَ رَبِّكَ","Al-A'la:1"),
  L("ش","Syin",7,"شَمْسٌ، شَجَرٌ، عَشَرَةٌ","مِن شَرِّ مَا خَلَقَ","Al-Falaq:2"),
  L("ص","Shad",13,"صَبْرٌ، صَلَاةٌ، قَصَصٌ","اهْدِنَا الصِّرَاطَ","Al-Fatihah:6"),
  L("ض","Dhad",8,"ضَرَبَ، أَرْضٌ، رَمَضَانُ","وَلَا الضَّالِّينَ","Al-Fatihah:7"),
  L("ط","Tha",12,"طَالِبٌ، بَطَلٌ، خَطٌّ","طه","Thaha:1"),
  L("ظ","Zha",14,"ظَلَمَ، نَظَرَ، حَظٌّ","أَنقَضَ ظَهْرَكَ","Al-Insyirah:3"),
  L("ع","'Ain",3,"عِلْمٌ، عَيْنٌ، سَمِعَ","عَمَّ يَتَسَاءَلُونَ","An-Naba':1"),
  L("غ","Ghain",4,"غَنَمٌ، غُرْفَةٌ، بَلَغَ","غَيْرِ الْمَغْضُوبِ","Al-Fatihah:7"),
  L("ف","Fa",15,"فَجْرٌ، كَفَرَ، عَرَفَ","فَصَلِّ لِرَبِّكَ","Al-Kautsar:2"),
  L("ق","Qaf",5,"قَلْبٌ، قَالَ، خَلَقَ","الْقَارِعَةُ","Al-Qari'ah:1"),
  L("ك","Kaf",6,"كِتَابٌ، مَلَكَ، كَبِيرٌ","إِيَّاكَ نَعْبُدُ","Al-Fatihah:5"),
  L("ل","Lam",9,"لَيْلٌ، قَلَمٌ، جَمَلٌ","لَمْ يَلِدْ وَلَمْ يُولَدْ","Al-Ikhlas:3"),
  L("م","Mim",16,"مَاءٌ، قَمَرٌ، عِلْمٌ","مَالِكِ يَوْمِ الدِّينِ","Al-Fatihah:4"),
  L("ن","Nun",10,"نُورٌ، إِنْسَانٌ، عَيْنٌ","إِيَّاكَ نَعْبُدُ","Al-Fatihah:5"),
  L("ه","Ha (ه)",2,"هُدًى، مَهْدٌ، وَجْهٌ","قُلْ هُوَ اللَّهُ أَحَدٌ","Al-Ikhlas:1"),
  L("و","Wau",16,"وَلَدٌ، نَوْمٌ، دَلْوٌ","وَالْعَصْرِ","Al-'Ashr:1"),
  L("ي","Ya",7,"يَدٌ، بَيْتٌ، رَمَى","يَا أَيُّهَا الْكَافِرُونَ","Al-Kafirun:1"),
];

class S { final String id, ar, def, how, chars, lawan; final bool pair;
  const S(this.id, this.ar, this.def, this.how, this.chars, this.lawan, this.pair); }
const sifat = [
  S("Hams","الهَمْس","Napas mengalir saat huruf diucapkan karena lemahnya tumpuan pada makhraj.","Ucapkan dengan lembut sampai napas terasa mengalir.","فحثه شخص سكت","Jahr",true),
  S("Jahr","الجَهْر","Napas tertahan karena kuatnya tumpuan pada makhraj.","Ucapkan dengan tegas, napas tidak mengalir.","semua huruf selain huruf hams","Hams",true),
  S("Syiddah","الشِّدَّة","Suara tertahan karena kuatnya tumpuan pada makhraj.","Suara berhenti seketika pada makhraj.","أجد قط بكت","Rakhawah (dan Tawassuth sebagai perantara)",true),
  S("Tawassuth","التَّوَسُّط","Suara antara tertahan dan mengalir (bainiyah).","Suara tidak sepenuhnya tertahan, juga tidak sepenuhnya mengalir.","لن عمر","Syiddah dan Rakhawah",true),
  S("Rakhawah","الرَّخَاوَة","Suara mengalir karena lemahnya tumpuan pada makhraj.","Suara mengalir bebas.","selain huruf syiddah dan tawassuth","Syiddah",true),
  S("Isti'la","الاسْتِعْلَاء","Pangkal lidah terangkat ke langit-langit saat berbunyi.","Angkat pangkal lidah; bunyi tebal (tafkhim).","خص ضغط قظ","Istifal",true),
  S("Istifal","الاسْتِفَال","Pangkal lidah turun dari langit-langit.","Lidah turun; bunyi tipis (tarqiq).","selain huruf isti'la","Isti'la",true),
  S("Ithbaq","الإِطْبَاق","Lidah menempel/menutup pada langit-langit sehingga ruang antara keduanya tertutup.","Tempelkan lidah ke langit-langit; bunyi paling tebal.","صضطظ","Infitah",true),
  S("Infitah","الانْفِتَاح","Terbukanya ruang antara lidah dan langit-langit.","Lidah tidak menutup langit-langit.","selain huruf ithbaq","Ithbaq",true),
  S("Idzlaq","الإِذْلَاق","Ringan dan cepat diucapkan, keluar dari ujung lidah atau bibir.","Ucapkan ringan dan lancar.","فر من لب","Ishmat",true),
  S("Ishmat","الإِصْمَات","Berat diucapkan; huruf-hurufnya keluar bukan dari ujung lidah/bibir secara khusus.","Ucapkan dengan makhraj yang tertib.","selain huruf idzlaq","Idzlaq",true),
  S("Shafir","الصَّفِير","Suara seperti siulan yang keluar dari antara dua bibir/gigi.","Ucapkan dengan desis jelas.","صزس","-",false),
  S("Qalqalah","القَلْقَلَة","Pantulan suara pada huruf sukun yang berat tertahan.","Pantulkan suara ringan setelah sukun atau waqaf.","قطب جد","-",false),
  S("Lin","اللِّين","Keluar dengan lembut dan mudah; pada huruf sukun setelah fathah.","Wau dan ya sukun setelah fathah (misalnya خَوْفٌ، بَيْتٌ).","وي (sukun setelah fathah)","-",false),
  S("Inhiraf","الانْحِرَاف","Condongnya suara ke sisi lidah (lam) atau ke ujung lidah (ra).","Suara condong dari makhraj asal.","لر","-",false),
  S("Takrir","التَّكْرِير","Bergetarnya ujung lidah saat mengucap ra.","Jangan sengaja digetarkan berlebihan; cukup diketahui sifatnya.","ر","-",false),
  S("Tafasysyi","التَّفَشِّي","Menyebarnya angin di dalam mulut saat mengucap syin.","Napas menyebar ke seluruh rongga mulut.","ش","-",false),
  S("Istithalah","الاسْتِطَالَة","Memanjangnya suara dari awal sampai akhir tepi lidah pada dhad.","Ucapkan sambil memanjangkan tepi lidah.","ض","-",false),
];
Set<String> _s(String t) => t.split("").toSet();
final hams=_s("فحثهشخصسكت"), syid=_s("ءجدقطبكت"), taw=_s("لنعمر"), ist=_s("خصضغطقظ"),
  ith=_s("صضطظ"), idz=_s("فرمنلب"), shf=_s("صزس"), qal=_s("قطبجد");
List<String> sifatOf(L l) {
  final c = l.ch, r = <String>[];
  r.add(hams.contains(c) ? "Hams" : "Jahr");
  r.add(syid.contains(c) ? "Syiddah" : taw.contains(c) ? "Tawassuth" : "Rakhawah");
  r.add(ist.contains(c) ? "Isti'la" : "Istifal");
  r.add(ith.contains(c) ? "Ithbaq" : "Infitah");
  r.add(idz.contains(c) ? "Idzlaq" : "Ishmat");
  if (shf.contains(c)) r.add("Shafir");
  if (qal.contains(c)) r.add("Qalqalah");
  if ("وي".contains(c)) r.add("Lin (bersyarat)");
  if ("لر".contains(c)) r.add("Inhiraf");
  if (c == "ر") r.add("Takrir");
  if (c == "ش") r.add("Tafasysyi");
  if (c == "ض") r.add("Istithalah");
  return r;
}
class Q { final String q, exp; final List<String> o; final int a, lv;
  const Q(this.q, this.o, this.a, this.exp, this.lv); }
List<Q> buildQuiz() {
  final out = <Q>[];
  for (final l in letters) {
    final g = mk[l.m - 1].grp;
    out.add(Q("Huruf ${l.ch} (${l.name}) keluar dari kelompok makhraj…", groups, groups.indexOf(g),
      "${l.ch} keluar dari $g. ${mk[l.m - 1].desc}", 0));
    final h = hams.contains(l.ch);
    out.add(Q("Huruf ${l.ch} (${l.name}) memiliki sifat…", ["Hams", "Jahr"], h ? 0 : 1,
      "${l.ch} termasuk ${h ? "Hams (فحثه شخص سكت)" : "Jahr, karena bukan huruf hams"}.", 1));
    final o = ["Isti'la dan Ithbaq", "Isti'la dan Infitah", "Istifal dan Infitah"];
    final a = ith.contains(l.ch) ? 0 : ist.contains(l.ch) ? 1 : 2;
    out.add(Q("Pasangan sifat yang tepat untuk huruf ${l.ch} (${l.name}):", o, a,
      "${l.ch}: ${sifatOf(l).sublist(2, 4).join(" dan ")}.", 2));
  }
  const pairs = [["Hams","Jahr"],["Isti'la","Istifal"],["Ithbaq","Infitah"],["Idzlaq","Ishmat"],["Syiddah","Rakhawah"]];
  for (final p in pairs) {
    out.add(Q("Lawan dari sifat ${p[0]} adalah…", [p[1], p[0], "Qalqalah", "Shafir"], 0,
      "${p[0]} berlawanan dengan ${p[1]}.", 0));
  }
  return out;
}
