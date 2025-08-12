INSERT INTO motor_abilities (motor_ability, description) VALUES ('Moč', 'Moč je ena ključnih motoričnih sposobnosti, ki igra temeljno vlogo tako v športnih uspešnostih kot v vsakdanjem življenju. V širšem smislu jo lahko opredelimo kot sposobnost človeškega organizma, da z aktivacijo mišic ustvarja silo za premagovanje ali nasprotovanje zunanjim uporom. Ta sposobnost je neizogibno povezana z delovanjem mišično-kostičnega sistema, živčne koordinacije in energijske presnove, kar skupaj omogoča izvajanje kompleksnih gibov. Moč ni enotna sposobnost, temveč jo delimo na več vrst, odvisno od načina njene uporabe.');
INSERT INTO motor_abilities (motor_ability, description) VALUES ('Koordinacija', 'Koordinacija je ena izmed temeljnih gibalnih sposobnosti, ki omogoča učinkovito in usklajeno izvajanje gibanja. Gre za sposobnost usklajevanja delovanja mišic, sklepov in čutil, da se gibanje izvede natančno, tekoče in skladno.');
INSERT INTO motor_abilities (motor_ability, description) VALUES ('Gibljivost', 'Gibljivost je gibalna sposobnost, ki omogoča izvajanje gibov z veliko amplitudo in brez omejitev. Gre za sposobnost mišic, sklepov in vezivnih tkiv, da se raztezajo in prilagajajo različnim položajem telesa.');
INSERT INTO motor_abilities (motor_ability, description) VALUES ('Hitrost', 'Hitrost je gibalna sposobnost, ki omogoča hitro izvedbo gibov ali premikanje telesa v prostoru. Gre za sposobnost mišic, živčnega sistema in sklepov, da proizvedejo eksplozivno moč ter se hitro prilagodijo spremembam v gibanju.');
INSERT INTO motor_abilities (motor_ability, description) VALUES ('Vzdržljivost', 'Vzdržljivost je funkcionalna sposobnost telesa, da dlje časa ohranja določeno intenzivnost fizične aktivnosti in se upira utrujenosti. Ne gre le za učinkovito porabo kisika, temveč tudi za optimalno izrabo energijskih zalog, delovanje mišičnega sistema ter sposobnost hitrega odstranjevanja odpadnih produktov, kot je mlečna kislina. Pri vzdržljivosti imajo ključno vlogo srčno-žilni sistem, dihalna učinkovitost, presnova ter prilagodljivost živčno-mišičnih procesov, ki omogočajo vzdrževanje napora brez občutnega upada zmogljivosti.');


--MOČ
INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions, 
                    burden_percentage_of_MVC, 
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (25, 
                    'Ekstenzivna metoda (vzdržljivost v moči)', 
                    'Ekstenzivna metoda cilja na mišično vzdržljivost pri dolgotrajnih naporih z visokim številom ponovitev (30–60) in nizkimi utežmi (30–50% maks. moči). Kljub nizki intenzivnosti povzroči maksimalno zakisljenost (akumulacija vodikovih ionov) zaradi ponavljajočih se kontrakcij, kar zavira mitohondrijsko delovanje in razgradi mitohondrije. To je posledica anaerobne presnove, kjer telo proizvaja energijo brez kisika, kar ustvarja ekstremen metabolični stres. Kratek počitek (25 - 90 s med serijami) prepreči popolno obnovo, kar prisili mišice na prilagoditev na kislinske pogoje. Za razliko od aerobne vzdržljivosti, ki gradi mitohondrije, ta metoda žrtvuje celično učinkovitost za kratkoročno vzdržljivost.', 
                    'Vzdržljivost v moči',
                    4,
                    45,
                    40,
                    50,
                    10,
                    'KONCENTRIČNO/EKSCENTRIČNO/IZOMETRIČNO',
                    'TEKOČE');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions, 
                    burden_percentage_of_MVC, 
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (25, 
                    'Intenzivna metoda (vzdržljivost v moči)', 
                    'Intenzivna metoda cilja na vzdržljivost pri zmerno visoki obremenitvi (50–60% maks. moči) s 20–30 ponovitvami, ki združujejo koncentrične, ekscentrične in izometrične faze (npr. počasi spuščanje uteži, zadrževanje, eksplozivni dvig). Kratek počitek med serijami (10–60 s) ustvarja zmerno zakisljenost, ki izziva adaptacijo na metabolični stres, vendar ne uničuje mitohondrijev tako ekstremno kot ekstenzivna metoda. Kljub temu zavira aerobne poti zaradi pomanjkanja kisika, kar prisili mišice na učinkovitejše izkoriščanje anaerobnih virov. Za razliko od ekstenzivne metode, ki poudarja število ponovitev, intenzivna bolj razvija močno vzdržljivost ob ohranjanju delne mišične strukture.', 
                    'Vzdržljivost v moči',
                    4,
                    25,
                    55,
                    30,
                    10,
                    'KONCENTRIČNO/EKSCENTRIČNO/IZOMETRIČNO',
                    'TEKOČE');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions, 
                    burden_percentage_of_MVC, 
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (25, 
                    'Standard metoda 1 (hipertrofija)', 
                    'Standard metoda 1 cilja na povečanje mišične mase z optimizacijo mehanske napetosti in metaboličnega stresa. Uporabljajo se obremenitve 80% maks. moči (MVC) z 8–12 ponovitvami na serijo, kjer se izvajajo tekoče koncentrične kontrakcije (npr. dviganje uteži s kontroliranim spuščanjem). Kratek počitek (1–2 min) med serijami ohranja delno zakisljenost, kar spodbuja sintezo beljakovin in povečuje sarkoplazmatsko voluminoznost (povečanje mišičnega volumna). Za razliko od maksimalne moči (nizek obseg, dolg počitek) ali vzdržljivosti (visok obseg), hipertrofija združuje zmerno intenzivnost s kratkim počitkom za stimulacijo miofibril in sarkoplazme.', 
                    'Absolutna moč/vzdržljivost v moči',
                    4,
                    10,
                    80,
                    120,
                    10,
                    'KONCENTRIČNO',
                    'TEKOČE');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions, 
                    burden_percentage_of_MVC, 
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (25, 
                    'Bodybuilding ekstenzivna metoda (hipertrofija)', 
                    'Ekstenzivna bodybuilding metoda cilja na sarkoplazmatsko hipertrofijo z visokim številom ponovitev (15–18) in zmerno obremenitvijo (60–70% maks. moči). Tekoče koncentrično izvajanje (npr. hitri dvigi uteži s kontroliranim spustom) ustvarja dolgotrajno mišično napetost in metabolični stres, kar spodbuja akumulacijo tekočine in beljakovinskih struktur v sarkoplazmi. Daljši počitek (60–120 s) med serijami omogoča delno obnovo energije (ATP-CP), vendar ohranja zakisljenost, ki stimulira rast preko mehanskih in kemijskih signalov. Za razliko od standardne hipertrofije (8–12 ponovitev), ki poudarja miofibrilno rast, ekstenzivna metoda povečuje celični volumen in kapilarno gostoto. ', 
                    'Absolutna moč/vzdržljivost v moči',
                    4,
                    16,
                    65,
                    120,
                    12,
                    'KONCENTRIČNO',
                    'TEKOČE');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions, 
                    burden_percentage_of_MVC, 
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (25, 
                    'Bodybuilding intenzivna metoda (hipertrofija)', 
                    'Intenzivna bodybuilding metoda cilja na maksimalno mehansko napetost z nizkimi ponovitvami (5–8) in visoko obremenitvijo (85–95% maks. moči), kar spodbuja miofibrilno hipertrofijo (povečanje kontraktilnih beljakovin). Tekoče koncentrično izvajanje (npr. eksplozivni dvigi uteži s kontroliranim spustom) aktivira visokopragovne motorične enote, ki rekrutirajo hitra mišična vlakna. Dolg počitek (180 s) med serijami omogoča popolno obnovo ATP-CP sistemov, kar zagotavlja maksimalno moč vsake serije brez metaboličnega stresa. Za razliko od ekstenzivne metode, ki poudarja voluminoznost, intenzivna metoda gradi gostoto in silo mišic z minimalnim povečanjem sarkoplazme.', 
                    'Absolutna moč/vzdržljivost v moči',
                    4,
                    6,
                    85,
                    180,
                    12,
                    'KONCENTRIČNO',
                    'TEKOČE');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions, 
                    burden_percentage_of_MVC, 
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (25, 
                    'Metoda kvazimaksimalnih kontrakcij (maksimalna moč)', 
                    'Ta metoda cilja na izboljšanje nevralne učinkovitosti in maksimalne sile z uporabo skoraj največjih obremenitev (90% maks. moči) in eksplozivnih koncentričnih kontrakcij. Izvaja se s 3–6 ponovitvami na serijo, kjer se poudari hitrost dviga kljub visoki obremenitvi (npr. eksplozivni počepi s 90% 1RM), kar aktivira visokopragovne motorične enote in izboljša rekrutiranje hitrih mišičnih vlaken. Dolg počitek (5 min) med serijami zagotavlja popolno obnovo ATP-CP sistemov, kar omogoča vsaki seriji maksimalen izhod brez kopičenja utrujenosti. Za razliko od hipertrofijskih metod, ki poudarjajo metabolični stres, ta pristop optimizira nevralno adaptacijo (večja sinhronizacija motoričnih enot).', 
                    'Absolutna moč',
                    4,
                    4,
                    90,
                    300,
                    17,
                    'KONCENTRIČNO',
                    'EKSPLOZIVNO');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions, 
                    burden_percentage_of_MVC, 
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (25, 
                    'Metoda makismalnih koncentričnih kontrakcij (maksimalna moč)', 
                    'Ta metoda cilja na razvoj absolutne mišične moči z dvigom največje možne obremenitve (100% maks. moči) v eni sami ponovitvi, kjer se izvaja eksplozivna koncentrična kontrakcija (npr. enkratni maksimalni počep ali potiskanje uteži). Dolg počitek (5 min) med serijami omogoča popolno obnovo ATP-CP sistema, kar zagotavlja, da vsak poskus doseže nespremenjeno intenzivnost brez metaboličnega stresa. Metoda optimizira nevralno učinkovitost (rekrutiranje hitrih motoričnih enot, intra-mišično koordinacijo) in preizkuša anatomske limite moči. Za razliko od metod s sub-maksimalnimi obremenitvami, ki poudarjajo hipertrofijo ali vzdržljivost, ta pristop meri in razvija najvišjo trenutno moč.', 
                    'Absolutna moč',
                    4,
                    1,
                    100,
                    300,
                    15,
                    'KONCENTRIČNO',
                    'EKSPLOZIVNO');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions, 
                    burden_percentage_of_MVC,
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (25, 
                    'Metoda makismalnih izometričnih kontrakcij (maksimalna moč)', 
                    'Ta metoda cilja na razvoj statične moči in nevralne učinkovitosti z maksimalnim izometričnim naprezanjem (100% MVC) v trajanju 4–6 sekund, izvedenim eksplozivno (npr. potisk proti nepremični pregradi ali držanje uteži v fiksni poziciji). Dve ponovitvi na serijo zagotavljata intenzivno aktivacijo hitrih motoričnih enot brez utrujanja, medtem ko 5-minutni počitek med serijami omogoča popolno obnovo ATP-CP sistema. Za razliko od dinamičnih metod, ki poudarjajo gibanje, izometrija gradi specifično moč v določenem kotu sklepa ter povečuje togost sklepov in kit.', 
                    'Absolutna moč',
                    4,
                    2,
                    100,
                    300,
                    16,
                    'IZOMETRIČNO',
                    'EKSPLOZIVNO');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions, 
                    burden_percentage_of_MVC, 
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (25, 
                    'Metoda makismalnih ekscentričnih kontrakcij', 
                    'Ta metoda cilja na razvoj ekscentrične moči – sposobnosti upora proti nadkritičnim obremenitvam (130–150% maks. moči) med spuščanjem uteži. Izvaja se s eksplozivnim nadzorom ekscentrične faze (4–6 s), kjer se mišica aktivno upira prekomerni obremenitvi (npr. spuščanje s 150% 1RM v počepu s pomočjo spotterjev), medtem ko koncentrično fazo izvajajo pomagalci. Pet ponovitev na serijo z 5-minutnim počitkom med njimi zagotavlja popolno obnovo energije, kar omogoča vsaki ponovitvi maksimalno intenzivnost. Metoda izboljšuje mišično-tendensko togost, strukturno adaptacijo vlaken in aktivacijo visokopragovnih motoričnih enot. Za razliko od koncentričnih metod, ki poudarjajo dvig, ekscentrična faza generira večjo silo in preprečuje poškodbe.', 
                    'Absolutna moč',
                    4,
                    5,
                    130,
                    300,
                    17,
                    'EKSCENTRIČNO',
                    'EKSPLOZIVNO');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions, 
                    burden_percentage_of_MVC, 
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (25, 
                    'Metoda makismalnih ekscentrično-koncentričnih kontrakcij', 
                    'MTa metoda združuje ekscentrično (spuščanje) in koncentrično (dviganje) fazo pri obremenitvi 70–90% maks. moči, s poudarkom na eksplozivnosti obeh faz. Izvaja se s 6–8 ponovitvami na serijo, kjer se utež počasi spušča (4–6 s) za aktivacijo visokopragovnih motoričnih enot, nato pa eksplozivno dvigne (npr. power cleans ali skoki iz počepa). Petminutni počitek med serijami omogoča popolno obnovo ATP-CP sistemov, kar ohranja kakovost vsake ponovitve. Metoda razvija integrativno moč – sposobnost hitrega prehajanja med fazami – ter izboljša elastično shranjevanje energije v mišičnih tendinah. Za razliko od izoliranih faznih metod (npr. čisti ekscentrični trening) ta pristop simulira naravne športne vzorce (npr. odboji, skoki), kjer sta upočasnjevanje in pospeševanje ključna.', 
                    'Absolutna moč',
                    4,
                    7,
                    80,
                    300,
                    19,
                    'EKSCENTRIČNO-KONCENTRIČNO',
                    'EKSPLOZIVNO');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions, 
                    burden_percentage_of_MVC, 
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (25, 
                    'Metoda razvoja eksplozivne moči', 
                    'Ta metoda cilja na maksimiranje hitrosti razvoja sile (RFD) z aktivacijo mišičnih vlaken v čim krajšem času. Izvaja se z nizkimi obremenitvami (30–60% maks. moči) in eksplozivnimi koncentričnimi kontrakcijami, kjer izhodiščni položaj (npr. dno počepa, visoki blok) minimizira začetno aktivacijo aktina-miozinskih mostičkov, kar prisili telo k visoki aktivaciji motoričnih enot (zavarujemo začetni položaj npr. s skrinjo - dvojni akcijski potencial in sinhronizacija motoričnih enot z uporabno rekurentne inhibicije na počasna mišična vlakna agonista). Pet ponovitev na serijo z 5-minutnim počitkom med njimi zagotavlja, da vsak poskus doseže maksimalno hitrost brez utrujenosti. Škripci niso priporočeni za vadbo eksplozivne moči, medtem ko so elastike eno od najboljših razvojnih sredstev.', 
                    'Eksplozivna moč',
                    4,
                    5,
                    40,
                    300,
                    20,
                    'KONCENTRIČNO',
                    'EKSPLOZIVNO');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions, 
                    burden_percentage_of_MVC, 
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (25, 
                    'Poskoki', 
                    'Poskoki ciljajo na izboljšanje reaktivne moči skozi eksplozivno izkoriščanje elastične energije v mišičnih tetivah. Izvajajo se z ekscentrično-koncentričnimi cikli (npr. globinski skoki, skoki čez oviro), kjer se telo hitro spusti (ekscentrična faza) in takoj odbije (koncentrična faza) brez dotika pet (poudarek na predelu prstov). 6–12 ponovitev na serijo z 5-minutnim počitkom omogoča maksimalno aktivacijo hitrih motoričnih enot in obnovo ATP-CP sistema. Za razliko od silovitih metod z utežmi, pliometrija optimizira hitrost prenosa sile skozi kratke stike s tlemi (<0,2 s), kar izboljša "spominsko" lastnost mišic (stretch-shortening cycle).', 
                    'Reaktivna moč',
                    3,
                    8,
                    0,
                    300,
                    20,
                    'EKSCENTRIČNO-KONCENTRIČNO',
                    'EKSPLOZIVNO');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions, 
                    burden_percentage_of_MVC, 
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (25, 
                    'Skoki', 
                    'Skoki razvijajo reaktivno moč skozi eksplozivno izkoriščanje elastične energije, shranjene v mišičnih tetivah med hitrim ekscentrično-koncentričnim ciklom. Izvajajo se s 6–10 ponovitvami na serijo (npr. skoki čez oviro), kjer se telo hitro spusti (ekscentrična faza) in takoj odbije (koncentrična faza) brez dotika pet – poudarek na predelu prstov ohranja napetost v Ahilovi tetivi. 5 minutni počitek med serijami zagotavlja popolno obnovo ATP-CP sistema, kar omogoča maksimalno intenzivnost vsakega poskusa. Za razliko od uteženih metod, ki poudarjajo silo, pliometrija optimizira hitrost prenosa energije skozi kratke stike s tlemi (<0,2 s), kar izboljša "spominsko" lastnost mišic (stretch-shortening cycle).', 
                    'Reaktivna moč',
                    3,
                    8,
                    0,
                    300,
                    20,
                    'EKSCENTRIČNO-KONCENTRIČNO',
                    'EKSPLOZIVNO');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions, 
                    burden_percentage_of_MVC, 
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (25, 
                    'Globinski skoki', 
                    'Globinski skoki ciljajo na maksimiranje elastične energije skozi intenzivno ekscentrično-koncentrično obremenitev. Izvajajo se s spustom z višine (npr. 50–80 cm škatla), kjer telo absorbira udarec (ekscentrična faza) in takoj odskoči navpično ali v daljavo (koncentrična faza) brez dotika pet – poudarek na predelu prstov ohranja napetost v tetivah. Šest ponovitev na serijo z 5-minutnim počitkom med njimi zagotavlja popolno obnovo ATP-CP sistema, kar omogoča vsakemu skoku maksimalno eksplozivnost. Za razliko od osnovnih skokov globinska varianta povečuje ekscentrično obremenitev, kar izboljša sposobnost hitre pretvorbe kinetične energije v elastično in nazaj.', 
                    'Reaktivna moč',
                    3,
                    6,
                    0,
                    300,
                    20,
                    'EKSCENTRIČNO-KONCENTRIČNO',
                    'EKSPLOZIVNO');

--GIBLJIVOST
INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions, 
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (22, 
                    'klasična statična metoda', 
                    'Statično raztezanje je osnovna tehnika za izboljšanje fleksibilnosti in obsega gibanja. Izvaja se s pasivnim vzdrževanjem raztegnjene mišice v skrajnem, a nebolnem položaju 20–60 sekund. Metoda zmanjšuje mišično napetost in povečuje prožnost sklepov, vendar jo zaradi možnega zmanjšanja mišične aktivnosti priporočamo po treningu ali med regeneracijo. Med ponovitvami ni potreben počitek, če pa se izvaja v serijah (npr. 3x30 s), je 15–30 s pavze med njimi dovolj. Učinkovita je za dolgoročno preprečevanje poškodb, ne pa za neposredno pripravo na hitrostne vaje.', 
                    'Pasivna gibljivost',
                    3,
                    1,
                    30,
                    5,
                    '/',
                    'STATIČNO');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions, 
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (22, 
                    'Metoda gama relaksacije', 
                    'Gama relaksacija je metoda gibljivosti, ki postopno povečuje amplitudo raztega znotraj vsake ponovitve. Izvaja se v treh fazah: rahel (za ogrevanje), nadaljnji (zmerna napetost) in drastičen razteg (skrajni obseg), pri čemer vsako stopnjo vzdržujete 10–15 sekund. Poveča neuromišično kontrolo, omogoča telu, da se varno prilagaja na večji obseg gibanja, in zmanjšuje tveganje za prenapetost. Primerna je tako pred treningom (manj ogroža moč) kot med regeneracijo. Med ponovitvami ni potreben počitek, če pa se izvaja v serijah (npr. 3x30 s), je 15–30 s pavze med njimi dovolj.', 
                    'Pasivna gibljivost',
                    3,
                    1,
                    30,
                    5,
                    '/',
                    'STATIČNO');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions, 
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (22, 
                    'PNF metode', 
                    'PNF je napredna metoda gibljivosti, ki izkorišča refleksne živčne odzive za globlje raztege. Postopek: partner pasivno raztegne mišico (npr. hamstring) za 5 s, nato raztegnjenec maksimalno skrči isto mišico (agonista) proti uporu partnerja 7 s (sproži rekurentno inhibicijo – živci agonistov se zavrejo), nato partner pomaga doseči širši razteg in ga vzdrži 15 s. Alternativno, skrčite antagonista (npr. kvadriceps med raztezanjem hamstringov), kar sproži recipročno inhibicijo (zavira hamstringe). PNF poveča obseg gibanja hitreje od klasičnih metod, saj zmanjša mišični odpor skozi živčno zaviranje. Primeren za rehabilitacijo in atlete.
Počitek je 30–60 s med serijami. Za razliko od statičnega raztezanja ohranja ali poveča mišično aktivnost.', 
                    'Pasivna gibljivost',
                    3,
                    1,
                    60,
                    6,
                    '/',
                    'STATIČNO');

--HITROST
INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions,
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (23, 
                    'Metode supramaksimalne hitrosti', 
                    'Supramaksimalni trening presega običajne hitrostne meje z uporabo zunanje pomoči, ki atletu omogoči hitrosti, ki jih sam ne more doseči. Metode vključujejo tek navzdol po klančini (5–7% naklon), kjer gravitacija poveča hitrost, ali asistirane sprinte z elastičnimi trakovi/motorizirano stezo, kjer zunanja sila potisne tekača čez njegovo maksimum. Cilj je nevralna adaptacija: telo se nauči hitrejšega mišičnega odziva in koordinacije pri ekstremnih hitrostih. Počitek med ponovitvami je dolg (3–5 minut), da se obnovi energija (ATP-PC sistem), med serijami pa 8–10 minut.', 
                    'Maksimalna hitrost',
                    3,
                    4,
                    420,
                    45,
                    'EKSPLOZIVNO',
                    'EKSCENTRIČNO-KONCENTRIČNO');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions,
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (23, 
                    'Metode razvoja odriva koraka', 
                    'Razvoj odriva koraka se osredotoča na povečanje eksplozivne sile med stikom nogo s tlemi, kar je ključno za pospeševanje in dolžino koraka. Uporabljajo se vaje, kot so sprinti z uporom (vlečenje sani, padobrani) ali mnogoskoki, kjer atlet poudari močan odriv s prstom in ritmično koordinacijo rok. Te metode aktivirajo zadnjico, kvadricepse in litne mišice, ter izboljšajo t. i. "trojno ekstenzijo" (gleženj-koleno-kolk), s čimer se moč prenaša v gibanje. Počitek med ponovitvami (2–4 min) omogoči obnovo energije, medtem ko se od supramaksimalnega treninga razlikuje po poudarku na moči, ne hitrosti. Učinkovito za sprinterje in športe s hitrimi izhodi.', 
                    'Maksimalna hitrost',
                    4,
                    5,
                    420,
                    75,
                    'EKSPLOZIVNO',
                    'EKSCENTRIČNO-KONCENTRIČNO');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions,
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (23, 
                    'Metode razvoja frekvence koraka', 
                    'Razvoj frekvence koraka cilja na povečanje števila korakov na sekundo z optimizacijo ritmične hitrosti nog. Uporabljajo se vaje, kot so hitri vzorci na hitrostni lestvi (npr. "icky shuffle"), metronomski sprinti (tek v ritem 300+ BPM) ali A-skips, kjer se poudari hitro izmenjevanje nog z minimalnim stikom s tlemi. Te metode izboljšajo neuromišično koordinacijo, zmanjšajo čas reakcije mišičnih vlaknen in spodbujajo ekonomičnejše gibe. Počitek med ponovitvami (1–2 min) zagotavlja, da vsak poskus ohranja maksimalno hitrost, medtem ko se od metod odriva razlikuje po poudarku na ritmu, ne moči.', 
                    'Maksimalna hitrost',
                    4,
                    8,
                    240,
                    50,
                    'EKSPLOZIVNO',
                    'EKSCENTRIČNO-KONCENTRIČNO');

--KOORDINACIJA
INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions,
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (21, 
                    'Metode razvoja enostavnega rekacijskega časa', 
                    'Razvoj reakcijskega časa cilja na hitrost odziva na zunanji dražljaj z izboljšanjem koordinacije med živci in mišicami. Uporabljajo se vaje, kot so sprintni štarti na zvok (npr. pisk), lovljenje žog s kratkim opozorilom ali spremljanje svetlobnih signalov, ki zahtevajo takojšen premik. Te metode trenirajo neuromišično povezanost, skrajšajo čas med zaznavo dražljaja in začetkom gibanja ter izboljšajo natančnost odziva. Počitek med ponovitvami (1–2 min) omogoča osvežitev pozornosti. Za razliko od metod, ki razvijajo moč ali hitrost, ta pristop poudarja kakovost nevralne komunikacije.', 
                    'Reakcijski čas',
                    4,
                    7,
                    120,
                    8,
                    'EKSPLOZIVNO',
                    'KONCNTRIČNO');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions,
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (21, 
                    'Metode razvoja kompleksnega rekacijskega časa', 
                    'Razvoj kompleksnega reakcijskega časa cilja na hitro odločanje v dinamičnih situacijah, kjer je treba obdelati več dražljajev hkrati (npr. nasprotnikovo gibanje, žoga, okoljske spremembe). Uporabljajo se športno specifične simulacije: interaktivni trening z več možnimi odzivi (npr. odbojkaški bloki z izbiro smeri), reaktivne igre z žogo pod pritiskom ali vaje z naključnimi svetlobnimi signali. Te metode izboljšajo prostorsko zavest, kognitivno hitrost in prilagodljivost, hkrati pa trenirajo sinhronizacijo med zaznavo, odločitvijo in izvedbo. Počitek (1–3 min) med ponovitvami omogoča resetiranje pozornosti. Za razliko od enostavnih reakcij, ki ciljajo na mehanski odziv, kompleksne metode poudarjajo strategično adaptacijo.', 
                    'Reakcijski čas',
                    4,
                    7,
                    120,
                    10,
                    'EKSPLOZIVNO',
                    '/');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions,
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (21, 
                    'Metode razvoja koordinacije teka', 
                    'Razvoj koordinacije teka cilja na sinhronizacijo gibalnih vzorcev za učinkovitejše in ekonomičnejše premike. Uporabljajo se vaje, kot so tekaški ABC (visoka kolena, dotikanje pet, A-skipi), tek po oznakah (npr. postavljenim čevljem) ali spremembe smeri med tekom (npr. cik-cak tek med stožci). Te metode izboljšajo ritmično izmenjevanje nog, ravnotežje in prostorsko zavest, hkrati zmanjšujejo energijsko potratnost z optimizacijo tehnike. Počitek med ponovitvami (30–90 s) omogoča osredotočenost na kakovost gibanja. Za razliko od hitrostnega treninga, ki poudarja maksimalno intenzivnost, koordinacija teka temelji na natančnosti in fluidnosti.', 
                    'Tehnika teka',
                    3,
                    3,
                    180,
                    12,
                    'EKSPLOZIVNO',
                    'EKSCENTRIČNO-KONCENTRIČNO');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    sets, 
                    repetitions,
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (21, 
                    'Metode razvoja ravnotežja', 
                    'Razvoj ravnotežja cilja na vadbo stabilnosti v statičnih in dinamičnih situacijah ter izboljšanje telesne kontrole. Uporabljajo se vaje na negotovih podlagah (npr. bosu žoga, enonožno stojanje na balančni deski), enonožni skoki z izmenjavo smeri ali spremembe položaja med tekom (npr. tek po kamenju). Te metode aktivirajo proprioceptivne receptorje v mišicah in sklepih, krepijo osrednje jedro ter izboljšajo prilagajanje na nenadne spremembe. Počitek med ponovitvami (30–60 s) omogoča osvežitev fokusa, saj utrujenost poslabša koordinacijo. Za razliko od drugih koordinacijskih metod, ki poudarjajo hitrost ali ritem, ravnotežje temelji na precizni kontroli položaja telesa.', 
                    'Ravnotežje',
                    5,
                    1,
                    60,
                    8,
                    '/',
                    'STATIČNO');
