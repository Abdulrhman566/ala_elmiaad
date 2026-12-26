// بيانات المراكز من OpenStreetMap © مساهمو OpenStreetMap، بموجب رخصة ODbL.
// https://www.openstreetmap.org/copyright
// أي استخدام أو إعادة توزيع للبيانات دي لازم يحتفظ بالسطر ده وبالرابط.

import '../models/service_center_model.dart';

/// مراكز الصيانة الحقيقية الموجودة في OpenStreetMap لكل محافظة مصرية.
///
/// المصدر: استعلام Overpass API على OpenStreetMap يوم 2026-12-19
/// (shop=car_repair / motorcycle_repair / tyres، وكذلك المعارض اللي ليها توكيل).
/// الاسم والعنوان والرقم زي ما هما مكتوبين في OSM بالظبط — مفيش اسم ولا رقم
/// متألف هنا. عايز تضيف أو تعدّل؟ عدّل في Firestore (collection
/// service_centers) والقايمة دي بتتستبدل تلقائياً أول ما Firestore يرجع بيانات.
///
/// المحافظات اللي مفيهاش أي مركز في OSM ليها صف واحد اسمه بيبدأ بـ «نموذج ·»
/// وعنوانه «بيانات تجريبية»، ومن غير رقم تليفون، عشان ما يظهرش رقم وهمي.
const List<ServiceCenterModel> egyptServiceCenters = [
  // القاهرة (EG-C)
  ServiceCenterModel(id: 'eg_c_1', name: 'VW Garage', address: '19 The Martyr Corridor · Al Hay Al Asher · Nasr City', latitude: 29.984163, longitude: 31.358749, phone: '+20 1019922877', governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_2', name: 'مركز ملوك الكابتيفا', address: 'بلوك G شارع مصنع الخميره · السلام', latitude: 30.149963, longitude: 31.404578, phone: '01111657200', governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_3', name: 'توكيل بيجو غمرة', address: '114 شارع الخليج المصري', latitude: 30.078933, longitude: 31.270848, phone: '02 2482 4647', governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_4', name: 'Fit & Fix Maadi Dina - فيت اند فيكس المعادي دينا', address: '63 طريق مصر حلوان الزراعي', latitude: 29.966951, longitude: 31.248737, phone: '011 11992074', governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_5', name: 'دانلوب زون - المعادي', address: '١٥١ ش بداخل بنزينة موبل', latitude: 29.960093, longitude: 31.251389, phone: '+20 115 2296145', governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_6', name: 'حسن شيروكى', address: '', latitude: 30.153159, longitude: 31.405851, phone: '+201005496316', governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_7', name: 'الدكتور Ez لزجاج السيارات', address: '', latitude: 30.049187, longitude: 31.384723, phone: '+20 102 531 3340', governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_8', name: 'Moto Zone Performance', address: '', latitude: 29.960676, longitude: 31.455578, phone: '+20 112 111 5558', governorateCode: 'EG-C', supportsCars: false, supportsMotorcycles: true),
  ServiceCenterModel(id: 'eg_c_9', name: 'MOTOR ONE - LUXURY', address: '', latitude: 30.054279, longitude: 31.468855, phone: '01126556666', governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_10', name: 'الأمين', address: '', latitude: 30.045031, longitude: 31.371777, phone: '+20 100 4253107', governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_11', name: 'عادل', address: '', latitude: 30.076339, longitude: 31.242721, phone: '01060211865', governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_12', name: 'MECC - Maadi Engineering Cars Company;Pottery Cafe', address: '12 شارع 9 · المعادى · السرايات الغربيه', latitude: 29.950478, longitude: 31.267052, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_13', name: 'شركة أتش أتش للأستيراد والتصدير والتوكيلات التجارية والتوريدات', address: '21 Qalaat Al-Roda', latitude: 30.015005, longitude: 31.225589, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_14', name: 'Toyota Madinaty', address: 'طريق القاهرة · السويس · Cairo', latitude: 30.104507, longitude: 31.602551, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_15', name: 'غبور اوتو', address: 'طريق القاهرة - الإسماعيلية الصحراوى', latitude: 30.15502, longitude: 31.436986, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_16', name: 'Toyota', address: 'طريق القاهرة · السويس · Cairo', latitude: 30.103896, longitude: 31.603192, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_17', name: 'MG Motor Madinaty', address: 'Cairo · Suez Road', latitude: 30.104712, longitude: 31.602544, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_18', name: 'أبو ياسين و محمود', address: '', latitude: 30.054832, longitude: 31.447784, governorateCode: 'EG-C', supportsCars: false, supportsMotorcycles: true),
  ServiceCenterModel(id: 'eg_c_19', name: 'رينو', address: '', latitude: 29.982134, longitude: 31.360937, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_20', name: 'SYLNDR', address: '', latitude: 29.969151, longitude: 31.362921, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_21', name: 'Honda', address: '', latitude: 30.030383, longitude: 31.404817, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_22', name: 'Toyota', address: '', latitude: 30.029418, longitude: 31.404858, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_23', name: 'شركة مرسيدس', address: '', latitude: 30.019388, longitude: 31.229935, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_24', name: 'Bridgestone', address: '', latitude: 30.104397, longitude: 31.61339, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_25', name: 'امبير', address: '', latitude: 30.062465, longitude: 31.338472, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_26', name: 'المركز الهندسي', address: '', latitude: 29.836475, longitude: 31.298435, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_27', name: 'High Rev BMW', address: '', latitude: 30.033548, longitude: 31.36825, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_28', name: 'MG Repair Madinaty', address: '', latitude: 30.103911, longitude: 31.603508, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_29', name: 'المجموعة البافارية للسيارات', address: '', latitude: 29.981294, longitude: 31.338356, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_30', name: 'المركز الفني لجنوط السيارات', address: '', latitude: 30.015708, longitude: 31.229328, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_31', name: 'Bavarian Auto', address: '', latitude: 29.981047, longitude: 31.338174, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_32', name: 'توكيل سكودا', address: '', latitude: 29.988865, longitude: 31.366993, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_33', name: 'شبن', address: '', latitude: 30.051448, longitude: 31.280262, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_34', name: 'ميكانيكى زهران', address: '', latitude: 29.94997, longitude: 31.269038, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_35', name: 'مركز صيانة ابو غالى', address: '', latitude: 29.961562, longitude: 31.327901, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_36', name: 'ورشة محمد عطية للسمكرة', address: '', latitude: 30.148311, longitude: 31.402461, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_37', name: 'SUBARU', address: '', latitude: 30.079875, longitude: 31.339727, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_38', name: 'KIA motors', address: '', latitude: 29.970288, longitude: 31.279082, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_39', name: 'سافتي تك', address: '', latitude: 29.852994, longitude: 31.337061, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_40', name: 'Stuttgart Mercedes Center Ahmed Osman', address: '', latitude: 30.057177, longitude: 31.467661, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_41', name: '15 اسماعيل القباني مطعم او جريل', address: '', latitude: 30.058325, longitude: 31.328065, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_42', name: 'Al Awad Group Auto Nissan Service', address: '', latitude: 29.99611, longitude: 31.28056, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_43', name: 'منطقة الحرفيين مدينة السلام', address: '', latitude: 30.148413, longitude: 31.402714, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_44', name: 'مركز كريم رحمي لصيانة السيارات سوبارو', address: '', latitude: 30.046379, longitude: 31.325062, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_45', name: 'الشيمي للزيوت', address: '', latitude: 29.988458, longitude: 31.284064, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_46', name: 'عمرو فورد', address: '', latitude: 30.10417, longitude: 31.369737, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_47', name: 'NACITA', address: '', latitude: 29.960263, longitude: 31.258623, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_48', name: 'Start Point', address: '', latitude: 30.057153, longitude: 31.467771, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_49', name: 'B Auto', address: '', latitude: 29.9731, longitude: 31.280357, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_50', name: 'El Massoud', address: '', latitude: 29.972282, longitude: 31.28002, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_51', name: 'CNA', address: '', latitude: 29.992156, longitude: 31.382779, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_52', name: 'Fit & Fix', address: '', latitude: 29.958235, longitude: 31.286612, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_53', name: 'Hankook Masters', address: '', latitude: 30.054494, longitude: 31.46748, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_54', name: 'Arabcom', address: '', latitude: 30.068727, longitude: 31.467543, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_55', name: 'Fit & Fix', address: '', latitude: 30.054283, longitude: 31.337879, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_56', name: 'الهوني', address: '', latitude: 29.851844, longitude: 31.336747, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_57', name: 'الشركة العربية', address: '', latitude: 29.850439, longitude: 31.336515, governorateCode: 'EG-C'),
  ServiceCenterModel(id: 'eg_c_58', name: 'مركز المتحدون', address: '', latitude: 29.933588, longitude: 31.287581, governorateCode: 'EG-C'),
  // الجيزة (EG-GZ)
  ServiceCenterModel(id: 'eg_gz_1', name: 'تكييف سيارات عرفه', address: '11 شارع السلام 2 · العجوزه · ارض اللواء', latitude: 30.052479, longitude: 31.180412, phone: '01154885550', governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_2', name: 'مركز جولدن سيرفيس لصيانة السيارات', address: 'شارع ترعه المريوطية · الجيزة', latitude: 30.000893, longitude: 31.141756, phone: '01000926500', governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_3', name: 'الطوبجى أوتوموتيف - AL Tobgy Automotive', address: 'بافيليون بارك  طريق زايد 4 - امام جامعة القاهرة pavilion park  Zayed r', latitude: 30.026877, longitude: 30.967113, phone: '01066624111', governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_4', name: 'Fit & Fix', address: '46 شارع لبنان · العجوزه · ميت عقبه', latitude: 30.057629, longitude: 31.194888, phone: '19187', governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_5', name: 'Nissan Motor Egypt', address: '22 Industrial Rd · مدينة 6 أكتوبر', latitude: 29.928317, longitude: 30.880208, phone: '+20235315200', governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_6', name: 'توكيل رينو ابو رواش', address: 'طريق ابو رواش', latitude: 30.084837, longitude: 31.033179, phone: '16202', governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_7', name: 'معرض ام جي موتور سيارات', address: '', latitude: 29.989538, longitude: 31.137174, phone: '16424', governorateCode: 'EG-GZ', supportsMotorcycles: true),
  ServiceCenterModel(id: 'eg_gz_8', name: 'مارشال تاير اطارات سيارات', address: '', latitude: 29.990998, longitude: 31.138327, phone: '19379', governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_9', name: 'موبيل اوتوكير صيانة سيارات', address: '', latitude: 29.991463, longitude: 31.140122, phone: '16532', governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_10', name: 'كوارتز صيانة سيارات', address: '', latitude: 29.991018, longitude: 31.138384, phone: '16491', governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_11', name: 'فور باي فور اطارات سيارات', address: '', latitude: 29.98939, longitude: 31.136492, phone: '+20 109 599 0126', governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_12', name: 'لودنج برو كير صيانة سيارات', address: '', latitude: 29.989291, longitude: 31.136838, phone: '+20 108 053 8986', governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_13', name: 'مصطفى اوتوموتورز', address: '', latitude: 29.958385, longitude: 30.924525, phone: '+20 100 9458655', governorateCode: 'EG-GZ', supportsMotorcycles: true),
  ServiceCenterModel(id: 'eg_gz_14', name: 'مركز خدمة وصيانة أبو الفتوح', address: 'طريق أبو رواش', latitude: 30.084298, longitude: 31.042667, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_15', name: 'مركز صيانة كيا', address: 'طريق مصر اسكندرية الصحراوى', latitude: 30.088233, longitude: 31.021994, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_16', name: 'غبور أوتو', address: 'طريق مصر اسكندرية الصحراوى', latitude: 30.062109, longitude: 31.030225, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_17', name: 'كهربائي سيارات وشحن تكيف ***', address: 'Tariq Al-Mansureya', latitude: 29.96484, longitude: 31.152195, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_18', name: 'Giza National Automotive', address: '1 شارع التحرير', latitude: 30.035026, longitude: 31.198686, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_19', name: 'ويت سبوت', address: '', latitude: 29.958754, longitude: 30.918852, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_20', name: 'باف اند بوليش', address: '', latitude: 29.974915, longitude: 31.099628, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_21', name: 'المصطفى اطارات سيارات', address: '', latitude: 29.991535, longitude: 31.137978, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_22', name: 'سيتروين', address: '', latitude: 30.0592, longitude: 31.033849, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_23', name: 'Kia', address: '', latitude: 30.063148, longitude: 31.206357, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_24', name: 'عصام بيجو', address: '', latitude: 29.942618, longitude: 30.918626, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_25', name: 'اويل بلس زيوت سيارات', address: '', latitude: 29.989378, longitude: 31.136556, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_26', name: 'خدمات السيارات صيانة سيارات', address: '', latitude: 29.98927, longitude: 31.136902, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_27', name: 'Volvo', address: '', latitude: 30.025545, longitude: 31.015143, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_28', name: 'Toyota Abu Rawash', address: '', latitude: 30.078398, longitude: 31.050109, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_29', name: 'طارق كهربائي عربيات Tarek Car Electrician', address: '', latitude: 29.999694, longitude: 31.146717, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_30', name: 'أسطى عبد اللطيف', address: '', latitude: 29.98759, longitude: 31.15875, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_31', name: 'FIT & FiX', address: '', latitude: 30.009791, longitude: 31.201171, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_32', name: 'تامر الميكانيكي', address: '', latitude: 30.031114, longitude: 31.204339, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_33', name: 'TAMCO', address: '', latitude: 30.037589, longitude: 31.057737, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_34', name: 'Bridgestone', address: '', latitude: 30.019506, longitude: 31.215948, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_35', name: 'متجر اطارات سيارات', address: '', latitude: 29.992133, longitude: 31.140328, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_36', name: 'Safe Way', address: '', latitude: 29.957172, longitude: 31.089156, governorateCode: 'EG-GZ'),
  ServiceCenterModel(id: 'eg_gz_37', name: 'منطفه ورش سكه حديد', address: '', latitude: 30.05833, longitude: 31.189259, governorateCode: 'EG-GZ'),
  // الإسكندرية (EG-ALX)
  ServiceCenterModel(id: 'eg_alx_1', name: 'محمود محمد البرادعي صيانة سيارات', address: '', latitude: 31.20015, longitude: 29.911756, phone: '+20 3 4836226', governorateCode: 'EG-ALX'),
  ServiceCenterModel(id: 'eg_alx_2', name: 'ميكانيكى شيخ عبدالفتاح', address: '', latitude: 31.177536, longitude: 29.937963, phone: '+201113002825', governorateCode: 'EG-ALX'),
  ServiceCenterModel(id: 'eg_alx_3', name: 'سبيد تاير', address: 'الهانوفيل', latitude: 31.095882, longitude: 29.767704, governorateCode: 'EG-ALX'),
  ServiceCenterModel(id: 'eg_alx_4', name: 'Fit and Fix', address: '440 طريق الجيش', latitude: 31.252358, longitude: 29.972462, governorateCode: 'EG-ALX'),
  ServiceCenterModel(id: 'eg_alx_5', name: 'fit and fix (bridgestone)', address: '٦٥ فيكتور عامانويل بجوار مول زهران', latitude: 31.210975, longitude: 29.949281, governorateCode: 'EG-ALX'),
  ServiceCenterModel(id: 'eg_alx_6', name: 'احمد جويدة لتجديد السيارات', address: '', latitude: 31.180273, longitude: 29.91959, governorateCode: 'EG-ALX'),
  ServiceCenterModel(id: 'eg_alx_7', name: 'مركز خدمة رينو وكيا', address: '', latitude: 31.068586, longitude: 29.820828, governorateCode: 'EG-ALX'),
  ServiceCenterModel(id: 'eg_alx_8', name: 'كار هاوس', address: '', latitude: 31.195886, longitude: 30.034562, governorateCode: 'EG-ALX'),
  ServiceCenterModel(id: 'eg_alx_9', name: 'مركز خدمة غبور', address: '', latitude: 31.095673, longitude: 29.855887, governorateCode: 'EG-ALX'),
  ServiceCenterModel(id: 'eg_alx_10', name: 'Cadillac', address: '', latitude: 31.210393, longitude: 29.934519, governorateCode: 'EG-ALX'),
  ServiceCenterModel(id: 'eg_alx_11', name: 'shell helix الجيوشي', address: '', latitude: 31.199368, longitude: 29.917963, governorateCode: 'EG-ALX'),
  ServiceCenterModel(id: 'eg_alx_12', name: 'هريسة فولكس ستوب', address: '', latitude: 31.196679, longitude: 29.905181, governorateCode: 'EG-ALX'),
  ServiceCenterModel(id: 'eg_alx_13', name: 'هريسة فولكس ستوب', address: '', latitude: 31.196701, longitude: 29.905184, governorateCode: 'EG-ALX'),
  ServiceCenterModel(id: 'eg_alx_14', name: 'هريسة فولكس ستوب', address: '', latitude: 31.196688, longitude: 29.905355, governorateCode: 'EG-ALX'),
  ServiceCenterModel(id: 'eg_alx_15', name: 'خالد متولي فايبر', address: '', latitude: 31.204409, longitude: 29.909067, governorateCode: 'EG-ALX'),
  ServiceCenterModel(id: 'eg_alx_16', name: 'غبور اوتو', address: '', latitude: 31.037697, longitude: 29.784273, governorateCode: 'EG-ALX'),
  ServiceCenterModel(id: 'eg_alx_17', name: 'رنا للإطارات', address: '', latitude: 31.252623, longitude: 29.986338, governorateCode: 'EG-ALX'),
  ServiceCenterModel(id: 'eg_alx_18', name: 'Mobil Center', address: '', latitude: 31.243432, longitude: 29.998871, governorateCode: 'EG-ALX'),
  ServiceCenterModel(id: 'eg_alx_19', name: 'خالد متولي فايبر', address: '', latitude: 31.204033, longitude: 29.909066, governorateCode: 'EG-ALX'),
  ServiceCenterModel(id: 'eg_alx_20', name: 'العربي لقطع غيار السيارات الالماني', address: '', latitude: 31.088507, longitude: 29.751944, governorateCode: 'EG-ALX'),
  // القليوبية (EG-KB)
  ServiceCenterModel(id: 'eg_kb_1', name: 'مركز زكريا عبدالرحمن', address: '', latitude: 30.47512, longitude: 31.182425, phone: '+20 122 360 1541', governorateCode: 'EG-KB'),
  ServiceCenterModel(id: 'eg_kb_2', name: 'مفتاح الحياة', address: '', latitude: 30.16075, longitude: 31.427592, phone: '+20 114 4311730', governorateCode: 'EG-KB'),
  ServiceCenterModel(id: 'eg_kb_3', name: 'The Mechanic Auto Center', address: '1A شارع ارض الجمعيه · قليوب · مدينه قليوب', latitude: 30.177726, longitude: 31.223662, governorateCode: 'EG-KB'),
  ServiceCenterModel(id: 'eg_kb_4', name: 'الطحاوي للكوتش', address: '', latitude: 30.33387, longitude: 31.314564, governorateCode: 'EG-KB'),
  // الشرقية (EG-SHR)
  ServiceCenterModel(id: 'eg_shr_1', name: 'الوكيل', address: '', latitude: 30.740332, longitude: 31.781032, governorateCode: 'EG-SHR'),
  ServiceCenterModel(id: 'eg_shr_2', name: 'ابو مقيبل ورشه لف المواتير', address: '', latitude: 30.789555, longitude: 31.855391, governorateCode: 'EG-SHR'),
  ServiceCenterModel(id: 'eg_shr_3', name: 'ورشة الحاج ميمي عباس', address: '', latitude: 30.555994, longitude: 31.780672, governorateCode: 'EG-SHR'),
  ServiceCenterModel(id: 'eg_shr_4', name: 'Abdullah el hedad', address: '', latitude: 30.728297, longitude: 31.669194, governorateCode: 'EG-SHR', supportsCars: false, supportsMotorcycles: true),
  ServiceCenterModel(id: 'eg_shr_5', name: 'garage foaad abo elaysh', address: '', latitude: 30.346798, longitude: 31.388009, governorateCode: 'EG-SHR'),
  // الدقهلية (EG-DK)
  ServiceCenterModel(id: 'eg_dk_1', name: 'مركز الراشد', address: '21 فريدة حسان', latitude: 31.050903, longitude: 31.38407, governorateCode: 'EG-DK'),
  ServiceCenterModel(id: 'eg_dk_2', name: 'مركز يزن لصيانة للسيارات', address: '', latitude: 31.059417, longitude: 31.374373, governorateCode: 'EG-DK'),
  ServiceCenterModel(id: 'eg_dk_3', name: 'ميكانيكى سيارات', address: '', latitude: 30.882081, longitude: 31.453761, governorateCode: 'EG-DK'),
  ServiceCenterModel(id: 'eg_dk_4', name: 'ورشة دهان سيارات', address: '', latitude: 30.882061, longitude: 31.453668, governorateCode: 'EG-DK'),
  ServiceCenterModel(id: 'eg_dk_5', name: 'Al Amrety', address: '', latitude: 31.040549, longitude: 31.384585, governorateCode: 'EG-DK'),
  // الغربية (EG-GH)
  ServiceCenterModel(id: 'eg_gh_1', name: 'المركز المصرى', address: '', latitude: 30.992204, longitude: 31.165737, phone: '+20 122 3908585', governorateCode: 'EG-GH'),
  ServiceCenterModel(id: 'eg_gh_2', name: 'Abo El Hawa For Car Tires', address: '', latitude: 30.80093, longitude: 31.004148, governorateCode: 'EG-GH'),
  // البحيرة (EG-BH)
  ServiceCenterModel(id: 'eg_bh_1', name: 'ممركز الخواجة', address: '', latitude: 30.678361, longitude: 30.079351, phone: '+20 106 3904731', governorateCode: 'EG-BH'),
  ServiceCenterModel(id: 'eg_bh_2', name: 'إم جي', address: '', latitude: 30.889698, longitude: 30.658361, phone: '+20 106 7887044', governorateCode: 'EG-BH'),
  // كفر الشيخ (EG-KFS)
  ServiceCenterModel(id: 'eg_kfs_1', name: 'شركه هرشو البويات السيارات', address: '16 طريق الرياض شالما', latitude: 31.240753, longitude: 30.940309, governorateCode: 'EG-KFS'),
  ServiceCenterModel(id: 'eg_kfs_2', name: 'استراحة', address: '', latitude: 31.502296, longitude: 30.763821, governorateCode: 'EG-KFS'),
  ServiceCenterModel(id: 'eg_kfs_3', name: 'ورشة خالد عبدالرحمن', address: '', latitude: 31.56379, longitude: 31.065859, governorateCode: 'EG-KFS'),
  // دمياط (EG-DT)
  ServiceCenterModel(id: 'eg_dt_1', name: 'XPEL DAMITTA', address: '', latitude: 31.414643, longitude: 31.843441, phone: '00201060503690', governorateCode: 'EG-DT'),
  // بورسعيد (EG-PTS)
  ServiceCenterModel(id: 'eg_pts_1', name: 'دهب', address: 'الزهور', latitude: 31.268416, longitude: 32.261775, governorateCode: 'EG-PTS'),
  // الإسماعيلية (EG-IS)
  ServiceCenterModel(id: 'eg_is_1', name: 'Kia Motors Ismailia - New Car', address: '71 شارع شحته · Ismialia', latitude: 30.594476, longitude: 32.271518, phone: '+201023608485', governorateCode: 'EG-IS'),
  ServiceCenterModel(id: 'eg_is_2', name: 'ورشه جميل ترصيص وظبط زوايا', address: '', latitude: 30.582794, longitude: 32.255786, governorateCode: 'EG-IS'),
  // السويس (EG-SUZ)
  ServiceCenterModel(id: 'eg_suz_1', name: 'خدمة أطارات', address: '', latitude: 29.834819, longitude: 32.666477, governorateCode: 'EG-SUZ'),
  // جنوب سيناء (EG-JS)
  ServiceCenterModel(id: 'eg_js_1', name: 'CPC Service Center', address: '', latitude: 28.521986, longitude: 34.471575, governorateCode: 'EG-JS'),
  // البحر الأحمر (EG-BA)
  ServiceCenterModel(id: 'eg_ba_1', name: 'Abaza auto trading', address: 'Hurghada', latitude: 27.184581, longitude: 33.822092, governorateCode: 'EG-BA'),
  ServiceCenterModel(id: 'eg_ba_2', name: 'سعد أمان للإطارات والبطاريات', address: 'طريق الحجاز · الغردقة', latitude: 27.255405, longitude: 33.802618, governorateCode: 'EG-BA'),
  ServiceCenterModel(id: 'eg_ba_3', name: 'VW', address: '', latitude: 27.198401, longitude: 33.826344, governorateCode: 'EG-BA'),
  ServiceCenterModel(id: 'eg_ba_4', name: 'El Masria Auto', address: '', latitude: 27.221137, longitude: 33.78309, governorateCode: 'EG-BA'),
  ServiceCenterModel(id: 'eg_ba_5', name: 'مركز صيانة غبور الغردقة', address: '', latitude: 27.216643, longitude: 33.773282, governorateCode: 'EG-BA'),
  ServiceCenterModel(id: 'eg_ba_6', name: 'Michael Honda', address: '', latitude: 27.214222, longitude: 33.833508, governorateCode: 'EG-BA', supportsCars: false, supportsMotorcycles: true),
  ServiceCenterModel(id: 'eg_ba_7', name: 'Michael Honda', address: '', latitude: 27.214222, longitude: 33.833508, governorateCode: 'EG-BA', supportsCars: false, supportsMotorcycles: true),
  // الفيوم (EG-FYM)
  ServiceCenterModel(id: 'eg_fym_1', name: 'Mobil 1 Center - Fayoum', address: '', latitude: 29.347804, longitude: 30.864683, governorateCode: 'EG-FYM'),
  // المنيا (EG-MN)
  ServiceCenterModel(id: 'eg_mn_1', name: 'FULL OPTION FOR CAR REPAIR', address: '', latitude: 28.125319, longitude: 30.745331, governorateCode: 'EG-MN'),
  // الوادي الجديد (EG-WAD)
  ServiceCenterModel(id: 'eg_wad_1', name: 'محمد جمال', address: 'اسمياينه', latitude: 26.055416, longitude: 32.409032, governorateCode: 'EG-WAD'),
  ServiceCenterModel(id: 'eg_wad_2', name: 'Elbahrawy', address: '', latitude: 22.318975, longitude: 28.752873, governorateCode: 'EG-WAD'),
  // مطروح (EG-MT)
  ServiceCenterModel(id: 'eg_mt_1', name: 'المركز الفني لزجاج السيارات', address: '', latitude: 30.832664, longitude: 28.963749, governorateCode: 'EG-MT'),
  // المنوفية (EG-MNF)
  ServiceCenterModel(id: 'sample_mnf', name: 'نموذج · مركز صيانة في المنوفية', address: 'بيانات تجريبية — ضيف مركز حقيقي من Firestore', latitude: 30.5556, longitude: 31.009, governorateCode: 'EG-MNF', isSample: true),
  // شمال سيناء (EG-SIN)
  ServiceCenterModel(id: 'sample_sin', name: 'نموذج · مركز صيانة في شمال سيناء', address: 'بيانات تجريبية — ضيف مركز حقيقي من Firestore', latitude: 31.1316, longitude: 33.7984, governorateCode: 'EG-SIN', isSample: true),
  // بني سويف (EG-BNS)
  ServiceCenterModel(id: 'sample_bns', name: 'نموذج · مركز صيانة في بني سويف', address: 'بيانات تجريبية — ضيف مركز حقيقي من Firestore', latitude: 29.0744, longitude: 31.0979, governorateCode: 'EG-BNS', isSample: true),
  // أسيوط (EG-AST)
  ServiceCenterModel(id: 'sample_ast', name: 'نموذج · مركز صيانة في أسيوط', address: 'بيانات تجريبية — ضيف مركز حقيقي من Firestore', latitude: 27.1809, longitude: 31.1837, governorateCode: 'EG-AST', isSample: true),
  // سوهاج (EG-SHG)
  ServiceCenterModel(id: 'sample_shg', name: 'نموذج · مركز صيانة في سوهاج', address: 'بيانات تجريبية — ضيف مركز حقيقي من Firestore', latitude: 26.5591, longitude: 31.6957, governorateCode: 'EG-SHG', isSample: true),
  // قنا (EG-QN)
  ServiceCenterModel(id: 'sample_qn', name: 'نموذج · مركز صيانة في قنا', address: 'بيانات تجريبية — ضيف مركز حقيقي من Firestore', latitude: 26.1551, longitude: 32.716, governorateCode: 'EG-QN', isSample: true),
  // الأقصر (EG-LX)
  ServiceCenterModel(id: 'sample_lx', name: 'نموذج · مركز صيانة في الأقصر', address: 'بيانات تجريبية — ضيف مركز حقيقي من Firestore', latitude: 25.6872, longitude: 32.6396, governorateCode: 'EG-LX', isSample: true),
  // أسوان (EG-ASN)
  ServiceCenterModel(id: 'sample_asn', name: 'نموذج · مركز صيانة في أسوان', address: 'بيانات تجريبية — ضيف مركز حقيقي من Firestore', latitude: 24.0889, longitude: 32.8998, governorateCode: 'EG-ASN', isSample: true),
];
