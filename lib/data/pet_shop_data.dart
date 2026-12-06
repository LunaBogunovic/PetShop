import 'package:flutter/material.dart';

class PetProduct {
  final String title;
  final String subtitle;
  final String subCategory;
  final String price;
  final String? badgeText;
  final String imageUrl;
  final IconData fallbackIcon;

  const PetProduct({
    required this.title,
    required this.subtitle,
    required this.subCategory,
    required this.price,
    this.badgeText,
    required this.imageUrl,
    required this.fallbackIcon,
  });
}

class PetShopData {
  PetShopData._();

  static const List<PetProduct> dryFood = [
    PetProduct(
      title: 'Granule piletina i pirinač 2 kg',
      subtitle: 'Za pse • Svakodnevna ishrana',
      subCategory: 'Za pse',
      price: '1.850 RSD',
      badgeText: 'Najprodavanije',
      imageUrl: 'https://www.eponuda.com/suva-hrana-za-pse-cene/trainer-natural-dog-small-toy-adult-piletina-i-pirinac-2-kg-cena-26306406',
      fallbackIcon: Icons.pets,
    ),
    PetProduct(
      title: 'Granule losos i pirinač 2 kg',
      subtitle: 'Za pse • Omega-3 za dlaku',
      subCategory: 'Za pse',
      price: '2.190 RSD',
      imageUrl: 'https://www.eponuda.com/suva-hrana-za-pse-cene/happy-dog-naturcroq-naturcroq-losos-i-pirinac-granule-za-odrasle-pse-cena-42643580',
      fallbackIcon: Icons.pets,
    ),
    PetProduct(
      title: 'Suva hrana za mačke piletina 1.5 kg',
      subtitle: 'Za odrasle mačke',
      subCategory: 'Za mačke',
      price: '1.590 RSD',
      badgeText: 'Novo',
      imageUrl: 'https://img.ep-cdn.com/i/500/500/ac/acknevuzmypiqgbxwtor/optimeal-suva-hrana-za-macke-piletina-1-5kg-cene.jpg',
      fallbackIcon: Icons.pets,
    ),
    PetProduct(
      title: 'Suva hrana za mačke losos 1.5 kg',
      subtitle: 'Za kućne mačke',
      subCategory: 'Za mačke',
      price: '1.720 RSD',
      imageUrl: 'https://img.ep-cdn.com/i/500/500/hc/hcvtwiojfanrbluyszpq/wanpy-suva-hrana-za-macke-grain-free-losos-1-5kg-cene.jpg',
      fallbackIcon: Icons.pets,
    ),
    PetProduct(
      title: 'Listići za akvarijumske ribe 100 ml',
      subtitle: 'Za ukrasne ribice',
      subCategory: 'Za ribe',
      price: '480 RSD',
      imageUrl: 'https://img.ep-cdn.com/i/500/500/af/afjewiizpfeqevtatcti/tetra-hrana-za-zlatne-ribice-goldfish-flakes-100ml-listici-cene.jpg',
      fallbackIcon: Icons.set_meal,
    ),
    PetProduct(
      title: 'Granule za zlatne ribice 250 ml',
      subtitle: 'Za zlatne ribice',
      subCategory: 'Za ribe',
      price: '620 RSD',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQe_ekyH7d4ClS9wDY_QqiazXh-p4EmWWCB6OHhpBOqXw&s=10',
      fallbackIcon: Icons.set_meal,
    ),
  ];

