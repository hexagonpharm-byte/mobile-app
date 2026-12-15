const IMG='../../assets/products/product-nanobee-tablets.png';
const PRODUCTS=[
 {id:'nano-gutis',family:'Nano Gutis',name:'Nano Gutis Chewable Tablets',form:'Chewable tablets · Orange flavor',packSize:'20 tablets',image:'../../assets/products/nano-gutis-box.jpeg',gallery:['../../assets/products/nano-gutis-box.jpeg','../../assets/products/nano-gutis-ad.jpg'],status:'available',
  desc:'Where gut comfort begins. Nano Gutis is designed to support standard therapy by providing rapid symptomatic relief and mucosal protection, while PPIs or H2 blockers are doing their long-term acid control.',
  benefits:['Source of calcium & sodium','Rapid symptomatic relief','Mucosal protection','Natural orange flavor'],
  ingredients:[{name:'Calcium',role:'Source'},{name:'Sodium',role:'Source'},{name:'Orange flavor',role:'Natural flavor'}]},
 {id:'black-jaguar',family:'Black Jaguar',name:'Herba Black Jaguar',form:'Dietary supplement · Sachets',packSize:'15 g sachet',image:'../../assets/products/black-jaguar-box.png',gallery:['../../assets/products/black-jaguar-box.png','../../assets/products/black-jaguar-sachet.png','../../assets/products/black-jaguar-sheet.jpeg'],status:'available',
  desc:'Feel the power of Jaguar. A natural dietary supplement for men: a blend of herbs and active natural ingredients selected to support general health, boost immunity, increase energy and activity, and resist fatigue.',
  benefits:['Supports immune system health','Boosts energy and activity','Helps resist fatigue','100% natural ingredients'],
  ingredients:[],usage:'Take one sachet each morning or as directed by your doctor.'},
 {id:'nanobee-tablets',family:'NanoBee',name:'Nanobee Enteric Coated Tablets',form:'Enteric coated tablets',packSize:'20 tablets',image:IMG,status:'available',
  desc:'Nanobee Enteric Coated Tablets combine bee venom and royal jelly with advanced coating for effective health benefits, offering a natural solution to daily health challenges.',
  benefits:['Strengthening the immune system','Improve digestive health','Memory activation'],
  ingredients:[{name:'Bee venom',role:'Active ingredient'},{name:'Royal jelly',role:'Nano lyophilized'},{name:'Enteric coating',role:'Delivers the active ingredient past the stomach'}]},
 {id:'nanobee-free',family:'NanoBee',name:'NanoBee Free – Skin Healing Ointment',form:'Ointment',status:'available',
  desc:'Ingredients include honey, royal jelly, propolis, and bee venom, providing natural skin healing and protective properties.',
  benefits:['Skin regenerating and collagen synthesis','15% Zinc Oxide for skin protection','Moisturizing skin emollient to soothe and hydrate'],
  ingredients:[{name:'Honey'},{name:'Royal jelly'},{name:'Propolis'},{name:'Bee venom'},{name:'Zinc oxide',amount:'15%'}]},
 {id:'nanobee-nasal',family:'NanoBee',name:'Nanobee Nasal Spray',form:'Nasal spray',price:'EGP 99.00',status:'available',desc:'Confirm approved description with Hexagon Pharm.',benefits:[],ingredients:[]},
 {id:'nano-chest',family:'NanoChest',name:'Nano Chest',form:'Syrup',price:'EGP 65.00',status:'available',desc:'Confirm approved description with Hexagon Pharm.',benefits:[],ingredients:[]},
 {id:'bacillus-drops',family:'Nano Bacillus',name:'Nano Bacillus Drops',form:'Drops',desc:'Confirm approved description with Hexagon Pharm.',benefits:[],ingredients:[]},
 {id:'bacillus-plus',family:'Nano Bacillus',name:'Nano Bacillus Plus',form:'Chewable tablets',desc:'Confirm approved description with Hexagon Pharm.',benefits:[],ingredients:[]},
 {id:'nanobee-serum',family:'NanoBee',name:'Nanobee Serum',form:'Serum',status:'coming-soon',desc:'A skincare formula infused with bee venom and royal jelly, crafted using nanotechnology.',benefits:['Fortified with bee venom and royal jelly','Reduces wrinkles','Boosts skin renewal','Deep hydration'],ingredients:[]},
 {id:'nanobee-iron',family:'NanoBee',name:'Nano Bee Iron',form:'Dietary supplement',status:'coming-soon',desc:'Provides essential iron in a nano form, promoting better absorption and effectiveness.',benefits:['Fortified with iron and vitamins','Supports immune system health','Helps reduce fatigue and exhaustion'],ingredients:[]}
];
const FAQS=[
 {q:'Are bee venom products safe for daily use?',a:'Bee venom products should be used with caution, especially for those allergic to bee stings. It’s recommended to consult a doctor before daily use, particularly if you have certain medical conditions.'},
 {q:'Can bee venom products be used with other medications?',a:'In most cases they can be used alongside other medications, but it’s always best to consult a healthcare provider to avoid potential drug interactions.'},
 {q:'Why nanotechnology?',a:'Some ingredients don’t work well because they aren’t absorbed properly. Nano-sized formulations dissolve better, so your body gets more of the benefit.'}
];
Object.assign(window,{PRODUCTS,FAQS,IMG});