--Perciznost je bolj tehnična in jo bodo dodajali trenerji

--VZDRŽLJIVOST
INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group,
                    VO2max,
                    HRpercentage,
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (24, 
                    'Splošna aerobna sposobnost', 
                    'Razvoj splošne aerobne sposobnosti cilja na vzdržljivost pri dolgotrajni nizki intenzivnosti z optimizacijo porabe kisika in metabolizma maščob. Uporabljajo se dolgotrajne aktivnosti (npr. tek, kolesarjenje) pri 70–80% maksimalnega srčnega utripa, ki vzdržujejo stabilno obremenitev 45–120 minut. Te metode povečujejo gostoto kapilar in mitohondrijev, izboljšajo učinkovitost srčno-žilnega sistema ter spodbujajo uporabo maščob kot energenta. Počitek med treningi je kratek (24–48 ur), saj nizka intenzivnost manj obremenjuje mišice. Za razliko od visokointenzivnega aerobnega treninga, ki cilja na mejno vzdržljivost, nizka aerobna moč gradi metabolično bazo za nadaljnje obremenitve.', 
                    'Aerobna vzdržljivost',
                    70,
                    80,
                    240,
                    60,
                    '/',
                    '/');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    VO2max,
                    HRpercentage,
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (24, 
                    'Nizka aerobna moč', 
                    'Razvoj nizke aerobne moči cilja na izboljšanje sposobnosti vzdrževanja visoke intenzivnosti blizu anaerobnega praga, kjer telo učinkovito upravlja z laktatom. Uporabljajo se metode kot so intervalni trening pri 80–90% maks. srčnega utripa (npr. 4x8-minutni tek s 2-minutnim počitkom) ali MLLS (maksimalni laktatni stabilni nivo), kjer se vzdržuje hitrost, pri kateri laktat ne kopiči. Te metode povečujejo gostoto mitohondrijev, kapilarnost in učinkovitost laktatne clearance, kar omogoča daljše vzdrževanje visoke moči. Počitek med intervali je kratek (1:0,5 razmerje dela in počitka), da se ohrani metabolični stres. Za razliko od nizke aerobne moči, ki gradi bazo, visoka aerobna moč dviguje anaerobni prag.', 
                    'Aerobna vzdržljivost',
                    80,
                    85,
                    240,
                    60,
                    '/',
                    '/');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    VO2max,
                    HRpercentage,
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (24, 
                    'Visoka aerobna moč', 
                    'Visoka aerobna moč cilja na vzdrževanje intenzivnosti blizu anaerobnega praga (80–90% VO₂ max), kjer telo maksimizira aerobno presnovo, vendar se postopno preusmerja v anaerobne poti. Izvaja se z intervalnim treningom (npr. 4x8-minutni tek s 2-minutnim počitkom), ki spodbuja mitohondrijsko gostoto in kapilarno mrežo, ter izboljšuje učinkovitost transporta kisika. Kljub prevladi aerobnih procesov se laktat akumulira do 10–12 mmol/l, kar povzroči metabolično acidozo, ki stimulira adaptacijo mišičnih vlaken tipa II na kislinsko okolje. Centralni mehanizmi (srčni utrip, pljučna kapaciteta) in periferni (mišična uporaba kisika) so polno aktivirani, kar omogoča vzdrževanje hitrosti blizu maksimuma. Za razliko od nizke aerobne moči, ki gradi bazo, visoka aerobna moč dviguje anaerobni prag in izboljšuje toleranco na utrujenost.', 
                    'Aerobna vzdržljivost',
                    95,
                    95,
                    240,
                    60,
                    '/',
                    '/');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    VO2max,
                    HRpercentage,
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (24, 
                    'Anaerobna laktatna kapaciteta', 
                    'Razvoj anaerobne laktatne kapacitete cilja na prilagoditev telesa na visoko koncentracijo laktata z večkratno prekomerno obremenitvijo sistema. Uporabljajo se kratki, intenzivni intervali (npr. 30–60 s) pri 95–100% maks. moči, sledenih s kratkim počitkom (1:0,5–1 razmerje dela in počitka), kar povzroči kopičenje laktata (npr. 10x400 m sprintov s 1-minutnim počitkom). Te metode spodbujajo encimsko adaptacijo (npr. laktat dehidrogenaza) in učinkovit pretok laktata iz mišic v kri, kar omogoča daljše vzdrževanje maksimalne moči. Za razliko od aerobnih metod, ki optimizirajo porabo kisika, anaerobna kapaciteta temelji na toleranci in recikliranju laktata.', 
                    'Anaerobna vzdržljivost',
                    120,
                    100,
                    240,
                    50,
                    '/',
                    '/');

INSERT INTO methods (motor_ability_id, 
                    method_name, 
                    description, 
                    method_group, 
                    VO2max,
                    HRpercentage,
                    rest_seconds, 
                    duration_min, 
                    contraction_type, tempo) 
                    VALUES (24, 
                    'Anaerobna laktatna moč', 
                    'Razvoj anaerobne laktatne moči cilja na maksimalen izhod sistema pri ekstremnih koncentracijah laktata, kjer telo ohranja moč kljub kislinskemu stresu. Uporabljajo se posamezni maksimalni napori (npr. 2–3x400 m sprintov) s dolgim počitkom (8–18 min), ki omogoči skoraj popolno obnovo. Te metode stimulirajo encimatsko aktivnost (npr. laktat dehidrogenaza) in izboljšajo sposobnost mišic za delovanje v kislinskih pogojih. Za razliko od laktatne kapacitete, ki gradi toleranco s ponavljanjem, laktatna moč poudarja kakovost posameznega maksimalnega napora.', 
                    'Anaerobna vzdržljivost',
                    140,
                    100,
                    240,
                    50,
                    '/',
                    '/');
--Alaktatni sta obistvu hitrost (kapaciteta=frekvenca, moč=odriv)


--VAJE--
INSERT INTO exercises (method_id, 
                    exercise, 
                    description, 
                    test) VALUES (
                    60,
                    'Globinski skok iz skrinje',
                    'Globinski skoki s progresivno višino skrinje razvijajo reaktivno moč s tem, da športnik stopi z višine (npr. 30–60 cm) in pristane na sprednjem delu stopala (prsti, predel pod prstmi), kar ohranja napetost v Ahilovi tetivi. Takoj po dotiku s tlemi sledi eksploziven vertikalni skok, pri čemer je ključna minimalna časovna zakasnitev (<0,2 s) med pristanekom in odbojem. Višina skrinje se povečuje dokler odboj ni nižji od prejšnjega – to označuje mejno sposobnost shranjevanja elastične energije. Metoda izboljša hitrost prenosa sile (RFD), togost tetiv in sposobnost hitrega prehajanja med ekscentrično-koncentričnimi fazami.',
                    false,
                    )

INSERT INTO exercises (method_id, 
                    exercise, 
                    description, 
                    test) VALUES (
                    61,
                    'Razteg glavnih mišičnih skupin',
                    'Razteganje cilja na izolacijo posameznih mišic z minimalno aktivacijo drugih skupin. Na primer, sedeči predklon (namesto stoječega) zmanjša gama aktivacijo zadnjice in hrbteničnih mišic, kar omogoča pasivno raztezanje hamstringov brez kompenzacije. Gib se izvaja počasi do rahlega raztega (brez bolečine), nato se vrnitev iz položaja izvede brez uporabe raztegnjene mišice (npr. z rokami odrinemo od telesa). Vsaka serija progresivno poveča obseg gibanja (2–3x30 s), kar spodbuja adaptacijo veziv in mišičnih vlaken. Ključno je izogibanje refleksnemu krčenju (preko bolečine) in doslednost za dolgoročno prožnost.',
                    false,
                    )

INSERT INTO exercises (method_id, 
                    exercise, 
                    description, 
                    test) VALUES (
                    61,
                    'Razteg vseh mišičnih skupin',
                    'Razteganje cilja na izolacijo posameznih mišic z minimalno aktivacijo drugih skupin. Na primer, sedeči predklon (namesto stoječega) zmanjša gama aktivacijo zadnjice in hrbteničnih mišic, kar omogoča pasivno raztezanje hamstringov brez kompenzacije. Gib se izvaja počasi do rahlega raztega (brez bolečine), nato se vrnitev iz položaja izvede brez uporabe raztegnjene mišice (npr. z rokami odrinemo od telesa). Vsaka serija progresivno poveča obseg gibanja (2–3x30 s), kar spodbuja adaptacijo veziv in mišičnih vlaken. Ključno je izogibanje refleksnemu krčenju (preko bolečine) in doslednost za dolgoročno prožnost.',
                    false,
                    )

INSERT INTO exercises (method_id, 
                    exercise, 
                    description, 
                    test) VALUES (
                    62,
                    'Razteg glavnih mišičnih skupin',
                    'Gama relaksacija raztega mišično skupino s postopnim povečevanjem amplitude znotraj ene ponovitve: faza 1 – rahel razteg (10 s), faza 2 – zmerno poglobitev (10 s), faza 3 – maksimalen razteg brez bolečine (10 s). Pri sedečem raztegu hamstringov npr. izogibamo se pomožnim mišicam (zadnjica, hrbtenica). Vrnitev iz raztega poteka pasivno (z rokami se odrinemo iz položaja), brez uporabe raztegnjene mišice. Vsaka ponovitev progresivno poveča obseg gibanja, vendar brez refleksnega krčenja zaradi prekomernega napenjanja. Učinkovito izboljša neuromišično kontrolo in elastičnost veziv. ',
                    false,
                    )

INSERT INTO exercises (method_id, 
                    exercise, 
                    description, 
                    test) VALUES (
                    62,
                    'Razteg vseh mišičnih skupin',
                    'Gama relaksacija raztega mišično skupino s postopnim povečevanjem amplitude znotraj ene ponovitve: faza 1 – rahel razteg (10 s), faza 2 – zmerno poglobitev (10 s), faza 3 – maksimalen razteg brez bolečine (10 s). Pri sedečem raztegu hamstringov npr. izogibamo se pomožnim mišicam (zadnjica, hrbtenica). Vrnitev iz raztega poteka pasivno (z rokami se odrinemo iz položaja), brez uporabe raztegnjene mišice. Vsaka ponovitev progresivno poveča obseg gibanja, vendar brez refleksnega krčenja zaradi prekomernega napenjanja. Učinkovito izboljša neuromišično kontrolo in elastičnost veziv. ',
                    false,
                    )


--VAJE
-- Standard metoda 1 (hipertrofija) - Method ID 49
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Počep', 'Začetni položaj: Stoja z nogami v širini ramen, stopala rahlo obrnjena navzven. Palico naložimo na ramena, hrbet je raven. Izvedba: Iz vzravnanega položaja počasi (2s) spuščamo zadnjico nazaj in navzdol, dokler stegna niso vzporedna s tlemi ali nižje. Kolena naj potujejo v smeri stopal. Nato se hitro (1s) dvignemo v začetni položaj z aktivacijo stegenskih in zadnjičnih mišic. Priporočila: Ohranjajte hrbet raven in pogled usmerjen naprej. Pogoste napake: Dvigovanje pet, krivljenje hrbta, kolena se pomikajo navznoter. Če se pri vaji dvigujejo pete od tal, povišamo podlago pod peto (mora biti stabilna).', 1, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Potisk iz prsi', 'Začetni položaj: Ležimo na ravni klopi, stopala na tleh, lopatice in zadnjica se dotikajo klopi. Palico držimo z nadprijemom v širini ramen. Izvedba: Iz položaja, kjer je palica nad rameni s popolnoma iztegnjenimi rokami, počasi (2s) spuščamo palico do dotika s prsnim košem. Nato hitro (1s) potisnemo palico nazaj v začetni položaj. Priporočila: Ohranjajte stabilnost trupa in pet točk opore na klopi. Pogoste napake: Dvigovanje zadnjice od klopi, preširok prijem, pretirano ločevanje komolcev od telesa.', 1, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'horizontalni potisk iz prsi', 'Dvig bremena iz zgornjega dela prsnega koša do iztega rok nad glavo. Olimpijsko palico za dviganje uteži primemo v širini ramen. Stabiliziramo mišice trebušnega steznika. Palico izpred sebe dvignemo nad glavo. Komolci tvorijo kot 45 stopinj z našim trupom. 2s breme spuščamo (ekscentrična faza) in 1s dvigamo (koncentrična faza). Pogoste napake: ukrivljenje trupa, prenizko spuščanje bremena (pod prsni koš). Vajo lahko izvajamo tudi z ročkami.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Priteg rok', 'Začetni položaj: Stojimo v predklonu (hrbet vzporeden s tlemi), noge rahlo pokrčene, roke z utežjo popolnoma iztegnjene. Izvedba: Iz začetnega položaja (1s) vlečemo utež proti trebuhu (popku), pri čemer komolce vodimo čim višje ob telesu. Nato počasi (2s) spustimo utež nazaj v začetni položaj. Priporočila: Vzdržujte stabilen položaj hrbta in aktivirajte mišice med lopaticami. Pogoste napake: Nihanje s telesom, premajhna amplituda giba, pretirano nagibanje trupa.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Mrtvi dvig', 'Obremenitev od predklona do stoje. Stoja v širini bokov, stopala obrnjena naprej. Olimpijsko palico za dviganje uteži primemo v širini ramen, roke se na zunanji strani dotikajo kolen. Trup je raven (trebušni steznik napet). 2s breme spuščamo (ekscentrična faza) in 1s dvigamo (koncentrična faza). med ponovitvami bremena ne spuščamo na tla. Pogoste napake: krivljenje hrbta (nevarnost za poškodbe), spuščanje bremena na tla med ponovitvami.', 1, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Izteg kolena', 'Začetni položaj: Sedimo na trenažerju za izteg kolena, hrbet naslonjen, koleno poravnano z osjo vrtenja. Izvedba: Iz položaja pokrčenih kolen počasi (1s) iztegnemo noge do popolne ekstenzije v kolenu. Nato počasi (2s) vrnemo nazaj v začetni položaj. Priporočila: Izvajajte gib v polni amplitudi, brez zamaha. Pogoste napake: Nepopolna ekstenzija, pretirano zanihavanje s trupom, prehiter tempo gibanja.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Upogib kolena', 'Začetni položaj: Ležimo na trenažerju za upogib kolena, trebuh na opori, ahilova tetiva nad blazinico. Izvedba: Iz položaja iztegnjenih nog počasi (1s) upognemo kolena in pritegnemo pete proti zadnjici do največjega možnega upogiba. Nato počasi (2s) spustimo nazaj v začetni položaj. Priporočila: Ohranjajte stabilen položaj telesa in izoliran gib v kolenu. Pogoste napake: Dvigovanje medenice, izvajanje giba s pomočjo bokov, nepopolna iztegnitev.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Upogib komolca', 'Začetni položaj: Stojimo s pokrčenimi komolci in utežjo nad glavo ali za glavo. Izvedba: Iz začetnega položaja, kjer so komolci upognjeni za približno 90°, počasi (1s) iztegnemo roke nad glavo. Nato počasi (2s) spustimo utež nazaj v začetni položaj. Priporočila: Ohranjajte komolce blizu glave in aktivirajte triceps. Pogoste napake: Premikanje ramen, preširok položaj komolcev, premajhna amplituda giba.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Vodoravni primik rok', 'Začetni položaj: Ležimo na klopi, roke iztegnjene v stran, v rokah držimo uteži. Izvedba: Iz položaja maksimalno razprtih rok počasi (1s) dvigujemo roke v vodoravni ravnini, dokler se ne srečajo nad prsnim košem. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte rahlo pokrčene komolce skozi celoten gib. Pogoste napake: Popolna iztegnitev komolcev, pretirano spuščanje rok za telo.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Vodoravni odmik rok', 'Začetni položaj: ležimo na klopi s trupom naprej, roke z lažjimi utežmi visijo naravnost navzdol, dlani obrnjene ena proti drugi. Izvedba: Iz spuščenega položaja počasi (1s) odmikamo roke v stran do vodoravnega položaja, s ščetkanjem lopatice skupaj. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte rahlo upognjene komolce skozi celoten gib in fokus na zadnjih deltoidih. Pogoste napake: Dviganje rok nad višino ramen, uporaba prevelike teže, aktivacija trapeznih namesto ramenskih mišic. Ta vaja je poznana tudi kot "reverse pectorial fly" ali vzvratno razpiranje.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Notranja rotacija ramena', 'Začetni položaj: Stojimo bočno ob škripcu, komolec upognjen pod 90°, nadlaket ob telesu. Izvedba: Iz položaja, kjer je podlaket obrnjena navzven, počasi (1s) rotiramo podlaket proti sredini telesa. Nato počasi (2s) vrnemo v začetni položaj. Priporočila: Ohranjajte komolec tesno ob telesu in izvajajte izoliran gib v ramenu. Pogoste napake: Odmikanje komolca od telesa, rotacija trupa namesto izoliranega giba v ramenu.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Zunanja rotacija ramena', 'Začetni položaj: Stojimo bočno ob škripcu, komolec upognjen pod 90°, nadlaket ob telesu. Izvedba: Iz položaja, kjer je podlaket obrnjena proti telesu, počasi (1s) rotiramo podlaket navzven. Nato počasi (2s) vrnemo v začetni položaj. Priporočila: Ohranjajte komolec tesno ob telesu in izvajajte izoliran gib v ramenu. Pogoste napake: Odmikanje komolca od telesa, rotacija trupa namesto izoliranega giba v ramenu', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Upogib trupa', 'Začetni položaj: Ležimo na hrbtu s pokrčenimi koleni, stopala na tleh, roke prekrižane na prsih ali ob ušesih. Izvedba: Iz ležečega položaja počasi (1s) dvigujemo zgornji del trupa, tako da se lopatice odlepijo od podlage. Nato počasi (2s) spuščamo nazaj, ne da bi se popolnoma dotaknili tal. Priporočila: Ohranjajte stalno napetost v trebušnih mišicah in gibanje izvajajte nadzorovano. Pogoste napake: Vlečenje z rokami za glavo, dvigovanje bokov od tal. Vaja znana tudi kot "abdominal crunch".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Izteg trupa', 'Začetni položaj: Ležimo na trebuhu, roke iztegnjene pred telesom ali ob telesu. Izvedba: Iz ležečega položaja počasi (1s) dvigujemo zgornji del trupa od tal, pri čemer glava ostaja v podaljšku hrbtenice. Nato počasi (2s) spuščamo nazaj, brez popolnega sprostitve na tleh. Priporočila: Ne izvajajte pretirane ekstenzije in ohranjajte pogled usmerjen v tla. Pogoste napake: Pretirana ekstenzija, zaklon glave nazaj. Vaja znana tudi kot "superman" ali "hyperextension".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Odklon trupa', 'Začetni položaj: Stojimo vzravnano z nogami v širini ramen, ena roka ob telesu, druga drži utež ali je za glavo. Izvedba: Iz pokončnega položaja počasi (2s) nagnemo trup v stran proti roki, ki drži utež. Nato se počasi (1s) vrnemo v začetni položaj. Priporočila: Izvajajte odklon v čisti bočni ravnini, brez rotacije ali predklona. Pogoste napake: Nagibanje telesa naprej ali nazaj, dvig boka. Vaja znana tudi kot "side bend".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Zasuk trupa', 'Začetni položaj: Sedimo na tleh s pokrčenimi koleni, stopala na tleh ali dvignjena, trup nagnjen nazaj za približno 45°. Izvedba: Iz nevtralnega položaja počasi (1s) rotiramo trup v eno stran, nato počasi (2s) rotiramo nazaj in v drugo stran. Priporočila: Ohranjajte dvignjen prsni koš in aktiviran trebušni steznik. Pogoste napake: Rotiranje samo z rameni namesto s celim zgornjim delom trupa. Vaja znana tudi kot "Russian twist".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Izteg kolka', 'Začetni položaj: Ležimo z uporo na plečih (klop) pod utežjo, z nogami v širini bokov, kolke rahlo upognjene. Izvedba: Iz začetnega položaja počasi (1s) potiskamo boke naprej do popolne iztegnitve kolka, pri čemer stiskamo zadnjične mišice. Nato počasi (2s) vrnemo v začetni položaj. Priporočila: Gibanje izvajajte izključno v kolkih, brez pretirane ekstenzije hrbtenice. Pogoste napake: Zakrivljanje ledvenega dela hrbtenice, nezadostno stiskanje zadnjičnih mišic. Vaja znana tudi kot "hip thrust" ali "glute bridge".', 1, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Upogib kolka', 'Začetni položaj: Ležimo na hrbtu ali visimo na drogu, noge iztegnjene. Izvedba: Iz začetnega položaja počasi (1s) dvigujemo noge, pri čemer upogibamo kolke (kolena lahko ostanejo iztegnjena ali pokrčena). Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte stabilen ledveni del hrbtenice in aktivacijo trebušnih mišic. Pogoste napake: Dviganje ledvenega dela hrbta od podlage, nihanje z nogami. Vaja znana tudi kot "leg raise".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Vzpon na prste', 'ačetni položaj: Stojimo na robu stopnice ali dvignjene površine, tako da so pete v zraku, prstni del noge na podlagi. Izvedba: Iz položaja, kjer so pete spuščene pod nivo podlage (maksimalen razteg), počasi (1s) dvignemo pete čim višje s kontrakcijo mečnih mišic. Nato počasi (2s) spuščamo pete nazaj v začetni položaj. Priporočila: Izvajajte v polnem obsegu giba za maksimalen učinek. Pogoste napake: Premajhna amplituda giba, nagibanje telesa. Vaja znana tudi kot "calf raise".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Dorzalna fleksija stopala', 'Začetni položaj: Stojimo s hrbtom naslonjenim na steno, stopala približno korak stran od stene, noge rahlo pokrčene v kolenih. Teža je enakomerno porazdeljena po stopalih. Izvedba: Iz začetnega položaja počasi (1s) dvigujemo prste in sprednji del stopal od tal, pri čemer pete ostanejo trdno na tleh. V končnem položaju maksimalne dorzalne fleksije zadržimo 1-2 sekundi, nato počasi (2s) spustimo sprednji del stopal nazaj na tla (ne dotaknemo se tal). Priporočila: Za večji učinek poskusite zadržati končni položaj dlje časa (4-5 vdihov). Občutiti morate aktivacijo mišice tibialis anterior na sprednjem delu goleni. Pogoste napake: Premikanje bokov stran od stene, dvigovanje pet od tal, prenizka ali previsoka pozicija stopal od stene.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Zgibi v veso', 'Začetni položaj: Visimo na drogu z iztegnjenimi rokami, nadprijem v širini ramen ali širše. Izvedba: Iz popolnoma iztegnjenega položaja rok počasi (1s) potegnemo telo navzgor, dokler brada ne preseže droga. Nato počasi (2s) spuščamo telo nazaj v začetni položaj. Priporočila: Izvajajte gib s kontrolo in aktivacijo hrbtnih mišic, ne samo rok. Pogoste napake: Nihanje telesa, nepopolna iztegnitev rok v spodnjem položaju. Vaja znana tudi kot "pull-up".', 0, 3, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Odmik ramena', 'Začetni položaj: Sedimo na klopi s trupom nagnjenim naprej, roke z utežmi visijo proti tlom. Izvedba: Iz spuščenega položaja počasi (1s) odmikamo roke v stran do višine ramen. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte rahlo upognjene komolce in stiskajte lopatice. Pogoste napake: Dviganje rok nad višino ramen, pomoč s telesom. Vaja znana tudi kot "hip adduction".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Primik kolka', 'Začetni položaj: Ležimo na boku, spodnja noga iztegnjena, zgornja noga je prekrižana pred telesom. Izvedba: Iz začetnega položaja počasi (1s) dvigujemo spodnjo nogo proti stropu z aktivacijo primikalk kolka. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte medenico stabilno in fokus na mišicah notranjega dela stegna. Pogoste napake: Rotacija telesa, premik medenice. Vaja znana tudi kot "hip abduction".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Odmik kolka', 'Začetni položaj: Ležimo na boku, spodnja noga rahlo upognjena, zgornja iztegnjena in poravnana s telesom. Izvedba: Iz poravnanega položaja počasi (1s) dvigujemo zgornjo nogo proti stropu, pri čemer ohranjamo nogo popolnoma iztegnjeno. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte medenico stabilno in stopalo v nevtralnem položaju. Pogoste napake: Rotacija noge, nagibanje zgornjega dela telesa.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (49, 'Izpadni korak', 'Začetni položaj: Stojimo vzravnano s stopali v širini bokov. Izvedba: Iz začetnega položaja naredimo dolg korak naprej in počasi (2s) spuščamo zadnje koleno proti tlom, dokler prednje stegno ni vzporedno s tlemi. Nato se z odrivom sprednje noge hitro (1s) vrnemo v začetni položaj. Priporočila: Ohranjajte pokončen trup in koleno poravnano s stopalom. Pogoste napake: Prednje koleno gre čez prste, nagibanje trupa naprej, premajhna amplituda spuščanja. Vaja znana tudi kot "lunge".', 0, 1, '/');

