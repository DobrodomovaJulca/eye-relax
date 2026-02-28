import 'package:flutter/material.dart';
import 'package:eye_relax/pages/planovani.dart';
import 'package:eye_relax/pages/cviceni.dart';
import 'package:eye_relax/models/exercise.dart'; 
import 'pages/statistika.dart';

void main() {
  runApp(const EyeRelaxApp());
}

class EyeRelaxApp extends StatefulWidget {
  const EyeRelaxApp({super.key});

  @override
  State<EyeRelaxApp> 
  createState() => _EyeRelaxAppState();
}

class _EyeRelaxAppState extends State<EyeRelaxApp> {
  bool tmavyRezim = false;
  String uvodniSekce = 'Úvod';
  

  List<Cviceni> vybranaCviceni = [];

  void toggleExercise(Cviceni ex) {
    setState(() {
      if (vybranaCviceni.contains(ex)) {
        vybranaCviceni.remove(ex);
      } else {
        vybranaCviceni.add(ex);
      }
    });
  }

  final Color _primaryColor = Colors.blue;
  final GlobalKey _topic1Key = GlobalKey();
  final GlobalKey _topic2Key = GlobalKey();
  final GlobalKey _topic3Key = GlobalKey();

  void scrollTo(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = tmavyRezim ? Colors.black : Colors.white;
    final secondaryBackground = tmavyRezim ? Colors.grey[900]! : Colors.blue[50]!;
    final textColor = tmavyRezim ? Colors.white : Colors.black;
    final secondaryText = tmavyRezim ? Colors.white70 : Colors.black87;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: tmavyRezim ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        backgroundColor: backgroundColor,
        appBar: AppBar(
          backgroundColor: backgroundColor,
          elevation: 0,
          title: Row(
            children: [
              Icon(Icons.remove_red_eye, color: _primaryColor),
              const SizedBox(width: 10),
              Text('EyeRelax', style: TextStyle(color: _primaryColor, fontWeight: FontWeight.bold)),
            ],
          ),
          actions: [
            IconButton(
              icon: Icon(tmavyRezim ? Icons.dark_mode : Icons.light_mode, color: _primaryColor),
              onPressed: () => setState(() => tmavyRezim = !tmavyRezim),
            ),
          ],
        ),
        body: Column(
          children: [
            Container(
              color: secondaryBackground,
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  navItem('Úvod'),
                  navItem('Cvičení'),
                  navItem('Plánování'),
                  navItem('Statistika'),
                ],
              ),
            ),
            Expanded(child: getPage(textColor, secondaryText)),
          ],
        ),
      ),
    );
  }
Widget getPage(Color textColor, Color secondaryText) {
  switch (uvodniSekce) {
    case 'Úvod':
      return buildUvod(textColor, secondaryText);
    case 'Cvičení':
      return SekceCviceni(exercises: vybranaCviceni);
    case 'Plánování':
      return SekcePlanovani(
      vybranaCviceni: vybranaCviceni, 
        onToggle: toggleExercise, 
        textColor: textColor
      );
    case 'Statistika':
      return const SekceStatistika(); 
    default:
      return const SizedBox();
  }
}


  Widget navItem(String text) {
    final selected = uvodniSekce == text;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: GestureDetector(
        onTap: () => setState(() => uvodniSekce = text),
        child: Text(
          text,
          style: TextStyle(
            color: selected ? _primaryColor : Colors.grey,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget buildUvod(Color textColor, Color secondaryText) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(onPressed: () => scrollTo(_topic1Key), child: const Text('1')),
            TextButton(onPressed: () => scrollTo(_topic2Key), child: const Text('2')),
            TextButton(onPressed: () => scrollTo(_topic3Key), child: const Text('3')),
          ],
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Oční gymnastika', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: textColor)),
                const SizedBox(height: 30),
                Container(key: _topic1Key, child: Text('1. Oko jako smyslový orgán', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: textColor))),
                const SizedBox(height: 10),
                Text(textTopic1, style: TextStyle(color: secondaryText)),
                const SizedBox(height: 40),
                Container(key: _topic2Key, child: Text('2. Problémy při zrakové zátěži', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: textColor))),
                const SizedBox(height: 10),
                Text(textTopic2, style: TextStyle(color: secondaryText)),
                const SizedBox(height: 40),
                Container(key: _topic3Key, child: Text('3. Fakta o očích', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: textColor))),
                const SizedBox(height: 10),
                Text(textTopic3, style: TextStyle(color: secondaryText)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}


