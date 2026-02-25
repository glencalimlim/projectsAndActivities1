import 'package:recipr_app/model/recipe.dart';

List<Recipe> recipes = [
  Recipe(id: 1, catId: 1, name: 'Bopis', 
  ingredients: [
    '2 tablespoons Vegetable Oil',
'1/2 kilo Pork Heart',
'1/2 kilo Pork Lungs',
'7 cloves Garlic',
'1 large Red Onion',
'4 pieces Bay leaf',
'1 large Bell Pepper',
"1 tablespoon Siling Labuyo (Bird's Eye Chili)",
'2 stalks Lemongrass (Tanglad)',
'3-5 pieces Pandan Leaf',
'2 cups Vinegar',
'1 Cup Water',
'1 teaspoon Fish Sauce (Patis)',
'Black Pepper',
'Red Chili Pepper',
  ], 
  steps: [
  '  In large pot, add pork heart and lungs, lemongrass, pandan leaves, 1 cup of vinegar, 1 tablespoon salt and enough water to cover the meat.',
'Bring to a boil and cook for 20 minutes.',
 
'Remove meat, let it cool down then dice the pork finely. Set aside.',
'In a heavy pan, heat oil and sauté garlic and onions.',
 
'Add the chopped pork lungs and heart, siling labuyo, stir fry for 3 minutes.',
'Add bell pepper, 1 cup of vinegar and water, bring to a boil and simmer in high heat until sauce thickens.',
'Add annatto water then season with fish sauce and lots of freshly ground black pepper.',
 
'Simmer for 2 minutes then place in a serving dish and garnish with red chili pepper.',
  ],
  duration: 35,
  imageUrl: 'https://images.yummy.ph/yummy/uploads/2022/12/bopisrecipe-closeup.jpg',
  ),

  Recipe(id: 2, catId: 1, name: 'Bulanglang', 
  ingredients: [
    '3 cups Rice Washing (Hugas Bigas)',
'2 tablespoons anchovy sauce (bagoong isda)',
'3 medium tomatoes chopped',
'1 medium squash (kalabasa)',
'1 Cup string beans (sitaw)',
'1 Cup winged beans (sigarilyas)',
'6 pieces bitter gourd (ampalaya)',
"15 pieces bataw (hyacinth bean)",
'6 eggplant'
'6 pieces okra',
'1 Cup Himbabao (Alokon plant)',
'1 Cup bunga ng malunggay',
'5 pieces bulaklak ng katuray (corkwood tree flower',
'4 pieces boneless bangus (milkfish)',
  ], 
  steps: [
  ' Place the rice washing in a large pot. Add bagoong na isda and tomatoes; bring to a boil.',

'Put in the rest of the vegetables in the following sequence: Add kalabasa and cook for about 5 minutes. With about 2 to 3 minute intervals and stirring in between, add sitaw, sigarilyas, ampalaya, bataw, eggplants, okra, himbabao, bunga ng malunggay, and bulaklak ng katuray.',
 
'Add fried bangus on top of the vegetables. Cover and simmer for 2 minutes.',
  ],
  duration: 20,
  imageUrl: 'https://images.yummy.ph/yummy/uploads/2012/03/05-2010_bulanglang_main-6.jpg',
  ),

  Recipe(id: 1, catId: 2, name: 'Adobong Puti' , 
  ingredients: [
'1/4 cup canola oil or any cooking oil',
'1 kilo pork belly strips cut into pieces',
'1 teaspoon salt more to taste',
'1/2 teaspoon whole black peppercorns',
'8 cloves garlic peeled and smashed slightly but left whole',
'1/2 cup coconut vinegar or any white vinegar',
'3 cups water more if needed',
'4 pieces dried bay leaves',
  ], 
  steps: [
      'Sa isang kaldero o kawali, painitin ang oil sa medium heat. Dahan-dahang ilagay ang baboy. Gisahin ang baboy hanggang mag-brown ito.',
'Kapag brown na ang baboy, idagdag ang salt, peppercorns, garlic cloves, vinegar, water, at bay leaves.',
'Pakuluan ito, tapos hinaan ang apoy at takpan. Hayaang mag-simmer ng 30 minuto o hanggang lumambot ang baboy. (Magdagdag ng tubig kung kailangan.) Alisin ang takip at i-simmer muli hanggang sa lumapot ng bahagya ang natirang likido at maging sarsa.',
'Timplahan ng asin kung kailangan at haluing muli. Ihain habang mainit, kasama ang kanin o sinangag.',
  ],
  duration: 45,
  imageUrl: 'https://images.yummy.ph/yummy/uploads/2022/07/adobongputirecipe-3.jpg'
  ),

  Recipe(id: 1, catId: 3, name: 'Beef Papaitan', ingredients: [
    '1/2 kilo Beef use tripe',
'1/4 kilo Beef sliced thinly',
'1/4 Cup Beef Bile',
'1 medium onion chopped',
'1 head Garlic minced',
'1 piece ginger sliced',
'2 pieces red chili pepper (siling labuyo)',
'1 teaspoon Salt',
'1/2 teaspoon Pepper',
'1 tablespoon fish sauce (patis)'
  ],
   steps: [
    'Wash and mash the ox tripe with sea salt to remove the musky odor.',
'Boil the ox tripe in a big pot until tender then remove from liquid and cut into 1/2 inch cubes. Set aside.',
 
'Saute ginger, garlic and onion until cooked then add the ox tripe. Season with salt and pepper',
 
'Stir fry for a few minutes then add some water, just enough to cover all the ingredients.',
'Simmer and add the beef until cooked.',
'Drop the red chili peppers and green chilies and pour the bile little by little to prevent the dish from becoming too bitter. (You may adjust the quantity of the bile according to your taste preference.)',
 
'Season with fish sauce to taste.'
   ],
   duration: 59,
   imageUrl: 'https://images.yummy.ph/yummy/uploads/2023/03/beefpapaitan-640-480x270.jpg'
   ),

   Recipe(id: 1, catId: 4, name: 'Pigar-Pigar',
    ingredients: [
      '1 lb sirloin beef or carabao meat, sliced thinly',
'2 large white onions, sliced into rings',
'1/4 cabbage, chopped',
'1 tbsp vinegar',
'1 tbsp patis (fish sauce)',
'Salt and black pepper to taste',
'Cooking oil for deep-frying and sautéing '
    ], 
    steps: [
      'Prepare the meat: In a pan, add enough oil for deep-frying and heat it to near its smoking point. Add the beef slices and cook until tender and brown. Drain the meat from the oil and set aside in the same pan.',
'Sauté: Add the onion rings to the pan with the beef and sauté until they become transparent.',
'Season: Add vinegar and patis to taste. Toss in the cabbage and cook for a short time (it should be only half-cooked or still slightly crisp).',
'Serve: Serve hot and enjoy. '
    ],
    duration: 25,
    imageUrl: 'https://i.pinimg.com/564x/3c/24/15/3c241512cb25a6f52c530cc5d62ae70a.jpg'
    )

];