-- Ekstenzivna bodybuilding metoda (hipertrofija) - Method ID 47
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Počep', 'Začetni položaj: Stoja z nogami v širini ramen, stopala rahlo obrnjena navzven. Palico naložimo na ramena, hrbet je raven. Izvedba: Iz vzravnanega položaja počasi (2s) spuščamo zadnjico nazaj in navzdol, dokler stegna niso vzporedna s tlemi ali nižje. Kolena naj potujejo v smeri stopal. Nato se hitro (1s) dvignemo v začetni položaj z aktivacijo stegenskih in zadnjičnih mišic. Priporočila: Ohranjajte hrbet raven in pogled usmerjen naprej. Pogoste napake: Dvigovanje pet, krivljenje hrbta, kolena se pomikajo navznoter. Če se pri vaji dvigujejo pete od tal, povišamo podlago pod peto (mora biti stabilna).', 1, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Potisk iz prsi', 'Začetni položaj: Ležimo na ravni klopi, stopala na tleh, lopatice in zadnjica se dotikajo klopi. Palico držimo z nadprijemom v širini ramen. Izvedba: Iz položaja, kjer je palica nad rameni s popolnoma iztegnjenimi rokami, počasi (2s) spuščamo palico do dotika s prsnim košem. Nato hitro (1s) potisnemo palico nazaj v začetni položaj. Priporočila: Ohranjajte stabilnost trupa in pet točk opore na klopi. Pogoste napake: Dvigovanje zadnjice od klopi, preširok prijem, pretirano ločevanje komolcev od telesa.', 1, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'horizontalni potisk iz prsi', 'Dvig bremena iz zgornjega dela prsnega koša do iztega rok nad glavo. Olimpijsko palico za dviganje uteži primemo v širini ramen. Stabiliziramo mišice trebušnega steznika. Palico izpred sebe dvignemo nad glavo. Komolci tvorijo kot 45 stopinj z našim trupom. 2s breme spuščamo (ekscentrična faza) in 1s dvigamo (koncentrična faza). Pogoste napake: ukrivljenje trupa, prenizko spuščanje bremena (pod prsni koš). Vajo lahko izvajamo tudi z ročkami.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Priteg rok', 'Začetni položaj: Stojimo v predklonu (hrbet vzporeden s tlemi), noge rahlo pokrčene, roke z utežjo popolnoma iztegnjene. Izvedba: Iz začetnega položaja (1s) vlečemo utež proti trebuhu (popku), pri čemer komolce vodimo čim višje ob telesu. Nato počasi (2s) spustimo utež nazaj v začetni položaj. Priporočila: Vzdržujte stabilen položaj hrbta in aktivirajte mišice med lopaticami. Pogoste napake: Nihanje s telesom, premajhna amplituda giba, pretirano nagibanje trupa.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Mrtvi dvig', 'Obremenitev od predklona do stoje. Stoja v širini bokov, stopala obrnjena naprej. Olimpijsko palico za dviganje uteži primemo v širini ramen, roke se na zunanji strani dotikajo kolen. Trup je raven (trebušni steznik napet). 2s breme spuščamo (ekscentrična faza) in 1s dvigamo (koncentrična faza). med ponovitvami bremena ne spuščamo na tla. Pogoste napake: krivljenje hrbta (nevarnost za poškodbe), spuščanje bremena na tla med ponovitvami.', 1, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Izteg kolena', 'Začetni položaj: Sedimo na trenažerju za izteg kolena, hrbet naslonjen, koleno poravnano z osjo vrtenja. Izvedba: Iz položaja pokrčenih kolen počasi (1s) iztegnemo noge do popolne ekstenzije v kolenu. Nato počasi (2s) vrnemo nazaj v začetni položaj. Priporočila: Izvajajte gib v polni amplitudi, brez zamaha. Pogoste napake: Nepopolna ekstenzija, pretirano zanihavanje s trupom, prehiter tempo gibanja.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Upogib kolena', 'Začetni položaj: Ležimo na trenažerju za upogib kolena, trebuh na opori, ahilova tetiva nad blazinico. Izvedba: Iz položaja iztegnjenih nog počasi (1s) upognemo kolena in pritegnemo pete proti zadnjici do največjega možnega upogiba. Nato počasi (2s) spustimo nazaj v začetni položaj. Priporočila: Ohranjajte stabilen položaj telesa in izoliran gib v kolenu. Pogoste napake: Dvigovanje medenice, izvajanje giba s pomočjo bokov, nepopolna iztegnitev.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Upogib komolca', 'Začetni položaj: Stojimo s pokrčenimi komolci in utežjo nad glavo ali za glavo. Izvedba: Iz začetnega položaja, kjer so komolci upognjeni za približno 90°, počasi (1s) iztegnemo roke nad glavo. Nato počasi (2s) spustimo utež nazaj v začetni položaj. Priporočila: Ohranjajte komolce blizu glave in aktivirajte triceps. Pogoste napake: Premikanje ramen, preširok položaj komolcev, premajhna amplituda giba.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Vodoravni primik rok', 'Začetni položaj: Ležimo na klopi, roke iztegnjene v stran, v rokah držimo uteži. Izvedba: Iz položaja maksimalno razprtih rok počasi (1s) dvigujemo roke v vodoravni ravnini, dokler se ne srečajo nad prsnim košem. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte rahlo pokrčene komolce skozi celoten gib. Pogoste napake: Popolna iztegnitev komolcev, pretirano spuščanje rok za telo.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Vodoravni odmik rok', 'Začetni položaj: ležimo na klopi s trupom naprej, roke z lažjimi utežmi visijo naravnost navzdol, dlani obrnjene ena proti drugi. Izvedba: Iz spuščenega položaja počasi (1s) odmikamo roke v stran do vodoravnega položaja, s ščetkanjem lopatice skupaj. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte rahlo upognjene komolce skozi celoten gib in fokus na zadnjih deltoidih. Pogoste napake: Dviganje rok nad višino ramen, uporaba prevelike teže, aktivacija trapeznih namesto ramenskih mišic. Ta vaja je poznana tudi kot "reverse pectorial fly" ali vzvratno razpiranje.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Notranja rotacija ramena', 'Začetni položaj: Stojimo bočno ob škripcu, komolec upognjen pod 90°, nadlaket ob telesu. Izvedba: Iz položaja, kjer je podlaket obrnjena navzven, počasi (1s) rotiramo podlaket proti sredini telesa. Nato počasi (2s) vrnemo v začetni položaj. Priporočila: Ohranjajte komolec tesno ob telesu in izvajajte izoliran gib v ramenu. Pogoste napake: Odmikanje komolca od telesa, rotacija trupa namesto izoliranega giba v ramenu.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Zunanja rotacija ramena', 'Začetni položaj: Stojimo bočno ob škripcu, komolec upognjen pod 90°, nadlaket ob telesu. Izvedba: Iz položaja, kjer je podlaket obrnjena proti telesu, počasi (1s) rotiramo podlaket navzven. Nato počasi (2s) vrnemo v začetni položaj. Priporočila: Ohranjajte komolec tesno ob telesu in izvajajte izoliran gib v ramenu. Pogoste napake: Odmikanje komolca od telesa, rotacija trupa namesto izoliranega giba v ramenu', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Upogib trupa', 'Začetni položaj: Ležimo na hrbtu s pokrčenimi koleni, stopala na tleh, roke prekrižane na prsih ali ob ušesih. Izvedba: Iz ležečega položaja počasi (1s) dvigujemo zgornji del trupa, tako da se lopatice odlepijo od podlage. Nato počasi (2s) spuščamo nazaj, ne da bi se popolnoma dotaknili tal. Priporočila: Ohranjajte stalno napetost v trebušnih mišicah in gibanje izvajajte nadzorovano. Pogoste napake: Vlečenje z rokami za glavo, dvigovanje bokov od tal. Vaja znana tudi kot "abdominal crunch".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Izteg trupa', 'Začetni položaj: Ležimo na trebuhu, roke iztegnjene pred telesom ali ob telesu. Izvedba: Iz ležečega položaja počasi (1s) dvigujemo zgornji del trupa od tal, pri čemer glava ostaja v podaljšku hrbtenice. Nato počasi (2s) spuščamo nazaj, brez popolnega sprostitve na tleh. Priporočila: Ne izvajajte pretirane ekstenzije in ohranjajte pogled usmerjen v tla. Pogoste napake: Pretirana ekstenzija, zaklon glave nazaj. Vaja znana tudi kot "superman" ali "hyperextension".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Odklon trupa', 'Začetni položaj: Stojimo vzravnano z nogami v širini ramen, ena roka ob telesu, druga drži utež ali je za glavo. Izvedba: Iz pokončnega položaja počasi (2s) nagnemo trup v stran proti roki, ki drži utež. Nato se počasi (1s) vrnemo v začetni položaj. Priporočila: Izvajajte odklon v čisti bočni ravnini, brez rotacije ali predklona. Pogoste napake: Nagibanje telesa naprej ali nazaj, dvig boka. Vaja znana tudi kot "side bend".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Zasuk trupa', 'Začetni položaj: Sedimo na tleh s pokrčenimi koleni, stopala na tleh ali dvignjena, trup nagnjen nazaj za približno 45°. Izvedba: Iz nevtralnega položaja počasi (1s) rotiramo trup v eno stran, nato počasi (2s) rotiramo nazaj in v drugo stran. Priporočila: Ohranjajte dvignjen prsni koš in aktiviran trebušni steznik. Pogoste napake: Rotiranje samo z rameni namesto s celim zgornjim delom trupa. Vaja znana tudi kot "Russian twist".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Izteg kolka', 'Začetni položaj: Ležimo z uporo na plečih (klop) pod utežjo, z nogami v širini bokov, kolke rahlo upognjene. Izvedba: Iz začetnega položaja počasi (1s) potiskamo boke naprej do popolne iztegnitve kolka, pri čemer stiskamo zadnjične mišice. Nato počasi (2s) vrnemo v začetni položaj. Priporočila: Gibanje izvajajte izključno v kolkih, brez pretirane ekstenzije hrbtenice. Pogoste napake: Zakrivljanje ledvenega dela hrbtenice, nezadostno stiskanje zadnjičnih mišic. Vaja znana tudi kot "hip thrust" ali "glute bridge".', 1, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Upogib kolka', 'Začetni položaj: Ležimo na hrbtu ali visimo na drogu, noge iztegnjene. Izvedba: Iz začetnega položaja počasi (1s) dvigujemo noge, pri čemer upogibamo kolke (kolena lahko ostanejo iztegnjena ali pokrčena). Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte stabilen ledveni del hrbtenice in aktivacijo trebušnih mišic. Pogoste napake: Dviganje ledvenega dela hrbta od podlage, nihanje z nogami. Vaja znana tudi kot "leg raise".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Vzpon na prste', 'ačetni položaj: Stojimo na robu stopnice ali dvignjene površine, tako da so pete v zraku, prstni del noge na podlagi. Izvedba: Iz položaja, kjer so pete spuščene pod nivo podlage (maksimalen razteg), počasi (1s) dvignemo pete čim višje s kontrakcijo mečnih mišic. Nato počasi (2s) spuščamo pete nazaj v začetni položaj. Priporočila: Izvajajte v polnem obsegu giba za maksimalen učinek. Pogoste napake: Premajhna amplituda giba, nagibanje telesa. Vaja znana tudi kot "calf raise".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Dorzalna fleksija stopala', 'Začetni položaj: Stojimo s hrbtom naslonjenim na steno, stopala približno korak stran od stene, noge rahlo pokrčene v kolenih. Teža je enakomerno porazdeljena po stopalih. Izvedba: Iz začetnega položaja počasi (1s) dvigujemo prste in sprednji del stopal od tal, pri čemer pete ostanejo trdno na tleh. V končnem položaju maksimalne dorzalne fleksije zadržimo 1-2 sekundi, nato počasi (2s) spustimo sprednji del stopal nazaj na tla (ne dotaknemo se tal). Priporočila: Za večji učinek poskusite zadržati končni položaj dlje časa (4-5 vdihov). Občutiti morate aktivacijo mišice tibialis anterior na sprednjem delu goleni. Pogoste napake: Premikanje bokov stran od stene, dvigovanje pet od tal, prenizka ali previsoka pozicija stopal od stene.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Zgibi v veso', 'Začetni položaj: Visimo na drogu z iztegnjenimi rokami, nadprijem v širini ramen ali širše. Izvedba: Iz popolnoma iztegnjenega položaja rok počasi (1s) potegnemo telo navzgor, dokler brada ne preseže droga. Nato počasi (2s) spuščamo telo nazaj v začetni položaj. Priporočila: Izvajajte gib s kontrolo in aktivacijo hrbtnih mišic, ne samo rok. Pogoste napake: Nihanje telesa, nepopolna iztegnitev rok v spodnjem položaju. Vaja znana tudi kot "pull-up".', 0, 3, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Odmik ramena', 'Začetni položaj: Sedimo na klopi s trupom nagnjenim naprej, roke z utežmi visijo proti tlom. Izvedba: Iz spuščenega položaja počasi (1s) odmikamo roke v stran do višine ramen. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte rahlo upognjene komolce in stiskajte lopatice. Pogoste napake: Dviganje rok nad višino ramen, pomoč s telesom. Vaja znana tudi kot "hip adduction".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Primik kolka', 'Začetni položaj: Ležimo na boku, spodnja noga iztegnjena, zgornja noga je prekrižana pred telesom. Izvedba: Iz začetnega položaja počasi (1s) dvigujemo spodnjo nogo proti stropu z aktivacijo primikalk kolka. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte medenico stabilno in fokus na mišicah notranjega dela stegna. Pogoste napake: Rotacija telesa, premik medenice. Vaja znana tudi kot "hip abduction".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Odmik kolka', 'Začetni položaj: Ležimo na boku, spodnja noga rahlo upognjena, zgornja iztegnjena in poravnana s telesom. Izvedba: Iz poravnanega položaja počasi (1s) dvigujemo zgornjo nogo proti stropu, pri čemer ohranjamo nogo popolnoma iztegnjeno. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte medenico stabilno in stopalo v nevtralnem položaju. Pogoste napake: Rotacija noge, nagibanje zgornjega dela telesa.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (47, 'Izpadni korak', 'Začetni položaj: Stojimo vzravnano s stopali v širini bokov. Izvedba: Iz začetnega položaja naredimo dolg korak naprej in počasi (2s) spuščamo zadnje koleno proti tlom, dokler prednje stegno ni vzporedno s tlemi. Nato se z odrivom sprednje noge hitro (1s) vrnemo v začetni položaj. Priporočila: Ohranjajte pokončen trup in koleno poravnano s stopalom. Pogoste napake: Prednje koleno gre čez prste, nagibanje trupa naprej, premajhna amplituda spuščanja. Vaja znana tudi kot "lunge".', 0, 1, '/');

-- intenzivna bodybuilding metoda (hipertrofija) - Method ID 48
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Počep', 'Začetni položaj: Stoja z nogami v širini ramen, stopala rahlo obrnjena navzven. Palico naložimo na ramena, hrbet je raven. Izvedba: Iz vzravnanega položaja počasi (2s) spuščamo zadnjico nazaj in navzdol, dokler stegna niso vzporedna s tlemi ali nižje. Kolena naj potujejo v smeri stopal. Nato se hitro (1s) dvignemo v začetni položaj z aktivacijo stegenskih in zadnjičnih mišic. Priporočila: Ohranjajte hrbet raven in pogled usmerjen naprej. Pogoste napake: Dvigovanje pet, krivljenje hrbta, kolena se pomikajo navznoter. Če se pri vaji dvigujejo pete od tal, povišamo podlago pod peto (mora biti stabilna).', 1, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Potisk iz prsi', 'Začetni položaj: Ležimo na ravni klopi, stopala na tleh, lopatice in zadnjica se dotikajo klopi. Palico držimo z nadprijemom v širini ramen. Izvedba: Iz položaja, kjer je palica nad rameni s popolnoma iztegnjenimi rokami, počasi (2s) spuščamo palico do dotika s prsnim košem. Nato hitro (1s) potisnemo palico nazaj v začetni položaj. Priporočila: Ohranjajte stabilnost trupa in pet točk opore na klopi. Pogoste napake: Dvigovanje zadnjice od klopi, preširok prijem, pretirano ločevanje komolcev od telesa.', 1, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'horizontalni potisk iz prsi', 'Dvig bremena iz zgornjega dela prsnega koša do iztega rok nad glavo. Olimpijsko palico za dviganje uteži primemo v širini ramen. Stabiliziramo mišice trebušnega steznika. Palico izpred sebe dvignemo nad glavo. Komolci tvorijo kot 45 stopinj z našim trupom. 2s breme spuščamo (ekscentrična faza) in 1s dvigamo (koncentrična faza). Pogoste napake: ukrivljenje trupa, prenizko spuščanje bremena (pod prsni koš). Vajo lahko izvajamo tudi z ročkami.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Priteg rok', 'Začetni položaj: Stojimo v predklonu (hrbet vzporeden s tlemi), noge rahlo pokrčene, roke z utežjo popolnoma iztegnjene. Izvedba: Iz začetnega položaja (1s) vlečemo utež proti trebuhu (popku), pri čemer komolce vodimo čim višje ob telesu. Nato počasi (2s) spustimo utež nazaj v začetni položaj. Priporočila: Vzdržujte stabilen položaj hrbta in aktivirajte mišice med lopaticami. Pogoste napake: Nihanje s telesom, premajhna amplituda giba, pretirano nagibanje trupa.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Mrtvi dvig', 'Obremenitev od predklona do stoje. Stoja v širini bokov, stopala obrnjena naprej. Olimpijsko palico za dviganje uteži primemo v širini ramen, roke se na zunanji strani dotikajo kolen. Trup je raven (trebušni steznik napet). 2s breme spuščamo (ekscentrična faza) in 1s dvigamo (koncentrična faza). med ponovitvami bremena ne spuščamo na tla. Pogoste napake: krivljenje hrbta (nevarnost za poškodbe), spuščanje bremena na tla med ponovitvami.', 1, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Izteg kolena', 'Začetni položaj: Sedimo na trenažerju za izteg kolena, hrbet naslonjen, koleno poravnano z osjo vrtenja. Izvedba: Iz položaja pokrčenih kolen počasi (1s) iztegnemo noge do popolne ekstenzije v kolenu. Nato počasi (2s) vrnemo nazaj v začetni položaj. Priporočila: Izvajajte gib v polni amplitudi, brez zamaha. Pogoste napake: Nepopolna ekstenzija, pretirano zanihavanje s trupom, prehiter tempo gibanja.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Upogib kolena', 'Začetni položaj: Ležimo na trenažerju za upogib kolena, trebuh na opori, ahilova tetiva nad blazinico. Izvedba: Iz položaja iztegnjenih nog počasi (1s) upognemo kolena in pritegnemo pete proti zadnjici do največjega možnega upogiba. Nato počasi (2s) spustimo nazaj v začetni položaj. Priporočila: Ohranjajte stabilen položaj telesa in izoliran gib v kolenu. Pogoste napake: Dvigovanje medenice, izvajanje giba s pomočjo bokov, nepopolna iztegnitev.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Upogib komolca', 'Začetni položaj: Stojimo s pokrčenimi komolci in utežjo nad glavo ali za glavo. Izvedba: Iz začetnega položaja, kjer so komolci upognjeni za približno 90°, počasi (1s) iztegnemo roke nad glavo. Nato počasi (2s) spustimo utež nazaj v začetni položaj. Priporočila: Ohranjajte komolce blizu glave in aktivirajte triceps. Pogoste napake: Premikanje ramen, preširok položaj komolcev, premajhna amplituda giba.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Vodoravni primik rok', 'Začetni položaj: Ležimo na klopi, roke iztegnjene v stran, v rokah držimo uteži. Izvedba: Iz položaja maksimalno razprtih rok počasi (1s) dvigujemo roke v vodoravni ravnini, dokler se ne srečajo nad prsnim košem. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte rahlo pokrčene komolce skozi celoten gib. Pogoste napake: Popolna iztegnitev komolcev, pretirano spuščanje rok za telo.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Vodoravni odmik rok', 'Začetni položaj: ležimo na klopi s trupom naprej, roke z lažjimi utežmi visijo naravnost navzdol, dlani obrnjene ena proti drugi. Izvedba: Iz spuščenega položaja počasi (1s) odmikamo roke v stran do vodoravnega položaja, s ščetkanjem lopatice skupaj. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte rahlo upognjene komolce skozi celoten gib in fokus na zadnjih deltoidih. Pogoste napake: Dviganje rok nad višino ramen, uporaba prevelike teže, aktivacija trapeznih namesto ramenskih mišic. Ta vaja je poznana tudi kot "reverse pectorial fly" ali vzvratno razpiranje.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Notranja rotacija ramena', 'Začetni položaj: Stojimo bočno ob škripcu, komolec upognjen pod 90°, nadlaket ob telesu. Izvedba: Iz položaja, kjer je podlaket obrnjena navzven, počasi (1s) rotiramo podlaket proti sredini telesa. Nato počasi (2s) vrnemo v začetni položaj. Priporočila: Ohranjajte komolec tesno ob telesu in izvajajte izoliran gib v ramenu. Pogoste napake: Odmikanje komolca od telesa, rotacija trupa namesto izoliranega giba v ramenu.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Zunanja rotacija ramena', 'Začetni položaj: Stojimo bočno ob škripcu, komolec upognjen pod 90°, nadlaket ob telesu. Izvedba: Iz položaja, kjer je podlaket obrnjena proti telesu, počasi (1s) rotiramo podlaket navzven. Nato počasi (2s) vrnemo v začetni položaj. Priporočila: Ohranjajte komolec tesno ob telesu in izvajajte izoliran gib v ramenu. Pogoste napake: Odmikanje komolca od telesa, rotacija trupa namesto izoliranega giba v ramenu', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Upogib trupa', 'Začetni položaj: Ležimo na hrbtu s pokrčenimi koleni, stopala na tleh, roke prekrižane na prsih ali ob ušesih. Izvedba: Iz ležečega položaja počasi (1s) dvigujemo zgornji del trupa, tako da se lopatice odlepijo od podlage. Nato počasi (2s) spuščamo nazaj, ne da bi se popolnoma dotaknili tal. Priporočila: Ohranjajte stalno napetost v trebušnih mišicah in gibanje izvajajte nadzorovano. Pogoste napake: Vlečenje z rokami za glavo, dvigovanje bokov od tal. Vaja znana tudi kot "abdominal crunch".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Izteg trupa', 'Začetni položaj: Ležimo na trebuhu, roke iztegnjene pred telesom ali ob telesu. Izvedba: Iz ležečega položaja počasi (1s) dvigujemo zgornji del trupa od tal, pri čemer glava ostaja v podaljšku hrbtenice. Nato počasi (2s) spuščamo nazaj, brez popolnega sprostitve na tleh. Priporočila: Ne izvajajte pretirane ekstenzije in ohranjajte pogled usmerjen v tla. Pogoste napake: Pretirana ekstenzija, zaklon glave nazaj. Vaja znana tudi kot "superman" ali "hyperextension".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Odklon trupa', 'Začetni položaj: Stojimo vzravnano z nogami v širini ramen, ena roka ob telesu, druga drži utež ali je za glavo. Izvedba: Iz pokončnega položaja počasi (2s) nagnemo trup v stran proti roki, ki drži utež. Nato se počasi (1s) vrnemo v začetni položaj. Priporočila: Izvajajte odklon v čisti bočni ravnini, brez rotacije ali predklona. Pogoste napake: Nagibanje telesa naprej ali nazaj, dvig boka. Vaja znana tudi kot "side bend".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Zasuk trupa', 'Začetni položaj: Sedimo na tleh s pokrčenimi koleni, stopala na tleh ali dvignjena, trup nagnjen nazaj za približno 45°. Izvedba: Iz nevtralnega položaja počasi (1s) rotiramo trup v eno stran, nato počasi (2s) rotiramo nazaj in v drugo stran. Priporočila: Ohranjajte dvignjen prsni koš in aktiviran trebušni steznik. Pogoste napake: Rotiranje samo z rameni namesto s celim zgornjim delom trupa. Vaja znana tudi kot "Russian twist".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Izteg kolka', 'Začetni položaj: Ležimo z uporo na plečih (klop) pod utežjo, z nogami v širini bokov, kolke rahlo upognjene. Izvedba: Iz začetnega položaja počasi (1s) potiskamo boke naprej do popolne iztegnitve kolka, pri čemer stiskamo zadnjične mišice. Nato počasi (2s) vrnemo v začetni položaj. Priporočila: Gibanje izvajajte izključno v kolkih, brez pretirane ekstenzije hrbtenice. Pogoste napake: Zakrivljanje ledvenega dela hrbtenice, nezadostno stiskanje zadnjičnih mišic. Vaja znana tudi kot "hip thrust" ali "glute bridge".', 1, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Upogib kolka', 'Začetni položaj: Ležimo na hrbtu ali visimo na drogu, noge iztegnjene. Izvedba: Iz začetnega položaja počasi (1s) dvigujemo noge, pri čemer upogibamo kolke (kolena lahko ostanejo iztegnjena ali pokrčena). Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte stabilen ledveni del hrbtenice in aktivacijo trebušnih mišic. Pogoste napake: Dviganje ledvenega dela hrbta od podlage, nihanje z nogami. Vaja znana tudi kot "leg raise".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Vzpon na prste', 'ačetni položaj: Stojimo na robu stopnice ali dvignjene površine, tako da so pete v zraku, prstni del noge na podlagi. Izvedba: Iz položaja, kjer so pete spuščene pod nivo podlage (maksimalen razteg), počasi (1s) dvignemo pete čim višje s kontrakcijo mečnih mišic. Nato počasi (2s) spuščamo pete nazaj v začetni položaj. Priporočila: Izvajajte v polnem obsegu giba za maksimalen učinek. Pogoste napake: Premajhna amplituda giba, nagibanje telesa. Vaja znana tudi kot "calf raise".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Dorzalna fleksija stopala', 'Začetni položaj: Stojimo s hrbtom naslonjenim na steno, stopala približno korak stran od stene, noge rahlo pokrčene v kolenih. Teža je enakomerno porazdeljena po stopalih. Izvedba: Iz začetnega položaja počasi (1s) dvigujemo prste in sprednji del stopal od tal, pri čemer pete ostanejo trdno na tleh. V končnem položaju maksimalne dorzalne fleksije zadržimo 1-2 sekundi, nato počasi (2s) spustimo sprednji del stopal nazaj na tla (ne dotaknemo se tal). Priporočila: Za večji učinek poskusite zadržati končni položaj dlje časa (4-5 vdihov). Občutiti morate aktivacijo mišice tibialis anterior na sprednjem delu goleni. Pogoste napake: Premikanje bokov stran od stene, dvigovanje pet od tal, prenizka ali previsoka pozicija stopal od stene.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Zgibi v veso', 'Začetni položaj: Visimo na drogu z iztegnjenimi rokami, nadprijem v širini ramen ali širše. Izvedba: Iz popolnoma iztegnjenega položaja rok počasi (1s) potegnemo telo navzgor, dokler brada ne preseže droga. Nato počasi (2s) spuščamo telo nazaj v začetni položaj. Priporočila: Izvajajte gib s kontrolo in aktivacijo hrbtnih mišic, ne samo rok. Pogoste napake: Nihanje telesa, nepopolna iztegnitev rok v spodnjem položaju. Vaja znana tudi kot "pull-up".', 0, 3, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Odmik ramena', 'Začetni položaj: Sedimo na klopi s trupom nagnjenim naprej, roke z utežmi visijo proti tlom. Izvedba: Iz spuščenega položaja počasi (1s) odmikamo roke v stran do višine ramen. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte rahlo upognjene komolce in stiskajte lopatice. Pogoste napake: Dviganje rok nad višino ramen, pomoč s telesom. Vaja znana tudi kot "hip adduction".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Primik kolka', 'Začetni položaj: Ležimo na boku, spodnja noga iztegnjena, zgornja noga je prekrižana pred telesom. Izvedba: Iz začetnega položaja počasi (1s) dvigujemo spodnjo nogo proti stropu z aktivacijo primikalk kolka. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte medenico stabilno in fokus na mišicah notranjega dela stegna. Pogoste napake: Rotacija telesa, premik medenice. Vaja znana tudi kot "hip abduction".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Odmik kolka', 'Začetni položaj: Ležimo na boku, spodnja noga rahlo upognjena, zgornja iztegnjena in poravnana s telesom. Izvedba: Iz poravnanega položaja počasi (1s) dvigujemo zgornjo nogo proti stropu, pri čemer ohranjamo nogo popolnoma iztegnjeno. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte medenico stabilno in stopalo v nevtralnem položaju. Pogoste napake: Rotacija noge, nagibanje zgornjega dela telesa.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (48, 'Izpadni korak', 'Začetni položaj: Stojimo vzravnano s stopali v širini bokov. Izvedba: Iz začetnega položaja naredimo dolg korak naprej in počasi (2s) spuščamo zadnje koleno proti tlom, dokler prednje stegno ni vzporedno s tlemi. Nato se z odrivom sprednje noge hitro (1s) vrnemo v začetni položaj. Priporočila: Ohranjajte pokončen trup in koleno poravnano s stopalom. Pogoste napake: Prednje koleno gre čez prste, nagibanje trupa naprej, premajhna amplituda spuščanja. Vaja znana tudi kot "lunge".', 0, 1, '/');

