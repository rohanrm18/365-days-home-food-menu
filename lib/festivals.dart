// Festival dates and real step-by-step recipes for festival dishes.
// Lunar-calendar festivals move every year, so dates are listed per year (yyyymmdd).
// Years that are not listed simply show no festival banner.
import 'main.dart' show FestivalMenu, festivalMenus;

const festivalDates = <String, List<int>>{
  'Makar Sankranti': [20260114, 20270114],
  'Holi': [20260304, 20270322],
  'Gudi Padwa': [20260319, 20270407],
  'Eid': [20260321, 20270310],
  'Ganesh Chaturthi': [20260914, 20270904],
  'Diwali': [20261108, 20271029],
  'Christmas': [20261225, 20271225],
};

int _key(DateTime d) => d.year * 10000 + d.month * 100 + d.day;

FestivalMenu? festivalOn(DateTime date) {
  final k = _key(date);
  for (final f in festivalMenus) {
    if ((festivalDates[f.en] ?? const <int>[]).contains(k)) return f;
  }
  return null;
}

class UpcomingFestival {
  final FestivalMenu festival;
  final DateTime date;
  final int daysAway;
  const UpcomingFestival(this.festival, this.date, this.daysAway);
}

UpcomingFestival? nextFestival(DateTime from) {
  final start = DateTime(from.year, from.month, from.day);
  UpcomingFestival? best;
  for (final f in festivalMenus) {
    for (final k in festivalDates[f.en] ?? const <int>[]) {
      final d = DateTime(k ~/ 10000, (k ~/ 100) % 100, k % 100);
      final away = d.difference(start).inDays;
      if (away > 0 && (best == null || away < best.daysAway)) best = UpcomingFestival(f, d, away);
    }
  }
  return best;
}

