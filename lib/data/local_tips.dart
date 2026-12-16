import '../models/tip_model.dart';

class LocalTips {
  LocalTips._();

  static const List<TipModel> tips = [
    TipModel(
      id: 't1',
      title: 'Kako da izaberete hranu za psa',
      summary: 'Uzrast, veličina i aktivnost određuju šta je pravi izbor.',
      content:
          'Štenci, odrasli psi i stariji psi imaju različite potrebe, pa birajte hranu prema uzrastu. Male rase troše energiju brže od velikih, a velikim rasama odgovara hrana prilagođena zglobovima. Hranu menjajte postepeno kroz 7 do 10 dana, mešajući staru i novu, da izbegnete probleme sa varenjem. Količinu uvek proverite na pakovanju i prilagodite je težini psa.',
      petType: 'pas',
    ),
    TipModel(
      id: 't2',
      title: 'Zašto je voda važna za mačke',
      summary: 'Mačke piju malo, a to može da optereti bubrege i mokraćne puteve.',
      content:
          'Mačke se često ne napiju dovoljno same. Stavite više posuda sa vodom na različita mesta, dalje od hrane i toaleta. Mnoge vole tekuću vodu, pa im odgovara fontana. Mokra hrana je dobar način da unesu više tečnosti. Ako primetite da mačka pije mnogo više nego obično, obratite se veterinaru.',
      petType: 'macka',
    ),
    TipModel(
      id: 't3',
      title: 'Prvo uređenje akvarijuma',
      summary: 'Pre prvih riba akvarijum mora da odstoji i da se uspostavi ravnoteža.',
      content:
          'Postavite filter, grejač i osvetljenje, pa akvarijum ostavite da radi nekoliko dana pre nego što ubacite ribe. Vodu tretirajte sredstvom za uklanjanje hlora i proverite temperaturu. Prve ribe ubacujte postepeno, a ne sve odjednom, da bakterije u filteru stignu da se razviju. Redovno menjajte deo vode umesto cele odjednom.',
      petType: 'riba',
    ),
    TipModel(
      id: 't4',
      title: 'Kavez za papagaja',
      summary: 'Veličina, mesto i motke utiču na zdravlje i raspoloženje ptice.',
      content:
          'Kavez treba da bude dovoljno prostran da ptica može da raširi krila bez dodirivanja rešetaka. Postavite ga na mirno mesto, bez promaje i direktnog sunca, i van kuhinje zbog isparenja. Motke različite debljine čuvaju stopala, a igračke i grane sprečavaju dosadu. Dno kaveza čistite svakodnevno.',
      petType: 'ptica',
    ),
    TipModel(
      id: 't5',
      title: 'Higijena zuba kućnih ljubimaca',
      summary: 'Zubni kamen je čest problem kod pasa i mačaka.',
      content:
          'Zube pasa i mačaka perite posebnom četkicom i pastom za životinje, nikada pastom za ljude. Počnite polako i nagradite ljubimca. Žvakalice i poslastice za zube pomažu, ali ne zamenjuju četkanje. Ako primetite neprijatan zadah, crvene desni ili žuti kamenac, pregled kod veterinara je pravi korak.',
      petType: 'sve',
    ),
    TipModel(
      id: 't6',
      title: 'Šetnja po vrućini',
      summary: 'Asfalt može da opeče šape, a pregrevanje je ozbiljna opasnost.',
      content:
          'U toplim danima šetajte rano ujutru ili uveče. Dlanom proverite asfalt, ako je vruć za vas, vruć je i za šape. Uvek nosite vodu i nikada ne ostavljajte psa u parkiranom automobilu. Kratkonosne rase se pregrevaju brže, pa im je potreban dodatni oprez. Ubrzano teško disanje i klonulost znak su da odmah treba da potražite hlad i vodu.',
      petType: 'pas',
    ),
  ];
}