-- metode maksimalnih mišičnih naprezanj koncentrične (hipertrofija) - Method ID 53
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Počep', 'Začetni položaj: Stoja z nogami v širini ramen, stopala rahlo obrnjena navzven. Palico naložimo na ramena, hrbet je raven. Izvedba: Iz vzravnanega položaja počasi (2s) spuščamo zadnjico nazaj in navzdol, dokler stegna niso vzporedna s tlemi ali nižje. Kolena naj potujejo v smeri stopal. Nato se hitro (1s) dvignemo v začetni položaj z aktivacijo stegenskih in zadnjičnih mišic. Priporočila: Ohranjajte hrbet raven in pogled usmerjen naprej. Pogoste napake: Dvigovanje pet, krivljenje hrbta, kolena se pomikajo navznoter. Če se pri vaji dvigujejo pete od tal, povišamo podlago pod peto (mora biti stabilna).', 1, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Potisk iz prsi', 'Začetni položaj: Ležimo na ravni klopi, stopala na tleh, lopatice in zadnjica se dotikajo klopi. Palico držimo z nadprijemom v širini ramen. Izvedba: Iz položaja, kjer je palica nad rameni s popolnoma iztegnjenimi rokami, počasi (2s) spuščamo palico do dotika s prsnim košem. Nato hitro (1s) potisnemo palico nazaj v začetni položaj. Priporočila: Ohranjajte stabilnost trupa in pet točk opore na klopi. Pogoste napake: Dvigovanje zadnjice od klopi, preširok prijem, pretirano ločevanje komolcev od telesa.', 1, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'horizontalni potisk iz prsi', 'Dvig bremena iz zgornjega dela prsnega koša do iztega rok nad glavo. Olimpijsko palico za dviganje uteži primemo v širini ramen. Stabiliziramo mišice trebušnega steznika. Palico izpred sebe dvignemo nad glavo. Komolci tvorijo kot 45 stopinj z našim trupom. 2s breme spuščamo (ekscentrična faza) in 1s dvigamo (koncentrična faza). Pogoste napake: ukrivljenje trupa, prenizko spuščanje bremena (pod prsni koš). Vajo lahko izvajamo tudi z ročkami.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Priteg rok', 'Začetni položaj: Stojimo v predklonu (hrbet vzporeden s tlemi), noge rahlo pokrčene, roke z utežjo popolnoma iztegnjene. Izvedba: Iz začetnega položaja (1s) vlečemo utež proti trebuhu (popku), pri čemer komolce vodimo čim višje ob telesu. Nato počasi (2s) spustimo utež nazaj v začetni položaj. Priporočila: Vzdržujte stabilen položaj hrbta in aktivirajte mišice med lopaticami. Pogoste napake: Nihanje s telesom, premajhna amplituda giba, pretirano nagibanje trupa.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Mrtvi dvig', 'Obremenitev od predklona do stoje. Stoja v širini bokov, stopala obrnjena naprej. Olimpijsko palico za dviganje uteži primemo v širini ramen, roke se na zunanji strani dotikajo kolen. Trup je raven (trebušni steznik napet). 2s breme spuščamo (ekscentrična faza) in 1s dvigamo (koncentrična faza). med ponovitvami bremena ne spuščamo na tla. Pogoste napake: krivljenje hrbta (nevarnost za poškodbe), spuščanje bremena na tla med ponovitvami.', 1, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Izteg kolena', 'Začetni položaj: Sedimo na trenažerju za izteg kolena, hrbet naslonjen, koleno poravnano z osjo vrtenja. Izvedba: Iz položaja pokrčenih kolen počasi (1s) iztegnemo noge do popolne ekstenzije v kolenu. Nato počasi (2s) vrnemo nazaj v začetni položaj. Priporočila: Izvajajte gib v polni amplitudi, brez zamaha. Pogoste napake: Nepopolna ekstenzija, pretirano zanihavanje s trupom, prehiter tempo gibanja.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Upogib kolena', 'Začetni položaj: Ležimo na trenažerju za upogib kolena, trebuh na opori, ahilova tetiva nad blazinico. Izvedba: Iz položaja iztegnjenih nog počasi (1s) upognemo kolena in pritegnemo pete proti zadnjici do največjega možnega upogiba. Nato počasi (2s) spustimo nazaj v začetni položaj. Priporočila: Ohranjajte stabilen položaj telesa in izoliran gib v kolenu. Pogoste napake: Dvigovanje medenice, izvajanje giba s pomočjo bokov, nepopolna iztegnitev.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Upogib komolca', 'Začetni položaj: Stojimo s pokrčenimi komolci in utežjo nad glavo ali za glavo. Izvedba: Iz začetnega položaja, kjer so komolci upognjeni za približno 90°, počasi (1s) iztegnemo roke nad glavo. Nato počasi (2s) spustimo utež nazaj v začetni položaj. Priporočila: Ohranjajte komolce blizu glave in aktivirajte triceps. Pogoste napake: Premikanje ramen, preširok položaj komolcev, premajhna amplituda giba.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Vodoravni primik rok', 'Začetni položaj: Ležimo na klopi, roke iztegnjene v stran, v rokah držimo uteži. Izvedba: Iz položaja maksimalno razprtih rok počasi (1s) dvigujemo roke v vodoravni ravnini, dokler se ne srečajo nad prsnim košem. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte rahlo pokrčene komolce skozi celoten gib. Pogoste napake: Popolna iztegnitev komolcev, pretirano spuščanje rok za telo.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Vodoravni odmik rok', 'Začetni položaj: ležimo na klopi s trupom naprej, roke z lažjimi utežmi visijo naravnost navzdol, dlani obrnjene ena proti drugi. Izvedba: Iz spuščenega položaja počasi (1s) odmikamo roke v stran do vodoravnega položaja, s ščetkanjem lopatice skupaj. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte rahlo upognjene komolce skozi celoten gib in fokus na zadnjih deltoidih. Pogoste napake: Dviganje rok nad višino ramen, uporaba prevelike teže, aktivacija trapeznih namesto ramenskih mišic. Ta vaja je poznana tudi kot "reverse pectorial fly" ali vzvratno razpiranje.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Notranja rotacija ramena', 'Začetni položaj: Stojimo bočno ob škripcu, komolec upognjen pod 90°, nadlaket ob telesu. Izvedba: Iz položaja, kjer je podlaket obrnjena navzven, počasi (1s) rotiramo podlaket proti sredini telesa. Nato počasi (2s) vrnemo v začetni položaj. Priporočila: Ohranjajte komolec tesno ob telesu in izvajajte izoliran gib v ramenu. Pogoste napake: Odmikanje komolca od telesa, rotacija trupa namesto izoliranega giba v ramenu.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Zunanja rotacija ramena', 'Začetni položaj: Stojimo bočno ob škripcu, komolec upognjen pod 90°, nadlaket ob telesu. Izvedba: Iz položaja, kjer je podlaket obrnjena proti telesu, počasi (1s) rotiramo podlaket navzven. Nato počasi (2s) vrnemo v začetni položaj. Priporočila: Ohranjajte komolec tesno ob telesu in izvajajte izoliran gib v ramenu. Pogoste napake: Odmikanje komolca od telesa, rotacija trupa namesto izoliranega giba v ramenu', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Upogib trupa', 'Začetni položaj: Ležimo na hrbtu s pokrčenimi koleni, stopala na tleh, roke prekrižane na prsih ali ob ušesih. Izvedba: Iz ležečega položaja počasi (1s) dvigujemo zgornji del trupa, tako da se lopatice odlepijo od podlage. Nato počasi (2s) spuščamo nazaj, ne da bi se popolnoma dotaknili tal. Priporočila: Ohranjajte stalno napetost v trebušnih mišicah in gibanje izvajajte nadzorovano. Pogoste napake: Vlečenje z rokami za glavo, dvigovanje bokov od tal. Vaja znana tudi kot "abdominal crunch".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Izteg trupa', 'Začetni položaj: Ležimo na trebuhu, roke iztegnjene pred telesom ali ob telesu. Izvedba: Iz ležečega položaja počasi (1s) dvigujemo zgornji del trupa od tal, pri čemer glava ostaja v podaljšku hrbtenice. Nato počasi (2s) spuščamo nazaj, brez popolnega sprostitve na tleh. Priporočila: Ne izvajajte pretirane ekstenzije in ohranjajte pogled usmerjen v tla. Pogoste napake: Pretirana ekstenzija, zaklon glave nazaj. Vaja znana tudi kot "superman" ali "hyperextension".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Odklon trupa', 'Začetni položaj: Stojimo vzravnano z nogami v širini ramen, ena roka ob telesu, druga drži utež ali je za glavo. Izvedba: Iz pokončnega položaja počasi (2s) nagnemo trup v stran proti roki, ki drži utež. Nato se počasi (1s) vrnemo v začetni položaj. Priporočila: Izvajajte odklon v čisti bočni ravnini, brez rotacije ali predklona. Pogoste napake: Nagibanje telesa naprej ali nazaj, dvig boka. Vaja znana tudi kot "side bend".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Zasuk trupa', 'Začetni položaj: Sedimo na tleh s pokrčenimi koleni, stopala na tleh ali dvignjena, trup nagnjen nazaj za približno 45°. Izvedba: Iz nevtralnega položaja počasi (1s) rotiramo trup v eno stran, nato počasi (2s) rotiramo nazaj in v drugo stran. Priporočila: Ohranjajte dvignjen prsni koš in aktiviran trebušni steznik. Pogoste napake: Rotiranje samo z rameni namesto s celim zgornjim delom trupa. Vaja znana tudi kot "Russian twist".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Izteg kolka', 'Začetni položaj: Ležimo z uporo na plečih (klop) pod utežjo, z nogami v širini bokov, kolke rahlo upognjene. Izvedba: Iz začetnega položaja počasi (1s) potiskamo boke naprej do popolne iztegnitve kolka, pri čemer stiskamo zadnjične mišice. Nato počasi (2s) vrnemo v začetni položaj. Priporočila: Gibanje izvajajte izključno v kolkih, brez pretirane ekstenzije hrbtenice. Pogoste napake: Zakrivljanje ledvenega dela hrbtenice, nezadostno stiskanje zadnjičnih mišic. Vaja znana tudi kot "hip thrust" ali "glute bridge".', 1, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Upogib kolka', 'Začetni položaj: Ležimo na hrbtu ali visimo na drogu, noge iztegnjene. Izvedba: Iz začetnega položaja počasi (1s) dvigujemo noge, pri čemer upogibamo kolke (kolena lahko ostanejo iztegnjena ali pokrčena). Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte stabilen ledveni del hrbtenice in aktivacijo trebušnih mišic. Pogoste napake: Dviganje ledvenega dela hrbta od podlage, nihanje z nogami. Vaja znana tudi kot "leg raise".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Vzpon na prste', 'ačetni položaj: Stojimo na robu stopnice ali dvignjene površine, tako da so pete v zraku, prstni del noge na podlagi. Izvedba: Iz položaja, kjer so pete spuščene pod nivo podlage (maksimalen razteg), počasi (1s) dvignemo pete čim višje s kontrakcijo mečnih mišic. Nato počasi (2s) spuščamo pete nazaj v začetni položaj. Priporočila: Izvajajte v polnem obsegu giba za maksimalen učinek. Pogoste napake: Premajhna amplituda giba, nagibanje telesa. Vaja znana tudi kot "calf raise".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Dorzalna fleksija stopala', 'Začetni položaj: Stojimo s hrbtom naslonjenim na steno, stopala približno korak stran od stene, noge rahlo pokrčene v kolenih. Teža je enakomerno porazdeljena po stopalih. Izvedba: Iz začetnega položaja počasi (1s) dvigujemo prste in sprednji del stopal od tal, pri čemer pete ostanejo trdno na tleh. V končnem položaju maksimalne dorzalne fleksije zadržimo 1-2 sekundi, nato počasi (2s) spustimo sprednji del stopal nazaj na tla (ne dotaknemo se tal). Priporočila: Za večji učinek poskusite zadržati končni položaj dlje časa (4-5 vdihov). Občutiti morate aktivacijo mišice tibialis anterior na sprednjem delu goleni. Pogoste napake: Premikanje bokov stran od stene, dvigovanje pet od tal, prenizka ali previsoka pozicija stopal od stene.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Zgibi v veso', 'Začetni položaj: Visimo na drogu z iztegnjenimi rokami, nadprijem v širini ramen ali širše. Izvedba: Iz popolnoma iztegnjenega položaja rok počasi (1s) potegnemo telo navzgor, dokler brada ne preseže droga. Nato počasi (2s) spuščamo telo nazaj v začetni položaj. Priporočila: Izvajajte gib s kontrolo in aktivacijo hrbtnih mišic, ne samo rok. Pogoste napake: Nihanje telesa, nepopolna iztegnitev rok v spodnjem položaju. Vaja znana tudi kot "pull-up".', 0, 3, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Odmik ramena', 'Začetni položaj: Sedimo na klopi s trupom nagnjenim naprej, roke z utežmi visijo proti tlom. Izvedba: Iz spuščenega položaja počasi (1s) odmikamo roke v stran do višine ramen. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte rahlo upognjene komolce in stiskajte lopatice. Pogoste napake: Dviganje rok nad višino ramen, pomoč s telesom. Vaja znana tudi kot "hip adduction".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Primik kolka', 'Začetni položaj: Ležimo na boku, spodnja noga iztegnjena, zgornja noga je prekrižana pred telesom. Izvedba: Iz začetnega položaja počasi (1s) dvigujemo spodnjo nogo proti stropu z aktivacijo primikalk kolka. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte medenico stabilno in fokus na mišicah notranjega dela stegna. Pogoste napake: Rotacija telesa, premik medenice. Vaja znana tudi kot "hip abduction".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Odmik kolka', 'Začetni položaj: Ležimo na boku, spodnja noga rahlo upognjena, zgornja iztegnjena in poravnana s telesom. Izvedba: Iz poravnanega položaja počasi (1s) dvigujemo zgornjo nogo proti stropu, pri čemer ohranjamo nogo popolnoma iztegnjeno. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte medenico stabilno in stopalo v nevtralnem položaju. Pogoste napake: Rotacija noge, nagibanje zgornjega dela telesa.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (53, 'Izpadni korak', 'Začetni položaj: Stojimo vzravnano s stopali v širini bokov. Izvedba: Iz začetnega položaja naredimo dolg korak naprej in počasi (2s) spuščamo zadnje koleno proti tlom, dokler prednje stegno ni vzporedno s tlemi. Nato se z odrivom sprednje noge hitro (1s) vrnemo v začetni položaj. Priporočila: Ohranjajte pokončen trup in koleno poravnano s stopalom. Pogoste napake: Prednje koleno gre čez prste, nagibanje trupa naprej, premajhna amplituda spuščanja. Vaja znana tudi kot "lunge".', 0, 1, '/');

-- metode maksimalnih mišičnih naprezanj kvazimaks (hipertrofija) - Method ID 52
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Počep', 'Začetni položaj: Stoja z nogami v širini ramen, stopala rahlo obrnjena navzven. Palico naložimo na ramena, hrbet je raven. Izvedba: Iz vzravnanega položaja počasi (2s) spuščamo zadnjico nazaj in navzdol, dokler stegna niso vzporedna s tlemi ali nižje. Kolena naj potujejo v smeri stopal. Nato se hitro (1s) dvignemo v začetni položaj z aktivacijo stegenskih in zadnjičnih mišic. Priporočila: Ohranjajte hrbet raven in pogled usmerjen naprej. Pogoste napake: Dvigovanje pet, krivljenje hrbta, kolena se pomikajo navznoter. Če se pri vaji dvigujejo pete od tal, povišamo podlago pod peto (mora biti stabilna).', 1, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Potisk iz prsi', 'Začetni položaj: Ležimo na ravni klopi, stopala na tleh, lopatice in zadnjica se dotikajo klopi. Palico držimo z nadprijemom v širini ramen. Izvedba: Iz položaja, kjer je palica nad rameni s popolnoma iztegnjenimi rokami, počasi (2s) spuščamo palico do dotika s prsnim košem. Nato hitro (1s) potisnemo palico nazaj v začetni položaj. Priporočila: Ohranjajte stabilnost trupa in pet točk opore na klopi. Pogoste napake: Dvigovanje zadnjice od klopi, preširok prijem, pretirano ločevanje komolcev od telesa.', 1, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'horizontalni potisk iz prsi', 'Dvig bremena iz zgornjega dela prsnega koša do iztega rok nad glavo. Olimpijsko palico za dviganje uteži primemo v širini ramen. Stabiliziramo mišice trebušnega steznika. Palico izpred sebe dvignemo nad glavo. Komolci tvorijo kot 45 stopinj z našim trupom. 2s breme spuščamo (ekscentrična faza) in 1s dvigamo (koncentrična faza). Pogoste napake: ukrivljenje trupa, prenizko spuščanje bremena (pod prsni koš). Vajo lahko izvajamo tudi z ročkami.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Priteg rok', 'Začetni položaj: Stojimo v predklonu (hrbet vzporeden s tlemi), noge rahlo pokrčene, roke z utežjo popolnoma iztegnjene. Izvedba: Iz začetnega položaja (1s) vlečemo utež proti trebuhu (popku), pri čemer komolce vodimo čim višje ob telesu. Nato počasi (2s) spustimo utež nazaj v začetni položaj. Priporočila: Vzdržujte stabilen položaj hrbta in aktivirajte mišice med lopaticami. Pogoste napake: Nihanje s telesom, premajhna amplituda giba, pretirano nagibanje trupa.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Mrtvi dvig', 'Obremenitev od predklona do stoje. Stoja v širini bokov, stopala obrnjena naprej. Olimpijsko palico za dviganje uteži primemo v širini ramen, roke se na zunanji strani dotikajo kolen. Trup je raven (trebušni steznik napet). 2s breme spuščamo (ekscentrična faza) in 1s dvigamo (koncentrična faza). med ponovitvami bremena ne spuščamo na tla. Pogoste napake: krivljenje hrbta (nevarnost za poškodbe), spuščanje bremena na tla med ponovitvami.', 1, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Izteg kolena', 'Začetni položaj: Sedimo na trenažerju za izteg kolena, hrbet naslonjen, koleno poravnano z osjo vrtenja. Izvedba: Iz položaja pokrčenih kolen počasi (1s) iztegnemo noge do popolne ekstenzije v kolenu. Nato počasi (2s) vrnemo nazaj v začetni položaj. Priporočila: Izvajajte gib v polni amplitudi, brez zamaha. Pogoste napake: Nepopolna ekstenzija, pretirano zanihavanje s trupom, prehiter tempo gibanja.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Upogib kolena', 'Začetni položaj: Ležimo na trenažerju za upogib kolena, trebuh na opori, ahilova tetiva nad blazinico. Izvedba: Iz položaja iztegnjenih nog počasi (1s) upognemo kolena in pritegnemo pete proti zadnjici do največjega možnega upogiba. Nato počasi (2s) spustimo nazaj v začetni položaj. Priporočila: Ohranjajte stabilen položaj telesa in izoliran gib v kolenu. Pogoste napake: Dvigovanje medenice, izvajanje giba s pomočjo bokov, nepopolna iztegnitev.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Upogib komolca', 'Začetni položaj: Stojimo s pokrčenimi komolci in utežjo nad glavo ali za glavo. Izvedba: Iz začetnega položaja, kjer so komolci upognjeni za približno 90°, počasi (1s) iztegnemo roke nad glavo. Nato počasi (2s) spustimo utež nazaj v začetni položaj. Priporočila: Ohranjajte komolce blizu glave in aktivirajte triceps. Pogoste napake: Premikanje ramen, preširok položaj komolcev, premajhna amplituda giba.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Vodoravni primik rok', 'Začetni položaj: Ležimo na klopi, roke iztegnjene v stran, v rokah držimo uteži. Izvedba: Iz položaja maksimalno razprtih rok počasi (1s) dvigujemo roke v vodoravni ravnini, dokler se ne srečajo nad prsnim košem. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte rahlo pokrčene komolce skozi celoten gib. Pogoste napake: Popolna iztegnitev komolcev, pretirano spuščanje rok za telo.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Vodoravni odmik rok', 'Začetni položaj: ležimo na klopi s trupom naprej, roke z lažjimi utežmi visijo naravnost navzdol, dlani obrnjene ena proti drugi. Izvedba: Iz spuščenega položaja počasi (1s) odmikamo roke v stran do vodoravnega položaja, s ščetkanjem lopatice skupaj. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte rahlo upognjene komolce skozi celoten gib in fokus na zadnjih deltoidih. Pogoste napake: Dviganje rok nad višino ramen, uporaba prevelike teže, aktivacija trapeznih namesto ramenskih mišic. Ta vaja je poznana tudi kot "reverse pectorial fly" ali vzvratno razpiranje.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Notranja rotacija ramena', 'Začetni položaj: Stojimo bočno ob škripcu, komolec upognjen pod 90°, nadlaket ob telesu. Izvedba: Iz položaja, kjer je podlaket obrnjena navzven, počasi (1s) rotiramo podlaket proti sredini telesa. Nato počasi (2s) vrnemo v začetni položaj. Priporočila: Ohranjajte komolec tesno ob telesu in izvajajte izoliran gib v ramenu. Pogoste napake: Odmikanje komolca od telesa, rotacija trupa namesto izoliranega giba v ramenu.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Zunanja rotacija ramena', 'Začetni položaj: Stojimo bočno ob škripcu, komolec upognjen pod 90°, nadlaket ob telesu. Izvedba: Iz položaja, kjer je podlaket obrnjena proti telesu, počasi (1s) rotiramo podlaket navzven. Nato počasi (2s) vrnemo v začetni položaj. Priporočila: Ohranjajte komolec tesno ob telesu in izvajajte izoliran gib v ramenu. Pogoste napake: Odmikanje komolca od telesa, rotacija trupa namesto izoliranega giba v ramenu', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Upogib trupa', 'Začetni položaj: Ležimo na hrbtu s pokrčenimi koleni, stopala na tleh, roke prekrižane na prsih ali ob ušesih. Izvedba: Iz ležečega položaja počasi (1s) dvigujemo zgornji del trupa, tako da se lopatice odlepijo od podlage. Nato počasi (2s) spuščamo nazaj, ne da bi se popolnoma dotaknili tal. Priporočila: Ohranjajte stalno napetost v trebušnih mišicah in gibanje izvajajte nadzorovano. Pogoste napake: Vlečenje z rokami za glavo, dvigovanje bokov od tal. Vaja znana tudi kot "abdominal crunch".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Izteg trupa', 'Začetni položaj: Ležimo na trebuhu, roke iztegnjene pred telesom ali ob telesu. Izvedba: Iz ležečega položaja počasi (1s) dvigujemo zgornji del trupa od tal, pri čemer glava ostaja v podaljšku hrbtenice. Nato počasi (2s) spuščamo nazaj, brez popolnega sprostitve na tleh. Priporočila: Ne izvajajte pretirane ekstenzije in ohranjajte pogled usmerjen v tla. Pogoste napake: Pretirana ekstenzija, zaklon glave nazaj. Vaja znana tudi kot "superman" ali "hyperextension".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Odklon trupa', 'Začetni položaj: Stojimo vzravnano z nogami v širini ramen, ena roka ob telesu, druga drži utež ali je za glavo. Izvedba: Iz pokončnega položaja počasi (2s) nagnemo trup v stran proti roki, ki drži utež. Nato se počasi (1s) vrnemo v začetni položaj. Priporočila: Izvajajte odklon v čisti bočni ravnini, brez rotacije ali predklona. Pogoste napake: Nagibanje telesa naprej ali nazaj, dvig boka. Vaja znana tudi kot "side bend".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Zasuk trupa', 'Začetni položaj: Sedimo na tleh s pokrčenimi koleni, stopala na tleh ali dvignjena, trup nagnjen nazaj za približno 45°. Izvedba: Iz nevtralnega položaja počasi (1s) rotiramo trup v eno stran, nato počasi (2s) rotiramo nazaj in v drugo stran. Priporočila: Ohranjajte dvignjen prsni koš in aktiviran trebušni steznik. Pogoste napake: Rotiranje samo z rameni namesto s celim zgornjim delom trupa. Vaja znana tudi kot "Russian twist".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Izteg kolka', 'Začetni položaj: Ležimo z uporo na plečih (klop) pod utežjo, z nogami v širini bokov, kolke rahlo upognjene. Izvedba: Iz začetnega položaja počasi (1s) potiskamo boke naprej do popolne iztegnitve kolka, pri čemer stiskamo zadnjične mišice. Nato počasi (2s) vrnemo v začetni položaj. Priporočila: Gibanje izvajajte izključno v kolkih, brez pretirane ekstenzije hrbtenice. Pogoste napake: Zakrivljanje ledvenega dela hrbtenice, nezadostno stiskanje zadnjičnih mišic. Vaja znana tudi kot "hip thrust" ali "glute bridge".', 1, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Upogib kolka', 'Začetni položaj: Ležimo na hrbtu ali visimo na drogu, noge iztegnjene. Izvedba: Iz začetnega položaja počasi (1s) dvigujemo noge, pri čemer upogibamo kolke (kolena lahko ostanejo iztegnjena ali pokrčena). Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte stabilen ledveni del hrbtenice in aktivacijo trebušnih mišic. Pogoste napake: Dviganje ledvenega dela hrbta od podlage, nihanje z nogami. Vaja znana tudi kot "leg raise".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Vzpon na prste', 'ačetni položaj: Stojimo na robu stopnice ali dvignjene površine, tako da so pete v zraku, prstni del noge na podlagi. Izvedba: Iz položaja, kjer so pete spuščene pod nivo podlage (maksimalen razteg), počasi (1s) dvignemo pete čim višje s kontrakcijo mečnih mišic. Nato počasi (2s) spuščamo pete nazaj v začetni položaj. Priporočila: Izvajajte v polnem obsegu giba za maksimalen učinek. Pogoste napake: Premajhna amplituda giba, nagibanje telesa. Vaja znana tudi kot "calf raise".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Dorzalna fleksija stopala', 'Začetni položaj: Stojimo s hrbtom naslonjenim na steno, stopala približno korak stran od stene, noge rahlo pokrčene v kolenih. Teža je enakomerno porazdeljena po stopalih. Izvedba: Iz začetnega položaja počasi (1s) dvigujemo prste in sprednji del stopal od tal, pri čemer pete ostanejo trdno na tleh. V končnem položaju maksimalne dorzalne fleksije zadržimo 1-2 sekundi, nato počasi (2s) spustimo sprednji del stopal nazaj na tla (ne dotaknemo se tal). Priporočila: Za večji učinek poskusite zadržati končni položaj dlje časa (4-5 vdihov). Občutiti morate aktivacijo mišice tibialis anterior na sprednjem delu goleni. Pogoste napake: Premikanje bokov stran od stene, dvigovanje pet od tal, prenizka ali previsoka pozicija stopal od stene.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Zgibi v veso', 'Začetni položaj: Visimo na drogu z iztegnjenimi rokami, nadprijem v širini ramen ali širše. Izvedba: Iz popolnoma iztegnjenega položaja rok počasi (1s) potegnemo telo navzgor, dokler brada ne preseže droga. Nato počasi (2s) spuščamo telo nazaj v začetni položaj. Priporočila: Izvajajte gib s kontrolo in aktivacijo hrbtnih mišic, ne samo rok. Pogoste napake: Nihanje telesa, nepopolna iztegnitev rok v spodnjem položaju. Vaja znana tudi kot "pull-up".', 0, 3, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Odmik ramena', 'Začetni položaj: Sedimo na klopi s trupom nagnjenim naprej, roke z utežmi visijo proti tlom. Izvedba: Iz spuščenega položaja počasi (1s) odmikamo roke v stran do višine ramen. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte rahlo upognjene komolce in stiskajte lopatice. Pogoste napake: Dviganje rok nad višino ramen, pomoč s telesom. Vaja znana tudi kot "hip adduction".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Primik kolka', 'Začetni položaj: Ležimo na boku, spodnja noga iztegnjena, zgornja noga je prekrižana pred telesom. Izvedba: Iz začetnega položaja počasi (1s) dvigujemo spodnjo nogo proti stropu z aktivacijo primikalk kolka. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte medenico stabilno in fokus na mišicah notranjega dela stegna. Pogoste napake: Rotacija telesa, premik medenice. Vaja znana tudi kot "hip abduction".', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Odmik kolka', 'Začetni položaj: Ležimo na boku, spodnja noga rahlo upognjena, zgornja iztegnjena in poravnana s telesom. Izvedba: Iz poravnanega položaja počasi (1s) dvigujemo zgornjo nogo proti stropu, pri čemer ohranjamo nogo popolnoma iztegnjeno. Nato počasi (2s) spuščamo nazaj v začetni položaj. Priporočila: Ohranjajte medenico stabilno in stopalo v nevtralnem položaju. Pogoste napake: Rotacija noge, nagibanje zgornjega dela telesa.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (52, 'Izpadni korak', 'Začetni položaj: Stojimo vzravnano s stopali v širini bokov. Izvedba: Iz začetnega položaja naredimo dolg korak naprej in počasi (2s) spuščamo zadnje koleno proti tlom, dokler prednje stegno ni vzporedno s tlemi. Nato se z odrivom sprednje noge hitro (1s) vrnemo v začetni položaj. Priporočila: Ohranjajte pokončen trup in koleno poravnano s stopalom. Pogoste napake: Prednje koleno gre čez prste, nagibanje trupa naprej, premajhna amplituda spuščanja. Vaja znana tudi kot "lunge".', 0, 1, '/');