  static const List<PetProduct> wetFood = [
    PetProduct(
      title: 'Kesica piletina u sosu 100 g',
      subtitle: 'Za pse • Sočni komadi',
      subCategory: 'Za pse',
      price: '150 RSD',
      imageUrl: 'https://www.pet-centar.rs/cdn/shop/files/NLP520025.jpg?v=1779902182',
      fallbackIcon: Icons.restaurant,
    ),
    PetProduct(
      title: 'Konzerva govedina i povrće 400 g',
      subtitle: 'Za pse • Kompletan obrok',
      subCategory: 'Za pse',
      price: '360 RSD',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQccmUQ3ObdZ3IIcOngxy2TEXdbLYKAn9mWIM4qkpqM5g&s=10',
      fallbackIcon: Icons.restaurant,
    ),
    PetProduct(
      title: 'Kesica tunjevina i škampi 85 g',
      subtitle: 'Za mačke',
      subCategory: 'Za mačke',
      price: '165 RSD',
      badgeText: 'Novo',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTinEqhKK6uojuQsm2TbD9bN05-SX-DQKqnlLfkN922tQ&s',
      fallbackIcon: Icons.restaurant,
    ),
    PetProduct(
      title: 'Pašteta ćuretina za mačke 100 g',
      subtitle: 'Za mačke • Fina tekstura',
      subCategory: 'Za mačke',
      price: '185 RSD',
      imageUrl: 'https://imageproxy.wolt.com/assets/6af2c67456772065ab8b0ff1',
      fallbackIcon: Icons.restaurant,
    ),
    PetProduct(
      title: 'Mokra hrana za ribe 80 ml',
      subtitle: 'Dodatni protein za ribice',
      subCategory: 'Za ribe',
      price: '390 RSD',
      imageUrl: 'https://images.unsplash.com/photo-1514907283155-ea5f4094c70c?fm=jpg&q=60&w=1000&auto=format&fit=crop',
      fallbackIcon: Icons.set_meal,
    ),
  ];

  static const List<PetProduct> treats = [
    PetProduct(
      title: 'Mekani zalogaji piletina',
      subtitle: 'Za trening i nagrade',
      subCategory: 'Za pse',
      price: '390 RSD',
      badgeText: 'Najprodavanije',
      imageUrl: 'https://plus.unsplash.com/premium_photo-1726761692986-6bcde87fc2b8?fm=jpg&q=60&w=1000&auto=format&fit=crop',
      fallbackIcon: Icons.cookie_outlined,
    ),
    PetProduct(
      title: 'Dental štapići za zube',
      subtitle: 'Za higijenu zuba',
      subCategory: 'Za pse',
      price: '540 RSD',
      imageUrl: 'https://plus.unsplash.com/premium_photo-1726761692986-6bcde87fc2b8?fm=jpg&q=60&w=1000&auto=format&fit=crop',
      fallbackIcon: Icons.cookie_outlined,
    ),
    PetProduct(
      title: 'Hrskavi jastučići sa lososom',
      subtitle: 'Poslastica za mačke',
      subCategory: 'Za mačke',
      price: '350 RSD',
      imageUrl: 'https://plus.unsplash.com/premium_photo-1664392016062-00dbc12253fa?fm=jpg&q=60&w=1000&auto=format&fit=crop',
      fallbackIcon: Icons.cookie_outlined,
    ),
    PetProduct(
      title: 'Kremasta poslastica za mačke',
      subtitle: '4 kesice po 15 g',
      subCategory: 'Za mačke',
      price: '450 RSD',
      imageUrl: 'https://plus.unsplash.com/premium_photo-1677181729163-33e6b59d5c8f?fm=jpg&q=60&w=1000&auto=format&fit=crop',
      fallbackIcon: Icons.cookie_outlined,
    ),
  ];

