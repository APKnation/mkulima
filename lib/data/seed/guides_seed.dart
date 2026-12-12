import '../models/guide.dart';

const _img = 'assets/images';

FarmingGuide _g(
  String id,
  String title,
  String cat,
  String sub,
  String summary,
  String image,
  int minutes,
  String level,
  String season,
  String author,
  List<List<String>> steps,
  List<String> tips,
) {
  return FarmingGuide(
    id: id,
    title: title,
    categoryId: cat,
    subcategoryId: sub,
    summary: summary,
    imageAsset: '$_img/$image',
    minutes: minutes,
    level: level,
    season: season,
    author: author,
    steps: [for (final s in steps) GuideStep(title: s[0], body: s[1])],
    tips: tips,
  );
}

final List<FarmingGuide> guidesSeed = [
  _g(
    'g1',
    'Kupanda Nyanya kwa Mafanikio',
    'mboga',
    'nyanya',
    'Hatua kwa hatua kupanda nyanya zenye afya, kutoka kitalu hadi mavuno na soko.',
    'vegetables.jpg',
    8,
    'Msingi',
    'Machi – Juni',
    'Wizara ya Kilimo',
    [
      [
        'Chagua mbegu bora',
        'Nunua mbegu zilizothibitishwa kutoka kwa wauzaji halali. Mbegu bora huzaa mazao yenye nguvu na kupunguza magonjwa.',
      ],
      [
        'Andaa kitalu',
        'Tumia udongo mchanganyiko wa mchanga, samadi iliyooza na udongo wa juu. Panda mbegu kwa umbali wa sentimita 5 na ufunike kwa udongo mwembamba.',
      ],
      [
        'Hamishia shambani',
        'Hamisha miche yenye majani 4–5, wiki 3–4 baada ya kupanda. Panda kwa umbali wa sentimita 60 kati ya mmea na mmea.',
      ],
      [
        'Mwagilia na weka mbolea',
        'Mwagilia asubuhi au jioni. Weka mbolea ya NPK wiki mbili baada ya kuhamisha, kisha kila wiki tatu.',
      ],
      [
        'Vuna kwa tahadhari',
        'Vuna nyanya zilizoiva kabisa kwa mkono, na uhifadhi kwenye kreti. Epuka kuweka nyanya zenye majeraha pamoja na nzuri.',
      ],
    ],
    [
      'Weka matandazo (mulch) kuzuia maji kupotea na magugu.',
      'Angalia dalili za ukungu mapema, hasa wakati wa mvua.',
      'Uza kwa makundi ya wanunuzi ili kupata bei bora.',
    ],
  ),
  _g(
    'g2',
    'Ufugaji wa Kuku wa Broiler',
    'kuku',
    'kuku-broiler',
    'Mpango wa wiki 6 wa kufuga kuku wa broiler kwa gharama nafuu na uzito mzuri.',
    'poultry.jpg',
    10,
    'Msingi',
    'Mwaka mzima',
    'Dk. Faraja Mwenda',
    [
      [
        'Safisha banda',
        'Anza siku 7 kabla ya kuleta vifaranga. Safisha, kausha na weka vifaa tayari. Weka joto la sentigredi 32–34 kwa vifaranga wachanga.',
      ],
      [
        'Chakula cha kuanzia',
        'Weka chakula cha starter kwa wingi, maji safi kila wakati. Vifaranga wanahitaji maji yenye joto kidogo siku ya kwanza.',
      ],
      [
        'Chanjo kwa wakati',
        'Chanjo ya Newcastle siku ya 7 na 21. Andika tarehe na aina ya chanjo kwenye daftari la banda.',
      ],
      [
        'Week 4–5: ukuaji',
        'Badilisha kwenda finisher, ongeza nafasi ya kutembea na hakikisha banda lina hewa safi.',
      ],
      [
        'Uza wakati wa kufaa',
        'Broiler huuzwa wiki 5–6 kwa uzito wa kilo 2–2.6. Pima uzito kabla ya kuita mnunuzi.',
      ],
    ],
    [
      'Usisongamishe kuku wengi kwenye eneo dogo — ugonjwa huenea haraka.',
      'Tumia chakula kilichohifadhiwa mahali pakavu, palipoinuka.',
      'Weka rekodi ya chakula kilichotumika kila siku.',
    ],
  ),
  _g(
    'g3',
    'Kupanda Mahindi ya Msimu',
    'nafaka',
    'mahindi',
    'Mbinu bora za kupanda mahindi kuanzia kuchagua shamba hadi kuhifadhi mavuno.',
    'cereals.jpg',
    9,
    'Msingi',
    'Novemba – Januari',
    'Ushirika wa Mbeya',
    [
      [
        'Chagua shamba na mbegu',
        'Chagua shamba lenye jua la kutosha na mifereji ya maji. Tumia mbegu zinazostahimili ukame kwa maeneo ya kati.',
      ],
      [
        'Andaa udongo',
        'Lima na uchimbue kwa kina cha sentimita 20. Changanya samadi iliyooza kabla ya kupanda.',
      ],
      [
        'Panda kwa mistari',
        'Panda kwa umbali wa sentimita 75 kati ya mistari na 25 kati ya mashina. Weka mbegu 2–3 kwa shimo.',
      ],
      [
        'Palizi na mbolea',
        'Fanya palizi mara mbili. Weka mbolea ya urea wiki 3–4 baada ya kupanda, kisha unyunyizie udongo.',
      ],
      [
        'Hifadhi mavuno',
        'Kausha mahindi hadi unyevu uwe chini ya 13%. Hifadhi kwenye magunia safi, juu ya miti, mbali na ukuta.',
      ],
    ],
    [
      'Panda mapema mwanzoni mwa mvua kwa mavuno bora.',
      'Tumia mzunguko wa mazao kila msimu kupunguza wadudu.',
      'Pima unyevu kabla ya kuuza ili usipate hasara.',
    ],
  ),
  _g(
    'g4',
    'Maziwa Bora kwa Ng\'ombe',
    'chakula',
    'maziwa',
    'Usafi wa maziwa, lishe ya ng\'ombe na utunzaji wa kundi linalotoa maziwa mengi.',
    'livestock.jpg',
    7,
    'Kati',
    'Mwaka mzima',
    'Dk. Faraja Mwenda',
    [
      [
        'Lishe ya kutosha',
        'Ng\'ombe anayotoa maziwa anahitaji majani mabichi, nyasi kavu na chakula cha ziada chenye protini.',
      ],
      [
        'Maji safi',
        'Weka maji safi karibu na banda kila wakati. Ng\'ombe hutoa maziwa mengi zaidi anapokunywa maji ya kutosha.',
      ],
      [
        'Usafi wa kukamua',
        'Osha mikono, safisha chuchu kwa maji safi na kitambaa safi kabla ya kukamua.',
      ],
      [
        'Hifadhi maziwa',
        'Chuja maziwa kwa chujio safi na uweke kwenye chombo kilichochemshwa. Peleka sokoni haraka au hifadhi kwa baridi.',
      ],
    ],
    [
      'Fanya ukaguzi wa maziwa kila mwezi kwa mifugo.',
      'Weka rekodi ya maziwa yanayozalishwa kila siku.',
      'Weka ng\'ombe wagonjwa mbali na kundi.',
    ],
  ),
  _g(
    'g5',
    'Ufugaji wa Samaki kwenye Bwawa',
    'uvuvi',
    'bwawa',
    'Anzisha bwawa la tilapia lenye faida kwa kutumia maji na chakula cha ndani.',
    'fisheries.jpg',
    12,
    'Kati',
    'Mwaka mzima',
    'Chama cha Wakulima Iringa',
    [
      [
        'Chagua eneo la bwawa',
        'Chagua eneo lenye udongo unaoshikilia maji na chanzo cha maji cha kudumu. Epuka maeneo yanayofurika.',
      ],
      [
        'Tengeneza bwawa',
        'Bwawa la mita 10 x 15 ni la kuanzia. Weka tuta imara na lango la kudhibiti maji.',
      ],
      [
        'Weka samaki',
        'Weka tilapia 3–5 kwa mita ya mraba. Changanya na sangara kidogo kudhibiti wadudu.',
      ],
      [
        'Lisha kwa ratiba',
        'Lisha mara mbili kwa siku kwa chakula cha samaki. Epuka kulisha kupita kiasi — maji yachafuke.',
      ],
      [
        'Vuna kwa hatua',
        'Vuna samaki waliokomaa baada ya miezi 5–6. Uza wabichi au uvue kwa makundi.',
      ],
    ],
    [
      'Pima ubora wa maji kila wiki.',
      'Weka miti kivulini kuzuia joto kupanda sana.',
      'Weka rekodi ya chakula na ukuaji.',
    ],
  ),
  _g(
    'g6',
    'Kuhifadhi Nafaka Bila Wadudu',
    'nafaka',
    'mahindi',
    'Njia salama za kuhifadhi nafaka nyumbani na kwenye maghala madogo.',
    'cereals.jpg',
    6,
    'Msingi',
    'Baada ya mavuno',
    'Ushirika wa Mbeya',
    [
      [
        'Kausha vizuri',
        'Kausha nafaka kwenye jua kwa siku 3–5 hadi unyevu uwe chini ya 13%.',
      ],
      [
        'Safisha ghala',
        'Ondoa nafaka za zamani, vumbi na nyasi. Safisha kuta na sakafu kabla ya kuweka mavuno mapya.',
      ],
      [
        'Tumia magunia safi',
        'Tumia magunia mapya yaliyokaushwa. Usiweke nafaka mpya juu ya nafaka ya zamani.',
      ],
      [
        'Dhibiti wadudu',
        'Tumia mbinu salama kama majani ya mwarobaini au vyombo vilivyofungwa vizuri. Fuata maelekezo ya dawa yoyote.',
      ],
    ],
    [
      'Usihifadhi nafaka na mazao mengine yenye harufu.',
      'Kagua ghala kila wiki mbili.',
      'Uza haraka nafaka isiyoweza kuhifadhika vizuri.',
    ],
  ),
  _g(
    'g7',
    'Ufugaji Nyuki wa Asali',
    'nyingine',
    'nyuki',
    'Anzisha mzinga mmoja hadi kumi kwa mbinu salama na uvune asali safi.',
    'other.jpg',
    8,
    'Kati',
    'Septemba – Desemba',
    'Amina Mwakyusa',
    [
      [
        'Chagua eneo',
        'Weka mizinga mahali penye maua mengi, kivuli kidogo na mbali na watu wengi.',
      ],
      [
        'Tayarisha mzinga',
        'Tumia mzinga safi wa mbao. Sukuma mzinga kwa nta au majani yenye harufu ya asali kuvutia nyuki.',
      ],
      [
        'Vaa vifaa vya usalama',
        'Vaa suti ya nyuki, glavu na kifuniko cha uso kila unapofungua mzinga.',
      ],
      [
        'Kagua mzinga',
        'Kagua kila wiki mbili. Hakikisha nyuki wana chakula cha kutosha na malkia yupo.',
      ],
      [
        'Vuna asali',
        'Vuna asali wakati seli zimefungwa. Chuja kwa chujio safi na uhifadhi kwenye chupa zilizofungwa.',
      ],
    ],
    [
      'Usivue asali yote — acha chakula cha nyuki kwa kipindi cha ukame.',
      'Weka mizinga mbali na dawa za wadudu.',
      'Weka rekodi ya mavuno ya kila mzinga.',
    ],
  ),
  _g(
    'g8',
    'Umwagiliaji kwa Matone',
    'mboga',
    'karoti',
    'Tumia maji kidogo kwa mazao mengi kwa mfumo rahisi wa umwagiliaji wa matone.',
    'vegetables.jpg',
    7,
    'Kati',
    'Kiangazi',
    'Chama cha Wakulima Iringa',
    [
      [
        'Pima mahitaji ya maji',
        'Tambua kiasi cha maji kinachohitajika kwa mmea mmoja kwa siku. Mboga nyingi zinahitaji lita 1–2 kwa siku.',
      ],
      [
        'Andaa tanki',
        'Weka tanki la maji juu ya mteremko au jukwaa la mita 1.5 ili maji yatiririke kwa nguvu ya mvuto.',
      ],
      [
        'Sakinisha mirija',
        'Weka mrija mkuu kisha mirija midogo inayofikia kila mmea. Tumia matone yanayotoa kiwango sawa.',
      ],
      [
        'Funga na kufungua',
        'Mwagilia asubuhi au jioni kwa dakika 20–30. Kagua matone yaliyoziba kila wiki.',
      ],
    ],
    [
      'Weka matandazo kupunguza upotevu wa maji.',
      'Tumia maji yaliyotumika kuosha mboga kwa bustani.',
      'Hifadhi maji ya mvua kwenye tanki kubwa.',
    ],
  ),
];