const festivalStepsEn = <String, List<String>>{
  'Ukadiche modak': [
    'Cook grated coconut with jaggery and cardamom for 5–7 minutes until the filling is moist but not wet; cool it.',
    'Boil 1 cup water with a pinch of salt and 1 tsp ghee; add 1 cup rice flour, stir, cover and rest for 5 minutes.',
    'Knead the hot dough with oiled hands until smooth and crack-free.',
    'Flatten a small ball into a cup with pleated edges, add filling, and pinch the pleats together into a modak.',
    'Steam on a greased plate or banana leaf for 10–12 minutes; serve hot with ghee.',
  ],
  'Puran poli and katachi amti': [
    'Pressure-cook chana dal until soft; drain, saving the water (kat) for the amti.',
    'Cook the dal with jaggery until thick, add cardamom and nutmeg, and pass it through a mill or mash smooth to make puran.',
    'Knead wheat flour with oil into a soft dough and rest for 30 minutes; stuff each ball with puran and roll thin.',
    'Roast on a medium tawa with ghee until golden on both sides.',
    'For the amti, boil the saved kat with goda masala, tamarind, jaggery, salt and a tempering of mustard and curry leaves; serve with the poli.',
  ],
  'Batata bhaji and varan-bhaat': [
    'Wash toor dal and rice separately; pressure-cook the dal with turmeric until soft and mash it, and cook the rice until fluffy.',
    'Boil, peel and cube the potatoes.',
    'Heat oil, splutter mustard and cumin, then add curry leaves, green chilli and turmeric.',
    'Add the potatoes, salt and a little water; cook for 5 minutes and finish with coriander.',
    'Temper the varan with ghee and cumin; serve over rice with the bhaji.',
  ],
  'Karanji': [
    'Dry-roast grated coconut, poppy seeds and rava lightly; mix with jaggery and cardamom and cool completely.',
    'Knead wheat flour with ghee and warm water into a firm dough; rest for 30 minutes.',
    'Roll small rounds, place 1 tbsp filling on one half, and fold over.',
    'Seal the edge by pressing firmly or twisting a rope-like border so it does not open when frying.',
    'Deep-fry on medium-low heat until golden; drain and cool before storing.',
  ],
  'Masale bhaat and batata bhaji': [
    'Wash and soak the rice for 20 minutes; chop the vegetables and potato.',
    'Heat oil, add mustard, curry leaves, peanuts and goda masala; add the vegetables and sauté for 3 minutes.',
    'Add the rice, salt and 2 times water; cook covered until the rice is done.',
    'For the bhaji, temper mustard and turmeric, add boiled potato cubes, salt and chilli; cook for 5 minutes.',
    'Garnish with coriander and fresh coconut; serve together.',
  ],
  'Shrikhand and puri': [
    'Hang thick curd in muslin cloth for 4–6 hours until the whey drains out.',
    'Whisk the hung curd smooth with powdered sugar, cardamom and a little warm milk with saffron.',
    'Chill the shrikhand for at least 1 hour.',
    'Knead wheat flour, salt and a spoon of oil into a stiff dough; rest 15 minutes and roll small rounds.',
    'Deep-fry the puris in hot ghee or oil until they puff up; serve with the chilled shrikhand.',
  ],
  'Shrikhand': [
    'Hang thick curd in muslin cloth in the refrigerator for 5–6 hours until fully drained.',
    'Soak a few saffron strands in 1 tbsp warm milk.',
    'Whisk the hung curd with powdered sugar until completely smooth.',
    'Mix in the saffron milk and cardamom.',
    'Chill for 1–2 hours and serve topped with nuts.',
  ],
  'Puran poli and amti': [
    'Pressure-cook chana dal until soft and drain the water for amti.',
    'Cook the dal with jaggery, cardamom and nutmeg until thick; mash it smooth into puran.',
    'Make a soft wheat dough with oil and rest it for 30 minutes.',
    'Stuff the puran into the dough balls, roll gently, and roast with ghee on a tawa until golden.',
    'For the amti, simmer the dal water with goda masala, cumin, jaggery and a tempering; serve with the poli.',
  ],
  'Batata bhaji, rice and koshimbir': [
    'Wash and cook the rice until fluffy.',
    'Boil, peel and cube the potatoes.',
    'Temper mustard, cumin, curry leaves and turmeric in oil; add potatoes, salt and chilli and cook for 5 minutes.',
    'Chop cucumber and mix with curd, crushed peanuts, salt and coriander for the koshimbir.',
    'Serve the bhaji with hot rice and chilled koshimbir.',
  ],
  'Tilgul ladoo': [
    'Dry-roast sesame seeds until they crackle; roast peanuts separately, rub off the skins and crush coarsely.',
    'Grate jaggery and melt it with 2 tbsp water to a soft-ball syrup (a drop forms a soft ball in cold water).',
    'Quickly stir in sesame, peanuts and cardamom.',
    'Grease your palms with ghee and shape small balls while the mixture is still warm.',
    'Cool completely and store airtight.',
  ],
  'Bajra khichdi and kadhi': [
    'Wash the bajra and moong dal and soak for 30 minutes; pressure-cook with turmeric and salt until soft.',
    'Temper with ghee, cumin and green chilli and mix into the khichdi.',
    'Whisk curd, besan, turmeric and salt with water until smooth.',
    'Simmer the kadhi for 10–15 minutes, stirring; add a tempering of cumin and curry leaves.',
    'Serve the khichdi hot with kadhi and a spoon of ghee.',
  ],
  'Bhogichi bhaji and bhakri': [
    'Wash and chop the seasonal vegetables; roast sesame and peanuts and grind them coarsely with coconut.',
    'Temper oil with mustard and turmeric; add the vegetables and a little water.',
    'Cook covered until tender and stir in the sesame-peanut mix, salt and goda masala.',
    'Knead jowar flour with hot water into a dough and pat into bhakris by hand.',
    'Roast the bhakris on a hot tawa, puff them on the flame, and serve with the bhaji.',
  ],
  'Puran poli': [
    'Cook chana dal until soft, drain, and cook with jaggery until thick; add cardamom.',
    'Mash the mixture smooth and cool; shape into balls.',
    'Knead a soft wheat dough with oil and rest it for 30 minutes.',
    'Stuff the dough balls with puran and roll out gently.',
    'Roast on a tawa with ghee until golden on both sides.',
  ],
  'Kadhi and steamed rice': [
    'Wash and soak the rice for 15 minutes; steam or cook it until fluffy.',
    'Whisk curd, besan, turmeric and salt with water until completely smooth.',
    'Bring to a boil while stirring, then simmer for 15 minutes.',
    'Temper ghee with cumin, curry leaves and dry chilli and pour over the kadhi.',
    'Serve hot over the steamed rice.',
  ],
  'Aloo sabzi and salad': [
    'Boil, peel and cube the potatoes.',
    'Temper cumin, turmeric and chopped tomato in oil until soft.',
    'Add the potatoes, spices and salt; cook for 5 minutes and finish with coriander.',
    'Slice cucumber and tomato for the salad and season with salt and lemon.',
    'Serve the sabzi hot with the fresh salad.',
  ],
  'Sheer khurma (vegetarian)': [
    'Roast vermicelli in ghee until light golden; remove and set aside.',
    'Fry chopped almonds in the same ghee for a minute.',
    'Boil the milk, add vermicelli, dates and cardamom, and simmer for 10–12 minutes until thick.',
    'Add sugar and cook for 2 more minutes.',
    'Serve warm or chilled topped with nuts.',
  ],
  'Vegetable pulao': [
    'Wash and soak basmati rice for 20 minutes; chop the vegetables.',
    'Heat ghee and fry whole spices until fragrant; add the vegetables and sauté for 2 minutes.',
    'Add the drained rice, salt and 1.5 times water.',
    'Cover and cook on low heat for 12–15 minutes until the rice is fluffy.',
    'Rest for 5 minutes, fluff with a fork and serve hot.',
  ],
  'Paneer curry and chapati': [
    'Sauté sliced onion until golden, add ginger-garlic and tomato, and cook until soft; blend to a smooth paste.',
    'Heat oil, add the paste, chilli powder, turmeric and salt and cook until oil separates.',
    'Add water and simmer for 5 minutes; add the paneer cubes and cook 3 more minutes.',
    'Knead wheat flour with water into a soft dough, roll and roast the chapatis.',
    'Serve the curry hot with chapati.',
  ],
  'Eggless fruit cake': [
    'Soak chopped mixed dry fruits in warm milk or juice for 1 hour; preheat the oven to 175°C and grease a tin.',
    'Whisk curd, sugar and oil until the sugar dissolves.',
    'Fold in sifted wheat flour and baking powder to a smooth batter, then add the dry fruits.',
    'Pour into the tin and bake for 40–45 minutes until a skewer comes out clean.',
    'Cool in the tin for 15 minutes before slicing.',
  ],
  'Vegetable pulao and raita': [
    'Wash and soak the rice for 20 minutes; chop the vegetables.',
    'Fry whole spices in ghee, add vegetables and sauté for 2 minutes.',
    'Add the rice, salt and water; cover and cook until fluffy.',
    'Whisk curd with grated cucumber, roasted cumin and salt for the raita.',
    'Serve the hot pulao with chilled raita.',
  ],
  'Tomato soup and paneer sandwich': [
    'Boil chopped tomatoes with a little water until soft; blend smooth and strain.',
    'Simmer with butter, salt and pepper for 5 minutes.',
    'Mix crumbled paneer with salt, pepper and chopped coriander for the filling.',
    'Spread butter on the bread, fill with paneer and grill or toast until golden.',
    'Serve the sandwiches with the hot soup.',
  ],
};

