SELECT `secureaccount`.`id`,
    `secureaccount`.`username`,
    `secureaccount`.`password`,
    `secureaccount`.`email`,
    `secureaccount`.`role`
FROM `biosecurity`.`secureaccount`;

SELECT `agronomists`.`agronomist_id`,
    `agronomists`.`account_id`,
    `agronomists`.`first_name`,
    `agronomists`.`last_name`,
    `agronomists`.`address`,
    `agronomists`.`email`,
    `agronomists`.`phone_number`,
    `agronomists`.`date_joined`,
    `agronomists`.`status`
FROM `biosecurity`.`agronomists`;

SELECT `staff_admin`.`staff_number`,
    `staff_admin`.`account_id`,
    `staff_admin`.`first_name`,
    `staff_admin`.`last_name`,
    `staff_admin`.`email`,
    `staff_admin`.`phone`,
    `staff_admin`.`hire_date`,
    `staff_admin`.`position`,
    `staff_admin`.`department`,
    `staff_admin`.`status`
FROM `biosecurity`.`staff_admin`;

SELECT `guide`.`agriculture_id`,
    `guide`.`agriculture_item_type`,
    `guide`.`common_name`,
    `guide`.`scientific_name`,
    `guide`.`key_characteristics`,
    `guide`.`biology`,
    `guide`.`impacts`,
    `guide`.`control`,
    `guide`.`image`
FROM `biosecurity`.`guide`;


UPDATE secureaccount
SET role = 'admin'
WHERE id = 1;

SELECT `agronomists`.`agronomist_id`,
    `agronomists`.`account_id`,
    `agronomists`.`first_name`,
    `agronomists`.`last_name`,
    `agronomists`.`address`,
    `agronomists`.`email`,
    `agronomists`.`phone_number`,
    `agronomists`.`date_joined`,
    `agronomists`.`status`
FROM `biosecurity`.`agronomists`;

DELETE FROM guide WHERE agriculture_id = 2;

INSERT INTO guide (agriculture_item_type, common_name, scientific_name, key_characteristics, biology, impacts, control, image)
VALUES ('Pest', 'Brassica aphid, cabbage aphid, grey cabbage aphid', 'Brevicoryne brassicae', 
'Found throughout New Zealand\\n
Pest of all brassica types\\n
Colonies occur on underside of leaves\\n
Aphids appear greyish/white due to protective waxy powder\\n
Stunt plant growth\\n
Transmit plant viruses\\n', 
'Cabbage aphid is present throughout New Zealand wherever brassica crops are grown but occurs more frequently in the South Island\\n
There are several stages and forms of cabbage aphids. Adults may have wings or they may be wingless. Immature aphids have a very similar appearance to the larger adults. All stages in the life cycle are present throughout the year but vary with season. Female aphids are parthenogenic and viviparous, that is they produce live young without mating. Males rarely occur but are similar in form to the winged female.  Winged aphids fly throughout the year but large numbers are produced in spring (October/November) and autumn (February/March) when the main dispersal flights occur and new infestations arise. Established aphid colonies are made up of individuals of several generations of wingless aphids which remain on the plant they started life on. A single adult produces about 25 nymphs. The rate of growth of these is dependent mainly on temperature. During summer development to reproducing adult takes 7-16 days and populations can consequently build up rapidly. In cooler winter conditions development takes up to 60 days and populations do not reach such high levels. There are at least 15 generations per year\\n
Mature wingless adults are about 2.0mm long and 1.0mm wide, dull green to grey in colour and covered with a whitish waxy powder. There are several small black markings on the back, and at the rear of the body are two small upright projections called siphunculi. The head is small and dark with red eyes and a pair of short slender antennae. Winged adults have two pairs of strongly veined wings which, when at rest, extend well beyond the rear of the body. In contrast to the wingless form, the whitish mealy powder is virtually absent. The black markings on the back are large and clearly visible giving the winged insect a striped appearance. The immature stages (nymphs) resemble the wingless form but are much smaller being about 0.5mm at birth. They pass through four moults before becoming adults and are found together with wingless adults in colonies on plants\\n
Cabbage aphids are found on all plants in the cruciferous family: cabbage, rape, swedes, turnips, broccoli, brussels sprouts, cauliflower, kale, mustard and some weed species. It is the most common aphid found on these plants and usually the most abundant.', 
'Aphids feed by sucking plant juices, causing yellowing and curling of leaves and seed heads, and wilting and stunting of plants, particularly during hot dry weather. Colonies of aphids can severely reduce the vigour and yield potential of a crop especially if it is being grown for seed production. Heavily infected forage crops such as turnips and rape may also be unpalatable to stock. Cabbage aphids transmit a number of viruses within and between brassica crops e.g. cauliflower mosaic and turnip mosaic viruses which in turn cause reductions in crop yield, and often death of plants. Symptoms of infection include crinkling and distortion of foliage and stunted plants.',
'Several insecticides are registered for use against aphids in forage brassica crops. If using a spray these should be applied as early as possible to prevent aphid build up.\\n

Consult your farm consultant, industry representative or the New Zealand Agricultural Manual for more information about chemical control
The removal of weeds (e.g. wild turnip) that act as hosts for cabbage aphid can assist in limiting damage\\n

Populations can be affected, sometimes dramatically, by an Entomophora fungus especially during autumn and periods of high humidity. This fungus kills the aphids and leaves their mummified bodies on the plant. On close inspection these appear as “brown furry” non-responsive aphids. A parasitic wasp (Diaeretus rapae) can also kill a large number of aphids but is not usually sufficient to suppress populations\\n

Some brassica varieties offer increased tolerance to aphid attack. Consult your farm consultant or industry representative about these.', 
'img1.jpg'),

