// PRIVREMENI lokalni podaci (dok nemamo backend). Kasnije ih zamenjuje API.
import '../models/category_model.dart';
import '../models/product_model.dart';

// pets: p=pas, m=macka, r=riba, b=ptica, g=glodar (npr. "pm" = pas i macka)
ProductModel _p(String id, String name, String subtitle, String category,
String pets, double price, int stock,
{String? badge, String? img}) {
const types = {'p': 'pas', 'm': 'macka', 'r': 'riba', 'b': 'ptica', 'g': 'glodar'};
return ProductModel(
id: id,
name: name,
subtitle: subtitle,
price: price,
categorySlug: category,
petTypes: pets.split('').map((c) => types[c]!).toList(),
images: [if (img != null) img, _placeholders[category] ?? ''],
badge: badge,
stock: stock,
);
}

// slika za svaku (pot)kategoriju (link). Zameni ih pravim linkovima slika kad ih nadjes.
const Map<String, String> _placeholders = {
"suva-hrana": "https://placehold.co/600x450/BFE8D6/2F8F7A/png?text=Suva+hrana",
"mokra-hrana": "https://placehold.co/600x450/FFD9BF/2F8F7A/png?text=Mokra+hrana",
"poslastice": "https://placehold.co/600x450/FFE7A3/2F8F7A/png?text=Poslastice",
"igracke": "https://placehold.co/600x450/FFCBD6/2F8F7A/png?text=Igracke",
"plisane-igracke": "https://placehold.co/600x450/FFCBD6/2F8F7A/png?text=Plisane+igracke",
"uzad-gumene-igracke": "https://placehold.co/600x450/C9DAFF/2F8F7A/png?text=Uzad+i+gumene+igracke",
"lopte-frizbiji": "https://placehold.co/600x450/D6EEA6/2F8F7A/png?text=Lopte+i+frizbiji",
"igracke-za-macke": "https://placehold.co/600x450/DCCBFF/2F8F7A/png?text=Igracke+za+macke",
"interaktivne-igracke": "https://placehold.co/600x450/BFE8D6/2F8F7A/png?text=Interaktivne+igracke",
"grebalice-penjalice": "https://placehold.co/600x450/FFD9BF/2F8F7A/png?text=Grebalice+i+penjalice",
"nega": "https://placehold.co/600x450/BDE3F3/2F8F7A/png?text=Nega",
"sampon-kupanje": "https://placehold.co/600x450/BDE3F3/2F8F7A/png?text=Samponi+i+kupanje",
"rascesljavanje": "https://placehold.co/600x450/DCCBFF/2F8F7A/png?text=Rascesljavanje",
"protiv-buva": "https://placehold.co/600x450/D6EEA6/2F8F7A/png?text=Protiv+buva+i+krpelja",
"cetke-cesljevi": "https://placehold.co/600x450/FFE7A3/2F8F7A/png?text=Cetke+i+cesljevi",
"zubi-usi-oci": "https://placehold.co/600x450/BDE3F3/2F8F7A/png?text=Zubi%2C+usi+i+oci",
"klestice-makaze": "https://placehold.co/600x450/FFCBD6/2F8F7A/png?text=Klestice+i+makaze",
"zdravlje": "https://placehold.co/600x450/FFCBD6/2F8F7A/png?text=Zdravlje+i+vitamini",
"vitamini-dodaci": "https://placehold.co/600x450/FFCBD6/2F8F7A/png?text=Vitamini+i+dodaci+ishrani",
"protiv-glista": "https://placehold.co/600x450/C9DAFF/2F8F7A/png?text=Tablete+protiv+glista",
"setnja-oprema": "https://placehold.co/600x450/D6EEA6/2F8F7A/png?text=Setnja+i+oprema",
"povodci": "https://placehold.co/600x450/D6EEA6/2F8F7A/png?text=Povodci",
"ogrlice": "https://placehold.co/600x450/FFE7A3/2F8F7A/png?text=Ogrlice",
"amovi": "https://placehold.co/600x450/FFD9BF/2F8F7A/png?text=Amovi+i+prsluci",
"posude-hranilice": "https://placehold.co/600x450/BFE8D6/2F8F7A/png?text=Posude+i+hranilice",
"transporteri": "https://placehold.co/600x450/DCCBFF/2F8F7A/png?text=Transporteri+i+torbe",
"odeca-lezaljke": "https://placehold.co/600x450/C9DAFF/2F8F7A/png?text=Odeca+i+lezaljke",
"jaknice-odeca": "https://placehold.co/600x450/C9DAFF/2F8F7A/png?text=Jaknice+i+odeca",
"krevetici": "https://placehold.co/600x450/FFCBD6/2F8F7A/png?text=Krevetici+i+jastuci",
"higijena": "https://placehold.co/600x450/BDE3F3/2F8F7A/png?text=Higijena+i+toaleti",
"pesak-za-macke": "https://placehold.co/600x450/FFE7A3/2F8F7A/png?text=Pesak+za+macke",
"toaleti-lopatice": "https://placehold.co/600x450/BFE8D6/2F8F7A/png?text=Toaleti+i+lopatice",
"kese-pelene": "https://placehold.co/600x450/D6EEA6/2F8F7A/png?text=Kese+za+izmet+i+pelene",
"akvaristika": "https://placehold.co/600x450/BDE3F3/2F8F7A/png?text=Akvaristika",
"akvarijumi": "https://placehold.co/600x450/BDE3F3/2F8F7A/png?text=Akvarijumi",
"filteri-pumpe": "https://placehold.co/600x450/C9DAFF/2F8F7A/png?text=Filteri+i+pumpe",
"rasveta-grejaci": "https://placehold.co/600x450/FFE7A3/2F8F7A/png?text=Rasveta+i+grejaci",
"dekoracije": "https://placehold.co/600x450/D6EEA6/2F8F7A/png?text=Dekoracije",
"tretman-vode": "https://placehold.co/600x450/DCCBFF/2F8F7A/png?text=Tretman+vode",
"ptice-glodari": "https://placehold.co/600x450/FFD9BF/2F8F7A/png?text=Ptice+i+glodari",
"kavezi-stanista": "https://placehold.co/600x450/BDE3F3/2F8F7A/png?text=Kavezi+i+stanista",
"prostirke-seno": "https://placehold.co/600x450/FFE7A3/2F8F7A/png?text=Prostirke+i+seno",
};

