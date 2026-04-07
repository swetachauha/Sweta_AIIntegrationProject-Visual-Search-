-- Auto-generated script to insert static product images into product table
-- Category is inferred from folder path; exact subcategory (kids_accessories, women_footwear, etc.) for nested subfolders.
-- Root-level images use keyword matching based on filename, fallback to clothing.
-- After all product inserts, a sync statement at the bottom populates product_catalog for all new rows.
INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_ADIDAS_TIRO23_PANTS_JPG' , 'adidas tiro23 pants jpg' , 'Auto-inserted from static image: /images/products/adidas-tiro23-pants.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/adidas-tiro23-pants.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_ADIDAS_ULTRABOOST_23_JPG' , 'adidas ultraboost 23 jpg' , 'Auto-inserted from static image: /images/products/adidas-ultraboost-23.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/adidas-ultraboost-23.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_ASSORTEDSTYLEKIDSGIRLSCLIPS_JPG' , 'AssortedStyleKidsGirlsClips jpg' , 'Auto-inserted from static image: /images/products/AssortedStyleKidsGirlsClips.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/AssortedStyleKidsGirlsClips.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_BABYCROCHETEDSHOES_JPG' , 'BabyCrochetedShoes jpg' , 'Auto-inserted from static image: /images/products/BabyCrochetedShoes.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/BabyCrochetedShoes.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_BABYDRESS_JPG' , 'BabyDress jpg' , 'Auto-inserted from static image: /images/products/BabyDress.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/BabyDress.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='dress' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_BABYHEADBANDWHITE_JPG' , 'BabyHeadBandWhite jpg' , 'Auto-inserted from static image: /images/products/BabyHeadBandWhite.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/BabyHeadBandWhite.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_BABYPINKSANDALS_JPG' , 'BabyPinkSandals jpg' , 'Auto-inserted from static image: /images/products/BabyPinkSandals.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/BabyPinkSandals.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_BABYRAINBOWSHOES_JPG' , 'BabyRainbowShoes jpg' , 'Auto-inserted from static image: /images/products/BabyRainbowShoes.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/BabyRainbowShoes.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_BEADEDBRACELETSETFORKIDSGIRLS_JPG' , 'BeadedBraceLEtSetForKidsGirls jpg' , 'Auto-inserted from static image: /images/products/BeadedBraceLEtSetForKidsGirls.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/BeadedBraceLEtSetForKidsGirls.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_BLACKHEELS_JPG' , 'BlackHeels jpg' , 'Auto-inserted from static image: /images/products/BlackHeels.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/BlackHeels.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_BLACKMENSSHIRT_JPG' , 'BlackMensShirt jpg' , 'Auto-inserted from static image: /images/products/BlackMensShirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/BlackMensShirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_BLACKPUMPS_JPG' , 'BlackPumps jpg' , 'Auto-inserted from static image: /images/products/BlackPumps.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/BlackPumps.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_BLACKPUMPS2_JPG' , 'BlackPumps2 jpg' , 'Auto-inserted from static image: /images/products/BlackPumps2.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/BlackPumps2.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_BLACKTSHIRT_JPG' , 'BlackTshirt jpg' , 'Auto-inserted from static image: /images/products/BlackTshirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/BlackTshirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_BLUEANDPINKSHIRTSET_JPG' , 'BlueAndPinkShirtSet jpg' , 'Auto-inserted from static image: /images/products/BlueAndPinkShirtSet.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/BlueAndPinkShirtSet.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_BLUEFORMALSHIRT_JPG' , 'BlueFormalShirt jpg' , 'Auto-inserted from static image: /images/products/BlueFormalShirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/BlueFormalShirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_BLUEHARBANDFORKIDSGIRLS_JPG' , 'BlueHarBandForKidsGirls jpg' , 'Auto-inserted from static image: /images/products/BlueHarBandForKidsGirls.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/BlueHarBandForKidsGirls.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_BLUETSHIRT_JPG' , 'BlueTshirt jpg' , 'Auto-inserted from static image: /images/products/BlueTshirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/BlueTshirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_BROWNHOODIE_JPG' , 'brownhoodie jpg' , 'Auto-inserted from static image: /images/products/brownhoodie.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/brownhoodie.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_BROWNLEATHERBELT_JPG' , 'BrownLeatherBelt jpg' , 'Auto-inserted from static image: /images/products/BrownLeatherBelt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/BrownLeatherBelt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_CASIO_GSHOCK_GA2100_JPG' , 'casio gshock ga2100 jpg' , 'Auto-inserted from static image: /images/products/casio-gshock-ga2100.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/casio-gshock-ga2100.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_CASUALHAT_JPG' , 'CasualHat jpg' , 'Auto-inserted from static image: /images/products/CasualHat.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/CasualHat.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_CHILDRENSBLACKSNEAKERS_JPG' , 'ChildrensBlackSneakers jpg' , 'Auto-inserted from static image: /images/products/ChildrensBlackSneakers.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/ChildrensBlackSneakers.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_CLASSICLEATHERBELT_JPG' , 'ClassicLeatherBelt jpg' , 'Auto-inserted from static image: /images/products/ClassicLeatherBelt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/ClassicLeatherBelt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_COLOURFULCUTERUBBERBANDSSET_JPG' , 'ColourfulCuteRubberbandsSet jpg' , 'Auto-inserted from static image: /images/products/ColourfulCuteRubberbandsSet.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/ColourfulCuteRubberbandsSet.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_COLOURFULTICKTOCKHAIRCLIPS_JPG' , 'ColourfulTickTockHairClips jpg' , 'Auto-inserted from static image: /images/products/ColourfulTickTockHairClips.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/ColourfulTickTockHairClips.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_FAIRYHARBAND_JPG' , 'FairyHarBand jpg' , 'Auto-inserted from static image: /images/products/FairyHarBand.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/FairyHarBand.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_FANCYSANDALSFORKIDS_JPG' , 'FancySandalsForKIds jpg' , 'Auto-inserted from static image: /images/products/FancySandalsForKIds.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/FancySandalsForKIds.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_FORMALMENSOFFICEPANTS_JPG' , 'FormalMensOfficePants jpg' , 'Auto-inserted from static image: /images/products/FormalMensOfficePants.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/FormalMensOfficePants.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_FORMALMENSOFFICEPANTSBLUE_JPG' , 'FormalMensOfficePantsBlue jpg' , 'Auto-inserted from static image: /images/products/FormalMensOfficePantsBlue.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/FormalMensOfficePantsBlue.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_FREE_WOMAN_T_SHIRT_MOCKUP_JPG' , 'free woman t shirt mockup jpg' , 'Auto-inserted from static image: /images/products/free-woman-t-shirt-mockup.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/free-woman-t-shirt-mockup.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_GIRLWHITEFROCK_JPG' , 'GirlWhiteFrock jpg' , 'Auto-inserted from static image: /images/products/GirlWhiteFrock.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/GirlWhiteFrock.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_GUCCI_GG_MARMONT_BAG_JPG' , 'gucci gg marmont bag jpg' , 'Auto-inserted from static image: /images/products/gucci-gg-marmont-bag.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/gucci-gg-marmont-bag.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_GUCCI_GG_TRACK_JACKET_JPG' , 'gucci gg track jacket jpg' , 'Auto-inserted from static image: /images/products/gucci-gg-track-jacket.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/gucci-gg-track-jacket.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='jacket' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_HAIRBANDSANDCLIPSSET_JPG' , 'HairBandsAndClipsSet jpg' , 'Auto-inserted from static image: /images/products/HairBandsAndClipsSet.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/HairBandsAndClipsSet.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_HAIRCLIPS_JPG' , 'HairClips jpg' , 'Auto-inserted from static image: /images/products/HairClips.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/HairClips.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_HAIRTIESSET_JPG' , 'HairTiesSet jpg' , 'Auto-inserted from static image: /images/products/HairTiesSet.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/HairTiesSet.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_HAT2_JPG' , 'hat2 jpg' , 'Auto-inserted from static image: /images/products/hat2.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/hat2.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_HM_BASIC_TSHIRT_JPG' , 'hm basic tshirt jpg' , 'Auto-inserted from static image: /images/products/hm-basic-tshirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/hm-basic-tshirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDGIRLSDENIMS_JPG' , 'KidGirlsDenims jpg' , 'Auto-inserted from static image: /images/products/KidGirlsDenims.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidGirlsDenims.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDPINKSHOES_JPG' , 'KidPinkShoes jpg' , 'Auto-inserted from static image: /images/products/KidPinkShoes.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidPinkShoes.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDREDSHOES_JPG' , 'KidRedShoes jpg' , 'Auto-inserted from static image: /images/products/KidRedShoes.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidRedShoes.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSBELTSETREDANDBLACK_JPG' , 'KidsBeltSetRedAndBlack jpg' , 'Auto-inserted from static image: /images/products/KidsBeltSetRedAndBlack.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidsBeltSetRedAndBlack.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSBLUEJOGGERSANDWHITETSHIRT_JPG' , 'KidsBlueJoggersAndWhiteTshirt jpg' , 'Auto-inserted from static image: /images/products/KidsBlueJoggersAndWhiteTshirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidsBlueJoggersAndWhiteTshirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSBOYSBELTSETBLACKANDBROWN_JPG' , 'KidsBoysBeltSetBlackAndBrown jpg' , 'Auto-inserted from static image: /images/products/KidsBoysBeltSetBlackAndBrown.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidsBoysBeltSetBlackAndBrown.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSBOYSJOGGERSSETBLUEANDWHITE_JPG' , 'KidsBoysJoggersSetBlueAndWhite jpg' , 'Auto-inserted from static image: /images/products/KidsBoysJoggersSetBlueAndWhite.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidsBoysJoggersSetBlueAndWhite.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSBRACELET_JPG' , 'KidsBraceLet jpg' , 'Auto-inserted from static image: /images/products/KidsBraceLet.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidsBraceLet.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSCOLOURFULLHAIRBEADSFORGIRLS_JPG' , 'KidsColourfullHairBeadsForGirls jpg' , 'Auto-inserted from static image: /images/products/KidsColourfullHairBeadsForGirls.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidsColourfullHairBeadsForGirls.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSDENIMJACKET_JPG' , 'kidsDenimJacket jpg' , 'Auto-inserted from static image: /images/products/kidsDenimJacket.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kidsDenimJacket.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='jacket' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSGIELSETHNICFOOTWEAR_JPG' , 'KidsGielsEthnicFootwear jpg' , 'Auto-inserted from static image: /images/products/KidsGielsEthnicFootwear.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidsGielsEthnicFootwear.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSGIRLSEARRINGS_JPG' , 'KidsGirlsEarrings jpg' , 'Auto-inserted from static image: /images/products/KidsGirlsEarrings.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidsGirlsEarrings.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSGIRLSEARRINGSSET_JPG' , 'KidsGirlsEarringsSet jpg' , 'Auto-inserted from static image: /images/products/KidsGirlsEarringsSet.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidsGirlsEarringsSet.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSGIRLSFLATWHITEANDBROWNSANDALS_JPG' , 'KidsGirlsFlatWhiteandBrownSandals jpg' , 'Auto-inserted from static image: /images/products/KidsGirlsFlatWhiteandBrownSandals.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidsGirlsFlatWhiteandBrownSandals.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSGIRLSPINKBELLIES_JPG' , 'KidsGirlsPinkBellies jpg' , 'Auto-inserted from static image: /images/products/KidsGirlsPinkBellies.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidsGirlsPinkBellies.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSGIRLSSUMMERCOORDSET_JPG' , 'KidsGirlsSummerCoordSet jpg' , 'Auto-inserted from static image: /images/products/KidsGirlsSummerCoordSet.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidsGirlsSummerCoordSet.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSGIRLSSUMMERCOOTONBLUEDRESS_JPG' , 'KidsGirlsSummerCootonBlueDress jpg' , 'Auto-inserted from static image: /images/products/KidsGirlsSummerCootonBlueDress.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidsGirlsSummerCootonBlueDress.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='dress' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSGREENJOGGERS_JPG' , 'KidsGreenJoggers jpg' , 'Auto-inserted from static image: /images/products/KidsGreenJoggers.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidsGreenJoggers.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSHAIRCLIPPINKFLOWER_JPG' , 'KidsHairClipPinkFlower jpg' , 'Auto-inserted from static image: /images/products/KidsHairClipPinkFlower.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidsHairClipPinkFlower.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSJEANS_JPG' , 'KidsJeans jpg' , 'Auto-inserted from static image: /images/products/KidsJeans.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidsJeans.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSJEWELLERYSET_JPG' , 'KidsJewellerySet jpg' , 'Auto-inserted from static image: /images/products/KidsJewellerySet.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidsJewellerySet.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSPINKFLOWERSANDALSFORGIRLS_JPG' , 'KidsPinkFlowerSandalsForGirls jpg' , 'Auto-inserted from static image: /images/products/KidsPinkFlowerSandalsForGirls.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidsPinkFlowerSandalsForGirls.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSSHOESHATTOPJEANSSET_JPG' , 'KidsShoesHatTopJeansSet jpg' , 'Auto-inserted from static image: /images/products/KidsShoesHatTopJeansSet.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/KidsShoesHatTopJeansSet.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDSTSHIRT_JPG' , 'kidstshirt jpg' , 'Auto-inserted from static image: /images/products/kidstshirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kidstshirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MENSBLUESHIRT_JPG' , 'MensBlueShirt jpg' , 'Auto-inserted from static image: /images/products/MensBlueShirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/MensBlueShirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_NEWBORNBABYCLOTHINGWITHTOYS_JPG' , 'NewBornBabyClothingWithToys jpg' , 'Auto-inserted from static image: /images/products/NewBornBabyClothingWithToys.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/NewBornBabyClothingWithToys.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_NEWBORNBABYCLOTHINGWITHTOYS2_JPG' , 'NewBornBabyClothingWithToys2 jpg' , 'Auto-inserted from static image: /images/products/NewBornBabyClothingWithToys2.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/NewBornBabyClothingWithToys2.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_NEWBORNKIDBOOTS_JPG' , 'NewBornKidBoots jpg' , 'Auto-inserted from static image: /images/products/NewBornKidBoots.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/NewBornKidBoots.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_NIKE_AIR_MAX_270_JPG' , 'nike air max 270 jpg' , 'Auto-inserted from static image: /images/products/nike-air-max-270.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/nike-air-max-270.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_NIKE_TECH_FLEECE_HOODIE_JPG' , 'nike tech fleece hoodie jpg' , 'Auto-inserted from static image: /images/products/nike-tech-fleece-hoodie.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/nike-tech-fleece-hoodie.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_ORANGEWOMENTSHIRT_JPG' , 'OrangeWomenTshirt jpg' , 'Auto-inserted from static image: /images/products/OrangeWomenTshirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/OrangeWomenTshirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_PEXELS_FERARCOSN_190819_JPG' , 'pexels ferarcosn 190819 jpg' , 'Auto-inserted from static image: /images/products/pexels-ferarcosn-190819.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/pexels-ferarcosn-190819.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_PINKPUMPS_JPG' , 'PinkPumps jpg' , 'Auto-inserted from static image: /images/products/PinkPumps.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/PinkPumps.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_PLASTICFLOWERHAIRCLIPS_JPG' , 'PlasticFlowerHairClips jpg' , 'Auto-inserted from static image: /images/products/PlasticFlowerHairClips.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/PlasticFlowerHairClips.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_PLASTICHAIRBANDSCOLOURFULSET_JPG' , 'PlasticHairBandsColourfulSet jpg' , 'Auto-inserted from static image: /images/products/PlasticHairBandsColourfulSet.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/PlasticHairBandsColourfulSet.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_PLIVEGREENJOGGERSFORKIDS_JPG' , 'PliveGreenJoggersForKids jpg' , 'Auto-inserted from static image: /images/products/PliveGreenJoggersForKids.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/PliveGreenJoggersForKids.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_REDROSEHAIRCLIP_JPG' , 'RedRoseHairClip jpg' , 'Auto-inserted from static image: /images/products/RedRoseHairClip.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/RedRoseHairClip.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_REDTSHIRT_JPG' , 'RedTshirt jpg' , 'Auto-inserted from static image: /images/products/RedTshirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/RedTshirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_ROLEX_SUBMARINER_JPG' , 'rolex submariner jpg' , 'Auto-inserted from static image: /images/products/rolex-submariner.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/rolex-submariner.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_SETOFBABYTODDLERBOYTSHIRTPANTSHOES_JPG' , 'SetOfBabyToddlerBoyTshirtPantShoes jpg' , 'Auto-inserted from static image: /images/products/SetOfBabyToddlerBoyTshirtPantShoes.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/SetOfBabyToddlerBoyTshirtPantShoes.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_SETOFKIDSBELTSPURPLEANDPINK_JPG' , 'SetOfKidsBeltsPurpleAndPink jpg' , 'Auto-inserted from static image: /images/products/SetOfKidsBeltsPurpleAndPink.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/SetOfKidsBeltsPurpleAndPink.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_SPIDERMANPRINTEDCANVASSHOESFORKIDS_JPG' , 'SpiderManPrintedCanvasShoesForKids jpg' , 'Auto-inserted from static image: /images/products/SpiderManPrintedCanvasShoesForKids.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/SpiderManPrintedCanvasShoesForKids.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_TICKTOCKHAIRCLIPS_JPG' , 'TickTockHairClips jpg' , 'Auto-inserted from static image: /images/products/TickTockHairClips.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/TickTockHairClips.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WHITESNEAKERS_JPG' , 'WhiteSneakers jpg' , 'Auto-inserted from static image: /images/products/WhiteSneakers.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/WhiteSneakers.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WHITESNEAKERS2_JPG' , 'WhiteSneakers2 jpg' , 'Auto-inserted from static image: /images/products/WhiteSneakers2.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/WhiteSneakers2.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMENPINKHOODIE_JPG' , 'WomenPinkHoodie jpg' , 'Auto-inserted from static image: /images/products/WomenPinkHoodie.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/WomenPinkHoodie.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMENROSEGOLDWATCH_JPG' , 'WomenRoseGoldWatch jpg' , 'Auto-inserted from static image: /images/products/WomenRoseGoldWatch.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/WomenRoseGoldWatch.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_ZARA_OXFORD_SHIRT_JPG' , 'zara oxford shirt jpg' , 'Auto-inserted from static image: /images/products/zara-oxford-shirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/zara-oxford-shirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_ASSORTEDSTYLEKIDSGIRLSCLIPS_JPG' , 'AssortedStyleKidsGirlsClips jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/AssortedStyleKidsGirlsClips.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/AssortedStyleKidsGirlsClips.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_BABYHEADBANDWHITE_JPG' , 'BabyHeadBandWhite jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/BabyHeadBandWhite.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/BabyHeadBandWhite.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_BEADEDBRACELETSETFORKIDSGIRLS_JPG' , 'BeadedBraceLEtSetForKidsGirls jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/BeadedBraceLEtSetForKidsGirls.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/BeadedBraceLEtSetForKidsGirls.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_BLUEHARBANDFORKIDSGIRLS_JPG' , 'BlueHarBandForKidsGirls jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/BlueHarBandForKidsGirls.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/BlueHarBandForKidsGirls.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_COLOURFULCUTERUBBERBANDSSET_JPG' , 'ColourfulCuteRubberbandsSet jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/ColourfulCuteRubberbandsSet.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/ColourfulCuteRubberbandsSet.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_COLOURFULTICKTOCKHAIRCLIPS_JPG' , 'ColourfulTickTockHairClips jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/ColourfulTickTockHairClips.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/ColourfulTickTockHairClips.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_FAIRYHARBAND_JPG' , 'FairyHarBand jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/FairyHarBand.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/FairyHarBand.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_HAIRBANDSANDCLIPSSET_JPG' , 'HairBandsAndClipsSet jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/HairBandsAndClipsSet.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/HairBandsAndClipsSet.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_HAIRCLIPS_JPG' , 'HairClips jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/HairClips.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/HairClips.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_HAIRTIESSET_JPG' , 'HairTiesSet jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/HairTiesSet.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/HairTiesSet.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_KIDSBELTSETREDANDBLACK_JPG' , 'KidsBeltSetRedAndBlack jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/KidsBeltSetRedAndBlack.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/KidsBeltSetRedAndBlack.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_KIDSBOYSBELTSETBLACKANDBROWN_JPG' , 'KidsBoysBeltSetBlackAndBrown jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/KidsBoysBeltSetBlackAndBrown.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/KidsBoysBeltSetBlackAndBrown.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_KIDSBRACELET_JPG' , 'KidsBraceLet jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/KidsBraceLet.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/KidsBraceLet.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_KIDSCOLOURFULLHAIRBEADSFORGIRLS_JPG' , 'KidsColourfullHairBeadsForGirls jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/KidsColourfullHairBeadsForGirls.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/KidsColourfullHairBeadsForGirls.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_KIDSGIRLSEARRINGS_JPG' , 'KidsGirlsEarrings jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/KidsGirlsEarrings.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/KidsGirlsEarrings.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_KIDSGIRLSEARRINGSSET_JPG' , 'KidsGirlsEarringsSet jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/KidsGirlsEarringsSet.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/KidsGirlsEarringsSet.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_KIDSHAIRCLIPPINKFLOWER_JPG' , 'KidsHairClipPinkFlower jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/KidsHairClipPinkFlower.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/KidsHairClipPinkFlower.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_KIDSJEWELLERYSET_JPG' , 'KidsJewellerySet jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/KidsJewellerySet.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/KidsJewellerySet.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_PLASTICFLOWERHAIRCLIPS_JPG' , 'PlasticFlowerHairClips jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/PlasticFlowerHairClips.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/PlasticFlowerHairClips.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_PLASTICHAIRBANDSCOLOURFULSET_JPG' , 'PlasticHairBandsColourfulSet jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/PlasticHairBandsColourfulSet.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/PlasticHairBandsColourfulSet.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_REDROSEHAIRCLIP_JPG' , 'RedRoseHairClip jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/RedRoseHairClip.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/RedRoseHairClip.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_SETOFKIDSBELTSPURPLEANDPINK_JPG' , 'SetOfKidsBeltsPurpleAndPink jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/SetOfKidsBeltsPurpleAndPink.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/SetOfKidsBeltsPurpleAndPink.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_ACCESSORIES_TICKTOCKHAIRCLIPS_JPG' , 'TickTockHairClips jpg' , 'Auto-inserted from static image: /images/products/kids/kids_accessories/TickTockHairClips.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_accessories/TickTockHairClips.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_accessories' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_CLOTHING_BABYDRESS_JPG' , 'BabyDress jpg' , 'Auto-inserted from static image: /images/products/kids/kids_clothing/BabyDress.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_clothing/BabyDress.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_CLOTHING_GIRLWHITEFROCK_JPG' , 'GirlWhiteFrock jpg' , 'Auto-inserted from static image: /images/products/kids/kids_clothing/GirlWhiteFrock.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_clothing/GirlWhiteFrock.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_CLOTHING_KIDGIRLSDENIMS_JPG' , 'KidGirlsDenims jpg' , 'Auto-inserted from static image: /images/products/kids/kids_clothing/KidGirlsDenims.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_clothing/KidGirlsDenims.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_CLOTHING_KIDSBLUEJOGGERSANDWHITETSHIRT_JPG' , 'KidsBlueJoggersAndWhiteTshirt jpg' , 'Auto-inserted from static image: /images/products/kids/kids_clothing/KidsBlueJoggersAndWhiteTshirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_clothing/KidsBlueJoggersAndWhiteTshirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_CLOTHING_KIDSBOYSJOGGERSSETBLUEANDWHITE_JPG' , 'KidsBoysJoggersSetBlueAndWhite jpg' , 'Auto-inserted from static image: /images/products/kids/kids_clothing/KidsBoysJoggersSetBlueAndWhite.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_clothing/KidsBoysJoggersSetBlueAndWhite.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_CLOTHING_KIDSDENIMJACKET_JPG' , 'kidsDenimJacket jpg' , 'Auto-inserted from static image: /images/products/kids/kids_clothing/kidsDenimJacket.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_clothing/kidsDenimJacket.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_CLOTHING_KIDSGIRLSSUMMERCOORDSET_JPG' , 'KidsGirlsSummerCoordSet jpg' , 'Auto-inserted from static image: /images/products/kids/kids_clothing/KidsGirlsSummerCoordSet.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_clothing/KidsGirlsSummerCoordSet.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_CLOTHING_KIDSGIRLSSUMMERCOOTONBLUEDRESS_JPG' , 'KidsGirlsSummerCootonBlueDress jpg' , 'Auto-inserted from static image: /images/products/kids/kids_clothing/KidsGirlsSummerCootonBlueDress.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_clothing/KidsGirlsSummerCootonBlueDress.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_CLOTHING_KIDSGREENJOGGERS_JPG' , 'KidsGreenJoggers jpg' , 'Auto-inserted from static image: /images/products/kids/kids_clothing/KidsGreenJoggers.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_clothing/KidsGreenJoggers.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_CLOTHING_KIDSJEANS_JPG' , 'KidsJeans jpg' , 'Auto-inserted from static image: /images/products/kids/kids_clothing/KidsJeans.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_clothing/KidsJeans.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_CLOTHING_KIDSSHOESHATTOPJEANSSET_JPG' , 'KidsShoesHatTopJeansSet jpg' , 'Auto-inserted from static image: /images/products/kids/kids_clothing/KidsShoesHatTopJeansSet.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_clothing/KidsShoesHatTopJeansSet.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_CLOTHING_KIDSTSHIRT_JPG' , 'kidstshirt jpg' , 'Auto-inserted from static image: /images/products/kids/kids_clothing/kidstshirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_clothing/kidstshirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_CLOTHING_NEWBORNBABYCLOTHINGWITHTOYS_JPG' , 'NewBornBabyClothingWithToys jpg' , 'Auto-inserted from static image: /images/products/kids/kids_clothing/NewBornBabyClothingWithToys.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_clothing/NewBornBabyClothingWithToys.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_CLOTHING_NEWBORNBABYCLOTHINGWITHTOYS2_JPG' , 'NewBornBabyClothingWithToys2 jpg' , 'Auto-inserted from static image: /images/products/kids/kids_clothing/NewBornBabyClothingWithToys2.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_clothing/NewBornBabyClothingWithToys2.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_CLOTHING_PLIVEGREENJOGGERSFORKIDS_JPG' , 'PliveGreenJoggersForKids jpg' , 'Auto-inserted from static image: /images/products/kids/kids_clothing/PliveGreenJoggersForKids.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_clothing/PliveGreenJoggersForKids.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_CLOTHING_SETOFBABYTODDLERBOYTSHIRTPANTSHOES_JPG' , 'SetOfBabyToddlerBoyTshirtPantShoes jpg' , 'Auto-inserted from static image: /images/products/kids/kids_clothing/SetOfBabyToddlerBoyTshirtPantShoes.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_clothing/SetOfBabyToddlerBoyTshirtPantShoes.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_clothing' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_FOOTWEAR_BABYCROCHETEDSHOES_JPG' , 'BabyCrochetedShoes jpg' , 'Auto-inserted from static image: /images/products/kids/kids_footwear/BabyCrochetedShoes.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_footwear/BabyCrochetedShoes.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_FOOTWEAR_BABYPINKSANDALS_JPG' , 'BabyPinkSandals jpg' , 'Auto-inserted from static image: /images/products/kids/kids_footwear/BabyPinkSandals.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_footwear/BabyPinkSandals.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_FOOTWEAR_BABYRAINBOWSHOES_JPG' , 'BabyRainbowShoes jpg' , 'Auto-inserted from static image: /images/products/kids/kids_footwear/BabyRainbowShoes.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_footwear/BabyRainbowShoes.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_FOOTWEAR_CHILDRENSBLACKSNEAKERS_JPG' , 'ChildrensBlackSneakers jpg' , 'Auto-inserted from static image: /images/products/kids/kids_footwear/ChildrensBlackSneakers.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_footwear/ChildrensBlackSneakers.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_FOOTWEAR_FANCYSANDALSFORKIDS_JPG' , 'FancySandalsForKIds jpg' , 'Auto-inserted from static image: /images/products/kids/kids_footwear/FancySandalsForKIds.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_footwear/FancySandalsForKIds.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_FOOTWEAR_KIDPINKSHOES_JPG' , 'KidPinkShoes jpg' , 'Auto-inserted from static image: /images/products/kids/kids_footwear/KidPinkShoes.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_footwear/KidPinkShoes.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_FOOTWEAR_KIDREDSHOES_JPG' , 'KidRedShoes jpg' , 'Auto-inserted from static image: /images/products/kids/kids_footwear/KidRedShoes.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_footwear/KidRedShoes.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_FOOTWEAR_KIDSGIELSETHNICFOOTWEAR_JPG' , 'KidsGielsEthnicFootwear jpg' , 'Auto-inserted from static image: /images/products/kids/kids_footwear/KidsGielsEthnicFootwear.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_footwear/KidsGielsEthnicFootwear.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_FOOTWEAR_KIDSGIRLSFLATWHITEANDBROWNSANDALS_JPG' , 'KidsGirlsFlatWhiteandBrownSandals jpg' , 'Auto-inserted from static image: /images/products/kids/kids_footwear/KidsGirlsFlatWhiteandBrownSandals.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_footwear/KidsGirlsFlatWhiteandBrownSandals.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_FOOTWEAR_KIDSGIRLSPINKBELLIES_JPG' , 'KidsGirlsPinkBellies jpg' , 'Auto-inserted from static image: /images/products/kids/kids_footwear/KidsGirlsPinkBellies.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_footwear/KidsGirlsPinkBellies.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_FOOTWEAR_KIDSPINKFLOWERSANDALSFORGIRLS_JPG' , 'KidsPinkFlowerSandalsForGirls jpg' , 'Auto-inserted from static image: /images/products/kids/kids_footwear/KidsPinkFlowerSandalsForGirls.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_footwear/KidsPinkFlowerSandalsForGirls.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_FOOTWEAR_NEWBORNKIDBOOTS_JPG' , 'NewBornKidBoots jpg' , 'Auto-inserted from static image: /images/products/kids/kids_footwear/NewBornKidBoots.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_footwear/NewBornKidBoots.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_KIDS_FOOTWEAR_SPIDERMANPRINTEDCANVASSHOESFORKIDS_JPG' , 'SpiderManPrintedCanvasShoesForKids jpg' , 'Auto-inserted from static image: /images/products/kids/kids_footwear/SpiderManPrintedCanvasShoesForKids.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/kids/kids_footwear/SpiderManPrintedCanvasShoesForKids.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='kids_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT1_JPG' , 'MenBelt1 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt1.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt1.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT10_JPG' , 'MenBelt10 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt10.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt10.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT11_JPG' , 'MenBelt11 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt11.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt11.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT12_JPG' , 'MenBelt12 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt12.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt12.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT13_JPG' , 'MenBelt13 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt13.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt13.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT14_JPG' , 'MenBelt14 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt14.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt14.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT15_JPG' , 'MenBelt15 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt15.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt15.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT17_JPG' , 'MenBelt17 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt17.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt17.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT18_JPG' , 'MenBelt18 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt18.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt18.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT19_JPG' , 'MenBelt19 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt19.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt19.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT2_JPG' , 'MenBelt2 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt2.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt2.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT20_JPG' , 'MenBelt20 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt20.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt20.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT21_JPG' , 'MenBelt21 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt21.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt21.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT22_JPG' , 'MenBelt22 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt22.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt22.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT23_JPG' , 'MenBelt23 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt23.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt23.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT24_JPG' , 'MenBelt24 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt24.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt24.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT25_JPG' , 'MenBelt25 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt25.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt25.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT26_JPG' , 'MenBelt26 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt26.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt26.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT27_WEBP' , 'MenBelt27 webp' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt27.webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt27.webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT28_WEBP' , 'MenBelt28 webp' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt28.webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt28.webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT29_WEBP' , 'MenBelt29 webp' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt29.webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt29.webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT3_JPG' , 'MenBelt3 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt3.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt3.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT30_WEBP' , 'MenBelt30 webp' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt30.webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt30.webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT31_WEBP' , 'MenBelt31 webp' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt31.webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt31.webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT32_WEBP' , 'MenBelt32 webp' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt32.webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt32.webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT4_JPG' , 'MenBelt4 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt4.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt4.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT5_JPG' , 'MenBelt5 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt5.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt5.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT7_JPG' , 'MenBelt7 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt7.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt7.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT8_JPG' , 'MenBelt8 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt8.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt8.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_BELT_MENBELT9_JPG' , 'MenBelt9 jpg' , 'Auto-inserted from static image: /images/products/men/men_belt/MenBelt9.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_belt/MenBelt9.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(1)_JPG' , 'MenFootwear (1) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (1).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (1).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(10)_JPG' , 'MenFootwear (10) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (10).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (10).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(11)_JPG' , 'MenFootwear (11) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (11).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (11).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(12)_JPG' , 'MenFootwear (12) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (12).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (12).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(13)_JPG' , 'MenFootwear (13) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (13).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (13).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(14)_JPG' , 'MenFootwear (14) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (14).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (14).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(15)_JPG' , 'MenFootwear (15) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (15).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (15).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(16)_JPG' , 'MenFootwear (16) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (16).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (16).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(17)_JPG' , 'MenFootwear (17) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (17).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (17).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(18)_JPG' , 'MenFootwear (18) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (18).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (18).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(19)_JPG' , 'MenFootwear (19) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (19).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (19).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(2)_JPG' , 'MenFootwear (2) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (2).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (2).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(20)_JPG' , 'MenFootwear (20) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (20).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (20).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(21)_JPG' , 'MenFootwear (21) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (21).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (21).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(22)_JPG' , 'MenFootwear (22) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (22).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (22).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(23)_JPG' , 'MenFootwear (23) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (23).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (23).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(24)_JPG' , 'MenFootwear (24) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (24).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (24).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(25)_JPG' , 'MenFootwear (25) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (25).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (25).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(26)_JPG' , 'MenFootwear (26) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (26).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (26).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(27)_JPG' , 'MenFootwear (27) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (27).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (27).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(28)_JPG' , 'MenFootwear (28) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (28).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (28).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(3)_JPG' , 'MenFootwear (3) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (3).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (3).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(4)_JPG' , 'MenFootwear (4) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (4).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (4).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(5)_JPG' , 'MenFootwear (5) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (5).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (5).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(6)_JPG' , 'MenFootwear (6) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (6).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (6).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(7)_JPG' , 'MenFootwear (7) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (7).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (7).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(8)_JPG' , 'MenFootwear (8) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (8).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (8).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_MENFOOTWEAR_(9)_JPG' , 'MenFootwear (9) jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/MenFootwear (9).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/MenFootwear (9).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_FOOTWEAR_PAIRS_OF_BLUE_SPORT_SHOES_FOR_RUNNING_ON_ISOLATED_WHITE_BACKGROUND_PHOTO_JPG' , 'pairs of blue sport shoes for running on isolated white background photo jpg' , 'Auto-inserted from static image: /images/products/men/men_footwear/pairs-of-blue-sport-shoes-for-running-on-isolated-white-background-photo.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_footwear/pairs-of-blue-sport-shoes-for-running-on-isolated-white-background-photo.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(1)_JPG' , 'MenHat (1) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (1).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (1).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(10)_JPG' , 'MenHat (10) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (10).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (10).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(11)_JPG' , 'MenHat (11) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (11).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (11).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(12)_JPG' , 'MenHat (12) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (12).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (12).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(13)_JPG' , 'MenHat (13) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (13).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (13).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(14)_JPG' , 'MenHat (14) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (14).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (14).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(15)_JPG' , 'MenHat (15) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (15).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (15).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(16)_JPG' , 'MenHat (16) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (16).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (16).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(17)_JPG' , 'MenHat (17) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (17).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (17).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(18)_JPG' , 'MenHat (18) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (18).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (18).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(19)_JPG' , 'MenHat (19) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (19).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (19).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(2)_JPG' , 'MenHat (2) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (2).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (2).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(20)_JPG' , 'MenHat (20) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (20).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (20).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(21)_JPG' , 'MenHat (21) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (21).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (21).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(22)_JPG' , 'MenHat (22) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (22).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (22).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(23)_JPG' , 'MenHat (23) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (23).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (23).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(3)_JPG' , 'MenHat (3) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (3).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (3).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(4)_JPG' , 'MenHat (4) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (4).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (4).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(5)_JPG' , 'MenHat (5) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (5).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (5).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(6)_JPG' , 'MenHat (6) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (6).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (6).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(7)_JPG' , 'MenHat (7) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (7).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (7).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(8)_JPG' , 'MenHat (8) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (8).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (8).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_HAT_MENHAT_(9)_JPG' , 'MenHat (9) jpg' , 'Auto-inserted from static image: /images/products/men/men_hat/MenHat (9).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_hat/MenHat (9).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_BLUEJOGGERSPANT_JPG' , 'bluejoggerspant jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/bluejoggerspant.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/bluejoggerspant.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_JEANS_PNG' , 'jeans png' , 'Auto-inserted from static image: /images/products/men/men_pant/jeans.png' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/jeans.png' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(1)_JPG' , 'MenPants (1) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (1).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (1).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(10)_JPG' , 'MenPants (10) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (10).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (10).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(11)_JPG' , 'MenPants (11) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (11).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (11).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(12)_JPG' , 'MenPants (12) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (12).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (12).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(13)_JPG' , 'MenPants (13) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (13).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (13).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(14)_JPG' , 'MenPants (14) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (14).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (14).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(15)_JPG' , 'MenPants (15) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (15).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (15).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(16)_JPG' , 'MenPants (16) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (16).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (16).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(17)_JPG' , 'MenPants (17) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (17).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (17).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(18)_JPG' , 'MenPants (18) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (18).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (18).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(19)_JPG' , 'MenPants (19) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (19).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (19).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(2)_JPG' , 'MenPants (2) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (2).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (2).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(20)_JPG' , 'MenPants (20) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (20).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (20).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(21)_JPG' , 'MenPants (21) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (21).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (21).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(22)_JPG' , 'MenPants (22) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (22).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (22).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(23)_JPG' , 'MenPants (23) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (23).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (23).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(24)_JPG' , 'MenPants (24) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (24).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (24).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(25)_JPG' , 'MenPants (25) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (25).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (25).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(26)_JPG' , 'MenPants (26) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (26).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (26).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(27)_JPG' , 'MenPants (27) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (27).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (27).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(28)_JPG' , 'MenPants (28) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (28).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (28).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(3)_JPG' , 'MenPants (3) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (3).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (3).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(4)_JPG' , 'MenPants (4) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (4).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (4).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(5)_JPG' , 'MenPants (5) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (5).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (5).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(6)_JPG' , 'MenPants (6) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (6).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (6).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(7)_JPG' , 'MenPants (7) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (7).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (7).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(8)_JPG' , 'MenPants (8) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (8).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (8).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_MENPANTS_(9)_JPG' , 'MenPants (9) jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/MenPants (9).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/MenPants (9).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_PANT_REDJOGGERSTRACKPANT_JPG' , 'redjoggerstrackpant jpg' , 'Auto-inserted from static image: /images/products/men/men_pant/redjoggerstrackpant.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_pant/redjoggerstrackpant.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSBLUEBLAZER_JPG' , 'MensBlueBlazer jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MensBlueBlazer.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MensBlueBlazer.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSBLUESUIT_AVIF' , 'MensBlueSuit avif' , 'Auto-inserted from static image: /images/products/men/men_shirt/MensBlueSuit.avif' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MensBlueSuit.avif' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(1)_JPG' , 'MenShirt (1) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (1).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (1).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(10)_JPG' , 'MenShirt (10) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (10).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (10).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(11)_JPG' , 'MenShirt (11) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (11).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (11).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(12)_JPG' , 'MenShirt (12) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (12).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (12).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(13)_JPG' , 'MenShirt (13) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (13).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (13).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(14)_JPG' , 'MenShirt (14) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (14).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (14).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(15)_JPG' , 'MenShirt (15) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (15).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (15).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(16)_JPG' , 'MenShirt (16) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (16).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (16).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(17)_JPG' , 'MenShirt (17) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (17).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (17).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(18)_JPG' , 'MenShirt (18) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (18).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (18).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(19)_JPG' , 'MenShirt (19) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (19).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (19).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(2)_JPG' , 'MenShirt (2) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (2).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (2).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(20)_JPG' , 'MenShirt (20) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (20).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (20).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(21)_JPG' , 'MenShirt (21) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (21).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (21).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(22)_JPG' , 'MenShirt (22) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (22).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (22).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(23)_JPG' , 'MenShirt (23) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (23).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (23).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(24)_JPG' , 'MenShirt (24) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (24).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (24).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(25)_JPG' , 'MenShirt (25) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (25).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (25).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(26)_JPG' , 'MenShirt (26) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (26).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (26).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(27)_JPG' , 'MenShirt (27) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (27).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (27).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(28)_JPG' , 'MenShirt (28) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (28).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (28).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(29)_JPG' , 'MenShirt (29) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (29).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (29).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(3)_JPG' , 'MenShirt (3) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (3).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (3).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(30)_JPG' , 'MenShirt (30) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (30).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (30).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(31)_JPG' , 'MenShirt (31) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (31).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (31).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(4)_JPG' , 'MenShirt (4) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (4).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (4).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(5)_JPG' , 'MenShirt (5) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (5).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (5).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(6)_JPG' , 'MenShirt (6) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (6).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (6).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(7)_JPG' , 'MenShirt (7) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (7).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (7).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(8)_JPG' , 'MenShirt (8) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (8).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (8).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_MENSHIRT_(9)_JPG' , 'MenShirt (9) jpg' , 'Auto-inserted from static image: /images/products/men/men_shirt/MenShirt (9).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/MenShirt (9).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_SHIRT_PNGTREE_BLACK_MAN_JACKET_PNG_IMAGE_15927912_PNG' , 'pngtree black man jacket png image 15927912 png' , 'Auto-inserted from static image: /images/products/men/men_shirt/pngtree-black-man-jacket-png-image_15927912.png' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_shirt/pngtree-black-man-jacket-png-image_15927912.png' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_BLUETSHIRT_JPG' , 'blueTshirt jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/blueTshirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/blueTshirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_BROWNHOODIE_JPG' , 'brownhoodie jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/brownhoodie.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/brownhoodie.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(1)_JPG' , 'MensTshirt (1) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (1).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (1).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(1)_WEBP' , 'MensTshirt (1) webp' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (1).webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (1).webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(10)_JPG' , 'MensTshirt (10) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (10).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (10).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(11)_JPG' , 'MensTshirt (11) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (11).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (11).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(12)_JPG' , 'MensTshirt (12) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (12).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (12).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(13)_JPG' , 'MensTshirt (13) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (13).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (13).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(14)_JPG' , 'MensTshirt (14) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (14).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (14).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(15)_JPG' , 'MensTshirt (15) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (15).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (15).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(16)_JPG' , 'MensTshirt (16) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (16).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (16).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(17)_JPG' , 'MensTshirt (17) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (17).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (17).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(18)_JPG' , 'MensTshirt (18) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (18).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (18).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(19)_JPG' , 'MensTshirt (19) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (19).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (19).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(2)_JPG' , 'MensTshirt (2) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (2).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (2).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(2)_WEBP' , 'MensTshirt (2) webp' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (2).webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (2).webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(20)_JPG' , 'MensTshirt (20) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (20).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (20).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(21)_JPG' , 'MensTshirt (21) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (21).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (21).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(22)_JPG' , 'MensTshirt (22) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (22).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (22).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(3)_JPG' , 'MensTshirt (3) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (3).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (3).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(3)_WEBP' , 'MensTshirt (3) webp' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (3).webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (3).webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(4)_JPG' , 'MensTshirt (4) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (4).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (4).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(4)_WEBP' , 'MensTshirt (4) webp' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (4).webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (4).webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(5)_JPG' , 'MensTshirt (5) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (5).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (5).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(5)_WEBP' , 'MensTshirt (5) webp' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (5).webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (5).webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(6)_JPG' , 'MensTshirt (6) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (6).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (6).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(7)_JPG' , 'MensTshirt (7) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (7).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (7).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(8)_JPG' , 'MensTshirt (8) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (8).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (8).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_TSHIRT_MENSTSHIRT_(9)_JPG' , 'MensTshirt (9) jpg' , 'Auto-inserted from static image: /images/products/men/men_tshirt/MensTshirt (9).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_tshirt/MensTshirt (9).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(1)_JPG' , 'MensWatch (1) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (1).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (1).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(10)_JPG' , 'MensWatch (10) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (10).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (10).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(11)_JPG' , 'MensWatch (11) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (11).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (11).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(12)_JPG' , 'MensWatch (12) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (12).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (12).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(13)_JPG' , 'MensWatch (13) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (13).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (13).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(14)_JPG' , 'MensWatch (14) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (14).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (14).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(15)_JPG' , 'MensWatch (15) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (15).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (15).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(16)_JPG' , 'MensWatch (16) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (16).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (16).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(17)_JPG' , 'MensWatch (17) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (17).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (17).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(18)_JPG' , 'MensWatch (18) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (18).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (18).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(19)_JPG' , 'MensWatch (19) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (19).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (19).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(2)_JPG' , 'MensWatch (2) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (2).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (2).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(20)_JPG' , 'MensWatch (20) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (20).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (20).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(21)_JPG' , 'MensWatch (21) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (21).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (21).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(22)_JPG' , 'MensWatch (22) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (22).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (22).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(23)_JPG' , 'MensWatch (23) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (23).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (23).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(24)_JPG' , 'MensWatch (24) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (24).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (24).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(25)_JPG' , 'MensWatch (25) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (25).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (25).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(26)_JPG' , 'MensWatch (26) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (26).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (26).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(27)_JPG' , 'MensWatch (27) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (27).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (27).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(28)_JPG' , 'MensWatch (28) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (28).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (28).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(29)_JPG' , 'MensWatch (29) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (29).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (29).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(3)_JPG' , 'MensWatch (3) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (3).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (3).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(4)_JPG' , 'MensWatch (4) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (4).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (4).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(5)_JPG' , 'MensWatch (5) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (5).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (5).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(6)_JPG' , 'MensWatch (6) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (6).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (6).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(7)_JPG' , 'MensWatch (7) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (7).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (7).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(8)_JPG' , 'MensWatch (8) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (8).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (8).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_MEN_WATCH_MENSWATCH_(9)_JPG' , 'MensWatch (9) jpg' , 'Auto-inserted from static image: /images/products/men/men_watch/MensWatch (9).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/men/men_watch/MensWatch (9).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='men_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(1)_JPG' , 'WomenBelt (1) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (1).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (1).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(1)_PNG' , 'WomenBelt (1) png' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (1).png' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (1).png' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(10)_JPG' , 'WomenBelt (10) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (10).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (10).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(11)_JPG' , 'WomenBelt (11) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (11).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (11).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(12)_JPG' , 'WomenBelt (12) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (12).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (12).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(13)_JPG' , 'WomenBelt (13) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (13).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (13).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(14)_JPG' , 'WomenBelt (14) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (14).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (14).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(15)_JPG' , 'WomenBelt (15) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (15).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (15).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(16)_JPG' , 'WomenBelt (16) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (16).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (16).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(17)_JPG' , 'WomenBelt (17) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (17).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (17).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(18)_JPG' , 'WomenBelt (18) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (18).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (18).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(19)_JPG' , 'WomenBelt (19) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (19).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (19).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(2)_JPG' , 'WomenBelt (2) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (2).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (2).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(20)_JPG' , 'WomenBelt (20) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (20).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (20).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(21)_JPG' , 'WomenBelt (21) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (21).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (21).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(22)_JPG' , 'WomenBelt (22) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (22).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (22).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(23)_JPG' , 'WomenBelt (23) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (23).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (23).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(24)_JPG' , 'WomenBelt (24) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (24).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (24).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(25)_JPG' , 'WomenBelt (25) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (25).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (25).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(26)_JPG' , 'WomenBelt (26) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (26).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (26).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(27)_JPG' , 'WomenBelt (27) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (27).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (27).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(28)_JPG' , 'WomenBelt (28) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (28).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (28).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(3)_JPG' , 'WomenBelt (3) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (3).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (3).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(4)_JPG' , 'WomenBelt (4) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (4).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (4).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(5)_JPG' , 'WomenBelt (5) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (5).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (5).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(6)_JPG' , 'WomenBelt (6) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (6).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (6).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(7)_JPG' , 'WomenBelt (7) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (7).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (7).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(8)_JPG' , 'WomenBelt (8) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (8).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (8).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_BELT_WOMENBELT_(9)_JPG' , 'WomenBelt (9) jpg' , 'Auto-inserted from static image: /images/products/women/women_belt/WomenBelt (9).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_belt/WomenBelt (9).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_belt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(1)_AVIF' , 'WomesFootwear (1) avif' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (1).avif' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (1).avif' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(1)_JPG' , 'WomesFootwear (1) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (1).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (1).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(10)_JPG' , 'WomesFootwear (10) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (10).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (10).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(11)_JPG' , 'WomesFootwear (11) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (11).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (11).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(12)_JPG' , 'WomesFootwear (12) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (12).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (12).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(13)_JPG' , 'WomesFootwear (13) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (13).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (13).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(14)_JPG' , 'WomesFootwear (14) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (14).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (14).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(15)_JPG' , 'WomesFootwear (15) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (15).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (15).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(16)_JPG' , 'WomesFootwear (16) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (16).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (16).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(17)_JPG' , 'WomesFootwear (17) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (17).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (17).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(18)_JPG' , 'WomesFootwear (18) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (18).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (18).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(19)_JPG' , 'WomesFootwear (19) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (19).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (19).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(2)_JPG' , 'WomesFootwear (2) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (2).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (2).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(20)_JPG' , 'WomesFootwear (20) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (20).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (20).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(21)_JPG' , 'WomesFootwear (21) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (21).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (21).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(22)_JPG' , 'WomesFootwear (22) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (22).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (22).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(23)_JPG' , 'WomesFootwear (23) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (23).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (23).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(24)_JPG' , 'WomesFootwear (24) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (24).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (24).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(25)_JPG' , 'WomesFootwear (25) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (25).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (25).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(26)_JPG' , 'WomesFootwear (26) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (26).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (26).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(27)_JPG' , 'WomesFootwear (27) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (27).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (27).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(28)_JPG' , 'WomesFootwear (28) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (28).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (28).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(29)_JPG' , 'WomesFootwear (29) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (29).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (29).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(3)_JPG' , 'WomesFootwear (3) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (3).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (3).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(30)_JPG' , 'WomesFootwear (30) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (30).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (30).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(31)_JPG' , 'WomesFootwear (31) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (31).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (31).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(4)_JPG' , 'WomesFootwear (4) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (4).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (4).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(5)_JPG' , 'WomesFootwear (5) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (5).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (5).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(6)_JPG' , 'WomesFootwear (6) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (6).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (6).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(7)_JPG' , 'WomesFootwear (7) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (7).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (7).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(8)_JPG' , 'WomesFootwear (8) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (8).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (8).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_FOOTWEAR_WOMESFOOTWEAR_(9)_JPG' , 'WomesFootwear (9) jpg' , 'Auto-inserted from static image: /images/products/women/women_footwear/WomesFootwear (9).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_footwear/WomesFootwear (9).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_footwear' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(1)_JPG' , 'WomensHat (1) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (1).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (1).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(10)_JPG' , 'WomensHat (10) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (10).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (10).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(11)_JPG' , 'WomensHat (11) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (11).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (11).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(12)_JPG' , 'WomensHat (12) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (12).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (12).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(13)_JPG' , 'WomensHat (13) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (13).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (13).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(14)_JPG' , 'WomensHat (14) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (14).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (14).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(15)_JPG' , 'WomensHat (15) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (15).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (15).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(16)_JPG' , 'WomensHat (16) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (16).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (16).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(17)_JPG' , 'WomensHat (17) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (17).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (17).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(18)_JPG' , 'WomensHat (18) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (18).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (18).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(19)_JPG' , 'WomensHat (19) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (19).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (19).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(2)_JPG' , 'WomensHat (2) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (2).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (2).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(20)_JPG' , 'WomensHat (20) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (20).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (20).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(21)_JPG' , 'WomensHat (21) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (21).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (21).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(22)_JPG' , 'WomensHat (22) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (22).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (22).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(23)_JPG' , 'WomensHat (23) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (23).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (23).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(24)_JPG' , 'WomensHat (24) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (24).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (24).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(3)_JPG' , 'WomensHat (3) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (3).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (3).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(4)_JPG' , 'WomensHat (4) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (4).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (4).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(5)_JPG' , 'WomensHat (5) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (5).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (5).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(6)_JPG' , 'WomensHat (6) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (6).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (6).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(7)_JPG' , 'WomensHat (7) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (7).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (7).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(8)_JPG' , 'WomensHat (8) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (8).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (8).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_HAT_WOMENSHAT_(9)_JPG' , 'WomensHat (9) jpg' , 'Auto-inserted from static image: /images/products/women/women_hat/WomensHat (9).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_hat/WomensHat (9).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_hat' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENBEIGEPANTS_JPG' , 'WomenBeigePants jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenBeigePants.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenBeigePants.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENBLACKFLAREPANTS_JPG' , 'WomenBlackFlarePants jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenBlackFlarePants.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenBlackFlarePants.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENBLACKJOGGERS_JPG' , 'WomenBlackJoggers jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenBlackJoggers.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenBlackJoggers.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENBLACKPANTS_JPG' , 'WomenBlackPants jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenBlackPants.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenBlackPants.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENBLUEJEANS_JPG' , 'WomenBlueJeans jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenBlueJeans.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenBlueJeans.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENDARKBLUEJEANSDENIMS_JPG' , 'WomenDarkBlueJeansDenims jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenDarkBlueJeansDenims.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenDarkBlueJeansDenims.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENDARKBLUEJENASDENIMS2_JPG' , 'WomenDarkBlueJenasDenims2 jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenDarkBlueJenasDenims2.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenDarkBlueJenasDenims2.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENDARKBROWNPANTS_JPG' , 'WomenDarkBrownPants jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenDarkBrownPants.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenDarkBrownPants.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENDENIMSHORTS_JPG' , 'womenDenimshorts jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/womenDenimshorts.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/womenDenimshorts.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENDENIMSHORTS2_JPG' , 'WomenDenimShorts2 jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenDenimShorts2.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenDenimShorts2.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENFLAREDENIMSGREY_JPG' , 'WomenFlareDenimsGrey jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenFlareDenimsGrey.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenFlareDenimsGrey.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENFORMALMAROONPANTS_JPG' , 'WomenFormalMaroonPants jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenFormalMaroonPants.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenFormalMaroonPants.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENGREENPALAZZOPANTS_JPG' , 'WomenGreenPalazzoPants jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenGreenPalazzoPants.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenGreenPalazzoPants.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENGREENPANTS_JPG' , 'WomenGreenPants jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenGreenPants.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenGreenPants.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENGREYPANTS_JPG' , 'WomenGreyPants jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenGreyPants.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenGreyPants.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENGREYYOGAPANT_JPG' , 'womenGreyYogaPant jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/womenGreyYogaPant.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/womenGreyYogaPant.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENLIGHTBLUEJEANSDENIMS_JPG' , 'WomenLightBlueJeansDenims jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenLightBlueJeansDenims.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenLightBlueJeansDenims.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENLIGHTBLUEPALAZZOPANTS_JPG' , 'WomenLightBluePalazzoPants jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenLightBluePalazzoPants.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenLightBluePalazzoPants.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENMAROONPANTS_JPG' , 'WomenMaroonPants jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenMaroonPants.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenMaroonPants.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENOLIVEGREENPANTS_JPG' , 'WomenOliveGreenPants jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenOliveGreenPants.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenOliveGreenPants.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENPINKCARGOPANTS_JPG' , 'WomenPinkCargoPants jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenPinkCargoPants.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenPinkCargoPants.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENPINKPANTS_JPG' , 'WomenPinkPants jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenPinkPants.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenPinkPants.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENPRINTEDSTRAIGHTPANTSBLUE_JPG' , 'WomenPrintedStraightPantsBlue jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenPrintedStraightPantsBlue.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenPrintedStraightPantsBlue.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENREDSALWAARPANTS_JPG' , 'WomenRedSalwaarPants jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenRedSalwaarPants.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenRedSalwaarPants.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENREDSKIRT_JPG' , 'WomenRedSkirt jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenRedSkirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenRedSkirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENWHITECAPRI_JPG' , 'WomenWhiteCapri jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenWhiteCapri.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenWhiteCapri.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENWHITEPANTS_JPG' , 'WomenWhitePants jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenWhitePants.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenWhitePants.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENWHITESHORTS_JPG' , 'WomenWhiteShorts jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenWhiteShorts.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenWhiteShorts.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENWHITESTRAIGTHPANTSSALWAAR_JPG' , 'WomenWhiteStraigthPantsSalwaar jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenWhiteStraigthPantsSalwaar.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenWhiteStraigthPantsSalwaar.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENYELLOWPANTS_JPG' , 'WomenYellowPants jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenYellowPants.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenYellowPants.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PANT_WOMENYELLOWPYJAMAPANTS_JPG' , 'WomenYellowPyjamapants jpg' , 'Auto-inserted from static image: /images/products/women/women_pant/WomenYellowPyjamapants.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pant/WomenYellowPyjamapants.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pant' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_PUMPS_ELEGANT_BLACK_HIGH_HEELS_ON_WHITE_BACKGROUND_STYLISH_WOMEN_S_FOOTWEAR_PHOTO_JPG' , 'elegant black high heels on white background stylish women s footwear photo jpg' , 'Auto-inserted from static image: /images/products/women/women_pumps/elegant-black-high-heels-on-white-background-stylish-women-s-footwear-photo.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_pumps/elegant-black-high-heels-on-white-background-stylish-women-s-footwear-photo.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_pumps' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENBLACKKURTI_JPG' , 'WomenBlackKurti jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenBlackKurti.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenBlackKurti.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENBLACKTOP_JPG' , 'WomenBlackTop jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenBlackTop.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenBlackTop.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENBLACKTOP2_JPG' , 'WomenBlackTop2 jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenBlackTop2.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenBlackTop2.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENBLUESHIRT_JPG' , 'WomenBlueShirt jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenBlueShirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenBlueShirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENBLUESHIRT2_JPG' , 'WomenBlueShirt2 jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenBlueShirt2.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenBlueShirt2.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENFLORALPINKSHIRT_JPG' , 'WomenFloralPinkShirt jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenFloralPinkShirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenFloralPinkShirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENGREENSHIRT_JPG' , 'WomenGreenShirt jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenGreenShirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenGreenShirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENGREYSHIRT_JPG' , 'WomenGreyShirt jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenGreyShirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenGreyShirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENJACKETRED_AVIF' , 'womenjacketred avif' , 'Auto-inserted from static image: /images/products/women/women_shirt/womenjacketred.avif' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/womenjacketred.avif' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENLAVENDERSHIRT_JPG' , 'WomenLavenderShirt jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenLavenderShirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenLavenderShirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENLIGHTBLUESHIRT_JPG' , 'WomenLightBlueShirt jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenLightBlueShirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenLightBlueShirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENPINKSHIRT_JPG' , 'WomenPinkShirt jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenPinkShirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenPinkShirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENREDBLAZER_AVIF' , 'WomenRedBlazer avif' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenRedBlazer.avif' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenRedBlazer.avif' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSHIRT1_JPG' , 'WomenShirt1 jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenShirt1.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenShirt1.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSHIRT10_JPG' , 'WomenShirt10 jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenShirt10.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenShirt10.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSHIRT11_JPG' , 'WomenShirt11 jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenShirt11.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenShirt11.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSHIRT12_JPG' , 'WomenShirt12 jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenShirt12.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenShirt12.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSHIRT13_JPG' , 'WomenShirt13 jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenShirt13.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenShirt13.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSHIRT14_WEBP' , 'WomenShirt14 webp' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenShirt14.webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenShirt14.webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSHIRT15_WEBP' , 'WomenShirt15 webp' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenShirt15.webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenShirt15.webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSHIRT16_WEBP' , 'WomenShirt16 webp' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenShirt16.webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenShirt16.webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSHIRT2_JPG' , 'WomenShirt2 jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenShirt2.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenShirt2.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSHIRT3_JPG' , 'WomenShirt3 jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenShirt3.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenShirt3.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSHIRT4_JPG' , 'WomenShirt4 jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenShirt4.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenShirt4.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSHIRT5_JPG' , 'WomenShirt5 jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenShirt5.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenShirt5.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSHIRT6_JPG' , 'WomenShirt6 jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenShirt6.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenShirt6.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSHIRT7_JPG' , 'WomenShirt7 jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenShirt7.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenShirt7.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSHIRT8_JPG' , 'WomenShirt8 jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenShirt8.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenShirt8.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSHIRT9_JPG' , 'WomenShirt9 jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenShirt9.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenShirt9.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSTRIPEDSHIRT_JPG' , 'WOmenStripedShirt jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WOmenStripedShirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WOmenStripedShirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSTRIPEDSHIRT3_JPG' , 'WomenStripedShirt3 jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenStripedShirt3.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenStripedShirt3.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSTRIPEDSHIRT4_JPG' , 'WomenStripedShirt4 jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenStripedShirt4.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenStripedShirt4.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSTRIPEDSHIRTE2_JPG' , 'WomenStripedShirte2 jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenStripedShirte2.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenStripedShirte2.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENSUITFORMAL_JPG' , 'WomenSuitFormal jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenSuitFormal.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenSuitFormal.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENWHITEFORMALTOP_JPG' , 'WomenWhiteFormalTop jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenWhiteFormalTop.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenWhiteFormalTop.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_SHIRT_WOMENWHITESHIRT_JPG' , 'WomenWhiteShirt jpg' , 'Auto-inserted from static image: /images/products/women/women_shirt/WomenWhiteShirt.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_shirt/WomenWhiteShirt.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_shirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_FREE_WOMAN_T_SHIRT_MOCKUP_JPG' , 'free woman t shirt mockup jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/free-woman-t-shirt-mockup.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/free-woman-t-shirt-mockup.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENPINKHOODIE_JPG' , 'WomenPinkHoodie jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomenPinkHoodie.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomenPinkHoodie.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSBROWNHOODIE_JPG' , 'WomensbrownHoodie jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensbrownHoodie.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensbrownHoodie.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(1)_JPG' , 'WomensTshirt (1) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (1).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (1).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(10)_JPG' , 'WomensTshirt (10) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (10).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (10).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(11)_JPG' , 'WomensTshirt (11) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (11).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (11).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(12)_JPG' , 'WomensTshirt (12) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (12).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (12).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(13)_JPG' , 'WomensTshirt (13) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (13).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (13).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(14)_JPG' , 'WomensTshirt (14) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (14).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (14).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(15)_JPG' , 'WomensTshirt (15) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (15).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (15).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(16)_JPG' , 'WomensTshirt (16) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (16).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (16).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(17)_JPG' , 'WomensTshirt (17) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (17).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (17).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(18)_JPG' , 'WomensTshirt (18) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (18).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (18).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(19)_JPG' , 'WomensTshirt (19) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (19).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (19).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(2)_JPG' , 'WomensTshirt (2) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (2).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (2).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(20)_JPG' , 'WomensTshirt (20) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (20).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (20).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(21)_JPG' , 'WomensTshirt (21) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (21).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (21).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(22)_JPG' , 'WomensTshirt (22) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (22).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (22).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(23)_JPG' , 'WomensTshirt (23) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (23).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (23).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(24)_JPG' , 'WomensTshirt (24) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (24).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (24).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(25)_JPG' , 'WomensTshirt (25) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (25).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (25).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(26)_JPG' , 'WomensTshirt (26) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (26).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (26).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(27)_JPG' , 'WomensTshirt (27) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (27).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (27).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(3)_JPG' , 'WomensTshirt (3) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (3).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (3).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(4)_JPG' , 'WomensTshirt (4) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (4).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (4).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(5)_JPG' , 'WomensTshirt (5) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (5).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (5).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(6)_JPG' , 'WomensTshirt (6) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (6).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (6).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(7)_JPG' , 'WomensTshirt (7) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (7).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (7).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(8)_JPG' , 'WomensTshirt (8) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (8).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (8).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_TSHIRT_WOMENSTSHIRT_(9)_JPG' , 'WomensTshirt (9) jpg' , 'Auto-inserted from static image: /images/products/women/women_tshirt/WomensTshirt (9).jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_tshirt/WomensTshirt (9).jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_tshirt' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH1_JPG' , 'WomenWatch1 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch1.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch1.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH10_JPG' , 'WomenWatch10 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch10.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch10.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH11_JPG' , 'WomenWatch11 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch11.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch11.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH12_JPG' , 'WomenWatch12 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch12.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch12.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH13_JPG' , 'WomenWatch13 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch13.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch13.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH14_JPG' , 'WomenWatch14 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch14.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch14.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH15_JPG' , 'WomenWatch15 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch15.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch15.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH16_JPG' , 'WomenWatch16 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch16.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch16.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH17_JPG' , 'WomenWatch17 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch17.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch17.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH18_JPG' , 'WomenWatch18 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch18.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch18.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH19_JPG' , 'WomenWatch19 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch19.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch19.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH2_JPG' , 'WomenWatch2 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch2.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch2.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH20_JPG' , 'WomenWatch20 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch20.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch20.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH21_JPG' , 'WomenWatch21 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch21.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch21.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH22_JPG' , 'WomenWatch22 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch22.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch22.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH23_JPG' , 'WomenWatch23 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch23.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch23.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH24_JPG' , 'WomenWatch24 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch24.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch24.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH25_WEBP' , 'WomenWatch25 webp' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch25.webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch25.webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH26_WEBP' , 'WomenWatch26 webp' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch26.webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch26.webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH27_WEBP' , 'WomenWatch27 webp' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch27.webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch27.webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH28_WEBP' , 'WomenWatch28 webp' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch28.webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch28.webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH29_WEBP' , 'WomenWatch29 webp' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch29.webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch29.webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH3_JPG' , 'WomenWatch3 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch3.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch3.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH30_WEBP' , 'WomenWatch30 webp' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch30.webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch30.webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH31_WEBP' , 'WomenWatch31 webp' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch31.webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch31.webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH32_WEBP' , 'WomenWatch32 webp' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch32.webp' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch32.webp' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH4_JPG' , 'WomenWatch4 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch4.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch4.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH5_JPG' , 'WomenWatch5 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch5.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch5.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH6_JPG' , 'WomenWatch6 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch6.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch6.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH7_JPG' , 'WomenWatch7 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch7.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch7.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH8_JPG' , 'WomenWatch8 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch8.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch8.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

INSERT INTO product (product_code,name,description,category_id,brand_id,price,currency,image_url,in_stock,stock_quantity,color,size_info,created_at,updated_at)
SELECT 'IMG_WOMEN_WATCH_WOMENWATCH9_JPG' , 'WomenWatch9 jpg' , 'Auto-inserted from static image: /images/products/women/women_watch/WomenWatch9.jpg' , c.id , NULL , 0.00 , 'USD' , '/images/products/women/women_watch/WomenWatch9.jpg' , TRUE , 0 , NULL , NULL , NOW() , NOW()
FROM category c WHERE c.name='women_watch' ON DUPLICATE KEY UPDATE image_url=VALUES(image_url), updated_at=VALUES(updated_at);

-- Sync product_catalog: insert a mapping row for every product that does not yet have one.
-- Uses INSERT IGNORE so re-running this script is safe (product_id is UNIQUE in product_catalog).
INSERT IGNORE INTO product_catalog (product_id, category_id, brand_id)
SELECT p.id, p.category_id, p.brand_id
FROM product p
WHERE p.id NOT IN (SELECT product_id FROM product_catalog);