  static const List<PetProduct> toys = [
    PetProduct(
      title: 'Uže za potezanje',
      subtitle: 'Pamučno uže za igru',
      subCategory: 'Za pse',
      price: '650 RSD',
      imageUrl: 'https://plus.unsplash.com/premium_photo-1661724637207-be0c86fa6269?fm=jpg&q=60&w=1000&auto=format&fit=crop',
      fallbackIcon: Icons.toys,
    ),
    PetProduct(
      title: 'Gumena loptica za igru',
      subtitle: 'Za bacanje i aportiranje',
      subCategory: 'Za pse',
      price: '520 RSD',
      imageUrl: 'https://kodsata.rs/fajlovi/product/ferribiella-ultrazvucna-lopta-za-pse-motiv-koske-ferribiella-ultrazvucna-lopta-za-pse_617bf15bc89a2.jpg',
      fallbackIcon: Icons.sports_baseball,
    ),
    PetProduct(
      title: 'Plišana igračka',
      subtitle: 'Mekana igračka za grickanje',
      subCategory: 'Za pse',
      price: '790 RSD',
      imageUrl: 'https://cdn.shopify.com/s/files/1/0951/3592/4548/files/63939201-10_4a891305-54b0-45e2-a0c1-b34018e9bec3.jpg?v=1794923489&width=1200',
      fallbackIcon: Icons.toys,
    ),
    PetProduct(
      title: 'Štap sa perjem za mačke',
      subtitle: 'Za aktivnu igru',
      subCategory: 'Za mačke',
      price: '480 RSD',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRgWzHfNKkNf_vXKGIaTKGj-u8ocitMAhs012YaQv6WVA&s=10',
      fallbackIcon: Icons.toys,
    ),
    PetProduct(
      title: 'Miš igračka za mačke',
      subtitle: 'Lagana igračka za lov i igru',
      subCategory: 'Za mačke',
      price: '340 RSD',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSyo39DshpGl5ntf7j6tGo6tMUG1Q3w7QeQq3gAmmo3MA&s=10',
      fallbackIcon: Icons.toys,
    ),
    PetProduct(
      title: 'Interaktivna igračka',
      subtitle: 'Za sporije hranjenje i zabavu',
      subCategory: 'Interaktivne',
      price: '1.690 RSD',
      imageUrl: 'https://images.kupujemprodajem.com/photos/oglasi/2/81/129023812/big-129023812_61c1bf701b4717-36293778Screenshot_2.png',
      fallbackIcon: Icons.extension,
    ),
  ];

  static const List<PetProduct> care = [
    PetProduct(
      title: 'Blagi šampon za osetljivu kožu',
      subtitle: 'Sa ovsom i alojom',
      subCategory: 'Šamponi',
      price: '920 RSD',
      badgeText: 'Novo',
      imageUrl: 'https://timipetshop.rs/wp-content/uploads/2025/01/trixie-sampon-za-osetljivu-kozu-250-ml-za-pse.jpg',
      fallbackIcon: Icons.soap,
    ),
    PetProduct(
      title: 'Šampon za belu dlaku',
      subtitle: 'Ističe belinu i ne isušuje',
      subCategory: 'Šamponi',
      price: '1.050 RSD',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTT8emNZ9lyV6eKNSX8e8mHTsvN1j5WVOoLTDMarrYYQw&s=10',
      fallbackIcon: Icons.soap,
    ),
    PetProduct(
      title: 'Sprej za lako raščešljavanje',
      subtitle: 'Sprečava čvorove i mršenje',
      subCategory: 'Raščešljavanje',
      price: '860 RSD',
      imageUrl: 'https://img.ep-cdn.com/i/500/500/ev/evbcojplmksdinthqzyx/trixie-dog-sprej-za-lakse-rascesljavanje-150ml-cene.webp',
      fallbackIcon: Icons.water_drop_outlined,
    ),
    PetProduct(
      title: 'Balzam za meku dlaku',
      subtitle: 'Olakšava četkanje',
      subCategory: 'Raščešljavanje',
      price: '890 RSD',
      imageUrl: 'https://img.ep-cdn.com/i/500/500/xv/xvnwdrtymhqpizksoabg/clavis-pets-regenerator-za-hidriranu-i-mekanu-dlaku-250-ml-cene.jpg',
      fallbackIcon: Icons.spa,
    ),
    PetProduct(
      title: 'Ampule protiv buva i krpelja',
      subtitle: 'Zaštita do 4 nedelje',
      subCategory: 'Protiv buva',
      price: '1.190 RSD',
      imageUrl: 'https://www.barbus.rs/wp-content/uploads/2015/06/neostomosan.jpg',
      fallbackIcon: Icons.shield_outlined,
    ),
    PetProduct(
      title: 'Četka za negu dlake',
      subtitle: 'Uklanja višak poddlake',
      subCategory: 'Četke',
      price: '790 RSD',
      imageUrl: 'https://api.cenoteka.rs/uploads/cache/product_4x3/uploads/2026/11/duvoplus-dvostrana-cetka-za-negu-dlake-2u1-small-6b006fbf21044.webp',
      fallbackIcon: Icons.brush_outlined,
    ),
  ];