class LocalData {
LocalData._();

static final List<CategoryModel> categories = [
CategoryModel(id: "suva-hrana", name: "Suva hrana", slug: "suva-hrana", iconName: "pets"),
CategoryModel(id: "mokra-hrana", name: "Mokra hrana", slug: "mokra-hrana", iconName: "restaurant"),
CategoryModel(id: "poslastice", name: "Poslastice", slug: "poslastice", iconName: "cookie_outlined"),
CategoryModel(id: "igracke", name: "Igračke", slug: "igracke", iconName: "toys", children: [
CategoryModel(id: "plisane-igracke", name: "Plišane igračke", slug: "plisane-igracke", iconName: "toys"),
CategoryModel(id: "uzad-gumene-igracke", name: "Užad i gumene igračke", slug: "uzad-gumene-igracke", iconName: "sports_handball"),
CategoryModel(id: "lopte-frizbiji", name: "Lopte i frizbiji", slug: "lopte-frizbiji", iconName: "sports_baseball"),
CategoryModel(id: "igracke-za-macke", name: "Igračke za mačke", slug: "igracke-za-macke", iconName: "cruelty_free"),
CategoryModel(id: "interaktivne-igracke", name: "Interaktivne igračke", slug: "interaktivne-igracke", iconName: "extension"),
CategoryModel(id: "grebalice-penjalice", name: "Grebalice i penjalice", slug: "grebalice-penjalice", iconName: "stairs"),
]),
CategoryModel(id: "nega", name: "Nega", slug: "nega", iconName: "spa", children: [
CategoryModel(id: "sampon-kupanje", name: "Šamponi i kupanje", slug: "sampon-kupanje", iconName: "bathtub_outlined"),
CategoryModel(id: "rascesljavanje", name: "Raščešljavanje", slug: "rascesljavanje", iconName: "auto_fix_high"),
CategoryModel(id: "protiv-buva", name: "Protiv buva i krpelja", slug: "protiv-buva", iconName: "bug_report_outlined"),
CategoryModel(id: "cetke-cesljevi", name: "Četke i češljevi", slug: "cetke-cesljevi", iconName: "brush"),
CategoryModel(id: "zubi-usi-oci", name: "Zubi, uši i oči", slug: "zubi-usi-oci", iconName: "clean_hands"),
CategoryModel(id: "klestice-makaze", name: "Kleštice i makaze", slug: "klestice-makaze", iconName: "content_cut"),
]),
CategoryModel(id: "zdravlje", name: "Zdravlje i vitamini", slug: "zdravlje", iconName: "medical_services_outlined", children: [
CategoryModel(id: "vitamini-dodaci", name: "Vitamini i dodaci ishrani", slug: "vitamini-dodaci", iconName: "medication_outlined"),
CategoryModel(id: "protiv-glista", name: "Tablete protiv glista", slug: "protiv-glista", iconName: "healing"),
]),
CategoryModel(id: "setnja-oprema", name: "Šetnja i oprema", slug: "setnja-oprema", iconName: "directions_walk", children: [
CategoryModel(id: "povodci", name: "Povodci", slug: "povodci", iconName: "link"),
CategoryModel(id: "ogrlice", name: "Ogrlice", slug: "ogrlice", iconName: "circle_outlined"),
CategoryModel(id: "amovi", name: "Amovi i prsluci", slug: "amovi", iconName: "security"),
CategoryModel(id: "posude-hranilice", name: "Posude i hranilice", slug: "posude-hranilice", iconName: "rice_bowl_outlined"),
CategoryModel(id: "transporteri", name: "Transporteri i torbe", slug: "transporteri", iconName: "luggage_outlined"),
]),
CategoryModel(id: "odeca-lezaljke", name: "Odeća i ležaljke", slug: "odeca-lezaljke", iconName: "checkroom", children: [
CategoryModel(id: "jaknice-odeca", name: "Jaknice i odeća", slug: "jaknice-odeca", iconName: "checkroom"),
CategoryModel(id: "krevetici", name: "Krevetići i jastuci", slug: "krevetici", iconName: "bed"),
]),
CategoryModel(id: "higijena", name: "Higijena i toaleti", slug: "higijena", iconName: "cleaning_services_outlined", children: [
CategoryModel(id: "pesak-za-macke", name: "Pesak za mačke", slug: "pesak-za-macke", iconName: "grain"),
CategoryModel(id: "toaleti-lopatice", name: "Toaleti i lopatice", slug: "toaleti-lopatice", iconName: "wc"),
CategoryModel(id: "kese-pelene", name: "Kese za izmet i pelene", slug: "kese-pelene", iconName: "delete_outline"),
]),
CategoryModel(id: "akvaristika", name: "Akvaristika", slug: "akvaristika", iconName: "set_meal", children: [
CategoryModel(id: "akvarijumi", name: "Akvarijumi", slug: "akvarijumi", iconName: "crop_square"),
CategoryModel(id: "filteri-pumpe", name: "Filteri i pumpe", slug: "filteri-pumpe", iconName: "filter_alt_outlined"),
CategoryModel(id: "rasveta-grejaci", name: "Rasveta i grejači", slug: "rasveta-grejaci", iconName: "lightbulb_outline"),
CategoryModel(id: "dekoracije", name: "Dekoracije", slug: "dekoracije", iconName: "park_outlined"),
CategoryModel(id: "tretman-vode", name: "Tretman vode", slug: "tretman-vode", iconName: "water_drop_outlined"),
]),
CategoryModel(id: "ptice-glodari", name: "Ptice i glodari", slug: "ptice-glodari", iconName: "flutter_dash", children: [
CategoryModel(id: "kavezi-stanista", name: "Kavezi i staništa", slug: "kavezi-stanista", iconName: "home_work_outlined"),
CategoryModel(id: "prostirke-seno", name: "Prostirke i seno", slug: "prostirke-seno", iconName: "grass"),
]),
];

static final List<ProductModel> products = [
    _p("PS-0001", "Granule piletina i pirinač 2 kg", "Za pse • Svakodnevna ishrana", "suva-hrana", "p", 1850, 8, badge: "Najprodavanije", img: "https://api.cenoteka.rs/uploads/cache/product_medium/uploads/2025/01/trainer-natural-hrana-za-pse-piletina-i-pirinac-2kg-677b1a68b34b3.png"),
    _p("PS-0002", "Granule losos i pirinač 2 kg", "Za pse • Omega-3 za dlaku", "suva-hrana", "p", 2190, 15, img: "https://img.ep-cdn.com/i/500/500/qu/qulfryhnmwebokjtavdg/monge-dog-adult-extra-small-losos-i-pirinac-2-5kg-cene.jpg"),
    _p("PS-0003", "Suva hrana za mačke piletina 1.5 kg", "Za odrasle mačke", "suva-hrana", "m", 1590, 22, badge: "Novo", img: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRJOsMe0su7OYc-fEd6zNeoKPBQ0HTRkpYLEIcS3qPClQ&s"),
    _p("PS-0004", "Suva hrana za mačke losos 1.5 kg", "Za kućne mačke", "suva-hrana", "m", 1720, 29, img: "https://img.ep-cdn.com/i/500/500/hc/hcvtwiojfanrbluyszpq/wanpy-suva-hrana-za-macke-grain-free-losos-1-5kg-cene.jpg"),
    _p("PS-0005", "Listići za akvarijumske ribe 100 ml", "Za ukrasne ribice", "suva-hrana", "r", 480, 36, img: "https://img.ep-cdn.com/i/500/500/af/afjewiizpfeqevtatcti/tetra-hrana-za-zlatne-ribice-goldfish-flakes-100ml-listici-cene.jpg"),
    _p("PS-0006", "Granule za zlatne ribice 250 ml", "Za zlatne ribice", "suva-hrana", "r", 620, 43, img: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQe_ekyH7d4ClS9wDY_QqiazXh-p4EmWWCB6OHhpBOqXw&s=10"),
    _p("PS-0007", "Kesica piletina u sosu 100 g", "Za pse • Sočni komadi", "mokra-hrana", "p", 150, 10, img: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQQ3Pt6qB7BAdwdJVclNn_2L_ktNDy2njAoE2G7OCEsKQ&s=10"),
    _p("PS-0008", "Konzerva govedina i povrće 400 g", "Za pse • Kompletan obrok", "mokra-hrana", "p", 360, 17, img: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTO4gEhfoViqrWG8psCP2gHkSD4D9ehB-E14lZ0HOV1pGR0dE7u8RRUrCY&s=10"),
    _p("PS-0009", "Kesica tunjevina i škampi 85 g", "Za mačke", "mokra-hrana", "m", 165, 24, badge: "Novo", img: "https://img.ep-cdn.com/i/500/500/jn/jnbofxvudwlyeqcagspk/schesir-complete-balanced-kesica-za-macke-tuna-piletina-i-skampi-u-zeleu-85g-cene.webp"),
    _p("PS-0010", "Pašteta ćuretina za mačke 100 g", "Za mačke • Fina tekstura", "mokra-hrana", "m", 185, 31, img: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRQdW8Txfov4AnbLz3R5My6qqCSlGk1H7Dk1_HhJ0iVaw&s"),
    _p("PS-0011", "Mokra hrana za ribe 80 ml", "Dodatni protein za ribice", "mokra-hrana", "r", 390, 38),
    _p("PS-0012", "Mekani zalogaji piletina", "Za trening i nagrade", "poslastice", "p", 390, 45, badge: "Najprodavanije"),
    
_p("PS-0013", "Dental štapići za zube", "Za higijenu zuba", "poslastice", "p", 540, 12, img: "https://nutri-paw.com/cdn/shop/products/dental-sticks-869698_5000x.jpg?v=1714072349"),

_p("PS-0014", "Hrskavi jastučići sa lososom", "Poslastica za mačke", "poslastice", "m", 350, 19, img: "https://petsdomain.com.au/cdn/shop/products/116105_Kit-Cat-Kitty-Crunch-Treat_Salmon-60g_WEB.png?v=1586145898"),

_p("PS-0016", "Uže za potezanje", "Pamučno uže za igru", "uzad-gumene-igracke", "p", 650, 33, img: "https://images.dunelm.com/31013755_alt01.jpg?%24standardplayerdefault%24=&img404=noimagedefault"),

_p("PS-0019", "Štap sa perjem za mačke", "Za aktivnu igru", "igracke-za-macke", "m", 480, 14, img: "https://down-br.img.susercontent.com/file/br-11134207-7r98o-lxfgdy8u7y6763"),

_p("PS-0020", "Miš igračka za mačke", "Lagana igračka za lov i igru", "igracke-za-macke", "m", 340, 21, img: "https://down-br.img.susercontent.com/file/br-11134207-7r98o-lxfgdy8u7y6763"),

_p("PS-0021", "Interaktivna igračka", "Za sporije hranjenje i zabavu", "interaktivne-igracke", "pm", 1690, 28, img: "https://cdn.manomano.com/images/images_products/40991626/P/153753103_1.jpg"),

_p("PS-0022", "Blagi šampon za osetljivu kožu", "Sa ovsom i alojom", "sampon-kupanje", "pm", 920, 35, badge: "Novo", img: "https://makondopets.com/cdn/shop/products/oatmeal-aloe-vera-shampoo-makondo-pets-bottle-liquid-ingredient-animal-680.webp?v=1680352430"),

_p("PS-0023", "Šampon za belu dlaku", "Ističe belinu i ne isušuje", "sampon-kupanje", "pm", 1050, 42, img: "https://content.e-zoo.ua/files/Prods/prod_16803_49681927.jpg"),

_p("PS-0024", "Sprej za lako raščešljavanje", "Sprečava čvorove i mršenje", "rascesljavanje", "pm", 860, 9, img: "https://images.squarespace-cdn.com/content/5d568b741bd11b0001b3e563/1601745611317-YQMGE256TZODIO1O76T0/WildWash%2BPro%2BDetangle%2Bfor%2BDogs%2B300ml%2B800png%2Bcopy.png?content-type=image%2Fpng"),

_p("PS-0025", "Balzam za meku dlaku", "Olakšava četkanje", "rascesljavanje", "pm", 890, 16, img: "https://media.ulta.com/i/ulta/2629300?fmt=auto&h=800&w=800"),

_p("PS-0026", "Ampule protiv buva i krpelja", "Zaštita do 4 nedelje", "protiv-buva", "pm", 1190, 23, img: "https://img.ep-cdn.com/i/500/500/yd/ydkhqzaovcinljmpxfru/vitakraft-ampule-protiv-parazita-za-pse-3-komada-1-5-ml-cijene.jpg"),

_p("PS-0030", "Zimska jaknica za ljubimce", "Topla i lagana za šetnje", "jaknice-odeca", "p", 2290, 11, badge: "Novo", img: "https://ae01.alicdn.com/kf/Scf6a092f9c044d69b634ce807d363e43t/Winter-Pet-Dog-Jacket-With-Harness-Rope-Warm-Clothes-Waterproof-Coat-For-Small-Medium-Large-Chihuahua.jpg"),

   
_p("PS-0031", "Mekani krevetić za odmor", "Udoban i lak za održavanje", "krevetici", "pm", 2990, 18, img: "https://media.takealot.com/covers_images/515c58a1f58c4d1592b22c000b18c171/s-zoom.file"),

_p("PS-0032", "Posuda za hranu i vodu", "Stabilna i laka za pranje", "posude-hranilice", "pm", 850, 25, img: "https://cdn.myikas.com/images/2e68b49b-0dc3-48e1-b61f-bd8e3d4b45eb/4e0ca98d-834b-47d6-b454-8002c175c274/3840/ck-drinker.webp"),

_p("PS-0033", "Akvarijumski filter i lampa", "Osnovna oprema za akvarijum", "filteri-pumpe", "r", 2450, 32, img: "https://keepfishkeeping.com/cdn/shop/collections/Screen_Shot_2022-03-25_at_1.44.27_PM_1400x.png?v=1648230398"),

_p("PS-0034", "Hrana za papagaje 500 g", "Mešavina semenki za male papagaje", "suva-hrana", "b", 520, 39, img: "https://amanpetshop.com/cdn/shop/products/Robust-Birdie-s-Delight---Nutritious-Bird-Food---for-Budgies-_-Canaries---Small-Birds---1-Kg-Pack-Amanpetshop-1667905687.jpg"),

_p("PS-0035", "Hrana za zečeve i zamorce 1 kg", "Pelet sa senom", "suva-hrana", "g", 640, 46, img: "https://cdn.shopify.com/s/files/1/0816/4315/products/671_Small-Pet-Select_900x.jpg?v=1534929335"),

_p("PS-0036", "Grebalica sa platformom", "Sisal stub i mekana platforma", "grebalice-penjalice", "m", 3490, 13, badge: "Novo", img: "https://pawhutstore.com/cdn/shop/files/Opoxky2wR0PG3xeY-A9yeQaosom5e7v0iB9IH2VOiWhbdTVgNrSL0BDoqgV023Wo-hWhCo.jpg?v=1762472130"),

_p("PS-0037", "Četkica i pasta za zube", "Set za higijenu usne duplje", "zubi-usi-oci", "pm", 790, 20, img: "https://hardypaw.com/cdn/shop/files/vets-best-toothbrush-and-enzymatic-toothpaste-set-for-dogs-dog-862.jpg?v=1777939372"),

_p("PS-0038", "Kleštice za nokte", "Sa zaštitom od preduboko sečenja", "klestice-makaze", "pm", 690, 27, img: "https://thegroomingangels.sg/cdn/shop/products/hellopet-nail-clipper.webp?v=1676364916&width=1445"),

_p("PS-0039", "Multivitamin tablete 60 kom", "Podrška imunitetu i dlaci", "vitamini-dodaci", "pm", 1390, 34, img: "https://i5.walmartimages.com/seo/Pet-Multivitamins-for-Dogs-Cats-120-Chewable-Tablets-River-Rula-by-Horb-ach_67720be3-7ffc-4820-a06d-5c33bd550c1a.71555cacdc00bebd3d7a1851cb556ff9.png?odnBg=FFFFFF&odnHeight=768&odnWidth=768"),

_p("PS-0040", "Tablete protiv glista", "Za odrasle pse, doza prema težini", "protiv-glista", "p", 590, 41, img: "https://i.erli.pl/ah8hq6.06f02d.xxl.webp"),

_p("PS-0041", "Kožna ogrlica", "Podesiva, sa metalnom kopčom", "ogrlice", "p", 1150, 8, img: "https://tao-k9.com/cdn/shop/files/collier-en-cuir-tao-k9-collier-en-cuir-noir-s-tour-de-cou-38-49cm-2.jpg?v=1711449068"),

_p("PS-0042", "Transporter za mačke", "Čvrsta plastika, vrata sa rešetkom", "transporteri", "mp", 3890, 15, img: "https://www.lillyandmax.com/wp-content/uploads/2021/11/petkit-backpack-blue.jpg"),

_p("PS-0043", "Grudvajući pesak za mačke 10 l", "Odlično upija i veže mirise", "pesak-za-macke", "m", 1290, 22, badge: "Najprodavanije", img: "https://bearhugsofficial.com/cdn/shop/files/4_04dadcbf-4ffc-45bf-9c31-402f80ccd74e_700x700.jpg?v=1779274305"),

_p("PS-0044", "Zatvoreni toalet za mačke", "Sa filterom i poklopcem", "toaleti-lopatice", "m", 2790, 29, img: "https://cdn-img.pttavm.com/pimages/592/123/679/08cb8529-7eea-4d68-9e83-f0a5a95dd045.webp"),

_p("PS-0045", "Kese za izmet 4 x 15 kom", "Biorazgradive", "kese-pelene", "p", 290, 36, img: "https://everydaywoof.com/cdn/shop/files/4_3b3c8d39-dcfc-4dff-ba98-97c86b09fe52.png?crop=center&height=1080&v=1756819087&width=1080"),

_p("PS-0046", "Akvarijum 60 l sa poklopcem", "Staklo, spreman za postavljanje", "akvarijumi", "r", 6490, 43, img: "https://i.ebayimg.com/images/g/bigAAOSwPeZmaZtZ/s-l1200.jpg"),

_p("PS-0047", "Grejač za akvarijum 100 W", "Podesiva temperatura", "rasveta-grejaci", "r", 1590, 10, img: "https://i.ebayimg.com/images/g/--EAAeSwLC9pwcih/s-l1200.png"),

_p("PS-0048", "Set veštačkog bilja", "Ukras bez održavanja", "dekoracije", "r", 650, 17, img: "https://www.cdiscount.com/pdt2/4/9/9/1/700x700/aaapk92499/rw/decoration-aquarium---12.jpg"),

_p("PS-0049", "Sredstvo za kondicioniranje vode 250 ml", "Neutrališe hlor iz vode iz česme", "tretman-vode", "r", 520, 24, img: "https://fluvalaquatics.com/us/wp-content/uploads/2022/05/A8343_packaging_US.jpg"),

_p("PS-0050", "Kavez za hrčke i male glodare", "Sa točkom, hranilicom i pojilicom", "kavezi-stanista", "g", 4290, 31, img: "https://www.cdiscount.com/pdt2/5/8/3/6/700x700/fer8010690101583/rw/cage-pour-rongeurs-hamster-77-x-48-x-42-cm-fe.jpg"),

   
_p("PS-0051", "Seno za glodare 1 kg", "Prirodno, bogato vlaknima", "prostirke-seno", "g", 420, 38, img: "https://cdn.shopify.com/s/files/1/0816/4315/products/Timothy-Hay-1.jpg"),

_p("PS-0052", "Granule za štence piletina 3 kg", "Za štence srednjih rasa", "suva-hrana", "p", 2390, 12, badge: "Novo", img: "https://www.purina.com/sites/default/files/products/2024-02/puppy-chow-complete-dog-food.png"),

_p("PS-0053", "Granule za male rase jagnjetina 1.5 kg", "Za pse do 10 kg", "suva-hrana", "p", 1690, 19, img: "https://www.monge.it/wp-content/uploads/2021/04/monge-mini-adult-lamb-rice-potatoes.png"),

_p("PS-0054", "Suva hrana za sterilisane mačke 2 kg", "Smanjen unos kalorija", "suva-hrana", "m", 2150, 26, img: "https://www.royalcanin.com/content/dam/rcm/products/sterilised-37.png"),

_p("PS-0055", "Hrana za kanarince 500 g", "Mešavina semenki", "suva-hrana", "b", 460, 33, img: "https://www.vitakraft.com/fileadmin/_processed_/c/7/csm_25153_Vogelfutter_Canary_1kg_4b4f0a4c20.png"),

_p("PS-0056", "Konzerva jagnjetina i pirinač 400 g", "Za pse • Kompletan obrok", "mokra-hrana", "p", 340, 40, img: "https://www.hillspet.com/content/dam/cp-sites/hills/hills-pet/en_us/products/canned/food-sensitivity-zd-dog-canned.png"),

_p("PS-0057", "Kesica govedina u želeu 100 g", "Za pse • Nežna tekstura", "mokra-hrana", "p", 160, 47, img: "https://www.purina.co.uk/sites/default/files/2021-02/PRO_PLAN_DOG_WET_ADULT_BEEF.png"),

_p("PS-0058", "Kesica losos u sosu 85 g", "Za mačke", "mokra-hrana", "m", 160, 14, img: "https://www.schesir.com/cdn/shop/products/tuna-salmon-jelly-cat-pouch.png"),

_p("PS-0059", "Konzerva tunjevina za mačke 200 g", "Za mačke • Bogata omega-3", "mokra-hrana", "m", 290, 21, img: "https://www.almo-nature.com/cdn/shop/products/legend-tuna-200g.png"),

_p("PS-0060", "Hrana za štence u konzervi 400 g", "Za štence", "mokra-hrana", "p", 380, 28, img: "https://www.purina.com/sites/default/files/products/2024-02/puppy-chow-wet-dog-food.png"),

_p("PS-0061", "Čipsevi od govedine za pse", "Prirodno sušeno meso", "poslastice", "p", 690, 35, img: "https://www.naturalpetfood.co.uk/cdn/shop/products/beef-jerky-dog-treats.png"),

_p("PS-0062", "Kosti za žvakanje 3 kom", "Za zdrave zube", "poslastice", "p", 480, 42, img: "https://www.greenies.com/cdn/shop/products/original-dental-treats.png"),

_p("PS-0063", "Štapići sa piletinom za mačke", "Hrskava poslastica", "poslastice", "m", 380, 9, img: "https://www.dreamies.com/sites/g/files/fnmzdf4661/files/2021-05/dreamies-chicken.png"),

_p("PS-0064", "Poslastica za glodare sa voćem", "Voćni štapići", "poslastice", "g", 290, 16, img: "https://www.vitakraft.com/fileadmin/_processed_/b/2/csm_Kracker_Meer_Schwein_Frucht_2er_1a6f3e6e72.png"),

_p("PS-0065", "Plišani medved sa pištaljkom", "Za male i srednje pse", "plisane-igracke", "p", 690, 23, img: "https://www.kongcompany.com/wp-content/uploads/2022/08/Comfort-HedgeHug.png"),

_p("PS-0066", "Plišana patka", "Mekana, bez punjenja", "plisane-igracke", "p", 590, 30, img: "https://www.petstages.com/cdn/shop/products/plush-duck-dog-toy.png"),

_p("PS-0067", "Plišani miš sa mačjom travom", "Za mačke", "plisane-igracke", "m", 390, 37, img: "https://www.petmate.com/cdn/shop/products/catnip-mouse-toy.png"),

_p("PS-0068", "Set plišanih loptica 3 kom", "Za mačke", "plisane-igracke", "m", 450, 44, img: "https://www.kongcompany.com/wp-content/uploads/2022/08/KONG-Cat-Wubba.png"),

_p("PS-0069", "Gumena kost za žvakanje", "Čvrsta za jake žvakače", "uzad-gumene-igracke", "p", 620, 11, img: "https://www.kongcompany.com/wp-content/uploads/2022/08/KONG-Classic.png"),

_p("PS-0070", "Čvorasto uže sa kuglom", "Za igru potezanja", "uzad-gumene-igracke", "p", 720, 18, img: "https://www.nylabone.com/-/media/Project/OneWeb/Nylabone/Images/Product-Images/Rope-Toys/Power-Chew-Rope-Tug.png"),

_p("PS-0071", "Gumeni prsten za bacanje", "Plutajući, za vodu", "uzad-gumene-igracke", "p", 560, 25, img: "https://www.kongcompany.com/wp-content/uploads/2022/08/KONG-Flyer.png"),

_p("PS-0072", "Igračka za zube štenaca", "Hladi desni", "uzad-gumene-igracke", "p", 480, 32, img: "https://www.nylabone.com/-/media/Project/OneWeb/Nylabone/Images/Product-Images/Puppy-Chew/Puppy-Teething-Keys.png"),

_p("PS-0073", "Teniske loptice 3 kom", "Za aportiranje", "lopte-frizbiji", "p", 590, 39, img: "https://www.kongcompany.com/wp-content/uploads/2022/08/KONG-SqueakAir-Ball.png"),

_p("PS-0074", "Frizbi od mekane gume", "Ne povređuje zube", "lopte-frizbiji", "p", 640, 46, img: "https://www.kongcompany.com/wp-content/uploads/2022/08/KONG-Flyer.png"),

_p("PS-0075", "Svetleća loptica", "Za večernje šetnje", "lopte-frizbiji", "p", 720, 13, img: "https://www.niteize.com/cdn/shop/products/NiteIze-GlowStreak-LED-Ball.png"),

   
_p("PS-0076", "Loptica sa pištaljkom", "Zvučna igračka", "lopte-frizbiji", "p", 430, 20, img: "https://www.kongcompany.com/wp-content/uploads/2022/08/KONG-SqueakAir-Ball.png"),

_p("PS-0077", "Tunel za igru", "Sklopivi, sa šuštavim zidovima", "igracke-za-macke", "m", 1590, 27, img: "https://www.ikea.com/us/en/images/products/lurvig-cat-tunnel-black__0870448_pe651258_s5.jpg"),

_p("PS-0078", "Set miševa 5 kom", "Sa mačjom travom", "igracke-za-macke", "m", 520, 34, img: "https://www.petmate.com/cdn/shop/products/catnip-mouse-toy.png"),

_p("PS-0079", "Laserski pokazivač za mačke", "Za aktivnu igru", "igracke-za-macke", "m", 650, 41, img: "https://m.media-amazon.com/images/I/61V8vWv6LXL._AC_SL1500_.jpg"),

_p("PS-0080", "Podloga za sporije hranjenje", "Silikonska, sa žlebovima", "interaktivne-igracke", "pm", 890, 8, img: "https://outwardhound.com/cdn/shop/products/SlowFeederLickinLayers_1200x1200.jpg"),

_p("PS-0081", "Igračka za nagrade", "Puni se poslasticom", "interaktivne-igracke", "p", 1390, 15, img: "https://www.kongcompany.com/wp-content/uploads/2022/08/KONG-Classic.png"),

_p("PS-0082", "Kugla za poslastice", "Mačka je izvlači šapom", "interaktivne-igracke", "m", 790, 22, img: "https://www.trixie.de/fileadmin/_processed_/a/8/csm_41341_1_4c2b95f5f4.jpg"),

_p("PS-0083", "Igra sa skrivenim poslasticama", "Za razvoj njuha", "interaktivne-igracke", "p", 1890, 29, img: "https://outwardhound.com/cdn/shop/products/Hide-A-Squirrel_1200x1200.jpg"),

_p("PS-0084", "Grebalica kartonska", "Sa mačjom travom", "grebalice-penjalice", "m", 890, 36, img: "https://www.petmate.com/cdn/shop/products/cat-scratcher-cardboard.png"),

_p("PS-0085", "Penjalica sa dva sprata", "Stubovi od sisala", "grebalice-penjalice", "m", 6490, 43, img: "https://www.frisco.com/cdn/shop/products/cat-tree-condo.jpg"),

_p("PS-0086", "Zidna grebalica", "Za montažu na zid", "grebalice-penjalice", "m", 1190, 10, img: "https://www.etsy.com/img/wall-mounted-cat-scratcher.jpg"),

_p("PS-0087", "Stub za grebanje 60 cm", "Sa loptom na kraju", "grebalice-penjalice", "m", 2190, 17, img: "https://www.petmate.com/cdn/shop/products/cat-scratching-post.png"),

_p("PS-0088", "Šampon za štence", "Blag, bez suza", "sampon-kupanje", "p", 780, 24, img: "https://www.burtsbees.com/dw/image/v2/AAQR_PRD/on/demandware.static/-/Sites-burtsbees-master-catalog/default/dw7c4d3c8f/images/puppy-shampoo.png"),

_p("PS-0089", "Šampon za mačke", "Sa ekstraktom kamilice", "sampon-kupanje", "m", 840, 31, img: "https://www.tropiclean.com/wp-content/uploads/2021/06/Cat-Shampoo.png"),

_p("PS-0090", "Suvi šampon u penu", "Bez ispiranja", "sampon-kupanje", "pm", 950, 38, img: "https://www.wahlpro.com/media/catalog/product/p/e/pet-no-rinse-shampoo.jpg"),

_p("PS-0091", "Sprej za dugu dlaku", "Daje sjaj", "rascesljavanje", "pm", 910, 45, img: "https://www.espree.com/cdn/shop/products/Coat-Polish-Spray.png"),

_p("PS-0092", "Regenerator sa uljem argana", "Za sjajnu dlaku", "rascesljavanje", "p", 980, 12, img: "https://www.tropiclean.com/wp-content/uploads/2021/06/Conditioner.png"),

_p("PS-0093", "Serum protiv čvorova", "Za dugodlake rase", "rascesljavanje", "pm", 1050, 19, img: "https://www.showseason.com/cdn/shop/products/detangler-spray.png"),

_p("PS-0094", "Ogrlica protiv buva za pse", "Zaštita do 6 meseci", "protiv-buva", "p", 1390, 26, img: "https://www.seresto.com/dam/jcr:8d40eaf7-5d68-4e6a-bf9b-5a87a3c6d4bb/seresto-dog-collar.png"),

_p("PS-0095", "Ogrlica protiv buva za mačke", "Zaštita do 4 meseca", "protiv-buva", "m", 1290, 33, img: "https://www.seresto.com/dam/jcr:8d40eaf7-5d68-4e6a-bf9b-5a87a3c6d4bb/seresto-cat-collar.png"),

_p("PS-0096", "Sprej protiv buva i krpelja 250 ml", "Za pse i mačke", "protiv-buva", "pm", 1150, 40, img: "https://www.adamsfleacontrol.com/cdn/shop/products/flea-tick-spray.png"),

_p("PS-0097", "Šampon protiv buva", "Za kupanje", "protiv-buva", "p", 870, 47, img: "https://www.vetsbest.com/cdn/shop/products/flea-tick-shampoo.png"),

_p("PS-0098", "Češalj sa gustim zupcima", "Za buve i prašinu", "cetke-cesljevi", "pm", 490, 14, img: "https://www.safari-dog.com/cdn/shop/products/flea-comb.png"),

_p("PS-0099", "Rukavica za češljanje", "Za mačke i pse", "cetke-cesljevi", "pm", 690, 21, img: "https://www.furminator.com/-/media/Images/Furminator/Products/Accessories/GroomingGlove.png"),

_p("PS-0100", "Četka za linjanje", "Smanjuje linjanje", "cetke-cesljevi", "p", 2490, 28, img: "https://www.furminator.com/-/media/Images/Furminator/Products/DesheddingTools/ShortHairDog.png"),

   
_p("PS-0101", "Četka sa čekinjama", "Za kratku dlaku", "cetke-cesljevi", "p", 640, 35, img: "https://www.safari-dog.com/cdn/shop/products/boar-bristle-brush.png"),

_p("PS-0102", "Losion za čišćenje ušiju 100 ml", "Blag preparat", "zubi-usi-oci", "pm", 890, 42, img: "https://www.virbac.com/dam/jcr/ear-cleaner-epiotic.jpg"),

_p("PS-0103", "Maramice za oči", "Uklanjaju suze i prljavštinu", "zubi-usi-oci", "pm", 620, 9, img: "https://www.petkin.com/cdn/shop/products/eye-wipes.png"),

_p("PS-0104", "Gel za zube sa ukusom piletine", "Bez ispiranja", "zubi-usi-oci", "p", 760, 16, img: "https://www.vetsbest.com/cdn/shop/products/dental-gel.png"),

_p("PS-0105", "Dodatak vodi za svež dah", "Dodaje se u vodu", "zubi-usi-oci", "pm", 990, 23, img: "https://www.armandhammer.com/cdn/shop/products/dental-water-additive.png"),

_p("PS-0106", "Makaze za nokte", "Za mačke i male pse", "klestice-makaze", "m", 590, 30, img: "https://www.safari-dog.com/cdn/shop/products/nail-clipper-small.png"),

_p("PS-0107", "Brusilica za nokte", "Električna, tiha", "klestice-makaze", "p", 2290, 37, img: "https://www.dremel.com/cdn/shop/products/pet-nail-grinder.png"),

_p("PS-0108", "Mašinica za šišanje", "Bežična, 3 nastavka", "klestice-makaze", "p", 3490, 44, img: "https://www.wahlpro.com/media/catalog/product/p/e/pet-clipper-cordless.jpg"),

_p("PS-0109", "Makaze za oblikovanje dlake", "Zaobljenih vrhova", "klestice-makaze", "p", 1190, 11, img: "https://www.andis.com/cdn/shop/products/pet-grooming-scissors.png"),

_p("PS-0110", "Omega-3 kapsule 60 kom", "Za sjajnu dlaku", "vitamini-dodaci", "pm", 1590, 18, img: "https://www.nutramaxlabs.com/wp-content/uploads/Dasuquin-Omega-3.jpg"),

_p("PS-0111", "Preparat za zglobove", "Glukozamin i hondroitin", "vitamini-dodaci", "p", 1890, 25, img: "https://www.cosequin.com/cdn/shop/products/cosequin-ds-tablets.png"),

_p("PS-0112", "Probiotik u prahu", "Za osetljivo varenje", "vitamini-dodaci", "pm", 1290, 32, img: "https://www.purina.com/sites/default/files/products/fortiflora-canine-probiotic.png"),

_p("PS-0113", "Vitamini za ptice 30 ml", "Kapi u vodu", "vitamini-dodaci", "b", 690, 39, img: "https://www.vitakraft.com/fileadmin/_processed_/vitamin-drops-birds.png"),

_p("PS-0114", "Tablete protiv glista za mačke", "Doza prema težini", "protiv-glista", "m", 560, 46, img: "https://www.beaphar.com/sites/default/files/styles/product_image/public/2022-10/worming-tablets-cats.png"),

_p("PS-0115", "Suspenzija protiv glista za štence", "Bočica 10 ml", "protiv-glista", "p", 640, 13, img: "https://www.beaphar.com/sites/default/files/styles/product_image/public/2022-10/worming-suspension-puppies.png"),

_p("PS-0116", "Pasta protiv glista", "Špric sa pastom", "protiv-glista", "pm", 720, 20, img: "https://www.beaphar.com/sites/default/files/styles/product_image/public/2022-10/worming-paste.png"),

_p("PS-0117", "Tablete protiv glista za velike pse", "Za pse preko 25 kg", "protiv-glista", "p", 890, 27, img: "https://www.drontal.com/dam/jcr/drontal-plus-dog-tablets.png"),

_p("PS-0118", "Samoizvlačeći povodac 5 m", "Za pse do 25 kg", "povodci", "p", 1990, 34, img: "https://www.flexi.de/fileadmin/user_upload/Products/New_Classic/New_Classic_S.jpg"),

_p("PS-0119", "Reflektujući povodac", "Bezbedna večernja šetnja", "povodci", "p", 1190, 41, img: "https://ruffwear.com/cdn/shop/products/reflective-dog-leash.jpg"),

_p("PS-0120", "Kratki povodac za kontrolu", "Za gradske šetnje", "povodci", "p", 890, 8, img: "https://www.kurgo.com/cdn/shop/products/short-dog-leash.png"),

_p("PS-0121", "Povodac za dresuru 10 m", "Dugi, platneni", "povodci", "p", 1490, 15, img: "https://www. julius-k9.com/cdn/shop/products/training-leash-10m.png"),

_p("PS-0122", "Svetleća ogrlica LED", "Punjiva preko USB-a", "ogrlice", "p", 1390, 22, img: "https://www.niteize.com/cdn/shop/products/NiteIze-NiteHowl-LED-Dog-Collar.png"),

_p("PS-0123", "Najlonska ogrlica", "Više boja", "ogrlice", "p", 590, 29, img: "https://ruffwear.com/cdn/shop/products/flat-out-collar.jpg"),

_p("PS-0124", "Ogrlica za mačke sa zvončićem", "Sa sigurnosnom kopčom", "ogrlice", "m", 450, 36, img: "https://www.petmate.com/cdn/shop/products/cat-collar-bell.png"),

_p("PS-0125", "Ogrlica sa pločicom za adresu", "Za adresu i telefon", "ogrlice", "p", 990, 43, img: "https://www.red-dingo.com/cdn/shop/products/dog-collar-id-tag.png"),

   
_p("PS-0126", "Am za mačke", "Podesiv, sa povodcem", "amovi", "m", 1190, 10, img: "https://www.trixie.de/fileadmin/_processed_/a/4/csm_4180_1_4c2b95f5f4.jpg"),

_p("PS-0127", "Prsluk za šetnju", "Mekan, prozračan", "amovi", "p", 1890, 17, img: "https://ruffwear.com/cdn/shop/products/front-range-harness.jpg"),

_p("PS-0128", "Am za male pse", "Lagan, mrežast", "amovi", "p", 1290, 24, img: "https://www.kurgo.com/cdn/shop/products/dog-harness.jpg"),

_p("PS-0129", "Am za velike pse", "Sa ručkom za držanje", "amovi", "p", 2590, 31, img: "https://ruffwear.com/cdn/shop/products/web-master-harness.jpg"),

_p("PS-0130", "Keramička posuda 500 ml", "Težak i stabilan", "posude-hranilice", "pm", 890, 38, img: "https://www.trixie.de/fileadmin/_processed_/c/8/csm_ ceramic-bowl-dog-cat.jpg"),

_p("PS-0131", "Automatska pojilica 2 l", "Sa filterom", "posude-hranilice", "pm", 2490, 45, img: "https://www.petsafe.com/media/catalog/product/f/r/fresh-flow-pet-fountain.jpg"),

_p("PS-0132", "Posuda za sporije jedenje", "Sprečava gutanje", "posude-hranilice", "p", 990, 12, img: "https://outwardhound.com/cdn/shop/products/slow-bowl.jpg"),

_p("PS-0133", "Dozator za suvu hranu", "Za pse i mačke", "posude-hranilice", "pm", 3290, 19, img: "https://www.petlibro.com/cdn/shop/products/automatic-pet-feeder.jpg"),

_p("PS-0134", "Torba za nošenje", "Za male pse i mačke", "transporteri", "pm", 3190, 26, img: "https://www.kurgo.com/cdn/shop/products/pet-carrier-bag.jpg"),

_p("PS-0135", "Sklopivi transporter", "Platnen, lagan", "transporteri", "pm", 2690, 33, img: "https://www.amazon.com/images/P/B00B5Q7V0G.jpg"),

_p("PS-0136", "Kavez za auto", "Sa zaštitom", "transporteri", "p", 5990, 40, img: "https://www.gunner.com/cdn/shop/products/g1-dog-crate.jpg"),

_p("PS-0137", "Ranac za ljubimce", "Sa prozorom", "transporteri", "pm", 4290, 47, img: "https://www.k9sport sack.com/cdn/shop/products/dog-carrier-backpack.jpg"),

_p("PS-0138", "Kišna kabanica za pse", "Vodootporna, sa kapuljačom", "jaknice-odeca", "p", 1490, 14, img: "https://ruffwear.com/cdn/shop/products/sun-shower-rain-jacket.jpg"),

_p("PS-0139", "Džemper od flisa", "Topao, za zimu", "jaknice-odeca", "p", 1290, 21, img: "https://www.sparkpaws.com/cdn/shop/products/fleece-dog-sweater.jpg"),

_p("PS-0140", "Pamučna majica", "Letnja, sa printom", "jaknice-odeca", "p", 890, 28, img: "https://www.petco.com/shop/en/petcostore/product/dog-t-shirt.jpg"),

_p("PS-0141", "Kaputić sa krznom", "Za jake zime", "jaknice-odeca", "p", 2790, 35, img: "https://www.fashionpet.com/cdn/shop/products/winter-dog-coat.jpg"),

_p("PS-0142", "Jastuk sa ivicom", "Za mačke", "krevetici", "m", 2190, 42, img: "https://www.kandco.com/images/products/cat-bolster-bed.jpg"),

_p("PS-0143", "Ortopedski dušek", "Za starije pse", "krevetici", "p", 4990, 9, img: "https://www.bigbarker.com/cdn/shop/products/orthopedic-dog-bed.jpg"),

_p("PS-0144", "Krevet-pećina", "Za mačke", "krevetici", "m", 2590, 16, img: "https://www.trixie.de/fileadmin/_processed_/f/1/csm_ cat-cave-bed.jpg"),

_p("PS-0145", "Rashladna podloga", "Za vrele dane", "krevetici", "p", 2390, 23, img: "https://www.akc.org/wp-content/uploads/2021/06/cooling-mat-for-dogs.jpg"),

_p("PS-0146", "Silikatni pesak 5 l", "Bez prašine", "pesak-za-macke", "m", 1590, 30, img: "https://www.petsafe.com/media/catalog/product/c/r/crystal-cat-litter.jpg"),

_p("PS-0147", "Bentonitni pesak 10 l", "Prirodni, mirisni", "pesak-za-macke", "m", 1090, 37, img: "https://www.tigerino.com/fileadmin/_processed_/bentonite-cat-litter.jpg"),

_p("PS-0148", "Drveni pelet 8 l", "Biorazgradiv", "pesak-za-macke", "m", 1190, 44, img: "https://www.woodpelletcatlitter.com/images/wood-pellet-cat-litter.jpg"),

_p("PS-0149", "Pesak sa mirisom lavande 10 l", "Veže mirise", "pesak-za-macke", "m", 1390, 11, img: "https://www.purrfectlife.com/cdn/shop/products/lavender-cat-litter.jpg"),

_p("PS-0150", "Otvoreni toalet za mačke", "Sa lopaticom", "toaleti-lopatice", "m", 990, 18, img: "https://www.trixie.de/fileadmin/_processed_/b/9/csm_4020_1_4c2b95f5f4.jpg"),

    
_p("PS-0151", "Lopatica za pesak", "Metalna sa ručkom", "toaleti-lopatice", "m", 390, 25, img: "https://www.trixie.de/fileadmin/_processed_/b/3/csm_4048_1_4c2b95f5f4.jpg"),

_p("PS-0152", "Toalet sa filterom za mirise", "Smanjuje mirise", "toaleti-lopatice", "m", 1890, 32, img: "https://www.ferplast.com/cdn/shop/products/bella-cabrio-cat-litter-box.jpg"),

_p("PS-0153", "Toalet sa unutrašnjim sitom", "Lako čišćenje", "toaleti-lopatice", "m", 1490, 39, img: "https://www.trixie.de/fileadmin/_processed_/d/4/csm_4018_1_4c2b95f5f4.jpg"),

_p("PS-0154", "Kese za izmet 8 x 20 kom", "Sa dozerom", "kese-pelene", "p", 590, 46, img: "https://www.earthrated.com/cdn/shop/products/dog-poop-bags.jpg"),

_p("PS-0155", "Higijenske pelene 30 kom", "Za štence", "kese-pelene", "p", 1090, 13, img: "https://www.simple solution.com/cdn/shop/products/puppy-pads.jpg"),

_p("PS-0156", "Podloge za pse 60x60 30 kom", "Upijajuće", "kese-pelene", "p", 1190, 20, img: "https://www.amazon.com/images/P/B08L6QKXQ8.jpg"),

_p("PS-0157", "Dozer za kese za izmet", "Kači se za povodac", "kese-pelene", "p", 290, 27, img: "https://www.earthrated.com/cdn/shop/products/poop-bag-dispenser.jpg"),

_p("PS-0158", "Akvarijum 30 l", "Staklo, sa poklopcem", "akvarijumi", "r", 3490, 34, img: "https://www.aqueon.com/-/media/Images/Aqueon-NA/US/Products/Aquariums/Standard-Glass-Aquariums.jpg"),

_p("PS-0159", "Akvarijum 120 l sa ormarićem", "Komplet", "akvarijumi", "r", 18990, 41, img: "https://www.juwel-aquarium.com/website/images/products/vision/vision-180.jpg"),

_p("PS-0160", "Mini akvarijum 10 l", "Za bete", "akvarijumi", "r", 1990, 8, img: "https://www.aqueon.com/-/media/Images/Aqueon-NA/US/Products/Aquariums/Minibow-Aquariums.jpg"),

_p("PS-0161", "Akvarijum 200 l", "Veliki, sa LED osvetljenjem", "akvarijumi", "r", 32990, 15, img: "https://www.juwel-aquarium.com/website/images/products/rio/rio-240.jpg"),

_p("PS-0162", "Unutrašnji filter 300 l/h", "Za akvarijume do 60 l", "filteri-pumpe", "r", 1790, 22, img: "https://fluvalaquatics.com/us/wp-content/uploads/2022/01/Fluval-U3-Underwater-Filter.png"),

_p("PS-0163", "Spoljni filter 800 l/h", "Za akvarijume do 200 l", "filteri-pumpe", "r", 8990, 29, img: "https://fluvalaquatics.com/us/wp-content/uploads/2022/01/Fluval-307-Performance-Canister-Filter.png"),

_p("PS-0164", "Pumpa za vazduh", "Tiha, sa dva izlaza", "filteri-pumpe", "r", 990, 36, img: "https://www.aqueon.com/-/media/Images/Aqueon-NA/US/Products/Air-Pumps/Quiet-Flow-Air-Pump.jpg"),

_p("PS-0165", "Spužvasti filter", "Za male akvarijume", "filteri-pumpe", "r", 690, 43, img: "https://www.aquariumcoop.com/cdn/shop/products/sponge-filter.jpg"),

_p("PS-0166", "LED lampa 60 cm", "Za biljke", "rasveta-grejaci", "r", 2290, 10, img: "https://fluvalaquatics.com/us/wp-content/uploads/2022/01/Fluval-Plant-3.0-LED.png"),

_p("PS-0167", "Grejač 50 W", "Sa termostatom", "rasveta-grejaci", "r", 1290, 17, img: "https://fluvalaquatics.com/us/wp-content/uploads/2022/01/Fluval-M-Series-Heater.png"),

_p("PS-0168", "Termometar za akvarijum", "Digitalni", "rasveta-grejaci", "r", 390, 24, img: "https://www.aqueon.com/-/media/Images/Aqueon-NA/US/Products/Thermometers/Digital-Aquarium-Thermometer.jpg"),

_p("PS-0169", "Tajmer za osvetljenje", "Dnevni režim", "rasveta-grejaci", "r", 890, 31, img: "https://www.juwel-aquarium.com/website/images/products/accessories/digital-timer.jpg"),

_p("PS-0170", "Veštački korali", "Set 5 kom", "dekoracije", "r", 890, 38, img: "https://www.aquariumplants.com/images/artificial-coral-decoration.jpg"),

_p("PS-0171", "Pećina od keramike", "Sklonište za ribe", "dekoracije", "r", 690, 45, img: "https://www.aquael.com/wp-content/uploads/ceramic-aquarium-cave.jpg"),

_p("PS-0172", "Dekorativno kamenje", "Prirodno, 1 kg", "dekoracije", "r", 490, 12, img: "https://www.aquariumcoop.com/cdn/shop/products/aquarium-rocks.jpg"),

_p("PS-0173", "Pozadina za akvarijum", "Samolepljiva, 60 cm", "dekoracije", "r", 590, 19, img: "https://www.juwel-aquarium.com/website/images/products/backgrounds/stone-granite.jpg"),

_p("PS-0174", "Test trake za vodu 6u1", "50 komada", "tretman-vode", "r", 1290, 26, img: "https://www.tetra.net/en-eu/products/tetra-test-6in1"),

_p("PS-0175", "Sredstvo protiv algi", "100 ml", "tretman-vode", "r", 690, 33, img: "https://www.tetra.net/en-eu/products/tetra-algumin"),

_p("PS-0176", "Tečno đubrivo za biljke", "Za biljke u akvarijumu", "tretman-vode", "r", 790, 40, img: "https://www.seachem.com/images/products/flourish.jpg"),

_p("PS-0177", "Bakterije za pokretanje akvarijuma", "Ubrzava ciklus", "tretman-vode", "r", 990, 47, img: "https://www.fritzaquatics.com/wp-content/uploads/2020/10/FritzZyme-7.jpg"),

_p("PS-0178", "Kavez za papagaje", "Sa dve motke i hranilicom", "kavezi-stanista", "b", 5290, 14, img: "https://www.ferplast.com/cdn/shop/products/giulietta-6-bird-cage.jpg"),

_p("PS-0179", "Transportni kavez za glodare", "Mali", "kavezi-stanista", "g", 1290, 21, img: "https://www.ferplast.com/cdn/shop/products/aladino-hamster-carrier.jpg"),

_p("PS-0180", "Kavez za zečeve 100 cm", "Sa tacnom", "kavezi-stanista", "g", 7990, 28, img: "https://www.ferplast.com/cdn/shop/products/casita-120-rabbit-cage.jpg"),

_p("PS-0181", "Točak za hrčke", "Tihi, 20 cm", "kavezi-stanista", "g", 890, 35, img: "https://www.niteangelpet.com/cdn/shop/products/silent-hamster-wheel.jpg"),

_p("PS-0182", "Piljevina za glodare 3 kg", "Bez prašine", "prostirke-seno", "g", 490, 42, img: "https://www.carefresh.com/cdn/shop/products/white-small-pet-bedding.jpg"),

_p("PS-0183", "Prostirka od kukuruza 5 l", "Upija mirise", "prostirke-seno", "g", 690, 9, img: "https://www.versele-laga.com/content/dam/versele-laga/products/classic-corn-cob.jpg"),

_p("PS-0184", "Pesak za ptice 1 kg", "Sa kalcijumom", "prostirke-seno", "b", 320, 16, img: "https://www.vitakraft.com/fileadmin/_processed_/bird-sand-calcium.jpg"),

_p("PS-0185", "Seno sa kamilicom 500 g", "Za zečeve", "prostirke-seno", "g", 450, 23, img: "https://www.oxbowanimalhealth.com/wp-content/uploads/2021/05/organic-meadow-hay.jpg"),
];
}