('Pest', 'Clover root weevil larvae', 'Sitona lepidus', 'Major pest of clovers, particularly white clover\\n
Found throughout the North Island and are rapidly spreading in the South Island\\n
Adults feed on clover foliage leaving distinctive notches on leaf margins\\n
Larvae are most the damaging stage destroying clover roots and root nodules\\n
Infested pastures become clover deficient\\n',
 'Clover root weevil (CRW) adults are a type of beetle, mahogany-brown, 4-6 mm long, with a short, blunt nose.  It can be difficult to tell adult CRW apart from other weevils which can also be found in pasture. Adult weevils are most abundant in autumn and spring. They lay their eggs on the pasture surface and when these hatch the larvae move into the soil seeking food and shelter. These are legless, creamy white grubs, from 1-6 mm long and with a brown head. They may be found by digging into the root zone under white clover plants. Larvae are present throughout the year but are more abundant from late autumn to spring.The larvae are generally much smaller than grass-grub larvae, which can be common in pastures, and they lack the distinctive C-shape that characterise grass grub\\n
Clover root weevil has been present in New Zealand since at least 1994 but was not discovered until 1996. By 2006 it was present throughout the North Island and had reached the South Island. Currently it is well established in the south and it is only a matter of time until the South Island is also completely colonised. The combination of a favourable environment, lack of competition for an abundant food resource, high reproductive capability of the weevil and a lack of natural enemies inevitably meant clover root weevil was going to become one of New Zealand\’s most damaging pests of white clover. In the North Island there are two generations a year with adult populations peaking in early and late summer.  It is not yet confirmed but in the south temperature may limit this to one. The adults can live for several months with the females laying up to several hundred eggs. Young larvae mainly feed on clover root nodules. As they mature they move onto the roots and stolons.  Adults feed on clover leaves producing characteristic notching of leaf margins. Dispersal by flight occurs during the summer and autumn with the proportion of adults having flight or reproductive capability dependent on prevailing climatic and pasture conditions\\n
While clover is abundant and summer rainfall high or irrigation used most weevils remain reproductive and stay in the pastures they lived in as larvae. When there is drought and clover is limited a large proportion of weevils stop being reproductive and instead develop flight muscles and disperse to new locations. Once they have located a suitable site the flight muscles atrophy and the weevils again become reproductive. Clover root weevil is a very proficient hitch-hiker in hay and vehicles and it is probably by this method that spread in the South Island is currently occurring.\\n
', 'Feeding by adult CRW causes distinctive semi-circular notching on the edges of clover leaves. These notches are symmetrical and uniform, unlike the jagged or irregular damage caused by other pasture pests, such as slugs and caterpillars. While this damage can appear serious, generally, it does not cause significant damage in established pastures. Adult feeding can however, kill large numbers of white clover seedlings in newly sown pasture \\n

Although adult feeding damage is most noticeable, feeding by larvae is more damaging. The young larvae feed on root nodules and later the roots. This reduces the plant’s ability to fix nitrogen from the atmosphere and reduces plant growth. A reduction in nitrogen fixed also impacts on the growth of other pasture plants and leads to an increased requirement for nitrogen fertiliser to be applied. Moderate populations of larvae (approx 300/m2) have reduced clover production in the North Island by 35% (1000kg DM/ha) annually with greatest losses occurring in spring. Without additional nitrogen it has been estimated a typical Waikato dairy farm would suffer a 16% reduction in net profit. Initially during the invasive period larval numbers as high as 1800/m2 were recorded on North Island farms and similar levels could be expected in the South Island. An extra 180 kg N/ha was required on some farms to alleviate the impact of the weevil. Left unchecked MAF have estimated clover root weevil could cost New Zealand between $200m and $1b per annum.\\n',
 'During pasture establishment application of a foliar insecticide can be used close to seedling emergence to control adults and provide a window in which clover plants may establish before re-invasion by the weevil occurs. Seed coatings do not provide adequate protection against this pest and should not be relied on  \\n
Clover root weevil is difficult to control with insecticides in established pastures. Because the larvae live in the soil and are relatively immobile, and because New Zealand soils are high in organic matter which binds up insecticide, getting an insecticide to them is difficult to achieve. The adults are very mobile and although they can be killed, pastures are rapidly reinvaded from surrounding areas. \\n
Clover root weevil are dependent on clover for their survival and cannot survive in its absence. When pastures are severely damaged destroying the remaining clover with a selective herbicide and leaving the pasture clover free for 6-8 months can cause the weevil population to die off and provide a clean pasture in which clover can be re-established. Drilling clover seed into a damaged pasture without removing the older clover plants should not be attempted as the weevils prefer seedlings and will concentrate their feeding on them \\n
Establishment of clover seedlings at sowing can be improved by utilising break crops rather than straight pasture to pasture rotations. A brassica or an all grass break crop will provide a clean paddock to which clover can be re-introduced. Clover management to maintain healthy plants is important. A healthy plant can tolerate more feeding pressure than an unhealthy plant. Adequate fertiliser should be used to keep clover growing in the presence of the weevil and to keep other pasture plants, that would normally benefit from clover nitrogen fixation, healthy as well. When clover is put under pressure by clover root weevil not only do the larvae consume nodules but the plants respond to the stress by reducing nodule production. Compensatory nitrogen should be applied frequently to infested pastures in small amounts. Clover should not be put under stress by other factors, do not overgraze and avoid pugging of soil over winter. \\n
In 2006 AgResearch introduced a small parasitic wasp (Microctonus aethiopoides)as a biological control agent against clover root weevil. This wasp has been released at numerous locations in the North Island and is now very widely distributed. Releases in the South Island have taken place in on farms in Nelson, Marlborough, North and mid-Canterbury Otago and Southland. It has established rapidly where it has been released and appears to be effective at reducing clover root weevil populations. The wasp is also spreading from those areas at about 15-20 km per year. More releases are planned for 2011-2012. This biocontrol agent will not eliminate clover root weevil or the damage it causes, but it will reduce the impact the weevil has. \\n', 'img2.jpg');
-- ('pest', 'Common Pest', 'Scientific Name', 'Key Characteristics of the Pest', 'Biology Description', 'Impacts of the Pest', 'Control Measures', 'pest_image.jpg'),
-- ('pest', 'Common Pest', 'Scientific Name', 'Key Characteristics of the Pest', 'Biology Description', 'Impacts of the Pest', 'Control Measures', 'pest_image.jpg'),
-- ('pest', 'Common Pest', 'Scientific Name', 'Key Characteristics of the Pest', 'Biology Description', 'Impacts of the Pest', 'Control Measures', 'pest_image.jpg'),
-- ('pest', 'Common Pest', 'Scientific Name', 'Key Characteristics of the Pest', 'Biology Description', 'Impacts of the Pest', 'Control Measures', 'pest_image.jpg'),
-- ('pest', 'Common Pest', 'Scientific Name', 'Key Characteristics of the Pest', 'Biology Description', 'Impacts of the Pest', 'Control Measures', 'pest_image.jpg'),
-- ('pest', 'Common Pest', 'Scientific Name', 'Key Characteristics of the Pest', 'Biology Description', 'Impacts of the Pest', 'Control Measures', 'pest_image.jpg'),
-- ('pest', 'Common Pest', 'Scientific Name', 'Key Characteristics of the Pest', 'Biology Description', 'Impacts of the Pest', 'Control Measures', 'pest_image.jpg'),
-- ('pest', 'Common Pest', 'Scientific Name', 'Key Characteristics of the Pest', 'Biology Description', 'Impacts of the Pest', 'Control Measures', 'pest_image.jpg');
       