const festivalStepsMr = <String, List<String>>{
  'Ukadiche modak': [
    'ओले खोबरे, गूळ व वेलची ५–७ मिनिटे शिजवा; सारण ओलसर पण पातळ नसावे; थंड करा.',
    '१ वाटी पाण्यात चिमूटभर मीठ व १ छोटा चमचा तूप उकळा; १ वाटी तांदळाचे पीठ घालून ढवळा, झाकून ५ मिनिटे ठेवा.',
    'तेल लावलेल्या हाताने गरम उकड गुळगुळीत व भेगा नसलेली मळा.',
    'छोट्या गोळ्याची वाटी करून कडा पाकळ्यांसारख्या दुमडा, सारण भरा व पाकळ्या जुळवून मोदक बनवा.',
    'तूप लावलेल्या ताटात किंवा केळीच्या पानावर १०–१२ मिनिटे वाफवा; तुपासह गरम वाढा.',
  ],
  'Puran poli and katachi amti': [
    'चणाडाळ मऊ शिजवा; पाणी (कट) आमटीसाठी राखून डाळ निथळा.',
    'डाळ गुळासोबत घट्ट शिजवा, वेलची व जायफळ घाला आणि पुरणयंत्रातून किंवा मऊ वाटून पुरण करा.',
    'गव्हाचे पीठ तेल घालून मऊ मळा व ३० मिनिटे मुरू द्या; पुरणाचे गोळे भरून पातळ लाटा.',
    'मध्यम तव्यावर तूप लावून दोन्ही बाजूंनी सोनेरी भाजा.',
    'आमटीसाठी राखलेला कट गोडा मसाला, चिंच, गूळ, मीठ व मोहरी-कढीपत्त्याच्या फोडणीसह उकळा; पोळीसोबत वाढा.',
  ],
  'Batata bhaji and varan-bhaat': [
    'तूरडाळ व तांदूळ स्वतंत्र धुवा; डाळ हळद घालून कुकरमध्ये मऊ शिजवून घोटा आणि भात मोकळा शिजवा.',
    'बटाटे उकडून सोला व फोडी करा.',
    'तेल तापवून मोहरी व जिरे फोडणीला घाला; कढीपत्ता, हिरवी मिरची व हळद घाला.',
    'बटाटे, मीठ व थोडे पाणी घाला; ५ मिनिटे शिजवून कोथिंबीर घाला.',
    'वरणाला तूप-जिऱ्याची फोडणी द्या; भातावर वरण व सोबत भाजी वाढा.',
  ],
  'Karanji': [
    'किसलेले खोबरे, खसखस व रवा हलके भाजा; गूळ व वेलची मिसळा आणि पूर्ण थंड करा.',
    'गव्हाचे पीठ तूप व कोमट पाण्याने घट्ट मळा; ३० मिनिटे मुरू द्या.',
    'लहान पोळ्या लाटून अर्ध्या भागावर १ मोठा चमचा सारण ठेवा आणि दुमडा.',
    'कडा घट्ट दाबून किंवा कातण्याने/पिळून बंद करा, म्हणजे तळताना उघडणार नाही.',
    'मध्यम-मंद आचेवर सोनेरी तळा; निथळून थंड झाल्यावर साठवा.',
  ],
  'Masale bhaat and batata bhaji': [
    'तांदूळ धुवून २० मिनिटे भिजवा; भाज्या व बटाटे चिरा.',
    'तेलात मोहरी, कढीपत्ता, शेंगदाणे व गोडा मसाला घाला; भाज्या घालून ३ मिनिटे परता.',
    'तांदूळ, मीठ व दुप्पट पाणी घाला; झाकून भात शिजवा.',
    'भाजीसाठी मोहरी-हळदीची फोडणी करून उकडलेले बटाट्याचे तुकडे, मीठ व तिखट घालून ५ मिनिटे शिजवा.',
    'कोथिंबीर व ओले खोबरे घालून दोन्ही एकत्र वाढा.',
  ],
  'Shrikhand and puri': [
    'घट्ट दही मलमलच्या कापडात ४–६ तास टांगून पाणी निथळा.',
    'चक्का गुळगुळीत फेटून त्यात पिठीसाखर, वेलची व केशराचे कोमट दूध मिसळा.',
    'श्रीखंड किमान १ तास थंड करा.',
    'गव्हाचे पीठ, मीठ व थोडे तेल घालून घट्ट मळा; १५ मिनिटे ठेवून लहान पुऱ्या लाटा.',
    'गरम तूप/तेलात पुऱ्या फुगेपर्यंत तळा; थंड श्रीखंडासोबत वाढा.',
  ],
  'Shrikhand': [
    'घट्ट दही मलमलच्या कापडात फ्रिजमध्ये ५–६ तास टांगून पूर्ण निथळा.',
    'केशराच्या काड्या १ मोठा चमचा कोमट दुधात भिजवा.',
    'चक्का पिठीसाखर घालून पूर्ण गुळगुळीत फेटा.',
    'केशराचे दूध व वेलची मिसळा.',
    '१–२ तास थंड करा आणि सुकामेवा घालून वाढा.',
  ],
  'Puran poli and amti': [
    'चणाडाळ मऊ शिजवा आणि आमटीसाठी पाणी राखून ठेवा.',
    'डाळ गूळ, वेलची व जायफळासह घट्ट शिजवा; मऊ वाटून पुरण करा.',
    'गव्हाचे पीठ तेल घालून मऊ मळा व ३० मिनिटे मुरू द्या.',
    'गोळ्यात पुरण भरून हलक्या हाताने लाटा आणि तव्यावर तूप लावून सोनेरी भाजा.',
    'आमटीसाठी डाळीचे पाणी गोडा मसाला, जिरे, गूळ व फोडणीसह उकळा; पोळीसोबत वाढा.',
  ],
  'Batata bhaji, rice and koshimbir': [
    'तांदूळ धुवून मोकळा भात शिजवा.',
    'बटाटे उकडून सोला व फोडी करा.',
    'तेलात मोहरी, जिरे, कढीपत्ता व हळदीची फोडणी करा; बटाटे, मीठ व तिखट घालून ५ मिनिटे शिजवा.',
    'काकडी चिरून दही, दाण्याचा कूट, मीठ व कोथिंबीर मिसळून कोशिंबीर करा.',
    'गरम भात व भाजीसोबत थंड कोशिंबीर वाढा.',
  ],
  'Tilgul ladoo': [
    'तीळ तडतडेपर्यंत कोरडे भाजा; शेंगदाणे वेगळे भाजून साल काढा व जाडसर कुटा.',
    'गूळ किसून २ मोठे चमचे पाण्यात वितळवा आणि गोळीबंद पाक करा (थंड पाण्यात थेंब टाकल्यास मऊ गोळी होते).',
    'त्यात तीळ, दाण्याचा कूट व वेलची पटकन मिसळा.',
    'हाताला तूप लावून मिश्रण गरम असतानाच लहान लाडू वळा.',
    'पूर्ण थंड झाल्यावर हवाबंद डब्यात ठेवा.',
  ],
  'Bajra khichdi and kadhi': [
    'बाजरी व मूगडाळ धुवून ३० मिनिटे भिजवा; हळद व मीठ घालून कुकरमध्ये मऊ शिजवा.',
    'तूप, जिरे व हिरव्या मिरचीची फोडणी करून खिचडीत मिसळा.',
    'दही, बेसन, हळद व मीठ पाण्यासह गुळगुळीत फेटा.',
    'कढी ढवळत १०–१५ मिनिटे उकळा; जिरे-कढीपत्त्याची फोडणी द्या.',
    'गरम खिचडी कढी व तुपासह वाढा.',
  ],
  'Bhogichi bhaji and bhakri': [
    'हंगामी भाज्या धुवून चिरा; तीळ व शेंगदाणे भाजून खोबऱ्यासह जाडसर वाटा.',
    'तेलात मोहरी व हळदीची फोडणी करा; भाज्या व थोडे पाणी घाला.',
    'झाकून भाज्या शिजवा; तीळ-दाण्याचे वाटण, मीठ व गोडा मसाला घाला.',
    'ज्वारीचे पीठ गरम पाण्याने मळून हाताने भाकऱ्या थापा.',
    'गरम तव्यावर भाकऱ्या भाजून निखाऱ्यावर फुगवा आणि भाजीसोबत वाढा.',
  ],
  'Puran poli': [
    'चणाडाळ मऊ शिजवा, निथळा आणि गुळासोबत घट्ट शिजवा; वेलची घाला.',
    'मिश्रण मऊ वाटा, थंड करा आणि गोळे वळा.',
    'गव्हाचे पीठ तेल घालून मऊ मळा व ३० मिनिटे मुरू द्या.',
    'गोळ्यांमध्ये पुरण भरून हलक्या हाताने लाटा.',
    'तव्यावर तूप लावून दोन्ही बाजूंनी सोनेरी भाजा.',
  ],
  'Kadhi and steamed rice': [
    'तांदूळ धुवून १५ मिनिटे भिजवा; वाफवून/शिजवून मोकळा भात करा.',
    'दही, बेसन, हळद व मीठ पाण्यासह पूर्ण गुळगुळीत फेटा.',
    'ढवळत उकळी आणा, नंतर १५ मिनिटे मंद आचेवर शिजवा.',
    'तुपात जिरे, कढीपत्ता व सुकी मिरची घालून फोडणी कढीवर ओता.',
    'वाफवलेल्या भातावर गरम कढी वाढा.',
  ],
  'Aloo sabzi and salad': [
    'बटाटे उकडून सोला व फोडी करा.',
    'तेलात जिरे, हळद व चिरलेला टोमॅटो मऊ होईपर्यंत परता.',
    'बटाटे, मसाले व मीठ घालून ५ मिनिटे शिजवा आणि कोथिंबीर घाला.',
    'काकडी व टोमॅटो चिरून मीठ-लिंबू घालून कोशिंबीर करा.',
    'गरम भाजी ताज्या कोशिंबिरीसोबत वाढा.',
  ],
  'Sheer khurma (vegetarian)': [
    'शेवया तुपात हलक्या सोनेरी भाजून बाजूला ठेवा.',
    'त्याच तुपात बदामाचे काप १ मिनिट परता.',
    'दूध उकळा; त्यात शेवया, खजूर व वेलची घालून १०–१२ मिनिटे घट्ट होईपर्यंत शिजवा.',
    'साखर घालून आणखी २ मिनिटे शिजवा.',
    'सुकामेवा घालून गरम किंवा थंड वाढा.',
  ],
  'Vegetable pulao': [
    'बासमती तांदूळ धुवून २० मिनिटे भिजवा; भाज्या चिरा.',
    'तुपात खडे मसाले परता; भाज्या घालून २ मिनिटे परता.',
    'निथळलेला तांदूळ, मीठ व दीडपट पाणी घाला.',
    'झाकून मंद आचेवर १२–१५ मिनिटे भात मोकळा शिजवा.',
    '५ मिनिटे ठेवा, काट्याने मोकळा करा आणि गरम वाढा.',
  ],
  'Paneer curry and chapati': [
    'कांदा सोनेरी परता; आले-लसूण व टोमॅटो घालून मऊ शिजवा आणि गुळगुळीत वाटा.',
    'तेलात वाटण, तिखट, हळद व मीठ घालून तेल सुटेपर्यंत शिजवा.',
    'पाणी घालून ५ मिनिटे उकळा; पनीरचे तुकडे घालून आणखी ३ मिनिटे शिजवा.',
    'कणीक पाण्याने मऊ मळून चपात्या लाटा व भाजा.',
    'गरम करी चपातीसोबत वाढा.',
  ],
  'Eggless fruit cake': [
    'सुकामेवा चिरून कोमट दूध/रसात १ तास भिजवा; ओव्हन १७५°C वर गरम करा व साचा तेल लावून तयार ठेवा.',
    'दही, साखर व तेल साखर विरघळेपर्यंत फेटा.',
    'चाळलेले गव्हाचे पीठ व बेकिंग पावडर हलक्या हाताने मिसळून गुळगुळीत मिश्रण करा, मग सुकामेवा घाला.',
    'साच्यात ओतून ४०–४५ मिनिटे बेक करा; सुरी स्वच्छ बाहेर आली पाहिजे.',
    'साच्यातच १५ मिनिटे थंड करून मग कापा.',
  ],
  'Vegetable pulao and raita': [
    'तांदूळ धुवून २० मिनिटे भिजवा; भाज्या चिरा.',
    'तुपात खडे मसाले परता, भाज्या घालून २ मिनिटे परता.',
    'तांदूळ, मीठ व पाणी घालून झाकून भात मोकळा शिजवा.',
    'दही, किसलेली काकडी, भाजलेले जिरे व मीठ फेटून रायता करा.',
    'गरम पुलाव थंड रायत्यासोबत वाढा.',
  ],
  'Tomato soup and paneer sandwich': [
    'चिरलेले टोमॅटो थोड्या पाण्यात मऊ उकळा; वाटून गाळा.',
    'लोणी, मीठ व मिरपूड घालून ५ मिनिटे उकळा.',
    'कुस्करलेले पनीर, मीठ, मिरपूड व कोथिंबीर मिसळून सारण करा.',
    'ब्रेडला लोणी लावा, पनीरचे सारण भरा आणि ग्रिल/टोस्ट करून सोनेरी करा.',
    'गरम सूपसोबत सँडविच वाढा.',
  ],
};