  static const List<PetProduct> tips = [
    PetProduct(
      title: 'Postepeni prelazak na novu hranu',
      subtitle: 'Mešajte novu i staru hranu nekoliko dana',
      subCategory: 'Ishrana',
      price: 'Savet',
      imageUrl: 'https://plus.unsplash.com/premium_photo-1726761692986-6bcde87fc2b8?fm=jpg&q=60&w=1000&auto=format&fit=crop',
      fallbackIcon: Icons.lightbulb_outline,
    ),
    PetProduct(
      title: 'Pravilno četkanje i kupanje',
      subtitle: 'Koristite blage preparate za negu',
      subCategory: 'Nega',
      price: 'Savet',
      imageUrl: 'https://plus.unsplash.com/premium_photo-1707410049230-289e92a3c945?fm=jpg&q=60&w=1000&auto=format&fit=crop',
      fallbackIcon: Icons.spa,
    ),
    PetProduct(
      title: 'Redovna zaštita od parazita',
      subtitle: 'Pratite termine zaštite tokom godine',
      subCategory: 'Zdravlje',
      price: 'Savet',
      imageUrl: 'https://abcpharm.rs/wp-content/uploads/2025/10/para-caps-kapsule-za-ciscenje-organizma-od-parazita-4.jpg',
      fallbackIcon: Icons.shield_outlined,
    ),
  ];

  static const List<PetProduct> other = [
    PetProduct(
      title: 'Klasičan povodac za šetnju',
      subtitle: 'Čvrst karabiner i udobna ručka',
      subCategory: 'Povodci i ogrlice',
      price: '980 RSD',
      imageUrl: 'https://s3.emmezeta.hr/media/catalog/product/1/2/1259332-1776835156.jpeg',
      fallbackIcon: Icons.pets,
    ),
    PetProduct(
      title: 'Podesivi am i povodac',
      subtitle: 'Ravnomerno raspoređuje pritisak',
      subCategory: 'Povodci i ogrlice',
      price: '1.650 RSD',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQnyvHySoz8Ywt1IvrVqMxw0DPG3kQgMljTTnxegTVZolnhuz4Z4G67oS0&s=10',
      fallbackIcon: Icons.pets,
    ),
    PetProduct(
      title: 'Zimska jaknica za ljubimce',
      subtitle: 'Topla i lagana za šetnje',
      subCategory: 'Jaknice i krevetići',
      price: '2.290 RSD',
      badgeText: 'Novo',
      imageUrl: 'https://www.apetit.rs/proizvodi/8151/Visibility%20Winter%20Jacket%20green.jpg',
      fallbackIcon: Icons.checkroom,
    ),
    PetProduct(
      title: 'Mekani krevetić za odmor',
      subtitle: 'Udoban i lak za održavanje',
      subCategory: 'Jaknice i krevetići',
      price: '2.990 RSD',
      imageUrl: 'https://static.wixstatic.com/media/754add_09a5388048a144dab897e109e40b2d51~mv2.png/v1/fill/w_560,h_560,al_c,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/754add_09a5388048a144dab897e109e40b2d51~mv2.png',
      fallbackIcon: Icons.bed,
    ),
    PetProduct(
      title: 'Posuda za hranu i vodu',
      subtitle: 'Stabilna i laka za pranje',
      subCategory: 'Oprema',
      price: '850 RSD',
      imageUrl: 'https://c.cdnmp.net/241860914/p/l/9/nobby-79052-metalna-posuda-za-pse-2x0-75l-nb79052~1086339.jpg',
      fallbackIcon: Icons.rice_bowl_outlined,
    ),
    PetProduct(
      title: 'Akvarijumski filter i lampa',
      subtitle: 'Osnovna oprema za akvarijum',
      subCategory: 'Za ribe',
      price: '2.450 RSD',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqbQ4LLAo7wlVt_0ERLvTZ0JovwM5zZ7RhOSRo3cQr4w&s=10',
      fallbackIcon: Icons.set_meal,
    ),
  ];
}