-- Metoda maksimalnih ekscentričnih kontrakcij - Method ID 55
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (55, 'Nordijski spust', 'Začetni položaj: Klečimo na blazini s stopali fiksiranimi (partner ali posebna opora), trup vzravnan, roke prekrižane na prsih ali ob telesu. Izvedba: Iz pokončnega klečečega položaja se ekscentrično (4-6s) spuščamo naprej, zadržujoč telo v ravni liniji od kolen do ramen. Spuščamo se, dokler lahko kontroliramo gib, nato uporabimo roke za pomoč pri dotiku tal. Koncentrična faza: Partner nam pomaga vrniti se v začetni položaj ali si pomagamo z rokami. Priporočila: Močno napnite trebušne mišice in zadnjico za stabilizacijo. Pogoste napake: Prepogibanje v bokih, prehitro spuščanje, izguba napetosti v jedru.', 0, 7, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (55, 'Počep z iztegnjenimi kolki', 'Začetni položaj: Stojimo z utežjo na ramenih, noge v širini ramen, stopala rahlo obrnjena navzven. Izvedba: Ohranjamo vzravnan hrbet in iz stoječega položaja se ekscentrično (4-6s) spuščamo do položaja, kjer so stegna vzporedna s tlemi ali nižje, pri čemer ohranjamo težo na petah. Koncentrična faza: Partner pomaga pri dvigu nazaj v začetni položaj ali razbremenimo težo in se sami dvignemo. Priporočila: Kolena ostanejo v liniji s stopali, hrbet raven, pogled usmerjen naprej. Pogoste napake: Premikanje kolen navznoter, krivljenje hrbta, dvigovanje pet od tal.', 0, 7, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (55, 'ATG razdeljeni počep', 'Začetni položaj: Stojimo v razkoraku (ena noga naprej, druga zadaj), sprednja noga je trdno na tleh, zadnja noga s prsti na tleh. Izvedba: Iz začetnega položaja se ekscentrično (4-6s) spuščamo naravnost navzdol, dokler zadnje koleno ne doseže tal ali se mu približa (ass-to-grass globina). Koncentrična faza: Partner nam pomaga vstati ali si pomagamo z dodatno oporo. Priporočila: Sprednje koleno naj ostane poravnano s stopalom, trup vzravnan. Pogoste napake: Nagibanje telesa naprej, premalo globok spust, nestabilen položaj stopala.', 0, 5, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (55, 'Jerrfrison upogib', 'Začetni položaj: Ležimo na trebuhu na napravi za upogib kolen, golenice so nameščene pod blazinico, roke trdno držijo opore. Izvedba: Partner nam pomaga dvigniti težo v izhodiščni položaj z upognjenimi koleni. Nato ekscentrično (4-6s) spuščamo težo z iztegovanje kolen. Koncentrična faza: Partner pomaga dvigniti težo nazaj v začetni položaj. Priporočila: Ohranjajte boke pritisnjene ob blazino, fokus na zadnji loži. Pogoste napake: Dvigovanje bokov, prehitro spuščanje, premajhen obseg giba.', 0, 5, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (55, 'Počep', 'Začetni položaj: Stojimo z utežjo na ramenih, noge v širini ramen. Izvedba: Iz stoječega položaja se ekscentrično (4-6s) spuščamo v globok počep, dokler stegna niso vzporedna s tlemi ali nižje. Kontroliramo celotno pot navzdol. Koncentrična faza: Partner ali dva partnerja pomagata pri dvigu nazaj v začetni položaj. Priporočila: Uporabljajte varnostne ročice v kletki in težo, ki je 20-30% večja od vašega maksimuma. Pogoste napake: Izguba ravnotežja, prehitro spuščanje, krivljenje hrbta.', 0, 5, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (55, 'Potisk iz prsi', 'Začetni položaj: Ležimo na klopci s pet-točkovno oporo, palico držimo v širini ramen, roke iztegnjene. Izvedba: Iz začetnega položaja ekscentrično (4-6s) spuščamo palico proti prsnemu košu, pri čemer kontroliramo celotno pot spuščanja. Koncentrična faza: Partner ali dva partnerja pomagata pri potisku nazaj v začetni položaj. Priporočila: Uporabljajte težo, ki je 20-30% večja od vašega običajnega maksimuma. Obvezna je prisotnost izkušenih varovalcev. Pogoste napake: Odbijanje palice od prsi, neenakomerna pot spuščanja, dviganje zadnjice od klopi.', 0, 5, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (55, 'Vzpon na prste', 'Začetni položaj: Stojimo na robu stopnice ali dvignjene platforme, prstni del stopala na podlagi, pete v zraku, utež držimo v rokah ali na ramenih. Izvedba: Partner pomaga pri dvigu na prste v začetni položaj (maksimalna kontrakcija mečnih mišic). Nato ekscentrično (4-6s) spuščamo pete pod nivo platforme do maksimalne raztegnitve mečnih mišic. Koncentrična faza: Partner pomaga pri dvigu nazaj v začetni položaj. Priporočila: Ohranjajte kolena rahlo upognjena ali iztegnjena (za različno obremenitev mečnih mišic). Pogoste napake: Izguba ravnotežja, prehitro spuščanje, premajhna amplituda giba.', 0, 5, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (55, 'Mrtvi dvig', 'Začetni položaj: Stojimo s palico pred nogami, noge v širini bokov, prijem na palici širši od nog. Izvedba: Partner pomaga dvigniti palico v pokončen položaj z iztegnjenimi koleni in kolki. Iz tega položaja ekscentrično (4-6s) spuščamo palico proti tlom s kontroliranim upogibanjem kolkov in kolen. Koncentrična faza: Partner pomaga pri dvigu nazaj v začetni položaj ali odložimo palico in ponovno začnemo. Priporočila: Ohranjajte raven hrbet skozi celoten gib, aktivirajte trebušni steznik. Pogoste napake: Krivljenje hrbta, prehitro spuščanje, izguba napetosti v zgornjem delu telesa.', 0, 5, '/');

-- Metoda maksimalnih izometričnih kontrakcij - Method ID 54
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (54, 'Počep', 'Začetni položaj: Stojimo v kletki z varnostnimi ročicami, noge v širini ramen, stopala rahlo obrnjena navzven. Izvedba: Utež dvignemo iz stojala in se postavimo v popolnoma vzravnan položaj. V tem položaju maksimalne kontrakcije stegenskih in zadnjičnih mišic zadržimo statično izometrično kontrakcijo 5 sekund. Ves čas dihamo kontrolirano in vzdržujemo močno napetost v jedru. Po končanem zadržanju varno odložimo utež nazaj na stojalo. Priporočila: Uporabite varnostne ročice, ohranjajte stabilen položaj trupa in aktivirane trebušne mišice. Pogoste napake: Nepopolna iztegnitev kolen in kolkov, premik telesa med zadržanjem, popuščanje v jedru. Vaje ne izvajajte do odpovedi brez varovanja.', 0, 4, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (54, 'Potisk iz prsi', 'Začetni položaj: Ležimo na klopi s pet-točkovno oporo (lopatice in zadnjica na klopi, obe stopali na tleh), palico držimo v širini ramen nad prsnim košem z iztegnjenimi rokami. Izvedba: Palico dvignemo iz stojala v položaj popolnoma iztegnjenih rok in zadržimo izometrično kontrakcijo 5 sekund v tem zgornjem položaju. V tej točki maksimalne aktivacije prsnih in ramenskih mišic vzdržujemo stabilen položaj in kontrolirano dihamo. Po končanem zadržanju varno odložimo utež nazaj na stojalo. Priporočila: Ohranjajte lopatice stisnjene skupaj. Pogoste napake: Upogibanje komolcev med zadržanjem, dvigovanje zadnjice s klopi, neenakomerna porazdelitev teže. Vedno imejte ob sebi varujoče osebe.', 0, 4, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (54, 'Mrtvi dvig', 'Začetni položaj: Stojimo vzravnano z nogami v širini bokov, palico držimo z nadprijemom pred telesom, roke iztegnjene, ramena potisnjena nazaj in navzdol. Izvedba: Palico dvignemo v končni položaj, kjer smo popolnoma vzravnani, kolki in kolena iztegnjeni, ramena potisnjena nazaj. V tem položaju maksimalne kontrakcije zadnje verige mišic zadržimo izometrično napetost 5 sekund. Vzdržujemo močno aktivacijo trebušnega steznika in kontrolirano dihanje. Po zadržanju varno odložimo utež na tla. Priporočila: Ohranjajte nevtralno hrbtenico in aktiviran trebušni steznik. Lopatice potiskajte navzdol in nazaj. Pogoste napake: Zaklon v ledvenem delu, popuščanje napetosti v ramenskem obroču, zadrževanje diha.', 0, 4, '/');

-- Metoda maksimalnih ekscentrično-koncentričnih kontrakcij - Method ID 56
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (56, 'Počep v smith kletki (nihanje)', 'Začetni položaj: Stojimo v smith kletki s palico nameščeno na zgornjem delu trapezastih mišic, noge v širini ramen ali nekoliko širše, stopala rahlo obrnjena navzven. Izvedba: Iz stoječega položaja se eksplozivno spustimo (0.5-1s) do položaja polčepa (kot v kolenu približno 90°), kjer takoj, brez ustavljanja, izkoristimo elastično energijo za eksploziven odriv navzgor (koncentrična faza 0.5s). Ključno je izkoriščanje elastičnosti mišic in vezivnih tkiv med hitrim prehodom iz ekscentrične v koncentrično fazo. Pri dvigu lahko dodamo še dodaten eksploziven potisk ob koncu gibanja. Priporočila: Nastavite varnostne zatiče v primerni višini, začnite z manjšo težo za občutek pravilnega tempa. Pogoste napake: Prepočasno spuščanje, ustavljanje v spodnji poziciji (izguba elastične energije), pretirano upogibanje hrbta, premajhna amplituda giba. Vaja zahteva dobro kontrolo telesa in predhodno obvladano tehniko klasičnega počepa.', 0, 4, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (56, 'Potisk iz prsi kletki (nihanje)', 'Začetni položaj: Ležimo na ravni klopi v smith kletki, s pet-točkovno oporo (lopatice stisnjene skupaj in pritisnjene ob klop, zadnjica na klopi, obe stopali trdno na tleh). Palico držimo v širini ramen ali nekoliko širše. Izvedba: Iz začetnega položaja z iztegnjenimi rokami eksplozivno spustimo (0.5-1s) palico proti prsnemu košu do točke, kjer je komolec približno v ravnini s trupom. V najnižji točki brez ustavljanja izkoristimo elastično energijo prsnih in ramenskih mišic za eksploziven potisk navzgor (koncentrična faza 0.5s). Telo deluje kot vzmet - spuščanje ustvari elastično energijo, ki jo takoj pretvorimo v potisk. Priporočila: Začnite z manjšo težo za osvojitev pravilnega ritma gibanja. Nastavite varnostne zatiče nekoliko nad nivojem prsi. Pogoste napake: Prehitro spuščanje palice, odbijanje palice od prsnega koša, pretirano ločevanje lopatic od klopi, izguba stabilnosti trupa. Vaja zahteva dobro predznanje klasičnega potiska s prsi.', 0, 4, '/');

-- Metoda razvoja eksplozivne moči - Method ID 57
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (57, 'Polčep', 'Začetni položaj: Stojimo v kletki s palico na ramenih, varnostne ročice nastavljene nekoliko pod višino polčepa. Noge v širini ramen, stopala rahlo obrnjena navzven. Izvedba: Spustimo se do položaja polčepa (kot v kolenu približno 120°), kjer ustvarimo prednapetost (zadržimo 1-2s). Nato brez zamaha ali nihanja eksplozivno (kot strela) izvedemo koncentrični del giba in potisnemo noge v popolno iztegnitev. Po izvedbi počasi odložimo utež na varnostne ročice, jo ponovno namestimo in pripravimo za naslednjo ponovitev. Pogoste napake: Prehitro spuščanje, premajhna eksplozivnost, pretirano upogibanje v kolenih (globok počep namesto polčepa).', 0, 6, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (57, 'Potisk iz prsi', 'Začetni položaj: Ležimo na klopi s pet-točkovno oporo, palica je na stojalih v višini iztegnjenih rok. Izvedba: Palico spustimo do položaja, kjer je približno 10-15 cm nad prsnim košem (ne do popolnega dotika). V tem položaju ustvarimo prednapetost (zadržimo 1-2s), nato eksplozivno potisnemo palico navzgor, kot da bi jo želeli vreči proti stropu. Po izvedbi kontrolirano odložimo palico na stojala in se pripravimo za naslednjo ponovitev. Pogoste napake: Spuščanje palice do prsi (izguba prednapetosti), počasen potisk, izguba stabilnosti trupa med eksplozivnim gibom.', 0, 6, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (57, 'Stopanje na skrinjo', 'Začetni položaj: Stojimo pred skrinjo ali platformo (višina približno do sredine stegna), držimo uteži ob telesu ali palico na ramenih. Izvedba: Eno nogo postavimo na skrinjo, pri čemer celotno stopalo stabilno počiva na površini. Ustvarimo prednapetost v quadricepsu (1-2s), nato se eksplozivno odrinemo in popolnoma iztegnemo stojno nogo. V najvišji točki lahko tudi drugo nogo dvignemo na skrinjo. Pogoste napake: Nestabilna postavitev stopala, nagibanje telesa naprej, pomanjkanje eksplozivnosti, pretirano upogibanje kolena stojne noge.', 0, 6, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (57, 'Izteg kolka', 'Začetni položaj: Ležimo na tleh ali na klopi za izteg kolka, zgornji del hrbta naslonjen na klop, stopala trdno na tleh, kolena upognjena približno 90°, utež nameščena na bokih. Izvedba: Iz začetnega položaja, kjer so boki nekoliko spuščeni, ustvarimo prednapetost v zadnjičnih mišicah (1-2s), nato eksplozivno potisnemo boke navzgor do popolne iztegnitve kolka. V najvišji točki močno stisnemo zadnjične mišice. Pogoste napake: Premajhna prednapetost, pretirano iztegovanje hrbtenice v ledvenem delu, pomanjkanje eksplozivnosti v gibu.', 0, 6, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (57, 'Upogib ramena', 'Začetni položaj: Stojimo vzravnano z utežmi v rokah pred telesom v višini ramen, dlani obrnjene naprej. Izvedba: Iz začetnega položaja ustvarimo prednapetost v ramenskih mišicah (1-2s), nato eksplozivno potisnemo uteži nad glavo do popolne iztegnitve rok. Gibanje mora biti izvedeno kot izstrelek. Po končanem gibu kontrolirano spustimo uteži nazaj v začetni položaj in se pripravimo za naslednjo ponovitev. Pogoste napake: Preveč upogibanja v hrbtenici, počasno izvajanje potiska, pomanjkanje prednapetosti.', 0, 6, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (57, 'Naopor', 'Začetni položaj: Visimo na drogu z iztegnjenimi rokami, prijem nekoliko širši od ramen. Izvedba: Iz visečega položaja rahlo napnemo hrbtne mišice in ustvarimo prednapetost v latisumusu (1-2s), nato se eksplozivno potegnemo navzgor, da bi skočimo nad drog. Cilj je doseči čim višjo točko v čim krajšem času. Po izvedbi se kontrolirano spustimo nazaj v začetni položaj. Priporočila: Za lažjo izvedbo lahko uporabite asistiranega trenažerja ali elastiko. Pogoste napake: Premalo prednapetosti, nihanje telesa namesto eksplozivnega potega, premajhna amplituda giba.', 0, 9, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (57, 'Nalog', 'Začetni položaj: Stojimo nad olimpijsko palico, stopala v širini bokov, palica nad sredino stopala, prijem nekoliko širši od ramen. Izvedba: Iz začetnega položaja z upognjenimi koleni in ravnim hrbtom najprej ustvarimo prednapetost v nogah in hrbtu (1-2s), nato eksplozivno izvedemo prvi del naloga (poteg) s hitrim iztegom kolen in kolkov. Ko palica doseže približno višino popka, eksplozivno rotiramo komolce pod palico in jo ujamemo na sprednji del ramen v položaju polčepa. Nato vstanemo v pokončni položaj. Priporočila: Začnite z lažjimi težami in postopoma povečujte. Fokus naj bo na hitrosti in eksplozivnosti, ne na teži. Pogoste napake: Premajhna eksplozivnost v začetnem potegu, prepozen podrivnik, izguba ravnotežja pri lovljenju palice.', 1, 7, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (57, 'Poteg', 'Začetni položaj: Stojimo nad olimpijsko palico, stopala v širini bokov, palica nad sredino stopala, širok prijem (skoraj do konca palice). Izvedba: Iz začetnega položaja z upognjenimi koleni in ravnim hrbtom najprej ustvarimo prednapetost v nogah in hrbtu (1-2s), nato eksplozivno izvedemo poteg s hitrim iztegom kolen in kolkov. Ko palica doseže najvišjo točko, se hitro spustimo pod njo (v položaj globokega počepa) in jo ujamemo z iztegnjenimi rokami nad glavo. Nato vstanemo v pokončni položaj z iztegnjenimi nogami in rokami. Priporočila: Zahteva dobro mobilnost ramen in gležnjev. Začnite z učenjem tehnike brez teže ali z leseno palico. Pogoste napake: Premajhna eksplozivnost v potegu, prepozen spust pod palico, nestabilnost v položaju globokega počepa.', 1, 8, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (57, 'Vzpon na prste', 'Začetni položaj: Stojimo na robu stopnice ali platforme, tako da so pete v zraku, prstni del stopala trdno na podlagi. Utež držimo v rokah ali na ramenih. Izvedba: Iz položaja, kjer so pete nekoliko spuščene pod nivo platforme, ustvarimo prednapetost v mečnih mišicah (1-2s), nato eksplozivno izvedemo dvig na prste do najvišje možne točke. V vrhu giba maksimalno stisnemo mečne mišice. Priporočila: Uporabljajte zmerne teže (40-60% 1RM) za ohranjanje eksplozivnosti giba. Pogoste napake: Premajhna prednapetost pred eksplozivnim gibom, neenakomerna porazdelitev teže na stopalih, izguba ravnotežja zaradi prehitre izvedbe.', 0, 6, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (57, 'Skok iz čepa (SJ - squat jump)', 'Izvedba: Začnemo v položaju polčepa s koleni upognjenimi pod 90°, stopala v širini ramen, roke lahko prekrižamo na prsih ali postavimo na boke. Iz tega statičnega položaja (brez predhodnega spuščanja ali zamaha) eksplozivno skočimo navzgor z maksimalno silo. Med skokom iztegnemo kolena, kolke in skočne sklepe. Pristanemo na oba nogi z rahlo pokrčenimi koleni. Testna komponenta: Meri se višina skoka z elektronskim sistemom (npr. senzorska podlaga) ali z označevanjem na steni. Rezultat je izražen v centimetrih. Višji skok pomeni večjo eksplozivno moč nog. Priporočila: Iz začetnega položaja ne smete narediti dodatnega upogiba (brez counter movement). Osredotočite se na eksploziven odriv. Izvedite 2-3 poskuse z odmorom med njimi. Funkcija: Test koncentrične eksplozivne moči nog brez izkoriščanja elastične energije.', 1, 6, '/');

-- Skoki - Method ID 59
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (59, 'Skok naprej čez oviro', 'Začetni položaj: Stojimo vzravnano pred oviro (višina 30-60 cm, prilagojena sposobnostim), stopala v širini bokov, roke ob telesu. Izvedba: Hitro se spustimo v polčep z zamahom rok nazaj (predpriprava, 0.5s), nato eksplozivno skočimo naprej in navzgor, pri čemer močno zamahnemo z rokami naprej in navzgor. Potrudimo se, da je trajektorija skoka optimalna - dovolj visoko, da čistimo oviro, a s poudarkom na horizontalnem premiku. Doskok izvedemo na obe nogi hkrati, z rahlo pokrčenimi koleni za absorpcijo sile. Po doskoku se vzravnamo in stabiliziramo položaj. Priporočila: Začnite z nižjimi ovirami in postopoma povečujte višino. Med vadbo se osredotočite na eksplozivnost odriva in mehkost doskoka. Pogoste napake: Premajhen začetni polčep, pomanjkanje koordinacije rok in nog, tog (trd) doskok z iztegnjenimi nogami, predklon pri doskoku, nezadostna višina skoka.', 0, 6, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (59, 'Skok nazaj čez nizko oviro ali stopnice', 'Začetni položaj: Stojimo vzravnano s hrbtom proti oviri ali stopnici (začnite z nižjo višino 20-40 cm), stopala v širini bokov, roke ob telesu. Izvedba: Hitro se spustimo v polčep z zamahom rok naprej (predpriprava, 0.5s), nato eksplozivno skočimo nazaj in navzgor, pri čemer močno zamahnemo z rokami nazaj in navzgor za pomoč pri ravnotežju. Pomembno je, da vzdržujemo dovolj višine za varno prečkanje ovire. Doskok izvedemo na obe nogi hkrati z rahlo pokrčenimi koleni za absorpcijo sile. Po doskoku se stabiliziramo in vzravnamo. Priporočila: Vedno začnite z zelo nizkimi ovirami, saj je vidno polje omejeno. Pred izvedbo preverite prostor za skokom. Prvič izvajajte ob pomoči partnerja. Pogoste napake: Obračanje glave nazaj med skokom (zmanjša koordinacijo), premajhna višina skoka, negotovost pri odrivu, nestabilen doskok, izguba ravnotežja pri doskoku.', 0, 6, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (59, 'Skok v stran čez oviro', 'Začetni položaj: Stojimo bočno ob oviri (višina 30-50 cm), stopala vzporedno v širini bokov, roke ob telesu, pogled usmerjen naprej. Izvedba: Hitro se spustimo v polčep z zamahom rok na nasprotno stran ovire (predpriprava, 0.5s), nato eksplozivno skočimo v stran čez oviro, pri čemer koordinirano zamahnemo z rokami v smeri skoka. Doskok izvedemo na obe nogi hkrati z rahlo pokrčenimi koleni za absorpcijo sile, trup ostaja vzravnan. Po doskoku se stabiliziramo, nato ponovimo v nasprotno smer (nazaj čez oviro). Priporočila: Izvajajte vajo v obe smeri za razvoj bilateralne moči in koordinacije. Začnite z nižjimi ovirami in postopoma povečujte višino. Osredotočite se na vzdrževanje pokončnega trupa skozi celoten gib. Pogoste napake: Prekomerno nagibanje trupa v stran, premajhna višina skoka, nepravilna postavitev stopal pri doskoku, preveč frontalno usmerjen odriv (namesto lateralno), neenakomerna izvedba v obe smeri.', 0, 6, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (59, 'Skok z nasprotnim gibanjem (CMJ - counter movement jump)', 'Izvedba: Stojimo vzravnano s stopali v širini ramen, roke ob telesu ali na bokih. Iz stoječega položaja se hitro spustimo v polčep (counter movement faza), nato takoj brez pavze eksplozivno skočimo navzgor do maksimalne višine. Spust in odriv morata biti tekoča, brez ustavljanja v spodnjem položaju. Med skokom popolnoma iztegnemo kolena, kolke in skočne sklepe. Pristanemo na oba nogi z rahlo pokrčenimi koleni. Vaja ni test: Uporabljamo za razvoj reaktivne moči in sposobnosti izkoriščanja cikla razteg-skrčitev. Priporočila: Osredotočite se na hiter prehod iz ekscentrične v koncentrično fazo. Spust naj bo hiter, vendar kontroliran. Izkoriščajte elastično energijo mišic. Funkcija: Razvoj reaktivne eksplozivne moči z izkoriščanjem elastične energije (stretch-shortening cycle).', 0, 6, '/');

-- Poskoki - Method ID 58
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (58, 'Poskoki na mestu', 'Začetni položaj: Stojimo vzravnano s stopali v širini bokov, roke sproščeno ob telesu, teža enakomerno porazdeljena na obe nogi. Izvedba: Izvedemo serijo hitrih, ritmičnih poskokov na mestu, pri čemer je poudarek na delu gležnjev in stopal. Med izvajanjem rahlo pokrčimo kolena (15-25°), vendar je glavni elastični impulz iz skočnega sklepa. Višina poskokov je nizka do srednja (5-15 cm od tal), pomemben je kratek kontaktni čas s tlemi (kot da bi bila tla vroča). Roke lahko ostanejo ob telesu ali izvajajo lahek soročen zamah za ravnotežje. Priporočila: Ohranjajte pokončen trup, mehko pristajajte na sprednji del stopal in takoj izvedite naslednji odskok. Poskoki naj bodo elastični in ne "težki". Pogoste napake: Predolg kontaktni čas s tlemi, pretirano upogibanje kolen (skok namesto poskok), neenakomeren ritem, pristajanje na pete, toga drža zgornjega dela telesa.', 0, 7, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (58, 'Poskoki čez nizko oviro', 'Začetni položaj: Stojimo vzravnano pred nizko oviro (višina 15-30 cm), stopala v širini bokov, roke sproščeno ob telesu. Izvedba: Izvedemo serijo hitrih, ritmičnih poskokov naprej in nazaj čez oviro, s poudarkom na kratkem kontaktnem času s tlemi. Začnemo z nizkim poskokom naprej čez oviro, takoj po doskoku (brez premora) izvedemo poskok nazaj na začetno mesto. Gibanje je neprekinjeno in ritmično, kot da bi skakali na elastični površini. Kolena so le rahlo pokrčena, glavni elastični impulz prihaja iz skočnega sklepa. Roke lahko izvajajo manjše koordinirane zamahe za ravnotežje. Priporočila: Osredotočite se na vzdrževanje konstantnega ritma in minimaliziranje časa na tleh. Pristajajte na sprednji del stopal z aktivnim delom stopala. Pogoste napake: Prepočasno izvajanje (ni elastičnega odziva), previsoki poskoki (postanejo skoki), premajhna frekvenca, pristajanje s ploskimi stopali ali na pete, prekinitve ritma med poskokom naprej in nazaj.', 0, 7, '/');

-- Globinski skoki - Method ID 60
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (60, 'Globinski skok iz skrinje', 'Začetni položaj: Stojimo vzravnano na robu stabilne skrinje ali dvignjene platforme (višina 30-75 cm, odvisno od treniranosti), stopala v širini bokov, pogled usmerjen naprej, roke ob telesu ali rahlo odročene za ravnotežje. Izvedba: S kontroliranim korakom (ne skokom) sestopimo s skrinje, tako da pristanemo istočasno na obe nogi. V trenutku dotika tal takoj amortiziramo doskok s polčepom (kot v kolenih približno 120-140°) in nato eksplozivno izvedemo maksimalen vertikalni skok navzgor. Kontaktni čas s tlemi mora biti čim krajši (0.15-0.25 sekunde). Pri odrivu koordinirano uporabimo zamah rok navzgor za povečanje višine skoka. Po doskoku kontrolirano amortiziramo in zaključimo gibanje. Priporočila: Začnite z nižjimi višinami (30 cm) in postopoma napredujte. Izvajajte na mehkejši, a stabilni površini (atletska steza, gumijasta podlaga). Med serijami omogočite dovolj počitka. Nikoli ne izvajajte do utrujenosti. Pogoste napake: Pretirano globok počep pri amortizaciji (predolg kontaktni čas), skok s skrinje namesto sestop, doskok na pete namesto na sprednji del stopala, premehka kolena pri doskoku (pretirano upogibanje), nepravilna drža telesa (predklon). Testna vrednost: Meri se višina vertikalnega skoka po doskoku ali kontaktni čas s tlemi.', 1, 7, '/');

-- Metode razvoja odriva koraka - Method ID 65
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (65, 'Tek s poudarjenim odrivom 40 m', 'Začetni položaj: Stojimo vzravnano v srednjem atletskem položaju, pripravljen za tek. Izvedba: Začnemo s tekaškim gibanjem, pri čemer posebej poudarimo fazo odriva pri vsakem koraku. Odrivna noga se popolnoma iztegne v kolenu, kolku in skočnem sklepu, medtem ko je telo rahlo nagnjeno naprej. Aktivno odrivanje je poudarjeno bolj kot hitrost koraka. Pri vsakem odrivu občutimo močnejši potisk s podlago, zamašna noga pa izvede amplitudno večji zamah naprej. Tek izvajamo po ravni površini v dolžini 40 metrov. Priporočila: Osredotočite se na kakovost vsakega odriva, ne na hitrost teka. Poskušajte občutiti "odlepljanje" od tal pri vsakem koraku. Pogoste napake: Prekratki koraki, pomanjkanje popolne ekstenzije odrivne noge, pretirano nagibanje telesa naprej, pomanjkanje koordinacije rok in nog.', 0, 4, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (65, 'Štart iz bloka 20 m', 'Začetni položaj: Postavimo se v atletski štartni blok s pravilno nastavitvijo za našo telesno višino. Sprednja noga je približno 2 stopali za štartno črto, zadnja noga še 1.5 stopala za sprednjo. Prsti obeh nog se dotikajo tal, roke so postavljene za štartno črto v širini ramen. Izvedba: Na štartni signal eksplozivno odrinemo iz bloka z močnim potiskom obeh nog, istočasno zamahom rok in aktivnim dvigom trupa v nizek tekaški položaj. Prvih 5-10 metrov tečemo v izrazitem naklonu telesa naprej (približno 45°), nato postopoma prehajamo v pokončnejši položaj. Celotna razdalja je 20 metrov. Priporočila: Fokus naj bo na eksplozivnem začetnem impulzu in ohranjanju pospeševanja skozi celotno razdaljo. Pogoste napake: Prehitro dvigovanje v pokončen položaj, nekoordinirano delo rok in nog, premajhna sila potiska v štartne bloke, nezadostno pospeševanje po začetnem odrivu.', 1, 4, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (65, 'Tek v oteženih pogojih 30 m', 'Začetni položaj: Stojimo vzravnano, pripravljeni za tek, s pritrjeno dodatno obremenitvijo (vlečna padala, elastike, obtežilni jopič 5-10% telesne teže ali partner, ki nas rahlo zadržuje z elastiko). Izvedba: Tečemo 30 metrov z maksimalnim naporom proti dodatnemu uporu. Posebej poudarimo močan odriv, aktivno delo rok in vzdrževanje pravilne tekaške drže kljub dodatnemu uporu. Gibanje je počasnejše kot pri običajnem teku, vendar mora biti tehnično pravilno izvedeno. Priporočila: Začnite z manjšo dodatno obremenitvijo in postopoma povečujte. Osredotočite se na ohranjanje pravilne tekaške tehnike kljub uporu. Pogoste napake: Pretirano nagibanje naprej, skrajšanje dolžine koraka, izguba koordinacije, pretirano napenjanje ramenskega obroča, nepravilna drža glave.', 0, 4, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (65, 'Tek s skokom na vsako 3', 'Začetni položaj: Stojimo vzravnano, pripravljeni za tek. Izvedba: Začnemo teči in pri vsakem tretjem koraku izvedemo poudarjen vertikalni skok z nogo, ki je trenutno v fazi odriva. Odrivno nogo popolnoma iztegnemo, druga noga izvede izrazit visok dvig kolena. Pri skoku uporabimo aktiven zamah rok navzgor. Po pristanku takoj nadaljujemo s tekaškim ritmom in pri naslednjem tretjem koraku ponovno izvedemo skok. Priporočila: Ohranjajte tekoč ritem med običajnimi koraki in skoki. Skoki naj bodo eksplozivni, vendar kontrolirani. Pogoste napake: Izgubljanje ritma štetja, premajhna višina skoka, pretrdo pristajanje po skoku, izguba tekaškega ritma po vsakem skoku, pomanjkanje koordinacije rok pri skoku.', 0, 4, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (65, 'Troskok iz sonožnega odriva TTT', 'Začetni položaj: Stojimo za označeno črto, stopala vzporedno v širini bokov, roke pripravljene za zamah nazaj. Izvedba: Začnemo s sonožnim odrivom naprej, pri čemer močno zamahnemo z rokami naprej in navzgor. Po prvem doskoku (na eno nogo) izvedemo drugi skok z isto nogo (korak-poskok), nato pa še tretji skok z drugo nogo in pristanemo sonožno. Celotna sekvenca je torej: sonožni odriv → doskok na eno nogo → skok z isto nogo → doskok na drugo nogo → končni sonožni doskok. Cilj je doseči čim večjo skupno razdaljo treh povezanih skokov. Meri se razdalja od štartne črte do pete pri končnem doskoku. Priporočila: Osredotočite se na horizontalno hitrost in eksploziven odriv pri vsakem skoku. Ohranjajte aktivno držo telesa skozi celotno sekvenco. Pogoste napake: Prestop štartne črte, neenakomerna razporeditev moči med skoki, preveč vertikalno usmerjen prvi skok, nestabilen končni doskok.', 1, 6, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (65, 'Deseteroskok', 'Začetni položaj: Stojimo za označeno črto, stopala vzporedno v širini bokov, roke ob telesu. Izvedba: Začnemo s sonožnim odrivom naprej (ali enonožnim, odvisno od protokola), nato nadaljujemo z alternativnim odrivanjem z levo in desno nogo, podobno kot pri skakanju "po eni nogi". Skupno izvedemo 10 povezanih skokov, pri čemer skušamo z vsakim skokom doseči čim večjo razdaljo. Po zadnjem, desetem skoku, pristanemo sonožno ali na eno nogo (odvisno od protokola). Cilj je doseči največjo skupno razdaljo z 10 povezanimi skoki. Priporočila: Ohranjajte ritem in vzdrževajte eksplozivnost tudi pri zadnjih skokih. Pomembna je pravilna tehnika doskoka in odriva pri vsakem skoku. Pogoste napake: Neenakomerna dolžina skokov, padec eksplozivnosti proti koncu sekvence, pretirano vertikalni skoki namesto horizontalnih, nestabilen položaj trupa med skoki, nepravilna koordinacija rok.', 0, 7, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (65, 'Skok v daljino z mesta TTT', 'Začetni položaj: Stojimo za označeno črto, stopala vzporedno v širini bokov ali nekoliko širše, roke pripravljene za zamah nazaj, kolena rahlo pokrčena. Izvedba: Hitro spustimo boke nazaj in navzdol v polčep z istočasnim zamahom rok nazaj. Nato eksplozivno skočimo naprej z močnim iztegovanjem kolen, kolkov in gležnjev, koordiniranim z zamahom rok naprej in navzgor. V zraku prinesemo noge naprej, da optimiziramo doskok. Pristanemo na obe nogi z rahlo pokrčenimi koleni, roke iztegnemo naprej za ravnotežje. Meri se razdalja od štartne črte do pete pri doskoku. Priporočila: Za maksimalen rezultat uskladite močan odriv nog s koordiniranim zamahom rok. Aktivno prinesite noge naprej pred pristanek. Pogoste napake: Prestop štartne črte, prekratek začetni zalet (premajhna amplituda polčepa), neuporaba rok za zamah, pasiven položaj nog med letom, padanje nazaj pri doskoku.', 1, 4, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (65, 'Šprint letečih 20m', 'Izvedba: Atlet začne s tekom iz stoječega starta in pospeševuje na razdalji 30-40 metrov. Ko doseže maksimalno hitrost, preči 20-metrski testni odsek, ki je označen s stožci ali elektronskim sistemom merjenja. Pomembno je, da atlet doseže maksimalno hitrost pred vstopom v testni odsek in jo vzdržuje skozi celotno testno razdaljo. Testna komponenta: Meri se čas preteka 20-metrskega odseka z elektronskim časomerom ali ročno s štoparico (na 0,01s natančno). Rezultat je izražen v sekundah. Krajši čas pomeni večjo maksimalno hitrost. Priporočila: Pred testom izvedite temeljito ogrevanje in nekaj pospeševalnih tekov. Zagotovite dovolj dolg zaletal pred testnim odsekom. Testni pogoji naj bodo standardizirani (podlaga, vreme). Funkcija: Test maksimalne tekaške hitrosti brez vpliva pospeševalne faze.', 1, 4, '/');

-- Metode razvoja frekvence koraka - Method ID 66
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (66, 'Nizek skiping na hitrostni lestvi (obe nogi 1 kvadrat)', 'Začetni položaj: Stojimo vzravnano pred začetkom hitrostne lestve (koordinacijske lestve), ki je položena na tleh. Roke so v naravnem tekaškem položaju, pogled usmerjen naprej. Izvedba: Z maksimalno frekvenco izvajamo nizek skiping, pri čemer v vsak kvadrat lestve postavimo obe nogi (desna-leva, desna-leva). Stopala dvigujemo le 3-5 cm od tal, fokus je na hitrem dotiku in dvigu od podlage. Roke izvajajo koordiniran tekaški gib s komolci upognjenimi pod 90°. Gibanje mora biti izjemno hitro, s kratkim kontaktnim časom s tlemi. Priporočila: Osredotočite se na hitrost nog, ne na višino dviga. Vadbo izvajajte v serijah po 4-6 ponovitev z zadostnim počitkom (30-60s). Pogoste napake: Previsoko dvigovanje stopal, prepočasen ritem, gledanje v tla namesto naprej, neaktivno delo rok, prestopanje kvadratov.', 0, 3, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (66, 'Nizek skiping na hitrostni lestvi (vsaka noga svoj kvadrat)', 'Začetni položaj: Stojimo vzravnano pred začetkom hitrostne lestve, roke v naravnem tekaškem položaju. Izvedba: Z maksimalno frekvenco izvajamo nizek skiping, pri čemer v vsak kvadrat lestve postavimo eno nogo (ena noga na kvadrat). To zahteva še hitrejšo frekvenco koraka kot prejšnja različica. Stopala dvigujemo minimalno od tal (3-5 cm), fokus je izključno na frekvenci gibanja. Roke sledijo naravnemu tekaškemu gibanju in podpirajo ritem nog. Priporočila: Začnite počasneje za osvojitev pravilnega vzorca, nato postopoma povečujte hitrost do maksimalne. Vadbo izvajajte v kratkih serijah (5-10 sekund maksimalnega napora). Pogoste napake: Izguba ritma med izvedbo, previsoko dvigovanje stopal, nenatančno postavljanje stopal v kvadrate, pretirano napenjanje zgornjih telesnih segmentov.', 0, 3, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (66, 'Cepetanje 30s', 'Začetni položaj: Stojimo vzravnano s stopali v širini bokov, roke pokrčene v komolcih pod 90°, pripravljene za tekaško gibanje. Izvedba: Na mestu začnemo izvajati ekstremno hitro izmenjavanje stopal, kot da bi tekli na mestu, vendar s poudarkom na maksimalni frekvenci in minimalnem dvigu stopal od tal (1-2 cm). Gibanje izvira predvsem iz skočnega sklepa in spodnjega dela noge. Zgornji del telesa ostaja stabilen in sproščen. Izvajamo neprekinjeno 30 sekund z maksimalno možno frekvenco. Priporočila: Osredotočite se na konstantno frekvenco skozi celoten interval. Poskusite doseči več kot 4 kontakte na sekundo. Izvedite 2-4 serije s počitkom 1-2 minuti med serijami. Pogoste napake: Padec frekvence proti koncu intervala, previsoko dvigovanje stopal, preveč togo gibanje v zgornjem delu telesa, neaktivno delo rok.', 0, 3, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (66, 'Visoki skiping ob steni 15s', 'Začetni položaj: Stojimo vzravnano približno 30-40 cm od stene, obrnjeni proti njej. Roke so iztegnjene in se rahlo dotikajo stene v višini ramen za stabilizacijo. Izvedba: Izvajamo visoki skiping na mestu z maksimalno frekvenco, pri čemer kolena dvigujemo do višine bokov ali višje. Prstni del stopala je aktivno uporabljen za hiter odriv od tal. Zgornji del telesa je stabilen, rahlo nagnjen naprej in podprt z rokami na steni. Neprekinjeno izvajamo 15 sekund z maksimalno frekvenco. Priporočila: Fokusirajte se na aktivno spuščanje noge po dvigu (ne samo na dvigovanje) in hiter odriv od tal. Izvajajte 3-5 serij s 45-60 sekundami počitka. Pogoste napake: Premajhna višina dviga kolena, prepočasno spuščanje noge po dvigu, izguba ritma, pretirano naslanjanje na steno, padec frekvence proti koncu intervala.', 0, 3, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (66, 'Pospeševanje s hitrimi koraki 50m', 'Začetni položaj: Stojimo vzravnano v srednjem atletskem položaju na začetku 50-metrske razdalje. Izvedba: Začnemo teči s kratkimi, hitrimi koraki in postopoma povečujemo dolžino koraka, medtem ko ohranjamo visoko frekvenco. V prvih 10-15 metrih je poudarek izključno na maksimalni frekvenci korakov (kratki, hitri koraki), nato postopoma prehajamo v normalen tekaški korak, vendar še vedno s poudarkom na visoki frekvenci. Zaključnih 10-15 metrov tečemo z optimalno kombinacijo dolžine in frekvence koraka. Priporočila: Osredotočite se na aktivno delo stopal in kratek kontaktni čas s tlemi. Izvajajte 3-5 ponovitev s popolnim odmorom (2-3 minute) med ponovitvami. Pogoste napake: Prehiter prehod v dolg korak, padec frekvence med pospeševanjem, pretirano nagibanje telesa naprej, neučinkovito delo rok.', 0, 8, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (66, 'Supramaksimalna hitrost', 'Začetni položaj: Stojimo v srednjem atletskem položaju, pripravljeni za tek. Za nami stoji partner z elastično vrvjo, katere drugi konec je pritrjen okoli našega pasu. Izvedba: Partner nas najprej rahlo potegne naprej (asistiran zagon), nato začnemo teči z maksimalno frekvenco koraka. Partner vzdržuje rahel napetost elastike, ki nam pomaga doseči hitrost, višjo od naše običajne maksimalne hitrosti (5-10% višja hitrost). Osredotočeni smo na ohranjanje visoke frekvence koraka in pravilne tekaške tehnike. Priporočila: Elastika naj omogoča le rahlo pomoč, ne sme prevzeti večine dela. Ohranjajte pravilno tekaško tehniko kljub povečani hitrosti. Izvajajte 3-4 ponovitve s popolnim odmorom (3-4 minute). Pogoste napake: Pretirano nagibanje telesa naprej, izguba koordinacije zaradi previsoke hitrosti, pasivnost in prepuščanje elastiki, da opravi večino dela.', 0, 9, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (66, 'Hitra noga', 'Začetni položaj: Stojimo vzravnano, roke v tekaškem položaju, pripravljeni za gibanje naprej. Izvedba: Začnemo z nizkim tekaškim gibanjem, pri čemer izvajamo hitre, kratke korake z minimalnim dvigom nog od tal. Štejemo korake in pri vsakem tretjem koraku izvedemo en visok skiping (visok dvig kolena skoraj do višine bokov). Takoj po visokem skipingu nadaljujemo z dvema hitrima, nizkima korakoma in nato ponovno en visok skiping. Vzorec "dva nizka, en visok" kontinuirano ponavljamo vzdolž določene razdalje. Ritem mora biti konstanten in hiter, prehod med nizkimi koraki in visokim skipingom mora biti tekoč. Priporočila: Osredotočite se na vzdrževanje visoke frekvence tudi pri nizkih korakih. Visok skiping naj bo eksploziven, z aktivnim spuščanjem noge. Izvajajte 3-4 ponovitve z zadostnim odmorom (1-2 minuti). Pogoste napake: Izguba vzorca štetja, premajhna razlika med nizkimi koraki in visokim skipingom, padec frekvence med izvajanjem, nekoordinirano delo rok in nog pri prehodu med vzorci korakov.', 0, 4, '/');

-- Metode razvoja koordinacije teka - Method ID 69
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (69, 'Nizki skiping', 'Začetni položaj: Stojimo vzravnano s stopali v širini bokov, roke pokrčene v komolcih pod kotom 90°, pripravljene za naravno tekaško gibanje. Izvedba: Začnemo izvajati tekaško gibanje na mestu ali z napredovanjem naprej, pri čemer dvigujemo stopala le 10-15 cm od tal. Pomemben je aktivni odriv s sprednjim delom stopala in hitro izmenjavanje nog. Roke izvajajo normalno tekaško gibanje, koordinirano z nogami. Trup je vzravnan, pogled usmerjen naprej. Priporočila: Fokusirajte se na elastičen odriv s sprednjim delom stopala in hiter ritem. Vadbo izvajajte kot del dinamičnega ogrevanja. Pogoste napake: Dvigovanje pet pri odrivu, previsoko dvigovanje stopal, preveč toga drža zgornjega dela telesa, neusklajeno delo rok z nogami.', 0, 2, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (69, 'Srednji skiping', 'Začetni položaj: Stojimo vzravnano s stopali v širini bokov, roke pokrčene v komolcih pod kotom 90°. Izvedba: Izvajamo tekaško gibanje na mestu ali z napredovanjem naprej, pri čemer kolena dvigujemo do višine približno polovice razdalje med tlemi in boki (srednja višina). Aktivno pritiskamo s sprednjim delom stopala ob tla pri vsakem koraku. Roke sledijo naravnemu tekaškemu gibanju, usklajeno z ritmom nog. Trup ostaja vzravnan, aktiviran trebušni steznik. Priporočila: Vzdržujte enakomeren ritem in enakomerno višino dviga kolen. Vadbo izvajajte kot del dinamičnega ogrevanja ali tehničnega treninga. Pogoste napake: Neenakomerna višina dviga kolen, pasivno delo stopal pri odrivu, nagibanje trupa nazaj, premajhna aktivacija trebušnega steznika.', 0, 2, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (69, 'Visoki skiping', 'Začetni položaj: Stojimo vzravnano s stopali v širini bokov, roke pokrčene v komolcih pod kotom 90°. Izvedba: Izvajamo tekaško gibanje z izrazitim dvigom kolen do višine bokov ali višje. Vsak korak je poudarjen z aktivnim pritiskom sprednjega dela stopala ob tla. Roke aktivno spremljajo gibanje z amplitudnim zamahom, sinhroniziranim z nogami. Trup je vzravnan, trebušne mišice aktivirane za stabilizacijo. Priporočila: Fokusirajte se na maksimalen dvig kolena in aktiven spust noge na tla. Vzdržujte pokončen trup brez nagibanja nazaj. Pogoste napake: Nagibanje trupa nazaj, pasivno delo stopal, prekratek korak po dvigu kolena, nepopoln dvig kolena do želene višine, nekoordinirano delo rok in nog.', 0, 2, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (69, 'A-skip', 'Začetni položaj: Stojimo vzravnano s stopali v širini bokov, roke v tekaškem položaju. Izvedba: Izvajamo visoki skiping z dodatnim elementom - ko koleno doseže najvišjo točko (v višini bokov), aktivno potisnemo stopalo navzdol proti tlom z iztegnjenim gležnjem (kot da bi hoteli "udariti" v tla). To ustvari karakteristično A-obliko noge med gibanjem. Roke aktivno sledijo tekaškemu gibanju, usklajeno z nogami. Trup ostaja vzravnan. Priporočila: Osredotočite se na hiter spust stopala po dvigu kolena in aktiven pritisk s sprednjim delom stopala ob tla. Pogoste napake: Premehek spust stopala na tla, premajhen dvig kolena, nekoordinirano gibanje rok in nog, izguba ritma med izvedbo.', 0, 2, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (69, 'B-skip', 'Začetni položaj: Stojimo vzravnano s stopali v širini bokov, roke v tekaškem položaju. Izvedba: Začnemo podobno kot pri A-skipu z dvigom kolena do višine bokov, vendar nato dodamo še en element - ko koleno doseže najvišjo točko, iztegnemo nogo naprej in navzdol (kot brcanje), preden jo spustimo na tla. Gibanje ustvari karakteristično B-obliko noge. Ob spustu stopala aktivno zagrabimo tla s sprednjim delom stopala. Roke aktivno sledijo naravnemu tekaškemu gibanju. Priporočila: Fokusirajte se na kontrolirano iztegovanje noge po dvigu kolena in aktiven spust na tla. Pogoste napake: Pretirano iztegovanje noge naprej (preveč agresiven zamah), pomanjkanje aktivnega spusta stopala, izguba ritma, nepopoln začetni dvig kolena, neusklajeno delo rok.', 0, 2, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (69, 'Grabljenje', 'Začetni položaj: Stojimo vzravnano s stopali v širini bokov, roke v tekaškem položaju. Izvedba: Gibanje se začne z zamahom iztegnjene noge naprej in navzgor, kot da bi želeli s prsti na nogi "pograbiti" zrak pred seboj. Ko noga doseže najvišjo točko (stopalo v višini kolena druge noge), aktivno potisnemo stopalo navzdol in nazaj, kot da bi grabili zemljo pod seboj. Poudarek je na močnem potegu stopala nazaj ob stiku s tlemi. Roke izvajajo naravno tekaško gibanje, koordinirano z nogami. Priporočila: Osredotočite se na aktivno grabljenje tal s sprednjim delom stopala in poteg nazaj, ne le na postavljanje noge. Pogoste napake: Premajhen zamah noge naprej, pasivno postavljanje stopala na tla (brez grabljenja), prevelik nagib trupa naprej, nekoordinirano delo rok.', 0, 2, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (69, 'Škarje', 'Začetni položaj: Stojimo vzravnano s stopali v širini bokov, roke v tekaškem položaju. Izvedba: Izvajamo tekaško gibanje, pri katerem ena noga izvede dolg, nizek korak naprej z iztegnjenim kolenom (skoraj kot izpadni korak), medtem ko druga noga naredi kratek korak nazaj. Nato menjamo položaj nog s "škarjastim" gibanjem, podobnim gibanju škarij. Obe nogi sta večino časa skoraj iztegnjeni. Roke sledijo naravnemu tekaškemu gibanju. Gibanje naj bo tekoče in kontinuirano naprej. Priporočila: Fokusirajte se na dolg korak naprej z aktivnim prenosom teže in tekoče menjavanje položaja nog. Pogoste napake: Prekratek korak naprej, upogibanje kolena sprednje noge, previsok položaj težišča, izguba ritma pri menjavanju nog, neusklajeno delo rok.', 0, 2, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (69, 'Jogging poskoki', 'Začetni položaj: Stojimo vzravnano s stopali v širini bokov, roke v tekaškem položaju. Izvedba: Izvajamo lahkoten tek z dodanim elementom poskoka pri vsakem koraku. Pri vsakem odrivu se nekoliko višje odrinemo od tal, kot pri običajnem teku, vendar ne tako visoko kot pri skokih. Poudarek je na mehkem, elastičnem doskoku na sprednji del stopala in takojšnjem odrivu v naslednji korak. Roke sledijo naravnemu tekaškemu gibanju, usklajeno z ritmom poskokov. Trup je vzravnan. Priporočila: Osredotočite se na elastičen odriv in mehak doskok. Vzdržujte enakomeren ritem in višino poskokov. Pogoste napake: Pretrdo pristajanje na pete, neenakomerna višina poskokov, izguba ritma, pretirano upogibanje kolen pri doskoku, nekoordinirano delo rok.', 0, 2, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (69, 'Zametavanje', 'Začetni položaj: Stojimo vzravnano s stopali v širini bokov, roke v tekaškem položaju. Izvedba: Izvajamo tekaško gibanje, pri katerem poudarimo zamah pete proti zadnjici pri vsakem koraku. Pete aktivno potiskamo proti zadnjici, kot da bi jo želeli udariti s peto. Kolena ostajajo usmerjena navzdol, ne dvigujemo jih pretirano naprej. Roke sledijo naravnemu tekaškemu gibanju. Trup je vzravnan. Priporočila: Fokusirajte se na aktiven zamah pete proti zadnjici in elastičen odriv s sprednjim delom stopala. Pogoste napake: Pretirano dvigovanje kolen naprej, nepopoln zamah pete do zadnjice, nagibanje trupa naprej, neusklajeno delo rok, pasivno delo stopal pri odrivu.', 0, 2, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (69, 'Nizki skiping z visokim na vsako 3', 'Začetni položaj: Stojimo vzravnano s stopali v širini bokov, roke v tekaškem položaju. Izvedba: Začnemo z izvajanjem nizkega skipinga, pri čemer štejemo korake. Pri vsakem tretjem koraku izvedemo en visok skiping (visok dvig kolena), nato nadaljujemo z dvema nizkima. Vzorec "dva nizka, en visok" kontinuirano ponavljamo vzdolž določene razdalje. Roke sledijo naravnemu tekaškemu gibanju, usklajeno z nogami. Trup ostaja vzravnan. Priporočila: Vzdržujte enakomeren ritem in jasno razliko med nizkimi in visokim skipingom. Visoki skiping naj bo izrazit, z dvigom kolena do višine bokov. Pogoste napake: Izguba vzorca štetja, premajhna razlika med nizkimi in visokim skipingom, padec kakovosti tehnike proti koncu vaje, nekoordinirano delo rok pri prehodu med vzorci skipinga.', 0, 2, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (69, 'Nizki skiping z visokim na vsako 5', 'Začetni položaj: Stojimo vzravnano s stopali v širini bokov, roke v tekaškem položaju. Izvedba: Začnemo z izvajanjem nizkega skipinga, pri čemer štejemo korake. Pri vsakem petem koraku izvedemo en visok skiping (visok dvig kolena), nato nadaljujemo s štirimi nizkimi. Vzorec "štirje nizki, en visok" kontinuirano ponavljamo vzdolž določene razdalje. Roke sledijo naravnemu tekaškemu gibanju, usklajeno z nogami. Trup ostaja vzravnan. Priporočila: Vzdržujte enakomeren ritem in jasno razliko med nizkimi in visokim skipingom. Vadba zahteva dobro koncentracijo za štetje korakov. Pogoste napake: Izguba vzorca štetja, premajhna razlika med nizkimi in visokim skipingom, padec kakovosti tehnike proti koncu vaje, nekoordinirano delo rok pri prehodu med vzorci skipinga.', 0, 2, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (69, 'Skiping z zadrževanjem kolena na 3', 'Začetni položaj: Stojimo vzravnano s stopali v širini bokov, roke v tekaškem položaju. Izvedba: Začnemo z izvajanjem običajnega skipinga srednje višine, pri čemer štejemo korake. Pri vsakem tretjem koraku visoko dvignemo koleno (do višine bokov) in ga zadržimo v tem položaju za trenutek (približno 0,5 sekunde), preden nadaljujemo z gibanjem. Med zadrževanjem kolena ohranjamo ravnotežje in stabilen trup. Vzorec "dva običajna, en zadržan". Roke sledijo naravnemu tekaškemu gibanju, vendar se pri zadržanem koraku nekoliko umirijo. Priporočila: Fokusirajte se na dobro ravnotežje pri zadrževanju kolena in hiter prehod nazaj v tekaški ritem. Pogoste napake: Prekratko zadrževanje kolena, izguba ravnotežja med zadrževanjem, padec v ritmu po zadržanem koraku, nagibanje trupa nazaj pri visokem dvigu kolena, neusklajeno delo rok z zadrževanjem kolena.', 0, 2, '/');

-- Metode gibljivosti stat klas - Method ID 61
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (61, 'Razteg glavnih mišičnih skupin', 'Izvedba: Statični razteg pomembnejših mišičnih skupin (zadnja loža, kvadriceps, glutes, prsne mišice, ramenski obroč, meča) z zadržanjem pozicije 15-30 sekund na razteg. Vsak razteg izvedemo do točke rahlega nelagodja, vendar brez bolečine. Med raztegom dihamo globoko in enakomerno. Priporočila: Razteg izvajajte postopoma brez sunkovitih gibov. Osredotočite se na 6-8 glavnih mišičnih skupin. Funkcija: Povečanje gibljivosti in sproščanje napetosti v pogosto obremenjenih mišicah.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (61, 'Razteg vseh mišičnih skupin', 'Izvedba: Celovit statični razteg vseh večjih mišičnih skupin telesa, vključno z vratom, rameni, rokami, trupom, boki, nogami in gležnji. Vsak razteg držimo 15-30 sekund. Začnemo z manjšimi mišičnimi skupinami in napredujemo do večjih. Med raztegom vzdržujemo sproščeno dihanje. Priporočila: Namenite 15-20 minut za celoten program. Ne pozabite na manjše mišične skupine kot so zapestja in prsti. Funkcija: Celovito ohranjanje in izboljšanje gibljivosti celotnega telesa.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (61, 'Most', 'Izvedba: Ležimo na hrbtu s pokrčenimi koleni, stopala na tleh v širini bokov. Dlani postavimo ob ušesa s prsti obrnjenimi proti ramenom. Počasi se dvignemo v most s prenosom teže na roke in noge. Zadržimo pozicijo 15-30 sekund. Priporočila: Pred izvedbo izvedite temeljito ogrevanje. Če je polni most prezahteven, začnite z mostom na ramenih. Osredotočite se na aktivno potiskanje tal z rokami. Funkcija: Razteg sprednje verige telesa in krepitev zadnje verige, izboljšanje gibljivosti hrbtenice.', 0, 3, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (61, 'Zvinek s palico', 'Izvedba: Stojimo vzravnano z nogami v širini ramen, v rokah držimo palico (olimpijska palica ali lesena palica) s čim širšim prijemom v predročenju. Počasi dvignemo roke nad glavo in nato še naprej nazaj, da dosežemo zaročenje, ne da bi spustili palice. Med celotnim gibanjem roke ostajajo iztegnjene. Ko dosežemo zaročenje, se v obratni smeri vrnemo v začetni položaj. Testna komponenta: Meri se razdalja med rokami na palici pri najožjem možnem prijemu, ki še omogoča izvesti celoten krog gibanja (iz predročenja preko nadročenja v zaročenje). Manjša razdalja med rokami pomeni boljšo gibljivost ramen. Priporočila: Gibanje naj bo počasno in kontrolirano. Ne prisilite prehoda, če čutite bolečino v ramenih. Funkcija: Test gibljivosti ramenska obroča v sagitalni ravnini.', 1, 3, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (61, 'Sedeči predklon', 'Izvedba: Sedimo na tleh z iztegnjenimi nogami, stopala skupaj in pod pravim kotom. Hrbet je vzravnan, roke iztegnjene pred telesom. Počasi se predklonimo naprej s poudarkom na upogibanju v kolkih (ne v hrbtenici), in dosežemo najdaljšo možno razdaljo z rokami proti stopalom. Zadržimo končni položaj 2-3 sekunde. Testna komponenta: Meri se razdalja od konic prstov rok do podplatov stopal. Če prsti ne dosežejo stopal, je vrednost pozitivna (deficitarna gibljivost). Če prsti presežejo stopala, je vrednost negativna (dobra gibljivost). Rezultat se bere v centimetrih. Priporočila: Predklon izvajajte počasi brez sunkovitih gibov. Kolena naj ostanejo na tleh skozi celotno izvedbo. Funkcija: Test gibljivosti zadnje lože nog in ledvenega dela hrbtenice.', 1, 3, '/');

-- Metode gibljivosti gama relaksacija - Method ID 62
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (62, 'Razteg glavnih mišičnih skupin', 'Izvedba: Tehnika treh progresivnih amplitud v eni ponovitvi za glavne mišične skupine. Za vsako mišico izvajamo: 1) Osnovni razteg - razteg do prve točke napetosti (zadržimo 3-5s), 2) Nadaljevalni razteg - povečamo amplitudo do zmerne napetosti (zadržimo 3-5s), 3) Drastični razteg - maksimalna možna amplituda do intenzivne napetosti (zadržimo 5-8s). Med fazami ni sproščanja, le progresivno povečevanje amplitude. Priporočila: Vsaka faza mora biti izvedena kontrolirano brez sunkovitih gibov. Poslušajte svoje telo in ne pretiravajte z drastičnim raztegom. Funkcija: Postopno prilagajanje mišice in vezi na večjo amplitudo gibljivosti z progresivnim raztegom.', 0, 2, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (62, 'Razteg vseh mišičnih skupin', 'Izvedba: Celovit program gama relaksacije za vse večje mišične skupine. Za vsako mišico: osnovni razteg (3-5s) → nadaljevalni razteg (3-5s) → drastični razteg (5-8s), nato prehod na naslednjo mišično skupino. Začnemo z vratom in rameni, nadaljujemo z rokami, trupom, boki in nogami. Celoten program traja 15-20 minut. Priporočila: Med posameznimi fazami amplitude ni pavze ali sproščanja, le tekoč prehod v večjo amplitudo. Dihajte sproščeno skozi vse tri faze. Funkcija: Sistemsko povečanje gibljivosti celotnega telesa z metodo postopnega progresivnega raztegovanja.', 0, 2, '/');

-- Metode gibljivosti PNF - Method ID 63
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (61, 'Razteg glavnih mišičnih skupin', 'Izvedba: Statični razteg pomembnejših mišičnih skupin (hamstringi, quadriceps, икре, prsne mišice, ramenska girdle) z zadržanjem pozicije 15-30 sekund na razteg. Vsak razteg izvedemo do točke rahlega nelagodja, vendar brez bolečine. Med raztegom dihamo globoko in enakomerno. Priporočila: Razteg izvajajte postopoma brez sunkovitih gibov. Osredotočite se na 6-8 glavnih mišičnih skupin. Funkcija: Povečanje gibljivosti in sproščanje napetosti v pogosto obremenjenih mišicah.', 0, 3, '/');

-- Metode razvoja enostavnega rekacijskega časa - Method ID 67
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (67, 'Štart na znak (slušni)', 'Izvedba: Atlet stoji v štartni poziciji (ali srednjem atletskem položaju), ko zasliši vnaprej določen signal (plosk, žvižg, beseda), mora čim hitreje izvedeti vnaprej določeno gibanje (sprint 5-10m, skok, dotik tal). Signal je vedno enak, odziv je vedno enak. Izvaja se 8-12 ponovitev s 30-60s odmora med njimi. Priporočila: Osredotočite se na čim hitrejši odziv, ne na kakovost naslednjega gibanja. Varirajte dolžino pavze pred signalom (2-8 sekund). Funkcija: Izboljšanje hitrosti obdelave enostavnega slušnega signala in motoričnega odziva.', 0, 2, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (67, 'Skok na plosk', 'Izvedba: Atlet stoji v osnovni poziciji, trener nepričakovano ploska (brez vzorca). Na vsak plosk mora atlet izvesti vertikalni skok. Vaje se izvaja 10-15 ploskev v seriji s spreminjajočimi se pavzami med njimi (1-6 sekund). Pozorno se osredotočite na slušni signal in se izogibajte predvidljivosti. Priporočila: Skok naj bo maksimalno eksploziven. Trener naj spreminja jakost in ritem ploskov. Funkcija: Razvoj enostavnega reakcijskega časa na slušni dražljaj z motoričnim odzivom.', 0, 2, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (67, 'Kraja klobučka na znak', 'Izvedba: Dva atleta sedeita ali stojita drug nasproti drugemu, med njima na tleh je postavljen klobuček. Na vnaprej določen signal (plosk, žvižg) oba poskušata čim hitreje pograbil klobuček. Kdor ga prvo pograbil, dobi točko. Izvajte 8-10 poskusov, nato menjajte pare. Priporočila: Začetni položaj mora biti za oba atleta enako oddaljen od klobučka. Varirajte čas pred signalom. Funkcija: Razvoj reakcijskega časa v tekmovalnih pogojih z motivacijo doseganja cilja hitreje od nasprotnika.', 0, 2, '/');

--ravnotežje
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) 
VALUES (70, 'Stoja na eni nogi z zaprtimi očmi', 'Izvedba: Atlet stoji na eni nogi z rokami ob telesu. Ko najde ravnotežje, zapre oči in poskuša obdržati položaj čim dlje časa. Začne z 15 sekundami in postopno povečuje do 60 sekund. Nato menja nogo. Priporočila: Vadbo izvajajte na ravni, trdni podlagi. V primeru izgube ravnotežja lahko odprete oči ali se dotaknete stene. Funkcija: Razvoj propriocepcije in statičnega ravnotežja z izključitvijo vida.', 0, 3, '/');

INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) 
VALUES (70, 'Hoja po črti z ovirami', 'Izvedba: Na tla označite ali postavite ravno črto dolgo 5-8 metrov. Atlet hodi po črti z eno nogo pred drugo (pete in prsti se dotikajo). Med hojo mora prestopiti ali se izogniti majhnim oviram (klobučki, žogice). Izvede 3-5 ponovitev v vsako smer. Priporočila: Glejte naprej, ne dol na noge. Počasi povečujte hitrost hoje. Variante: zaprite oči, dodajte dodatne naloge (met žoge). Funkcija: Razvoj dinamičnega ravnotežja in koordinacije med hojo.', 0, 4, '/');


-- Metode razvoja kompleksnega rekacijskega časa - Method ID 68
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (68, 'Tenis žogica (spustimo in mora partner ujeti)', 'Izvedba: Partner drži tenis žogico na višini 150-180cm. Ko jo nepričakovano spusti, mora atlet žogico ujeti preden pade na tla. Atlet ne sme vedeti kdaj bo žogica spuščena. Partner lahko izvaja lažne gibe (dviguje roko, vendar ne spusti žogice) za povečanje zahtevnosti. Izvajamo 10-15 poskusov na serijo. Priporočila: Atlet naj se osredotoči na partnerjevu roko in ostane sproščen. Variajte čas držanja pred spustom (1-8 sekund). Funkcija: Razvoj vizualnega reakcijskega časa z odločitveno komponento (kdaj in kako reagirati).', 0, 3, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (68, 'Z nogo dotakniti barve klobučka na znak', 'Izvedba: Na tleh so postavljeni klobučki različnih barv (rdeči, moder, rumen, zelen) v kvadratu okoli atleta. Trener pokliče barvo (ali pokaže barv no kartico), atlet mora čim hitreje teči do ustreznega klobučka in se ga dotakniti z nogo, nato se vrne v srednjo pozicijo. Izvajamo 12-15 signalov v seriji. Priporočila: Barve kličete v naključnem vrstnem redu. Lahko povečate zahtevnost z dodajanjem več barv ali večjimi razdaljami. Funkcija: Razvoj kompleksnega reakcijskega časa z decision-making komponentno - izbor pravilnega odgovora med več možnostmi.', 0, 3, '/');

-- Splošna aerobna sposobnost - Method ID 71
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (71, '30min tek', 'Izvedba: 30-minutni kontinuiran tek v enakomernem tempu. Tempo mora biti dovolj lahek, da lahko vzdržujemo pogovor (test govora) med izvajanjem. Teren naj bo raven ali rahlo razgiban. Priporočila: Ohranjajte enakomeren tempo skozi celotno trajanje. Osredotočite se na ekonomično tekaško tehniko in pravilno dihanje. Funkcija: Razvoj osnovne aerobne baze, povečanje kapilarne mreže in učinkovitosti transporta kisika.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (71, '20x100m', 'Izvedba: 20 ponovitev teka na 100m v lahkem do zmernem tempu (70-80% maksimalne hitrosti) z aktivnim odmorom hoje nazaj na začetek. Tempo ostaja enakomeren skozi vse ponovitve. Priporočila: Fokus na pravilni tekaški tehniki in ekonomičnosti gibanja. Interval ni namenjen maksimalni hitrosti, temveč vzdržljivosti pri zmerni obremenitvi. Funkcija: Razvoj vzdrževanja doslednega tempa in izboljšanje aerobne učinkovitosti.', 0, 1, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (71, 'Fartlek 40min (30s hitro, 4 min počasi)', 'Izvedba: 40-minutni tek s strukturiranimi spremembami tempa - 30 sekund hitrejšega teka (70-75% maksimalne hitrosti), ki mu sledi 4 minute lažjega teka. Priporočila: Izvajajte na razgibanem terenu za dodatno stimulacijo. Hitri intervali naj bodo dovolj kontrolirani, da lahko nato vzdržujete počasnejši tek brez ustavljanja. Funkcija: Razvoj aerobne sposobnosti z elementi prilagajanja na spremembe tempa.', 0, 1, '/');

-- Nizka aerobna moč - Method ID 72
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (72, '30min tek', 'Izvedba: 30-minutni tek v enakomernem tempu pri intenzivnosti tik pod anaerobnim pragom (točka kjer se začne laktat kopičiti). Tempo naj bo zahtevnejši kot pri splošni aerobni sposobnosti, vendar še vedno vzdržljiv za celotno trajanje. Priporočila: Vzdržujte "kontrolirano nelagodje" - tempo, ki je zahteven, vendar še obvladljiv. Funkcija: Razvoj laktatnega praga in učinkovitosti odstranjevanja laktata iz mišic.', 0, 2, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (72, '15x100m', 'Izvedba: 15 ponovitev teka na 100m v zmernem do hitrem tempu (80-85% maksimalne hitrosti) z aktivnim odmorom, ki je približno enako dolg kot interval teka. Vsaka ponovitev naj bo izvedena v stabilnem tempu. Priporočila: Fokusirajte se na vzdrževanje konsistentnega časa skozi vse ponovitve brez upočasnjevanja proti koncu serije. Funkcija: Razvoj sposobnosti večkratnega izvajanja submaksimalnih naporov z delnim okrevanjem.', 0, 2, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (72, 'Tempo tek 20min', 'Izvedba: 20-minutni kontinuiran tek v konstantnem tempu tik pod anaerobnim pragom. Intenzivnost je na zgornji meji še možnega kontinuiranega izvajanja. Priporočila: Pred začetkom izvedite 10-minutno ogrevanje. Vzdržujte konstanten tempo brez nihanj hitrosti. Funkcija: Razvoj laktatnega praga in izboljšanje ekonomičnosti teka pri submaksimalnih hitrostih.', 0, 2, '/');

-- Visoka aerobna moč - Method ID 73
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (73, '30min tek', 'Izvedba: 30-minutni intervalni tek, sestavljen iz 3-4 serij po 6-8 minut teka pri visoki intenzivnosti (blizu anaerobnega praga), z 2-minutnimi intervali aktivnega odmora med serijami. Priporočila: Ta vaja zahteva dobro aerobno osnovo. Fokusirajte se na vzdrževanje visoke intenzivnosti skozi celotne serije. Funkcija: Maksimizacija aerobnega sistema in razvoj toleranca na laktat.', 0, 4, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (73, '10x100m', 'Izvedba: 10 ponovitev teka na 100m pri visoki intenzivnosti (85-90% maksimalne hitrosti) z odmori, ki so krajši od časa potrebnega za popolno okrevanje. Priporočila: Ohranjajte konsistenten tempo skozi vse ponovitve. Odmor naj bo aktiven (lahek tek ali hoja) in dolgotrajnejši kot pri nizki aerobni moči. Funkcija: Razvoj visoke aerobne moči in izboljšanje hitrosti pri submaksimalnih naporih.', 0, 4, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (73, '6x400m z 90s odmora', 'Izvedba: Šest ponovitev teka na 400 metrov pri visoki intenzivnosti (85-90% maksimalne hitrosti) z 90-sekundnim aktivnim odmorom med ponovitvami. Priporočila: Težite k enakomernemu času vseh ponovitev. Med odmori izvajajte aktivni odmor s hojo ali počasnim tekom. Funkcija: Razvoj specifične vzdržljivosti in tolerance na laktat pri intenzivnih naporih.', 0, 4, '/');

-- Anaerobna laktatna kapaciteta - Method ID 74
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (74, '3x3min tek', 'Izvedba: Tri ponovitve 3-minutnega teka pri intenzivnosti zelo blizu maksimalni (90-95% maksimalne hitrosti), s 3-4 minutami aktivnega odmora med ponovitvami. Priporočila: To je zelo zahtevna vaja, ki povzroči visoko akumulacijo laktata. Pripravite se na občutek "gorenja" v mišicah. Funkcija: Izboljšanje tolerance na visoke koncentracije laktata in sposobnost večkratnih visoko intenzivnih naporov.', 0, 5, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (74, '5x400m+200m', 'Izvedba: Pet serij, kjer vsaka vključuje tek na 400m pri skoraj maksimalni hitrosti (90-95%), ki mu po kratkem odmoru (20-30s) sledi tek na 200m pri visoki hitrosti. Med serijami je 3-4 minute aktivnega odmora. Priporočila: Ta vaja stimulira ekstremno laktatno produkcijo. Med serijami je ključno aktivno okrevanje za pomoč pri odstranjevanju laktata. Funkcija: Razvoj anaerobne laktatne kapacitete in tolerance na visoko acidozo.', 0, 5, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (74, '8x100m+50m', 'Izvedba: Osem serij, kjer vsaka vključuje sprint na 100m pri skoraj maksimalni hitrosti, ki mu po 10-15s odmora sledi sprint na 50m. Med serijami je 2-3 minute aktivnega odmora. Priporočila: Fokus naj bo na ohranjanju hitrosti v drugem (50m) sprintu kljub naraščajočemu laktatnemu nivoju. Funkcija: Izboljšanje sposobnosti večkratne produkcije visoke moči v pogojih laktatne akumulacije.', 0, 5, '/');

-- Anaerobna laktatna moč - Method ID 75
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (75, '2x400m', 'Izvedba: Dve ponovitvi maksimalnega sprinta na 400m z dolgim odmorom med ponovitvami. Vsaka ponovitev mora biti izvedena s 100% naporom, kot samostojna tekmovalna izvedba. Priporočila: Popolnoma se posvetite maksimalni izvedbi vsake ponovitve. Dolg odmor omogoča skoraj popolno okrevanje. Funkcija: Razvoj maksimalne anaerobne moči in sposobnosti produkcije in tolerance ekstremnih nivojev laktata.', 0, 6, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (75, '3x200m', 'Izvedba: Tri ponovitve maksimalnega sprinta na 200m z dolgim odmorom med ponovitvami. Vsak sprint naj bo izveden z maksimalno hitrostjo od začetka do konca. Priporočila: Ključno je ohranjanje maksimalne hitrosti skozi celotno razdaljo vsake ponovitve. Odmor mora biti dovolj dolg za skoraj popolno okrevanje. Funkcija: Razvoj maksimalne anaerobne moči in sposobnosti vzdrževanja maksimalne hitrosti ob visoki produkciji laktata.', 0, 6, '/');
INSERT INTO exercises (method_id, exercise, description, test, difficulty, video_url) VALUES (75, '5x100m', 'Izvedba: Pet ponovitev maksimalnega sprinta na 100m z daljšim odmorom med ponovitvami. Vsak sprint mora biti izveden s 100% naporom. Priporočila: Osredotočite se na popolno regeneracijo med ponovitvami za ohranjanje kvalitete vsakega sprinta. Funkcija: Razvoj maksimalne hitrosti in anaerobne moči z minimalnim kompromisiranjem hitrosti zaradi utrujenosti.', 0, 6, '/');




--Muscle groups
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Upogibalke ramena', 5, 'Mišice, ki dvigujejo roko naprej in navzgor v sagitalni ravnini. Vključujejo: deltoideus anterior (sprednji deltoid), pectoralis major (velika prsna mišica - spodnji del), coracobrachialis (kljunasto-nadlaktna mišica), biceps brachii (dvoglava nadlaktna mišica - delno).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Iztegovalke ramena', 5, 'Mišice, ki potegujejo roko nazaj v sagitalni ravnini. Vključujejo: deltoideus posterior (zadnji deltoid), latissimus dorsi (široka hrbtna mišica), teres major (velika okrogla mišica), triceps brachii (trojglava nadlaktna mišica - dolga glava), rhomboideus (romboidna mišica).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Primikalke ramena', 7, 'Mišice, ki primikajo roko k telesu iz strani ali spredaj. Vključujejo: pectoralis major (velika prsna mišica), latissimus dorsi (široka hrbtna mišica), teres major (velika okrogla mišica), coracobrachialis (kljunasto-nadlaktna mišica).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Odmikalke ramena', 6, 'Mišice, ki dvigujejo roko vstran od telesa. Vključujejo: deltoideus medius (srednji deltoid), deltoideus anterior (sprednji deltoid - delno), supraspinatus (nadostna mišica), serratus anterior (zobčasta sprednja mišica - delno).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Iztegovalke vratu', 1, 'Mišice, ki iztegujejo vrat in dvigujejo glavo. Vključujejo: splenius capitis et cervicis (pas glave in vratu), semispinalis capitis (polosrčna mišica glave), longissimus capitis (najdaljša mišica glave), trapezius superior (zgornji del kapucarke).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Rotatorke ramena', 4, 'Mišice rotatornega manšeta, ki rotirajo ramo navznoter in navzven. Vključujejo: subscapularis (podlopatična - notranja rotacija), infraspinatus (podostna - zunanja rotacija), teres minor (mala okrogla - zunanja rotacija), supraspinatus (nadostna - stabilizacija).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Upogibalke vratu', 1, 'Mišice, ki upogibajo vrat in spuščajo glavo naprej. Vključujejo: sternocleidomastoideus (prsno-ključno-seskovita mišica), scaleni (lestvičaste mišice), longus colli (dolga mišica vratu), rectus capitis anterior (sprednja prema mišica glave).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Upogibalke komolca', 3, 'Mišice, ki upogibajo komolec in približujejo podlaket nadlakti. Vključujejo: biceps brachii (dvoglava nadlaktna mišica), brachialis (nadlaktna mišica), brachioradialis (nadlaktno-koželjčna mišica), pronator teres (okrogla zasukalka - delno).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Iztegovalke komolca', 3, 'Mišice, ki iztegujejo komolec in oddalujejo podlaket od nadlakti. Glavna mišica: triceps brachii (trojglava nadlaktna mišica) z medialis, lateralis in longus glavo, ter anconeus (komolčna mišica).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Upogibalke zapestja', 1, 'Mišice, ki upogibajo zapestje proti dlani. Vključujejo: flexor carpi radialis (koželjčna upogibalka zapestja), flexor carpi ulnaris (komolčna upogibalka zapestja), palmaris longus (dolga dlanovna mišica).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Iztegovalke zapestja', 1, 'Mišice, ki iztegujejo zapestje proti hrbtni strani dlani. Vključujejo: extensor carpi radialis longus in brevis (dolga in kratka koželjčna iztegovalka zapestja), extensor carpi ulnaris (komolčna iztegovalka zapestja).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Upogibalke trupa', 6, 'Mišice, ki upogibajo trup naprej. Vključujejo: rectus abdominis (prema trebušna mišica), obliquus externus (zunanja poševna trebušna), obliquus internus (notranja poševna trebušna), transversus abdominis (prečna trebušna), psoas major (velika ledvena - delno).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Iztegovalke trupa', 8, 'Mišice, ki iztegujejo in vzravnavajo hrbtenico. Vključujejo: erector spinae (vzravnalka hrbtenice) z iliocostalis, longissimus in spinalis, multifidus (večdelna mišica), quadratus lumborum (štirioglata ledvena mišica), semispinalis (polosrčna mišica).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Odmikalke trupa', 3, 'Mišice, ki povzročajo stranski odklon trupa. Vključujejo: obliquus externus (zunanja poševna trebušna), obliquus internus (notranja poševna trebušna), quadratus lumborum (štirioglata ledvena mišica), iliocostalis (črevnično-rebrna mišica - delno).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Rotatorke trupa', 4, 'Mišice, ki rotirajo trup okoli osi hrbtenice. Vključujejo: obliquus externus in internus (zunanja in notranja poševna trebušna), multifidus (večdelna mišica), rotatores (rotatorji), semispinalis (polosrčna mišica).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Rotatorke trupa', 4, 'Mišice, ki rotirajo trup okoli osi hrbtenice. Vključujejo: obliquus externus in internus (zunanja in notranja poševna trebušna), multifidus (večdelna mišica), rotatores (rotatorji), semispinalis (polosrčna mišica).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Upogibalke kolka', 8, 'Mišice, ki dvigujejo stegno proti trebuhu. Vključujejo: iliopsoas (črevnično-ledvena) s psoas major in iliacus, rectus femoris (prema stegenska mišica), sartorius (krojaška mišica), tensor fasciae latae, pectineus (grebenka).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Primikalke kolka', 5, 'Mišice, ki primikajo stegno k srednji črti telesa. Vključujejo: adductor magnus (velika pritezalka), adductor longus (dolga pritezalka), adductor brevis (kratka pritezalka), gracilis (sloka mišica), pectineus (grebenka).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Odmikalke kolka', 5, 'Mišice, ki odmikajo stegno od srednje črte telesa. Vključujejo: gluteus medius (srednja zadnjična mišica), gluteus minimus (mala zadnjična mišica), tensor fasciae latae, piriformis (hruškasta mišica - delno).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Iztegovalke kolka', 10, 'Najčnejša mišična skupina, ki izteguje kolčni sklep. Vključuje: gluteus maximus (velika zadnjična mišica - največja mišica telesa), biceps femoris (dvoglava stegenska), semitendinosus (polkitasta), semimembranosus (polmembranasta), adductor magnus (velika pritezalka - zadnji del).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Upogibalke kolena', 7, 'Mišice, ki upogibajo koleno in približujejo meč stegnu. Vključujejo: biceps femoris (dvoglava stegenska), semitendinosus (polkitasta), semimembranosus (polmembranasta), gracilis (sloka mišica), gastrocnemius (dvoglava mečna - delno), sartorius (krojaška - delno).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Iztegovalke kolena', 9, 'Druga največja mišična skupina, ki izteguje koleno. Vključuje: quadriceps femoris (štiriglava stegenska) z vastus lateralis (stranska široka), vastus medialis (srednjska široka), vastus intermedius (vmesna široka), rectus femoris (prema stegenska).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Upogibalke stopala', 2, 'Mišice, ki izvajajo plantarno fleksijo (spuščanje konic prstov). Vključujejo: gastrocnemius (dvoglava mečna mišica), soleus (velika mečna mišica), plantaris (dlanovna mečna), tibialis posterior (zadnja golenska), flexor digitorum longus (dolga upogibalka prstov).');
INSERT INTO muscle_groups (muscle_group, size_of_muscle_group, description) VALUES ('Iztegovalke stopala', 2, 'Mišice, ki izvajajo dorzalno fleksijo (dviganje konic prstov). Vključujejo: tibialis anterior (sprednja golenska mišica), extensor digitorum longus (dolga iztegovalka prstov), extensor hallucis longus (dolga iztegovalka palca), peroneus tertius (tretja mečnica).');



--EXERCISES MUSCLE GROUPS
-- Povezava tekaških vaj z glavnimi mišičnimi skupinami
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 379); -- Šprint letečih 20m: iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 379); -- Šprint letečih 20m: iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 379); -- Šprint letečih 20m: upogibalke stopala

-- Vaje za razvoj frekvence koraka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 380); -- Nizek skiping (obe nogi): upogibalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 380); -- Nizek skiping (obe nogi): iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 381); -- Nizek skiping (vsaka noga): upogibalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 381); -- Nizek skiping (vsaka noga): iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 382); -- Cepetanje 30s: upogibalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 382); -- Cepetanje 30s: upogibalke stopala

-- Vaje za trup
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (13, 280); -- Izteg trupa: iztegovalke trupa
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (14, 281); -- Odklon trupa: odmikalke trupa
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (15, 282); -- Zasuk trupa: rotatorke trupa

-- Vaje za kolke in noge
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 283); -- Izteg kolka: iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 284); -- Upogib kolka: upogibalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 285); -- Vzpon na prste: upogibalke stopala
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 348); -- Vzpon na prste (druga metoda): upogibalke stopala

-- Mrvi dvig (ekcentrične maksimalne kontrakcije) - ID 349
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 349); -- Iztegovalke kolka (gluteus maximus, hamstrings)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (13, 349); -- Iztegovalke trupa (erector spinae)

-- Počep (izometrična maksimalna kontrakcija) - ID 350
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 350); -- Iztegovalke kolena (quadriceps)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 350); -- upogibalke kolena 
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 350); -- iztegovalke kolka

-- Potisk iz prsi (izometrična maksimalna kontrakcija) - ID 351
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 351); -- Primikalke ramena (pectoralis major)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (9, 351); -- Iztegovalke komolca (triceps)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 351); -- upogibalke ramena

-- Mrtvi dvig (izometrična maksimalna kontrakcija) - ID 352
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 352); -- Iztegovalke kolka (gluteus maximus, hamstrings)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (13, 352); -- Iztegovalke trupa (erector spinae)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 352); -- upogibalke kolena

-- Skiping z zadrževanjem kolena na 3 - ID 398
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 398); -- Upogibalke kolka (iliopsoas)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 398); -- Iztegovalke kolena (quadriceps)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (12, 398); -- Upogibalke trupa (stabilizacija)

-- Razteg glavnih mišičnih skupin (ID 399) - samo 6 glavnih mišičnih skupin
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 399); -- Upogibalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (19, 399); -- Iztegovalke kolka  
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 399); -- Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 399); -- Upogibalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 399); -- Iztegovalke stopala (iztegovalke gležnja)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 399); -- Primikalke ramena

-- Razteg vseh mišičnih skupin (ID 400) - vse 23 mišičnih skupin
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 400); -- Upogibalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (2, 400); -- Iztegovalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 400); -- Primikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (4, 400); -- Odmikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (5, 400); -- Iztegovalke vratu
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (6, 400); -- Rotatorke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (7, 400); -- Upogibalke vratu
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (8, 400); -- Upogibalke komolca
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (9, 400); -- Iztegovalke komolca
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (10, 400); -- Upogibalke zapestja
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (11, 400); -- Iztegovalke zapestja
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (12, 400); -- Upogibalke trupa
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (13, 400); -- Iztegovalke trupa
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (14, 400); -- Odmikalke trupa
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (15, 400); -- Rotatorke trupa
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (16, 400); -- Upogibalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 400); -- Primikalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (18, 400); -- Odmikalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (19, 400); -- Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 400); -- Upogibalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 400); -- Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 400); -- Upogibalke stopala
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 400); -- Iztegovalke stopala

-- Most - ID 401
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 401); -- Iztegovalke kolka (gluteus maximus)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (13, 401); -- Iztegovalke trupa
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 401); -- Upogibalke ramena (za stabilizacijo)

-- Zvinek s palico - ID 402
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 402); -- Upogibalke ramena 
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (6, 402); -- Rotatorke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (2, 402); -- Iztegovalke ramena (za zadnji del gibanja)

-- Počep (standarda metoda) - ID 292
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 292); -- Iztegovalke kolena (quadriceps)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 292); -- upogibalke kolena 
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 292); -- iztegovalke kolka

-- Potisk iz prsi (standarda metoda) - ID 293
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 293); -- Primikalke ramena (pectoralis major)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (9, 293); -- Iztegovalke komolca (triceps)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 293); -- upogibalke ramena


-- Povezava za horizontalni potisk iz prsi - ID 294
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 294); -- upogibalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (9, 294); -- Iztegovalke komolca (triceps)

-- Povezava za upogib kolena - ID 323
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 323); -- Upogibalke kolena (hamstrings)

-- Povezava za upogib komolca - ID 324
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (8, 324); -- Upogibalke komolca (biceps)

-- Povezava za vodoravni primik rok - ID 325
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 325); -- Primikalke ramena (pectoralis major)

-- Povezava za vodoravni odmik rok - ID 326
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (4, 326); -- Odmikalke ramena (zadnji deltoid)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (2, 326); -- Iztegovalke ramena (delno)

-- Povezava za notranjo rotacijo ramena - ID 327
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (6, 327); -- Rotatorke ramena (subscapularis)

-- Povezava za zunanjo rotacijo ramena - ID 328
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (6, 328); -- Rotatorke ramena (infraspinatus)

-- Povezava za upogib trupa - ID 329
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (12, 329); -- Upogibalke trupa (rectus abdominis)

-- Povezava za troskok iz sonožnega odriva - ID 376
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 376); -- Iztegovalke kolka (gluteus maximus)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 376); -- Iztegovalke kolena (quadriceps)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 376); -- Upogibalke stopala (gastrocnemius)

-- Povezava za deseteroskok - ID 377
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 377); -- Iztegovalke kolka (gluteus maximus)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 377); -- Iztegovalke kolena (quadriceps)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 377); -- Upogibalke stopala (gastrocnemius)

-- Povezava za skok v daljino z mesta - ID 378
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 378); -- Iztegovalke kolka (gluteus maximus)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 378); -- Iztegovalke kolena (quadriceps)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 378); -- Upogibalke stopala (gastrocnemius)

-- Tekaške vaje - ID 419 & 420 (Metoda 73 - Visoka aerobna moč)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 419); -- 10x100m: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (19, 419); -- 10x100m: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 419); -- 10x100m: Iztegovalke stopala (gastrocnemius)

INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 420); -- 6x400m z 90s odmora: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (19, 420); -- 6x400m z 90s odmora: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 420); -- 6x400m z 90s odmora: Iztegovalke stopala


-- Anaerobni trening - ID 421 (Metoda 74 - Anaerobna laktatna kapaciteta)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 421); -- 3x3min tek: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (19, 421); -- 3x3min tek: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 421); -- 3x3min tek: Iztegovalke stopala

