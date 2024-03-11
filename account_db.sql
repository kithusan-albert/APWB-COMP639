CREATE DATABASE `biosecurity`;
USE `biosecurity`;

CREATE TABLE secureaccount (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(255)  DEFAULT NULL,
    role ENUM('User', 'Staff','Admin') NOT NULL DEFAULT 'User'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE agronomists (
    agronomist_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    address VARCHAR(255),
    email VARCHAR(255),
    phone_number VARCHAR(20),
    date_joined DATE DEFAULT (CURRENT_DATE),
    status ENUM('Active', 'Inactive') NOT NULL DEFAULT 'Active',
    FOREIGN KEY (account_id) REFERENCES secureaccount(id)
    ON UPDATE CASCADE
	ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE staff_admin (
	staff_account_number INT AUTO_INCREMENT PRIMARY KEY,
	account_id INT,
    staff_number INT,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(20) ,
    hire_date DATE DEFAULT (CURRENT_DATE),
    position VARCHAR(100),
    department VARCHAR(100),
    status ENUM('Active', 'Inactive') NOT NULL DEFAULT 'Active',
    FOREIGN KEY (account_id) REFERENCES secureaccount(id)
    ON UPDATE CASCADE
	ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE guide (
    agriculture_id INT AUTO_INCREMENT PRIMARY KEY,
    agriculture_item_type ENUM('Pest', 'Weed') NOT NULL,
    common_name VARCHAR(255),
    scientific_name VARCHAR(255),
    key_characteristics TEXT,
    biology TEXT,
    impacts TEXT,
    control TEXT,
    image VARCHAR(255),
    source VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- -- Pest Data
-- INSERT INTO guide (agriculture_item_type, common_name, scientific_name, key_characteristics, biology, impacts, control, image, source)
-- VALUES ('Pest', 'Brassica aphid, cabbage aphid, grey cabbage aphid', 'Brevicoryne brassicae', 
-- 'Found throughout New Zealand\\n
-- Pest of all brassica types\\n
-- Colonies occur on underside of leaves\\n
-- Aphids appear greyish/white due to protective waxy powder\\n
-- Stunt plant growth\\n
-- Transmit plant viruses\\n', 
-- 'Cabbage aphid is present throughout New Zealand wherever brassica crops are grown but occurs more frequently in the South Island\\n
-- There are several stages and forms of cabbage aphids. Adults may have wings or they may be wingless. Immature aphids have a very similar appearance to the larger adults. All stages in the life cycle are present throughout the year but vary with season. Female aphids are parthenogenic and viviparous, that is they produce live young without mating. Males rarely occur but are similar in form to the winged female.  Winged aphids fly throughout the year but large numbers are produced in spring (October/November) and autumn (February/March) when the main dispersal flights occur and new infestations arise. Established aphid colonies are made up of individuals of several generations of wingless aphids which remain on the plant they started life on. A single adult produces about 25 nymphs. The rate of growth of these is dependent mainly on temperature. During summer development to reproducing adult takes 7-16 days and populations can consequently build up rapidly. In cooler winter conditions development takes up to 60 days and populations do not reach such high levels. There are at least 15 generations per year\\n
-- Mature wingless adults are about 2.0mm long and 1.0mm wide, dull green to grey in colour and covered with a whitish waxy powder. There are several small black markings on the back, and at the rear of the body are two small upright projections called siphunculi. The head is small and dark with red eyes and a pair of short slender antennae. Winged adults have two pairs of strongly veined wings which, when at rest, extend well beyond the rear of the body. In contrast to the wingless form, the whitish mealy powder is virtually absent. The black markings on the back are large and clearly visible giving the winged insect a striped appearance. The immature stages (nymphs) resemble the wingless form but are much smaller being about 0.5mm at birth. They pass through four moults before becoming adults and are found together with wingless adults in colonies on plants\\n
-- Cabbage aphids are found on all plants in the cruciferous family: cabbage, rape, swedes, turnips, broccoli, brussels sprouts, cauliflower, kale, mustard and some weed species. It is the most common aphid found on these plants and usually the most abundant.', 
-- 'Aphids feed by sucking plant juices, causing yellowing and curling of leaves and seed heads, and wilting and stunting of plants, particularly during hot dry weather. Colonies of aphids can severely reduce the vigour and yield potential of a crop especially if it is being grown for seed production. Heavily infected forage crops such as turnips and rape may also be unpalatable to stock. Cabbage aphids transmit a number of viruses within and between brassica crops e.g. cauliflower mosaic and turnip mosaic viruses which in turn cause reductions in crop yield, and often death of plants. Symptoms of infection include crinkling and distortion of foliage and stunted plants.',
-- 'Several insecticides are registered for use against aphids in forage brassica crops. If using a spray these should be applied as early as possible to prevent aphid build up.\\n
-- Consult your farm consultant, industry representative or the New Zealand Agricultural Manual for more information about chemical control
-- The removal of weeds (e.g. wild turnip) that act as hosts for cabbage aphid can assist in limiting damage\\n
-- Populations can be affected, sometimes dramatically, by an Entomophora fungus especially during autumn and periods of high humidity. This fungus kills the aphids and leaves their mummified bodies on the plant. On close inspection these appear as “brown furry” non-responsive aphids. A parasitic wasp (Diaeretus rapae) can also kill a large number of aphids but is not usually sufficient to suppress populations\\n
-- Some brassica varieties offer increased tolerance to aphid attack. Consult your farm consultant or industry representative about these.', 
-- 'img1.jpg', 'https://agpest.co.nz/?pesttypes=brassica-aphid-cabbage-aphid-grey-cabbage-aphid'),

-- ('Pest', 'Clover root weevil larvae', 'Sitona lepidus', 'Major pest of clovers, particularly white clover\\n
-- Found throughout the North Island and are rapidly spreading in the South Island\\n
-- Adults feed on clover foliage leaving distinctive notches on leaf margins\\n
-- Larvae are most the damaging stage destroying clover roots and root nodules\\n
-- Infested pastures become clover deficient\\n',
--  'Clover root weevil (CRW) adults are a type of beetle, mahogany-brown, 4-6 mm long, with a short, blunt nose.  It can be difficult to tell adult CRW apart from other weevils which can also be found in pasture. Adult weevils are most abundant in autumn and spring. They lay their eggs on the pasture surface and when these hatch the larvae move into the soil seeking food and shelter. These are legless, creamy white grubs, from 1-6 mm long and with a brown head. They may be found by digging into the root zone under white clover plants. Larvae are present throughout the year but are more abundant from late autumn to spring.The larvae are generally much smaller than grass-grub larvae, which can be common in pastures, and they lack the distinctive C-shape that characterise grass grub\\n
-- Clover root weevil has been present in New Zealand since at least 1994 but was not discovered until 1996. By 2006 it was present throughout the North Island and had reached the South Island. Currently it is well established in the south and it is only a matter of time until the South Island is also completely colonised. The combination of a favourable environment, lack of competition for an abundant food resource, high reproductive capability of the weevil and a lack of natural enemies inevitably meant clover root weevil was going to become one of New Zealand\’s most damaging pests of white clover. In the North Island there are two generations a year with adult populations peaking in early and late summer.  It is not yet confirmed but in the south temperature may limit this to one. The adults can live for several months with the females laying up to several hundred eggs. Young larvae mainly feed on clover root nodules. As they mature they move onto the roots and stolons.  Adults feed on clover leaves producing characteristic notching of leaf margins. Dispersal by flight occurs during the summer and autumn with the proportion of adults having flight or reproductive capability dependent on prevailing climatic and pasture conditions\\n
-- While clover is abundant and summer rainfall high or irrigation used most weevils remain reproductive and stay in the pastures they lived in as larvae. When there is drought and clover is limited a large proportion of weevils stop being reproductive and instead develop flight muscles and disperse to new locations. Once they have located a suitable site the flight muscles atrophy and the weevils again become reproductive. Clover root weevil is a very proficient hitch-hiker in hay and vehicles and it is probably by this method that spread in the South Island is currently occurring.\\n
-- ', 'Feeding by adult CRW causes distinctive semi-circular notching on the edges of clover leaves. These notches are symmetrical and uniform, unlike the jagged or irregular damage caused by other pasture pests, such as slugs and caterpillars. While this damage can appear serious, generally, it does not cause significant damage in established pastures. Adult feeding can however, kill large numbers of white clover seedlings in newly sown pasture \\n
-- Although adult feeding damage is most noticeable, feeding by larvae is more damaging. The young larvae feed on root nodules and later the roots. This reduces the plant’s ability to fix nitrogen from the atmosphere and reduces plant growth. A reduction in nitrogen fixed also impacts on the growth of other pasture plants and leads to an increased requirement for nitrogen fertiliser to be applied. Moderate populations of larvae (approx 300/m2) have reduced clover production in the North Island by 35% (1000kg DM/ha) annually with greatest losses occurring in spring. Without additional nitrogen it has been estimated a typical Waikato dairy farm would suffer a 16% reduction in net profit. Initially during the invasive period larval numbers as high as 1800/m2 were recorded on North Island farms and similar levels could be expected in the South Island. An extra 180 kg N/ha was required on some farms to alleviate the impact of the weevil. Left unchecked MAF have estimated clover root weevil could cost New Zealand between $200m and $1b per annum.\\n',
--  'During pasture establishment application of a foliar insecticide can be used close to seedling emergence to control adults and provide a window in which clover plants may establish before re-invasion by the weevil occurs. Seed coatings do not provide adequate protection against this pest and should not be relied on  \\n
-- Clover root weevil is difficult to control with insecticides in established pastures. Because the larvae live in the soil and are relatively immobile, and because New Zealand soils are high in organic matter which binds up insecticide, getting an insecticide to them is difficult to achieve. The adults are very mobile and although they can be killed, pastures are rapidly reinvaded from surrounding areas. \\n
-- Clover root weevil are dependent on clover for their survival and cannot survive in its absence. When pastures are severely damaged destroying the remaining clover with a selective herbicide and leaving the pasture clover free for 6-8 months can cause the weevil population to die off and provide a clean pasture in which clover can be re-established. Drilling clover seed into a damaged pasture without removing the older clover plants should not be attempted as the weevils prefer seedlings and will concentrate their feeding on them \\n
-- Establishment of clover seedlings at sowing can be improved by utilising break crops rather than straight pasture to pasture rotations. A brassica or an all grass break crop will provide a clean paddock to which clover can be re-introduced. Clover management to maintain healthy plants is important. A healthy plant can tolerate more feeding pressure than an unhealthy plant. Adequate fertiliser should be used to keep clover growing in the presence of the weevil and to keep other pasture plants, that would normally benefit from clover nitrogen fixation, healthy as well. When clover is put under pressure by clover root weevil not only do the larvae consume nodules but the plants respond to the stress by reducing nodule production. Compensatory nitrogen should be applied frequently to infested pastures in small amounts. Clover should not be put under stress by other factors, do not overgraze and avoid pugging of soil over winter. \\n
-- In 2006 AgResearch introduced a small parasitic wasp (Microctonus aethiopoides)as a biological control agent against clover root weevil. This wasp has been released at numerous locations in the North Island and is now very widely distributed. Releases in the South Island have taken place in on farms in Nelson, Marlborough, North and mid-Canterbury Otago and Southland. It has established rapidly where it has been released and appears to be effective at reducing clover root weevil populations. The wasp is also spreading from those areas at about 15-20 km per year. More releases are planned for 2011-2012. This biocontrol agent will not eliminate clover root weevil or the damage it causes, but it will reduce the impact the weevil has. \\n', 'img2.jpg', 'https://agpest.co.nz/?pesttypes=clover-root-weevil-larvae'),

-- ('Pest', 'Manuka beetle', 'Pyronota spp', 'Manuka beetle adults\\n
-- Manuka beetle is the common name for a group of species of native scarab beetles (their larvae are very similar in appearance to the New Zealand grass grub). Manuka beetle adults are 9mm or less long and are usually coloured a bright metallic green\\n
-- The beetles are only present for a few weeks in late spring/early summer each year. This period varies by a month or so in different regions and at different altitudes\\n
-- Manuka beetles fly as adults in warm conditions during the day but are often not noticed against the background of our green spring pastures. Occasionally in very hot calm conditions a massed flight of beetles occurs – very noticeable to anyone passing through the swarm\\n
-- Most species of manuka beetle are strongly attracted as adults to manuka/kanuka trees or bushes where they can be seen among the young foliage\\n
-- Adults of most species of manuka beetles will feed on the young foliage of these bushes. \\n
-- Manuka beetle larvae\\n
-- Manuka beetle larvae (grubs) are soil dwelling grey/white grubs up to 10 mm long with tan coloured heads. They are very similar to the ubiquitous New Zealand grass grub larvae but generally much smaller\\n
-- Typically found lying in a C shape\\n
-- Larvae will feed on the roots of many sown pasture species and some pasture weeds\\n
-- Damage can occur in discrete patches in pasture often in areas close to native bush in Taranaki and Hawkes Bay or in the Otago/Southland or Canterbury high country. More extensive damage can occur in hump & hollow and flipped pastures on the West Coast of the South Island\\n
-- Damage initially appears as yellowed stressed areas of pasture. Later in these damaged areas plants are pulled easily from the ground during stock grazing due to the lack of roots caused by larval feeding\\n
-- Damage patches may feel soft underfoot. \\n', 'The immature larval stages of manuka beetle (Pyronota sp.), are generally considered a minor pasture pests but when populations occur in excess of 350/m2 they can cause damage similar to the native New Zealand grass grub\\n
-- The adult beetles live for a few weeks during late spring and early summer. During this time the beetles mate and the females lay their eggs in pasture soils at depths of up to10 cm. Each female can lay 30 – 40 eggs. On hatching the larvae feed on roots of a wide range of plants. As they grow they pass through three larval stages. Development from egg to adult takes almost one year. Root damage usually becomes evident after the grubs have reached the third stage. Damage is usually noticed in autumn and early winter\\n
-- Several other beetle species have larvae resembling manuka beetle larvae (especially the common New Zealand grass grub) and their feeding can appear identical. The larvae of such beetles are very similar and expert advice may be required to correctly identify them.\\n
-- Natural population outbreaks and regulation\\n
-- Manuka beetle outbreaks most often occur in young pastures 2-3 years after development from areas of native vegetation or bush regrowth. Damage may also occur in recently cultivated pastures, again typically in their second or third autumn or winter\\n
-- Manuka beetle populations can be naturally attacked by several diseases which commonly only persist in a pasture if there are some grubs present. Research with the native New Zealand grass grub has shown that population outbreaks, and therefore damage to pastures, can occur when the grass grub/disease associations are disrupted and it is highly likely that the same applies with manuka beetle. Cultivation or the use of insecticides have been shown to cause lower levels of disease in subsequent grass grub populations. Pasture renovation by direct drilling appears to favours retention of diseases in the soil reducing likelihood of pasture damage.\\n ', 'Larvae\\n
-- Immediately after hatching young manuka beetle larvae feed on plant roots and soil organic matter. As they grow they appear to focus on living plant roots but can survive on dying or dead roots for extended periods. Larvae feed on roots of a range of plants. Although larvae in the 2nd stage can cause damage it is usually 3rd stage grubs that do so. Most pasture grasses and clovers are suitable food plants. Some grass species such as tall fescue and cocksfoot appear to show greater tolerance to feeding than others\\n
-- Manuka beetle larvae can occur in aggregations and cause damage in patches of pasture. Within these patches the density of grubs can be very high (2000+ /m2) and cause localised destruction of plants even though the over-all density of grubs in a paddock may be low. When the patches become extensive, either in number or size, the amount of damage caused increases. In established pasture an average density of 300grubs/m2 and above will cause noticeable pasture damage. Pasture production will be affected and areas of the paddock, especially the tops and sides of dryer ridges, will be opened up for weed invasion with a subsequent loss of pasture quality. In some areas, particularly on the upper West Coast of the South Island, populations can greatly exceed this level\\n
-- Patches of heavily infested pasture appear yellow relative to undamaged pasture and plants are easily pulled from the soil by stock. Damaged areas are easily pugged. \\n
-- Beetles\\n
-- Significant feeding damage by the beetles has only been noticed on manuka trees and bushes. There appear to be no reports of serious feeding on brassica crops or on exotic trees or vegetables. \\n', 'Estimating larval numbers\\n
-- Awareness and early recognition of damage will allow remediation actions to be taken and avoid severe pasture loss and prolong pasture life. Manuka beetle numbers should be assessed as early as possible. Options for detecting damaging levels include: \\n
-- Digging – from mid-February. Dig 200 x 200 mm spade squares to a depth of 100 mm deep and hand sort soil to find grubs. Take at least 10 spade squares per paddock. In February/March most grubs will be small. By April the grubs will be larger but some small ones may still be present. Grubs are usually found in the root zone of the plants but may be deeper in the soil under very dry conditions\\n
-- Visual assessment of damage patches. Areas of poor growth in the pasture may become evident from March onwards.  Spade samples should be taken to determine the presence of manuka beetle larvae and the area of pasture affected estimated prior to taking a decision on control action\\n
-- Densities greater than an average of 12 larvae per spade square (300/m2) may cause damage. \\n
-- Chemical control\\n
-- There are no chemicals registered for manuka beetle larvae control\\n
-- Below are a range of chemicals registered for control of the common New Zealand grass grub larvae in pasture.\\n', 'img3.jpg', 'https://agpest.co.nz/?pesttypes=manuka-beetle'),

-- ('Pest', 'Diamondback moth', 'Plutella xylostella', 'Pest of all brassica crops\\n
-- Found throughout New Zealand\\n
-- Moths are small – around 10 mm long\\n
-- Moths have diamond shaped patterns on their wings while at rest\\n
-- Caterpillars feed on underside of leaves\\n
-- Colour varies from yellowish green to grey green. \\n', 'Diamondback moth is common throughout the country and is a common pest of brassicas\\n
-- The adult moths are small slender insects with a wingspan of about 10 mm. At rest the wings are held above the body and a line of yellowish diamond shaped markings become apparent hence the name\\n
-- The moths are primarily nocturnal\\n
-- Diamondback moth development is driven largely by temperature and one life cycle may be as quick as 12 days or as long as 126\\n
-- Females lay their 0.5 mm eggs on the underside of brassica leaves singularly or in groups of up to 20. The moths live for about 14 days and each female is capable of producing up to 450 eggs\\n
-- In summer these eggs usually hatch in 12 days but it can be as short as three days or in winter as long as 40\\n
-- In warm weather the caterpillars take about 14-17 days to pass through five larval stages and grow to their final size of 10 mm long\\n
-- They pupate on the underside of leaves in characteristic loosely woven cocoons remaining as pupae for 2-3 weeks\\n
-- In warmer areas of the country there may be 6-7 generations per year. \\n', 'Diamondback moth caterpillars feed on all brassica crops\\n
-- When the larvae hatch from the egg they burrow into the leaf and feed on tissue within\\n
-- As they grow they emerge to feed on the lower leaf surface leaving the upper surface intact. This distinguishes their feeding from that of cabbage white butterfly caterpillars\\n
-- They often cause damage to crops and scouting the crop will allow detection of caterpillars while they are small and allow treatment before damage reaches a high level. \\n', 'Two insect biological control agents, the wasps Diadegma semiclausum and Diadromus collaris, and a fungus, Entomophthora spaerosperma, usually exert a high level of control of caterpillars in the North Island but are considered less effective in the South Island\\n
-- Damage by diamondback moth caterpillars often appears in combination with that of cabbage white butterfly caterpillars. Either on its own or in combination with the latter application of an insecticide can be worthwhile. Several insecticides are registered for use against diamondback moth caterpillars in forage brassica crops. These should be applied as early as possible to prevent damage becoming extensive. \\n
-- ', 'img4.jpg', 'https://agpest.co.nz/?pesttypes=diamondback-moth'),

-- ('Pest', 'Field slug, grey field slug', 'Deroceras reticulatum', 'Common throughout New Zealand\\n 
-- Can be a significant pest in pasture, agricultural crops, horticultural crops and home gardens\\n 
-- Particularly damaging to seedlings\\n 
-- Cultivation generally kills slugs but this should not be assummed to always be so\\n 
-- Direct drilled crops are at greater risk from slug damage – slugs are not killed by paddock preparation, food source is removed, drill slits provide an attractive refuge for slugs, vulnerable seeds and seedlings are exposed to slug feeding\\n 
-- Present all year round but damage is greatest in spring and autumn\\n 
-- Favoured by moist conditions\\n ', 'Slug species\\n
-- New Zealand has a large number of native slugs but only the introduced European slugs are pests. Of these, only the grey field slug (Deroceras reticulatum) can be considered a significant agricultural pest. Other species are occasionally encountered in agricultural systems, but are never numerous. \\n
-- Life cycle\\n
-- Grey field slugs mate and lay eggs all year round, but most eggs are laid in early spring and autumn.  Groups of up to 50 clear 2 mm gelatinous eggs are laid in sheltered moist places.  Young slugs begin feeding immediately after hatching. Slug development is related to temperature, and sexual maturity is reached between three and nine months of age.  Slugs function as males when first sexually mature and as females later.  Cross fertilisation is usual, although self fertilisation may occur.  Grey field slugs can live for up to 13 months, and produce as many as 300 eggs. \\n
-- Feeding\\n
-- The grey field slug feeds mostly on plant leaves but will also feed on other plant organs and occasionally dead invertebrates and other slugs. Slugs feed by rasping away plant tissue. Characteristically, major veins and the lower epidermis of plant leaves are left intact giving the leaf a “windowed” appearance. \\n
-- Activity\\n
-- Slugs are active throughout the year, but during very dry or frosty weather they cease feeding and move down into the soil or shelter under debris. Not all slugs within a population will be active at the same time. Slugs are most active on still humid nights when soil is wet\\n
-- Moisture is critical and forms 80% of slugs’ body weight when fully hydrated. Large quantities of moisture are used to produce mucous which is used in locomotion, to prevent desiccation and as a defence mechanism when attacked by predators. They can absorb atmospheric and soil moisture through their skin but are vulnerable to desiccation. They avoid climatic conditions and substrates which would dry them out. \\n', 
-- 'Slugs damage a wide range of agricultural and horticultural crops. They have their greatest impact during seedling establishment as they feed on seedlings of all agricultural crops. Conventional cultivation kills slugs, and crops established following cultivation seldom suffer from slug damage \\n
-- However slugs are a danger to direct drilled crops. The drill slits formed during direct drilling favour slug survival, and focus their feeding on seeds and emerging seedlings. When high numbers of slugs are present, establishing crops can be devastated overnight. Numbers as low as 15/m2 can cause significant damage. Slugs are generally more of a problem on heavy soils and in wet areas but damage is not restricted to these situations. \\n
-- Detection \\n
-- It is very difficult to accurately estimate the number of slugs present in paddocks. The mottled appearance of grey field slugs camouflages them amongst rotting plant foliage and makes them difficult to see. Slugs can not actively burrow, but their soft flexible bodies enable them to utilise cracks and the burrows of other animals in the soil, and they can be found 20 cm, or deeper, in the soil. The bases of large or clump forming plants are also favoured sheltering spots \\n
-- Feeding damage in established plants is often the best indication of slug presence and potential damage to new crops.  Wet sacks placed in paddocks can provide a rough estimate of whether high numbers of slugs are present, but this and similar methods are often affected by environmental and climatic factors and should not be relied on.  Details of more accurate (but time consuming) sampling methods such as defined area trapping and turf immersion techniques can be obtained from AgResearch \\n
-- After direct drilling, slugs can be counted easily by opening the drill slits. More than two slugs/m of drill row are likely to cause damage. \\n
-- If the right farming practices are carried out it is not necessary to know how many slugs are present. \\n', 
-- 'Stock management \\n
-- Excellent slug control can be achieved using stock prior to direct drilling. Grazing the old vegetation hard kills slugs, and provides actively growing leafy material which will allow better herbicide activity. Grazing with 500 ewes/ha for three consecutive nights, 300 ewes/ha for five nights or 120 cows/ha for three nights, will give up to 90% control. Stock grazing closes cracks and crevices in the soil, trapping slugs either below the soil surface, from where they can not burrow out, or on the soil surface where they are exposed to adverse climatic factors (sun and wind) and vertebrate predation. Stock trampling also directly kills large numbers of slugs, especially if most of the population is active. Farmers practising rotational grazing, or similar stock management, routinely reduce slug numbers in their pastures. Lush pastures, those allowed to grow rank, and those with thick turf mats, such as found in browntop swards, often harbour potentially damaging numbers of slugs. \\n
-- Drill type and coulter selection\\n
-- The severity of slug damage will be influenced by the type of drill used, coulter design and soil conditions. Slug survival and access to seeds and seedlings is enhanced by open drill slits and when seeds are not covered by soil. Till seeders and rotodrills offer more protection to the seeds and less shelter to slugs than triple disc type drills but will not totally prevent slug damage. Winged coulters provide more favourable habitats for slugs than coulters that only create a vertical slot. Soils which crumble to cover the seed and close the drill slits favour slugs least. Don’t select your coulter with only slug control in mind. Remember, it takes more than coulter selection to control slugs, and more than slug control to successfully establish a paddock. \\n
-- Cultural practices\\n
-- Trash and crop residues left on the soil surface provide refuges and egg laying sites for slugs.  Eliminate them before drilling. Cultivation kills slugs and as a general rule the finer the tilth and the deeper the cultivation the greater the slug mortality achieved. \\n
-- Molluscicides\\n
-- Molluscicide baits are dry and must absorb moisture to make them palatable and attractive to slugs.  Usually sufficient moisture is absorbed from the soil. Baits eventually become unattractive, and therefore ineffective, as the grain or bran base used breaks down.For maximum effectiveness, baits should be broadcast evenly over paddocks prior to sowing. Because the entire slug population may not be active and feeding when baits are applied, and because, even though the baits contain attractants, some slugs will not come in contact with them, repeat applications of molluscicide baits provide higher levels of control than a single application. Drilling baits with the seed is also an option but baits tend to break down more quickly in drill slits than on the soil surface, and results are not as good as when baits are broadcast\\n
-- If damage appears after sowing, application of molluscicide baits is the only control option. Discuss your bait needs and application techniques with your local chemical or seed rep. \\n', 'img5.jpg', 'https://agpest.co.nz/?pesttypes=field-slug-grey-field-slug'),

-- ('Pest', 'Striped chafer adult', 'Odontria striata (White)', 'Widespread native insect, most common in southern New Zealand, occasionally reaching pest levels\\n
-- Feeds on a wide range of plants, larvae on roots and adults on foliage\\n
-- Larvae are found in soil all year round\\n
-- Adults are attracted to lights at night and can also be found in soil\\n
-- Larvae appear very similar to common grass grub, but later stages are larger, and the head is usually darker\\n
-- Commonly found in pasture\\n
-- Often causes damage in home gardens. \\n', 'Striped Chafer is found throughout New Zealand but most commonly in Canterbury, Otago and Southland\\n
-- The approx. 14 mm long, dark brown, striped, velvety beetles of striped chafer are most often seen flying at dusk in spring and autumn although they can be found throughout the year\\n
-- Spherical 1 to 1.5 mm dia. eggs are laid in the soil in batches of about 10-20 mainly from October until early February\\n
-- The larvae pass through three stages and all three stages are present year round\\n
-- Time spent as a larvae varies from 8-14 months\\n
-- Pupation occurs in late summer early autumn\\n
-- The eggs and larvae are generally found near the soil surface and large larvae may be surface active at least for short periods\\n
-- The presence of large numbers of larvae is often indicated by large amounts of fine frass (very fine soil and organic particles) on the soil surface\\n
-- Moist soils and lush vegetation are preferred by striped chafer and they cannot tolerate extremes of temperature or low soil moisture. \\n', 'Striped chafer larvae feed on the roots of a wide range of plants including most pasture species\\n
-- They occasionally cause damage to pasture and this tends to be on mid altitude country and predominantly in Otago and Southland\\n
-- Low numbers of larvae occur in most southern pastures\\n
-- When damaging levels of larvae are present pasture plants are easily pulled from the soil as a consequence of roots being destroyed. This is similar to common grass grub but striped chafer larvae aggregate less than grass grub so damage usually, but not exclusively, appears more widespread and less concentrated in patches\\n
-- The larvae frequently cause damage to nursery and garden plants. Vegetable seedlings, root crops e.g. carrots and strawberries are frequently attacked. \\n
-- The beetles also feed on a wide range of plants including many pasture species, fruit trees and Eucalyptus species\\n
-- The importance of adult feeding in pastures is unknown\\n
-- When feeding on trees damage to young leaves is most likely to affect tree growth. \\n', 'There are no insecticides registered specifically for use against striped chafer but those used against the common grass grub are likely to also work against striped chafer larvae. However, Bioshield Grass GrubTM , a formulation of the bacterium Serratia entomophilla, is specific to common grass grub and will not control striped chafer. \\n ', 
-- 'img6.jpg', 'https://agpest.co.nz/?pesttypes=striped-chafer-adult'),

-- ('Pest', 'Plantain moth', 'Scopula rubraria and Epyaxa rosearia', '
-- Consists of at least 2 species which may be difficult to tell apart\\n
-- Widespread native insects, occasionally reaching pest levels\\n
-- Feed on a range of plants including plantain\\n
-- Their recent appearance in large numbers in plantain crops has given rise to the name Plantain moth. It belongs to a group of moths commonly called carpet moths\\n
-- Moths are small, less than 20 mm wide, light brown with darker spots and a distinct darker brown band towards the end on the wings. Darker band more pronounced on E. rosearia while S. rubriaria has a more spotted pattern. \\n
-- Moths will fly up from the crop in front of people stock or vehicles, sometimes in very large numbers\\n
-- Caterpillars of S. rubraria are brown but vary greatly in tone and pattern. E. rosearia caterpillars may be green or brown. Both are less than 20 mm long\\n
-- Caterpillars are loopers, they raise part of their body off the ground or plant when moving. \\n', 'Very little is known about the biology of these insects\\n
-- They are native moths/caterpillars, of a type commonly called loopers, found throughout New Zealand and also Australia\\n
-- They are widespread in New Zealand occasionally reaching very high levels in plantain crops\\n
-- They have short generation times and several generations per year occur\\n
-- It is likely that development is temperature driven and that it is favoured by warm weather\\n
-- They are most abundant in late summer and largely disappears from crops in autumn\\n
-- They probably feed on a wide range of plants but are usually associated with plantain species and  appear to find “Tonic” plantain to their liking having been observed causing noticeable, sometimes very severe, damage to crops. \\n', 'The caterpillars feed on the plant leaves causing small holes which can join up and in severe cases leave only leaf veins \\n
-- Generally little plant damage is attributed to this insect but it is very commonly found in plantain stands and damage to “Tonic” plantain is frequently reported \\n
-- Normally the growth of plantain is so great that feeding by these caterpillars has very little impact on plant production \\n
-- Occasionally however, severe damage is reported as a consequence of very high caterpillar numbers and may be concentrated in some paddocks while others close by are unaffected \\n
-- Why, and how, this situation arises is currently unknown but is under investigation \\n
-- Crop health, plant stress and growing conditions may have a significant role to play in the severity of damage observed. \\n', '
-- There are no registered insecticides for control of plantain moth caterpillars but broad spectrum \\n insecticides with good activity against other caterpillars may also provide control of plantain moth. It would be wise to consult with agrichemical professionals before using these insecticides for off label use \\n
-- Too little is currently known about this insect for management options that may affect build-up of caterpillars to be suggested. When its biology is better known some options may present themselves \\n
-- As a general guide a healthy crop will tolerate more insect damage than an unhealthy one. \\n', 'img7.jpg', 'https://agpest.co.nz/?pesttypes=plantain-moth'),

-- ('Pest', 'Sod webworm', 'Eudonia sabulosella', 'Sod webworms are caterpillars of several native moth species \\n
-- Eudonia sabulosella is the only economically important species in pasture \\n
-- Resemble small porina caterpillars \\n
-- Feed on a wide range of grasses \\n
-- Occasionally cause damage to pastures in the northern North Island \\n
-- Can be a significant pest in sports turf throughout the country \\n
-- Widely distributed throughout New Zealand \\n
-- insect damage than an unhealthy one. \\n', 'There are numerous species of caterpillars grouped under the common name sod webworm. Most are probably insignificant as pests. \\n
-- The main species to which damage has been attributed is Eudonia sabulosella and in agricultural environments pasture damage has only been recorded from the northern North Island. The moths of this species fly from late October to February with largest numbers seen early summer. Eggs are laid from mid-November to early February and these are found just below ground level attached to grass or moss stems. E. sabulosella caterpillars are present throughout the year but are more easily seen during winter when they attain their greatest size. They seldom exceed 2 cm in length. Pupation occurs from late September. There is one generation per year. \\n
-- Eggs of other species are scattered over the soil surface or deposited in flight and some may have two or more generations per year. The flight periods of moths of most species are longer in warmer areas compared to cooler regions. Light rain appears to stimulate egg laying and moth activity. \\n
-- Caterpillars start their lives where the eggs hatch constructing tunnels using silk to which fine soil particles and pieces of vegetation are attached. Usually these tunnels are on the soil surface attached to plant stems and generally not deeper than 25 mm but occasionally caterpillars can be found as deep as 40 mm in the soil. Pupation occurs in the soil. \\n', 'Ryegrass, timothy, white clover and red clover are readily eaten by sod webworm caterpillars as are less valuable plants such as browntop, paspalum, prairie grass, sweet vernal and Yorkshire fog. \\n
-- Sod webworm only occasionally cause damage to pasture. When caterpillars are numerous enough their feeding and damage resembles that of porina. Like porina they are grazers and can over-graze, and kill, plants in the vicinity of their tunnels. When this happens weed species can invade those areas and cause a reduction in pasture quality. \\n
-- In fine sports turfs they can be a more significant issue as damage is much less tolerable in golf greens and bowling greens. \\n', 'Insecticides \\n
-- There are no insecticides registered specifically for control of sod webworm in New Zealand. If insecticide application is considered necessary consult your agrichemical rep. Products active against other pasture dwelling caterpillars may also control sod webworm. \\n
-- For control in sports turf contact the New Zealand Sports Turf Institute (http://www.nzsti.org.nz/contact-us/)\\n
-- Pasture management\\n
-- There are no management techniques to combat sod webworm. However maintaining vigorous healthy pastures reduces the impact pests have on production and quality. \\n', 'img8.jpg', 'https://agpest.co.nz/?pesttypes=sod-webworm'),

-- ('Pest', 'Whitefringed weevil larvae', 'Naupactus leucoloma', 'Adult whitefringed weevils are 10-13 mm long, slate-grey with a distinctive white strip on each side of the wing covers. \\n
-- Larvae are found in the soil. They are up to 13 mm long, are legless and, have a grey-white body. Their large black jaws are clearly visible but the yellow brown head is generally not seen as it is retracted into the body. \\n
-- Minor pest in many pastures and crops. \\n
-- Found throughout the North Island and much of the South Island. \\n
-- Adults feed on the leaves of a wide range of broadleaf plants. \\n
-- Larvae feed on the roots of many plants and are the most damaging life stage. \\n', 'Whitefringed weevil originates from South America but has been present in New Zealand since the 1940s.  The flightless surface dwelling adults occur from late spring through to early winter. All adult whitefringed weevils in New Zealand are female with reproduction occurring via parthenogenesis. \\n
-- While adult weevils can potentially lay over 1000 eggs their diet plays an important role in their overall fecundity.  When fed ryegrass only 20-30 eggs are laid but with legumes such as lucerne and clover they will lay 300-400 and when fed peanut leaves they will lay over 1000 eggs. \\n
-- The adults begin laying eggs 5 to 25 days after emergence from the pupa.  Eggs are initially milky-white when first laid but change to dull light yellow. They are very small (<1 mm diameter) and laid in groups of 12 -60 in a gelatinous mass that hardens after drying causing the eggs to adhere to soil and litter, making them difficult if not impossible to see.  The eggs hatch about 2 weeks after rain or irrigation. \\n', 'In New Zealand, larvae have been recorded damaging lucerne, pastures, forest seedlings, horticultural crops and grape vines.  As a consequence of larvae feeding on the roots plants become weakened, wilt and eventually die. \\n
-- Adult weevils feed on a wide variety of plants leaving notches on the foliage but this seldom causes economic damage. \\n', 'Insecticides are unlikely to give satisfactory control because larvae of whitefringed weevil are extremely tolerant to most of them. If whitefringed weevil larvae are present in an area where susceptible crops are to be grown forward planning can limit their impact. Intensive cultivation (three rotary hoeings at weekly intervals) followed by a summer cereal crop can reduce numbers sufficiently to enable succeeding susceptible crops to be grown. \\n', 
-- 'img9.jpg', 'https://agpest.co.nz/?pesttypes=whitefringed-weevil-larvae'),

-- ('Pest', 'Tropical grass webworm', 'Herpetogramma licarsisalis', 'Found in frost-free areas of Northland \\n
-- Larvae are the damaging stage and can build up in numbers very fast in hot, humid weather \\n
-- They prefer kikuyu, but will eat other grasses including paspalum, fescue, and perennial ryegrass\\n
-- At high enough densities can chew out several hectares of pasture in less than 48 hours\\n
-- The appearance of hard grazed patches in an otherwise lush kikuyu-dominant pasture indicates tropical grass webworm may be active\\n
-- Evidence of webworm feeding can be seen when kikuyu is parted at the base; caterpillars, silk webbing and bright green droppings will be present. \\n', 'The webworm is widely distributed throughout the tropics and subtropics. It most likely was blown over from Australia by wind \\n
-- The adult webworm is a drab, fawn-coloured moth, about 2.5cm across, sometimes with dark spots scattered over its delta shaped wings. They are attracted by light\\n
-- Female moths lay around 250 eggs in batches on leaf surfaces. A generation, from egg to adult, takes about a month in summer\\n
-- Caterpillars are 5-20 mm long and very active when disturbed. They are translucent and range from pale green to dark brown depending on what they are feeding on\\n', 'Tropical grass webworm prefer grazed kikuyu in warm and sheltered north-facing paddocks\\n
-- Damage occurs between February and May with the most damaging populations arising from adults emerging in March\\n
-- Large populations of early instar larvae can be present but damage not evident. \\n', 'Generalist natural enemies help suppress tropical grass webworm most years \\n
-- These include the parasitic wasps Meteorus pulchricornis and Lissopimpla excelsa and a Tachinid fly Pales sp. \\n
-- A proportion of at-risk farms could be sown in less vulnerable grass species with black beetle-active endophytes, such as ryegrass and tall fescue\\n
-- An early warning system is in place in Northland but farmers on at risk properties could check overwintering sites (well-drained, north-facing or sheltered pastures) for larvae in late spring. Over 50 larvae/m2 means trouble\\n', 'img10.jpg', 'https://agpest.co.nz/?pesttypes=tropical-grass-webworm');
--  
--  --  Weed Data
-- INSERT INTO guide (agriculture_item_type, common_name, scientific_name, key_characteristics, biology, impacts, control, image, source)
-- VALUES ('Weed', 'Californian thistle', 'Cirsium arvense', 'Perennial with creeping roots and buds that give rise to aerial shoots\\n
-- Slender flower stems up to 1 m tall with terminal flower head clusters\\n
-- The purple or mauve (rarely white) flower heads occur in the summer\\n
-- Male and female flower heads occur on separate plants\\n
-- The male flower head is shorter and less urn-shaped than the female, and lacks the fluffy white pappi (in late summer early autumn) that act as parachutes for dispersing the seeds from the female flower head\\n
-- Leaves are hairless, or have cobwebby hairs, green above and paler underneath, with shallow notches between triangular spiny lobes\\n
-- Occurs as distinct patches of either male or female plants or as coalesced patches of both sexes. \\n
-- ', 'Origin \\n Native to Eurasia, Californian thistle began its invasion of agricultural land in New Zealand in the late 1800s. It now occurs on most farms throughout the country. \\n
-- ', 'Impact on stock\\n
-- Californian thistle reduces pasture availability; sheep, and to a lesser extent cattle, avoid grazing infested areas in a paddock\\n
-- Reduces the stock carrying capacity of grazing land\\n
-- Seed heads can contaminate wool\\n', 'Defoliation \\n
-- A Californian thistle infestation can be reduced substantially in pasture by a 2-year defoliation programme, with three defoliations (removing all shoots to ground level) per growing season, and virtually eradicated by a 4-year programme\\n
-- A single defoliation per year is likely to have only a short-term cosmetic effect and unlikely to cause decline in the population according to recent research\\n
-- For greatest success from mowing or grazing, Californian thistle should be defoliated as close to the ground as possible\\n
-- Defoliation may be achieved by mowing, hard rotational grazing or with an herbicide\\n', 'img11.jpg', 'https://agpest.co.nz/?pesttypes=californian-thistle'),

-- ('Weed', 'Buddleia', 'Buddleja davidii', 'Fast growing, multi-stemmed, deciduous woody shrub up to 3 m tall\\n
-- Mauve to purple flowers (occasionally white) in large, showy, spike-like panicles about 30 cm long\\n
-- Flowers attractive to butterflies\\n
-- Individual flowers about 5 mm across, mauve or purple, with orange colour inside the petal tube\\n
-- Leaves lance-shaped, up to 20 cm long and 8 cm wide, green and hairless on top, whitish and hairy underneath. \\n', 'Native to China \\n
-- Small, light seeds dispersed by wind and water \\n
-- Grows quickly and aggressively, and can reach 4 m high after two years; infestations rapidly form dense thickets that out-compete other vegetation \\n', 'Impact \\n
-- Most important weed in central North Island plantation forestry\\n
-- Reduces growth of plantation species\\n
-- Costs the forestry industry about $2.9 million a year in control and lost production. \\n
-- Readily colonises disturbed sites such as slips and stream beds, outgrowing native colonising species\\n
-- In riverbeds, buddleia can change water flow, divert streams, cause silt to build up, and can cause flooding problems\\n', 'Small plants can be pulled or dug out and then mulched \\n
-- Plants that are cut will regrow \\n
-- Shoot or root fragments left on the ground can root and regrow. \\n', 'img12.jpg', 'https://agpest.co.nz/?pesttypes=buddleia'),


-- ('Weed', 'Name', 'Scientific Name', 'Key Characteristics of the Pest', 'Biology Description', 'Impacts of the Pest', 'Control Measures', 'pest_image.jpg', 'source'),
-- ('Weed', 'Name', 'Scientific Name', 'Key Characteristics of the Pest', 'Biology Description', 'Impacts of the Pest', 'Control Measures', 'pest_image.jpg', 'source'),
-- ('Weed', 'Name', 'Scientific Name', 'Key Characteristics of the Pest', 'Biology Description', 'Impacts of the Pest', 'Control Measures', 'pest_image.jpg', 'source'),
-- ('Weed', 'Name', 'Scientific Name', 'Key Characteristics of the Pest', 'Biology Description', 'Impacts of the Pest', 'Control Measures', 'pest_image.jpg', 'source'),
-- ('Weed', 'Name', 'Scientific Name', 'Key Characteristics of the Pest', 'Biology Description', 'Impacts of the Pest', 'Control Measures', 'pest_image.jpg', 'source'),
-- ('Weed', 'Name', 'Scientific Name', 'Key Characteristics of the Pest', 'Biology Description', 'Impacts of the Pest', 'Control Measures', 'pest_image.jpg', 'source'),
-- ('Weed', 'Name', 'Scientific Name', 'Key Characteristics of the Pest', 'Biology Description', 'Impacts of the Pest', 'Control Measures', 'pest_image.jpg', 'source'),
-- ('Weed', 'Name', 'Scientific Name', 'Key Characteristics of the Pest', 'Biology Description', 'Impacts of the Pest', 'Control Measures', 'pest_image.jpg', 'source'),
--        ('Weed', 'Name', 'Scientific Name', 'Key Characteristics of the Weed', 'Biology Description', 'Impacts of the Weed', 'Control Measures', 'weed_image.jpg', 'source');