const String textTopic1 = "Oči jsou jedním z životně důležitých smyslových orgánů, na kterých přímo či nepřímo závisí každodenní činnost člověka. Pokud se nebere v úvahu délka spánku, vnímá jedinec prostřednictvím očí značné množství vizuálních vjemů a informací, a to jak doma, tak i v práci. Pohodlná práce při úkolech na blízko a střední vzdálenost závisí na efektivitě a koordinaci akomodačního a vergenčního systému. V dnešním dynamickém světě dramaticky vzrostla potřeba úkolů na blízko a střední vzdálenost, což vyžaduje dlouhodobou práci s počítačem, věstníky a čtení knih. Vyžaduje nadměrnou práci extraokulárních svalů a ciliárních svalů (akomodace), což může způsobit únavu očí, která může následně vést k dalším souvisejícím astenopickým symptomům. Celosvětově jsou únava očí a astenopické symptomy nejčastěji hlášenými stavy u populace bez presbyopie a jsou velmi významné. Většina lidí si stěžuje na oční zrakové potíže, jako je astenopie, bolest hlavy, únava očí, namáhání očí, suché oči, podráždění očí, rozmazané vidění, pocit pálení, zarudnutí a diplopie, které zhoršují efektivitu při úkolech na blízko a na střední vzdálenost. V současném kontextu jsou studenti vysokých škol a univerzit značně vystaveni zrychlené únavě očí z vlivů okolního prostředí, protože často používají počítače a další vizuální displeje. Únava očí může být vyvolána různými faktory, jako je umělé nebo nedostatečné osvětlení (špatná zraková hygiena), dlouhé sledování vizuálních displejů, podvýživa, špatná pracovní doba a neefektivní pozorování očí, prodloužená pracovní doba na pracovišti a akademické úkoly, psychosociální a emocionální stav, stres a stárnutí. Správná diagnóza a léčebný plán by měly být provedeny spolu s cvičením a adekvátním dietním plánem pro zlepšení kvality života pacientů, jinak může dojít ke strabismu a různým dalším komplikacím. Únava očí je běžně spojována s funkčními vadami v očních víčkách, které jsou často důsledkem různých úkolů na blízko. Proto mohou cvičení na uvolnění svalů pomoci zmírnit příznaky únavy očí. Jógové praktiky prokázaly spojení s přínosy pro fyzické i duševní zdraví prostřednictvím snížení regulace osy hypotalamus-hypofýza-nadledviny a sympatického nervového systému. Studie dále naznačují, že jógová oční cvičení pravděpodobně zlepšují oční motilitu a pomáhají zmírňovat příznaky astenopie a únavy očí. Různé webové stránky o józe, online videa jógy a mnoho praktikujících jógu doporučují zjednodušené postupy jógových cvičení a jejich přínos pro oči. Existují tvrzení o zlepšení zrakového systému, koordinaci obou očí a refrakční vadě. Definitivní studie na toto téma v literatuře chybí. Proto byla tato studie navržena s cílem ověřit, zda by jógová oční cvičení mohla být důležitým nástrojem ke snížení únavy očí a souvisejících astenopických symptomů.";
const String textTopic2 = "Příznaky digitálního napětí Mezi běžné příznaky digitální zátěže patří: 1)Suché, svědivé nebo zarudlé oči 2)Rozmazané nebo dvojité vidění 3)Bolesti hlavy po strávení času u obrazovky 4)Obtíže se zaostřováním 5)Zvýšená citlivost na světlo 6)Bolest krku, zad nebo ramen 7)Únava a tíha v očích 8)Pálení nebo slzení očí Pokud tyto příznaky pravidelně pociťujete, je čas zvážit roli digitálního namáhání a očních cvičení ve vašem každodenním režimu. Příčiny digitálního napětí Pochopení příčin vám může pomoci zvládat a předcházet nepohodlí v očích: 1)Dlouhodobé používání obrazovky: Trávení více než dvou hodin v kuse bez přestávky. 2)Špatné osvětlení: Práce v tmavých místnostech nebo v prostředí s ostrým oslněním. 3)Nesprávná vzdálenost od obrazovky: Sezení příliš blízko nebo příliš daleko od obrazovky. 4)Snížené mrkání: Lidé mrkají o 50 % méně při používání obrazovek, což vede k suchosti očí. 5)Špatné držení těla: Hrbení nebo naklánění hlavy může zatěžovat oči i svaly. Proč jsou oční cvičení důležitá I když léky a brýle mohou pomoci, oční cvičení jsou jedním z nejpřirozenějších způsobů, jak snížit namáhání. Použitá cvičení: 1)Zlepšete soustředění a flexibilitu očí 2)Zvyšte krevní oběh v očních svalech 3)Snižte suchost povzbuzováním častého mrkání 4)Pomozte očím uvolnit se po delším používání obrazovky 5)Začlenění digitální zátěže a očních cvičení do vašeho každodenního života může výrazně snížit riziko dlouhodobých problémů se zrakem.";
const String textTopic3 = "1 - Psi nerozlišují červenou a zelenou barvu. 2 - Nejčastější barvou očí na světě je hnědá. 3 - Delfíni mohou spát s jedním okem otevřeným. 4 - Novorozenci nevytvářejí slzy přibližně do 6–8 týdnů po narození. 5 - Rohovka je jediná tkáň v lidském těle, která neobsahuje krevní cévy. 6 - Sovy nemohou pohybovat očima. 7 - Lidské oko by mělo přibližně 576 megapixelů. 8 - Lidské oko obsahuje přibližně 7 milionů čípků. 9 - Máme dvě oči, abychom vnímali hloubku prostoru. 10 - V oku existují slepé skvrny. 11 - Oči obsahují více než 100 milionů světlocitlivých buněk. 12 - První oči se objevily před více než 550 miliony let. 13 - Oči jsou po mozku druhým nejsložitějším orgánem. 14 - Řasy a obočí chrání oči. 15 - Extraokulární svaly patří mezi nejrychlejší svaly. 16 - Novorozenci mají omezené barevné vidění. 17 - Všichni psi mají poruchu zvanou deuteranopie.";