-- Ekscentrično-koncentrične metode - ID 353 & 354 (Metoda 56)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 353); -- Iztegovalke kolena (quadriceps)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 353); -- upogibalke kolena 
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 353); -- iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 354); -- Potisk iz prsi kletki: Primikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (9, 354); -- Potisk iz prsi kletki: Iztegovalke komolca
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 354); -- upogibalke ramena

-- Koordinacijske tekaške vaje - Method ID 69
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 390); -- A-skip: Upogibalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 390); -- A-skip: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 391); -- B-skip: Upogibalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 391); -- B-skip: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (19, 392); -- Grabljenje: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 392); -- Grabljenje: Upogibalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 393); -- Škarje: Upogibalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 393); -- Škarje: Iztegovalke kolena

-- Metode reakcijskega časa - Method ID 67
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 408); -- Skok na plosk: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (19, 408); -- Skok na plosk: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 408); -- Skok na plosk: Iztegovalke stopala
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 409); -- Kraja klobučka: Upogibalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 409); -- Kraja klobučka: Upogibalke kolka

-- Complex reaction time exercises - Method 68
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 410); -- Tenis žogica: Upogibalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (4, 410); -- Tenis žogica: Odmikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 411); -- Z nogo dotakniti barve klobučka: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (19, 411); -- Z nogo dotakniti barve klobučka: Odmikalke kolka

-- Basic aerobic endurance - Method 71
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 412); -- 30min tek: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 412); -- 30min tek: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 412); -- 30min tek: Iztegovalke stopala (gastrocnemius)

INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 413); -- 20x100m: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 413); -- 20x100m: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 413); -- 20x100m: Iztegovalke stopala

-- Anaerobic lactate capacity - Method 74
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 422); -- 5x400m+200m: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 422); -- 5x400m+200m: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 422); -- 5x400m+200m: Iztegovalke stopala

INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 423); -- 8x100m+50m: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 423); -- 8x100m+50m: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 423); -- 8x100m+50m: Iztegovalke stopala

-- Anaerobic lactate power - Method 75
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 424); -- 2x400m: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 424); -- 2x400m: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 424); -- 2x400m: Iztegovalke stopala

INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 425); -- 3x200m: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 425); -- 3x200m: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 425); -- 3x200m: Iztegovalke stopala

INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 426); -- 5x100m: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 426); -- 5x100m: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 426); -- 5x100m: Iztegovalke stopala

-- Basic resistance exercises - Method 48
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 273); -- Upogib kolena: Upogibalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (8, 274); -- Upogib komolca: Upogibalke komolca

-- Vaje za standardno metodo (Method ID 48)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 275); -- Vodoravni primik rok: Primikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (4, 276); -- Vodoravni odmik rok: Odmikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (6, 277); -- Notranja rotacija ramena: Rotatorke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (6, 278); -- Zunanja rotacija ramena: Rotatorke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (12, 279); -- Upogib trupa: Upogibalke trupa

-- Vaje za standardno metodo 5 (Method ID 53)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 298); -- Upogib kolena: Upogibalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (8, 299); -- Upogib komolca: Upogibalke komolca

-- Raztezne vaje - Statična klasična metoda (61)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 403); -- Sedeči predklon: Upogibalke kolena

-- Raztegi za glavne mišične skupine (61)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 406); -- Razteg glavnih mišičnih skupin: Upogibalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 406); -- Razteg glavnih mišičnih skupin: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 406); -- Razteg glavnih mišičnih skupin: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 406); -- Razteg glavnih mišičnih skupin: Upogibalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 406); -- Razteg glavnih mišičnih skupin: Upogibalke stopala
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 406); -- Razteg glavnih mišičnih skupin: Primikalke ramena

-- Raztegi za glavne mišične skupine (62 - gama relaksacija)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 404); -- Razteg glavnih mišičnih skupin: Upogibalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 404); -- Razteg glavnih mišičnih skupin: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 404); -- Razteg glavnih mišičnih skupin: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 404); -- Razteg glavnih mišičnih skupin: Upogibalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 404); -- Razteg glavnih mišičnih skupin: Upogibalke stopala
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 404); -- Razteg glavnih mišičnih skupin: Primikalke ramena

-- Raztegi za vse mišične skupine (62 - gama relaksacija)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 405); -- Razteg vseh mišičnih skupin: Upogibalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (2, 405); -- Razteg vseh mišičnih skupin: Iztegovalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 405); -- Razteg vseh mišičnih skupin: Primikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (4, 405); -- Razteg vseh mišičnih skupin: Odmikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (5, 405); -- Razteg vseh mišičnih skupin: Iztegovalke vratu
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (6, 405); -- Razteg vseh mišičnih skupin: Rotatorke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (7, 405); -- Razteg vseh mišičnih skupin: Upogibalke vratu
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (8, 405); -- Razteg vseh mišičnih skupin: Upogibalke komolca
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (9, 405); -- Razteg vseh mišičnih skupin: Iztegovalke komolca
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (12, 405); -- Razteg vseh mišičnih skupin: Upogibalke trupa
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (13, 405); -- Razteg vseh mišičnih skupin: Iztegovalke trupa
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (14, 405); -- Razteg vseh mišičnih skupin: Odmikalke trupa
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (16, 405); -- Razteg vseh mišičnih skupin: Upogibalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 405); -- Razteg vseh mišičnih skupin: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 405); -- Razteg vseh mišičnih skupin: Upogibalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 405); -- Razteg vseh mišičnih skupin: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 405); -- Razteg vseh mišičnih skupin: Upogibalke stopala
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 405); -- Razteg vseh mišičnih skupin: Iztegovalke stopala

-- Exercises from Method 53 (ID 300-304)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 300); -- Vodoravni primik rok: Primikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (4, 301); -- Vodoravni odmik rok: Odmikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (6, 302); -- Notranja rotacija ramena: Rotatorke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (6, 303); -- Zunanja rotacija ramena: Rotatorke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (12, 304); -- Upogib trupa: Upogibalke trupa

-- Ekscentrične maksimalne kontrakcije (Method 55, ID 342-347)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 342); -- Nordijski spust: Upogibalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 343); -- Počep z iztegnjenimi kolki: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 343); -- Počep z iztegnjenimi kolki: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 344); -- ATG razdeljeni počep: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 344); -- ATG razdeljeni počep: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 345); -- Jerrfrison upogib: Upogibalke kolena

INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 346); -- Iztegovalke kolena (quadriceps)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 346); -- upogibalke kolena 
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 346); -- iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 347); -- Potisk iz prsi: Primikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (9, 347); -- Potisk iz prsi: Iztegovalke komolca
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 347); -- upogibalke ramena

-- Method 52 exercises
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 336); -- Dorzalna fleksija stopala: Iztegovalke stopala
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 337); -- Zgibi v veso: Primikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (8, 337); -- Zgibi v veso: Upogibalke komolca
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (4, 338); -- Odmik ramena: Odmikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (18, 339); -- Primik kolka: Primikalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (19, 340); -- Odmik kolka: Odmikalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 341); -- Izpadni korak: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 341); -- Izpadni korak: Iztegovalke kolka

-- Method 69 exercises
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 394); -- Jogging poskoki: Upogibalke stopala
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 394); -- Jogging poskoki: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 395); -- Zametavanje: Upogibalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 396); -- Nizki skiping z visokim na vsako 3: Upogibalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 396); -- Nizki skiping z visokim na vsako 3: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 397); -- Nizki skiping z visokim na vsako 5: Upogibalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 397); -- Nizki skiping z visokim na vsako 5: Iztegovalke kolena

-- Method 49 exercise
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 223); -- Upogib kolena: Upogibalke kolena

INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (8, 224); -- Upogib komolca: Upogibalke komolca
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 225); -- Vodoravni primik rok: Primikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 295); -- Priteg rok: Primikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 296); -- Iztegovalke kolka (gluteus maximus, hamstrings)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (13, 296); -- Iztegovalke trupa (erector spinae)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 296); -- upogibalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 297); -- Izteg kolena: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 357); -- Stopanje na skrinjo: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 357); -- Stopanje na skrinjo: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 358); -- Izteg kolka: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 359); -- Upogib ramena: Upogibalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 360); -- Naopor: Primikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (8, 360); -- Naopor: Upogibalke komolca (secondary)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 361); -- Nalog: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 361); -- Nalog: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 286); -- Dorzalna fleksija stopala: Iztegovalke stopala

-- Insert statements for exercises from method 48
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 287); -- Zgibi v veso: Primikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (8, 287); -- Zgibi v veso: Upogibalke komolca
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (4, 288); -- Odmik ramena: Odmikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (18, 289); -- Primik kolka: Primikalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (19, 290); -- Odmik kolka: Odmikalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 291); -- Izpadni korak: Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 291); -- Izpadni korak: Iztegovalke kolka

-- Insert statements for exercises from method 49
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 217); -- Iztegovalke kolena (quadriceps)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 217); -- upogibalke kolena 
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 217); -- iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 218); -- Potisk iz prsi: Primikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (9, 218); -- Potisk iz prsi: Iztegovalke komolca
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 218); -- upogibalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 219); -- Horizontalni potisk iz prsi: -- upogibalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (9, 219); -- Horizontalni potisk iz prsi: Iztegovalke komolca
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 220); -- Priteg rok: Primikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 221); -- Iztegovalke kolka (gluteus maximus, hamstrings)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (13, 221); -- Iztegovalke trupa (erector spinae)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 221); -- upogibalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 222); -- Izteg kolena: Iztegovalke kolena


-- Štart iz bloka 20 m (Method ID 65, Exercise ID 373)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 373); -- Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 373); -- Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 373); -- Upogibalke stopala

-- Poskoki na mestu (Method ID 58, Exercise ID 369)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 369); -- Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 369); -- Upogibalke stopala

-- Polčep (Method ID 57, Exercise ID 355)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 355); -- Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 355); -- Iztegovalke kolena

-- Potisk iz prsi (Method ID 57, Exercise ID 356)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 356); -- Primikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (9, 356); -- Iztegovalke komolca
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 356); -- upogibalke ramena

-- Skok nazaj čez nizko oviro ali stopnice (Method ID 59, Exercise ID 366)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 366); -- Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 366); -- Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 366); -- Upogibalke stopala

-- Skok v stran čez oviro (Method ID 59, Exercise ID 367)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 367); -- Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 367); -- Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 367); -- Upogibalke stopala
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (19, 367); -- Odmikalke kolka

-- Skok z nasprotnim gibanjem (CMJ) (Method ID 59, Exercise ID 368)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 368); -- Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 368); -- Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 368); -- Upogibalke stopala

-- Dorzalna fleksija stopala (Method ID 49, Exercise ID 236)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 236); -- Iztegovalke stopala

-- Preostale vaje za Method ID 49
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 237); -- Zgibi v veso: Primikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (8, 237); -- Zgibi v veso: Upogibalke komolca
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (4, 238); -- Odmik ramena: Odmikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (18, 239); -- Primik kolka: Primikalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (19, 240); -- Odmik kolka: Odmikalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (13, 230); -- Izteg trupa: Iztegovalke trupa
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (14, 231); -- Odklon trupa: Odmikalke trupa
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (15, 232); -- Zasuk trupa: Rotatorke trupa
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 233); -- Izteg kolka: Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 235); -- Vzpon na prste: Upogibalke stopala


-- Nizki skiping - ID 387 (Method 69)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 387); -- Upogibalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 387); -- Iztegovalke kolena

-- Srednji skiping - ID 388 (Method 69) 
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 388); -- Upogibalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 388); -- Iztegovalke kolena

-- Visoki skiping - ID 389 (Method 69)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 389); -- Upogibalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 389); -- Iztegovalke kolena

-- Poskoki čez nizko oviro - ID 370 (Method 58)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 370); -- Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 370); -- Upogibalke stopala

-- Skok naprej čez oviro - ID 365 (Method 59)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 365); -- Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 365); -- Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 365); -- Upogibalke stopala

-- Globinski skok iz skrinje - ID 371 (Method 60)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 371); -- Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 371); -- Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 371); -- Upogibalke stopala

-- Štart na znak - ID 407 (Method 67)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 407); -- Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 407); -- Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 407); -- Upogibalke stopala

-- Poteg - ID 362 (Method 57)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 362); -- Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 362); -- Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 362); -- Upogibalke ramena

-- Vzpon na prste - ID 363 (Method 57)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 363); -- Upogibalke stopala

INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 241); -- Izpadni korak: Iztegovalke kolena (quadriceps)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 241); -- Izpadni korak: Iztegovalke kolka (gluteus maximus)

-- Method 49 - Izteg komolca (ID 225)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (9, 225); -- Iztegovalke komolca (triceps)

-- Method 49 - Upogib komolca (ID 224)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (8, 224); -- Upogibalke komolca (biceps)

-- Method 49 - Upogib zapestja (ID 226)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (10, 226); -- Upogibalke zapestja

-- Method 49 - Izteg zapestja (ID 227)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (11, 227); -- Iztegovalke zapestja

-- Method 49 - Notranja rotacija ramena (ID 228)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (6, 228); -- Rotatorke ramena (subscapularis)

-- Method 49 - Zunanja rotacija ramena (ID 229)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (6, 229); -- Rotatorke ramena (infraspinatus)

-- Method 53 - Common exercises from method 49 transferred (IDs 242-247)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (9, 242); -- Izteg komolca: Iztegovalke komolca
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (8, 243); -- Upogib komolca: Upogibalke komolca
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (10, 244); -- Upogib zapestja: Upogibalke zapestja
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (11, 245); -- Izteg zapestja: Iztegovalke zapestja
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (6, 246); -- Notranja rotacija: Rotatorke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (6, 247); -- Zunanja rotacija: Rotatorke ramena

-- Method 49 - Upogib kolka (Hip flexion) - ID 234
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 234); -- Upogibalke kolka (iliopsoas)

-- Method 49 - Upogib zapestja (Wrist flexion) - ID 226
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (10, 226); -- Upogibalke zapestja

-- Method 49 - Izteg zapestja (Wrist extension) - ID 227
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (11, 227); -- Iztegovalke zapestja

-- Method 49 - Upogib ramena (Shoulder flexion) - ID 251
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 251); -- Upogibalke ramena

-- Method 49 - Izteg ramena (Shoulder extension) - ID 252
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (2, 252); -- Iztegovalke ramena

-- Method 49 - Upogib vratu (Neck flexion) - ID 253
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (7, 253); -- Upogibalke vratu

-- Method 49 - Izteg vratu (Neck extension) - ID 254
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (5, 254); -- Iztegovalke vratu

-- Method 51 - Pull-up variations - ID 330
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 330); -- Primikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (8, 330); -- Upogibalke komolca

-- Method 51 - Bench press variations - ID 331
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 331); -- Primikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (9, 331); -- Iztegovalke komolca

-- Method 51 - Squat variations - ID 332
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 332); -- Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 332); -- Iztegovalke kolka




-- Method 65 (Sprint exercises) - Missing assignments
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 372); -- Tek s poudarjenim odrivom
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 372); -- Tek s poudarjenim odrivom
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 372); -- Tek s poudarjenim odrivom

INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 374); -- Tek v oteženih pogojih
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 374); -- Tek v oteženih pogojih
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 374); -- Tek v oteženih pogojih

INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 375); -- Tek s skokom
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 375); -- Tek s skokom
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 375); -- Tek s skokom

-- Method 66 (Coordination exercises)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 383); -- Visoki skiping ob steni
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 383); -- Visoki skiping ob steni
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (12, 383); -- Visoki skiping ob steni

INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 384); -- Pospeševanje s hitrimi koraki
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 384); -- Pospeševanje s hitrimi koraki
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 384); -- Pospeševanje s hitrimi koraki

INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 385); -- Supramaksimalna hitrost
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 385); -- Supramaksimalna hitrost
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 385); -- Supramaksimalna hitrost

INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 386); -- Hitra noga
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 386); -- Hitra noga
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 386); -- Hitra noga

-- Method 71-75 (Endurance exercises) - missing assignments for some
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 414); -- Fartlek
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 414); -- Fartlek
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 414); -- Fartlek

INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 415); -- 30min tek (method 72)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 415); -- 30min tek (method 72)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 415); -- 30min tek (method 72)

INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 416); -- 15x100m
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 416); -- 15x100m
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 416); -- 15x100m

INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 417); -- Tempo tek 20min
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 417); -- Tempo tek 20min
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 417); -- Tempo tek 20min

INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 418); -- 30min tek (method 73)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 418); -- 30min tek (method 73)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 418); -- 30min tek (method 73)


INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (10, 405); -- Razteg vseh mišičnih skupin
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (11, 405); -- Razteg vseh mišičnih skupin
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 405); -- Razteg vseh mišičnih skupin
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (18, 405); -- Razteg vseh mišičnih skupin
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (19, 405); -- Razteg vseh mišičnih skupin

-- Method 48 exercises missing muscle groups
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 269);  -- horizontalni potisk iz prsi
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (9, 269);  -- horizontalni potisk iz prsi

INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 270);  -- Priteg rok

INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 272); -- Izteg kolena

-- POČEP (Exercise ID 267) - Missing from method 48
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 267); -- Iztegovalke kolena (size 9)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 267); -- Iztegovalke kolka (size 10)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 267); -- Upogibalke kolena (size 7)

-- POTISK IZ PRSI (Exercise ID 268) - Missing from method 48  
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 268);  -- Primikalke ramena (size 7)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (9, 268);  -- Iztegovalke komolca (size 3)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 268);  -- Upogibalke ramena (size 5)

-- MRTVI DVIG (Exercise ID 271) - Missing from method 48
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 271); -- Iztegovalke kolka (size 10)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (13, 271); -- Iztegovalke trupa (size 8)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 271); -- Upogibalke kolena (size 7)

-- Upogib kolena (Knee flexion) - ID 248
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 248); -- Upogibalke kolena

-- Upogib komolca (Elbow flexion) - ID 249  
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (8, 249); -- Upogibalke komolca

-- Vodoravni primik rok (Horizontal arm adduction) - ID 250
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 250); -- Primikalke ramena

-- Izteg trupa (Trunk extension) - ID 255
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (13, 255); -- Iztegovalke trupa

-- Odklon trupa (Trunk lateral flexion) - ID 256
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (14, 256); -- Odmikalke trupa

-- Zasuk trupa (Trunk rotation) - ID 257
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (15, 257); -- Rotatorke trupa

-- Izteg kolka (Hip extension) - ID 258
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 258); -- Iztegovalke kolka

-- Upogib kolka (Hip flexion) - ID 259
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 259); -- Upogibalke kolka

-- Vzpon na prste (Calf raise) - ID 260
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 260); -- Upogibalke stopala

-- Dorzalna fleksija stopala (Dorsal flexion) - ID 261
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 261); -- Iztegovalke stopala

-- Zgibi v veso (Pull-ups) - ID 262
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 262); -- Primikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (8, 262); -- Upogibalke komolca

-- Odmik ramena (Shoulder abduction) - ID 263
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (4, 263); -- Odmikalke ramena

-- Primik kolka (Hip adduction) - ID 264
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (18, 264); -- Primikalke kolka

-- Odmik kolka (Hip abduction) - ID 265
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (19, 265); -- Odmikalke kolka

-- Izpadni korak (Lunge) - ID 266
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 266); -- Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 266); -- Iztegovalke kolka

-- Počep (Squat) - ID 317
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 317); -- Iztegovalke kolena (quadriceps)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 317); -- upogibalke kolena 
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 317); -- iztegovalke kolka

-- Potisk iz prsi (Chest press) - ID 318
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 318); -- Primikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (9, 318); -- Iztegovalke komolca
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 318); -- upogibalke ramena

-- Horizontalni potisk iz prsi (Horizontal chest press) - ID 319
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (1, 319); -- upogibalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (9, 319); -- Iztegovalke komolca

-- Priteg rok (Row) - ID 320
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 320); -- Primikalke ramena

-- Mrtvi dvig (Deadlift) - ID 321
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 321); -- Iztegovalke kolka (gluteus maximus, hamstrings)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (13, 321); -- Iztegovalke trupa (erector spinae)
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (21, 321); -- upogibalke kolena

-- Izteg kolena (Knee extension) - ID 322
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 322); -- Iztegovalke kolena

-- Izteg kolka (Hip extension) - ID 333
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 333); -- Iztegovalke kolka

-- Upogib kolka (Hip flexion) - ID 334
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 334); -- Upogibalke kolka

-- Vzpon na prste (Calf raise) - ID 335
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 335); -- Upogibalke stopala

-- Izteg trupa (Trunk extension) - ID 305
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (13, 305); -- Iztegovalke trupa

-- Odklon trupa (Trunk lateral flexion) - ID 306
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (14, 306); -- Odmikalke trupa

-- Zasuk trupa (Trunk rotation) - ID 307
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (15, 307); -- Rotatorke trupa

-- Izteg kolka (Hip extension) - ID 308
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 308); -- Iztegovalke kolka

-- Upogib kolka (Hip flexion) - ID 309
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (17, 309); -- Upogibalke kolka

-- Vzpon na prste (Calf raise) - ID 310
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 310); -- Upogibalke stopala

-- Dorzalna fleksija stopala (Dorsal flexion) - ID 311
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 311); -- Iztegovalke stopala

-- Zgibi v veso (Pull-ups) - ID 312
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (3, 312); -- Primikalke ramena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (8, 312); -- Upogibalke komolca

-- Odmik ramena (Shoulder abduction) - ID 313
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (4, 313); -- Odmikalke ramena

-- Primik kolka (Hip adduction) - ID 314
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (18, 314); -- Primikalke kolka

-- Odmik kolka (Hip abduction) - ID 315
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (19, 315); -- Odmikalke kolka

-- Izpadni korak (Lunge) - ID 316
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 316); -- Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 316); -- Iztegovalke kolka

-- Skok iz čepa (Squat jump) - ID 364
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (20, 364); -- Iztegovalke kolka
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (22, 364); -- Iztegovalke kolena
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 364); -- Upogibalke stopala


INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 441); -- Upogibalke stopala
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (24, 442); -- Upogibalke stopala
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 441); -- Upogibalke stopala
INSERT INTO muscle_groups_exercises (muscle_group_id, exercise_id) VALUES (23, 442); -- Upogibalke stopala