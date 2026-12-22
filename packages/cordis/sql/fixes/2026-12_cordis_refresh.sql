-- One-off CORDIS refresh (22 Dec 2026): applies the values CORDIS has changed since the
-- September load, without a `cordis:push`, which would overwrite every /admin edit.
--
-- Source: packages/cordis/data/audit_output/cordis_refresh_review_2026-12-22.md/.csv
--   * 527 of the 534 candidate values. A value is written only while the database still
--     holds the one reviewed; anything edited since is left alone and listed at the end.
--   * Not applied, because CORDIS is worse than what we have:
--       925738901 Appennino Tosco-Emiliano park  geolocation and NUTS code (point to Rome)
--       933126518 CCI IG, Guadeloupe             geolocation (points to Paris)
--       986260596 Vidzeme planning region        geolocation (leaves Cesis, its address)
--       907549752 European Fed. of Geologists    short_name (blank)
--       920448812 ARSO                           legal_name (looks like the old ministry name)
--       998239805 Solagro                        vat_number (blank)
--   * New participants: DEPA in RESIST, Municipality of West Lesvos in CARDIMED.
--   * DRYAD: FSC Italia (888617680) is now Fondazione FSC Italia (860218214). The
--     participation and the Mission actor link move; the old entity row stays, unlinked.
--
-- One transaction, safe to run again.
-- Run with: psql "$DATABASE_URL" -X -v ON_ERROR_STOP=1 -f packages/cordis/sql/fixes/2026-12_cordis_refresh.sql

begin;

create temp table refresh_change (
  tbl text, key text, field text, old_value text, new_value text,
  result text, found_value text,
  primary key (tbl, key, field)
) on commit drop;

-- key: cordis_id, or project|entity cordis_ids for project_entities
insert into refresh_change (tbl, key, field, old_value, new_value) values
  -- projects: 2 values
  ('projects', '101112731', 'total_cost', '20807715.55', '20810925.54'),
  ('projects', '101112972', 'total_cost', '17733793.13', '17499268.13'),
  -- entities: 478 values
  ('entities', '867440155', 'address_geolocation', '43.7887437,11.7207709', '43.788650732,11.720872849'),
  ('entities', '876293442', 'address_city', 'Bruxelles / Brussel', 'BRUSSELS'),
  ('entities', '876623145', 'address_geolocation', '47.60000565,16.196956426208097', '47.60001928,16.197024154'),
  ('entities', '876910362', 'address_geolocation', '39.3375294,22.0971809', '39.337667796,22.096849707'),
  ('entities', '876914242', 'address_geolocation', '48.2447346,18.1144112', '48.410762804,19.432327971'),
  ('entities', '877276828', 'address_postal_code', '1010', '01010'),
  ('entities', '877936816', 'address_geolocation', '40.5588807,8.3152883', '40.558364787,8.3156364269'),
  ('entities', '877936816', 'address_postal_code', '7041', '07041'),
  ('entities', '878550050', 'address_geolocation', '49.2246073,18.5584577', '49.2231897,18.5584905'),
  ('entities', '879064344', 'address_postal_code', '3100', '03100'),
  ('entities', '879301994', 'address_geolocation', '54.9588991,23.8883751', '54.956209727,23.043106684'),
  ('entities', '879560208', 'address_postal_code', '8017', '08017'),
  ('entities', '879572430', 'address_postal_code', '3100', '03100'),
  ('entities', '879901842', 'address_postal_code', '191', '0191'),
  ('entities', '879924928', 'address_postal_code', '6800', '06800'),
  ('entities', '880394311', 'address_postal_code', '159', '00159'),
  ('entities', '880735945', 'address_postal_code', '10073', '010073'),
  ('entities', '880859717', 'address_postal_code', '23254', '023254'),
  ('entities', '881117058', 'address_postal_code', '6902', '06902'),
  ('entities', '881117058', 'vat_number', '61008595', '061008595'),
  ('entities', '881391762', 'address_city', 'MERTOLA', 'Mértola'),
  ('entities', '881391762', 'address_geolocation', '37.6377859,-7.6632213', '37.638844505,-7.662009981'),
  ('entities', '881391762', 'related_nuts_code_nuts_code', 'PT', 'PT1C2'),
  ('entities', '881392247', 'address_geolocation', '43.5351336,1.4857078', '43.535752992,1.4855530306'),
  ('entities', '881485561', 'address_geolocation', '60.182129089,24.947599976', '60.183394128,24.960307109'),
  ('entities', '881485561', 'address_postal_code', '530', '00530'),
  ('entities', '881485561', 'address_street', 'TOINEN LINJA 13 B 31', 'c/o Leipatehdas Helsinki Oy Kaikukatu 4 B'),
  ('entities', '883089747', 'address_geolocation', '52.0880857,5.0433281', '52.09285102,5.1160736406'),
  ('entities', '883214004', 'address_geolocation', '35.11168092973064,33.38267683465508', '34.9972104,32.8991268'),
  ('entities', '883229912', 'address_geolocation', '41.3775928,-8.4675059', '41.5532106,-8.425880228'),
  ('entities', '883394715', 'address_postal_code', '40532', '040532'),
  ('entities', '883425561', 'address_geolocation', '48.8908651,2.3107572', '48.871100991,2.3464869719'),
  ('entities', '883836065', 'address_geolocation', '45.559689500000005,18.675918440045585', '45.559653158,18.675986938'),
  ('entities', '883848578', 'address_postal_code', '50542', '050542'),
  ('entities', '883921619', 'address_postal_code', '11684', '011684'),
  ('entities', '883926178', 'address_city', 'Wien', 'WIEN'),
  ('entities', '883926178', 'address_geolocation', '48.2485021,16.3556787', '48.248809766,16.355311953'),
  ('entities', '884283914', 'address_postal_code', '11745', '011745'),
  ('entities', '884880852', 'address_geolocation', '45.41356605,11.891432980310437', '45.416250781,11.878627991'),
  ('entities', '884944387', 'address_geolocation', '48.5757944,7.6871359', '48.575749001,7.6870849764'),
  ('entities', '884987746', 'address_geolocation', '39.5470904,16.3291171', '43.9467632,11.9095554'),
  ('entities', '885001423', 'address_city', '', 'Marseille'),
  ('entities', '885001423', 'address_geolocation', '46.603354,1.8883335', '43.295549021,5.3875609699'),
  ('entities', '885001423', 'address_postal_code', '', '13005'),
  ('entities', '885001423', 'address_street', '', '2 RUE HORACE BERTIN'),
  ('entities', '885001423', 'related_nuts_code_nuts_code', '', 'FRL04'),
  ('entities', '885001423', 'vat_number', '', 'FR75887630531'),
  ('entities', '885005206', 'address_geolocation', '64.0722438,11.2201159', '64.00801778,11.501356769'),
  ('entities', '885036634', 'address_geolocation', '41.9287259,12.4930476', '41.928233882,12.493057369'),
  ('entities', '885036634', 'address_postal_code', '197', '00197'),
  ('entities', '885046819', 'address_postal_code', '6116', '06116'),
  ('entities', '885046916', 'address_postal_code', '106', '0106'),
  ('entities', '885086977', 'address_geolocation', '55.385109549999996,10.3528549062516', '55.3962255,10.3905956'),
  ('entities', '885086977', 'address_street', 'C/O VANDCENTER SYD VANDAERKSVEJ 7', 'C/O KLIMA - OG MILJOFORVALTNINGEN'),
  ('entities', '885150803', 'address_geolocation', '49.4871968,31.2718321', '48.63908702,25.732588007'),
  ('entities', '885152743', 'address_postal_code', '191', '0191'),
  ('entities', '885227336', 'address_city', 'ROMA', 'Roma'),
  ('entities', '885227336', 'address_geolocation', '44.2042475,12.0544258', '41.832995094,12.577904525'),
  ('entities', '885227336', 'address_postal_code', '178', '00178'),
  ('entities', '885290289', 'address_geolocation', '60.170508049999995,24.803361001270552', '60.17027427,24.803707006'),
  ('entities', '885290289', 'address_postal_code', '2100', '02100'),
  ('entities', '885317352', 'address_geolocation', '43.8089134,11.0598074', '43.87081098,11.11322302'),
  ('entities', '885319195', 'address_geolocation', '60.1674098,24.9425769', '60.208677803,24.867233115'),
  ('entities', '885319195', 'address_postal_code', '350', '00350'),
  ('entities', '885638034', 'address_postal_code', '349', '0349'),
  ('entities', '885707292', 'address_postal_code', '141', '00141'),
  ('entities', '885718059', 'address_postal_code', '30167', '030167'),
  ('entities', '886318101', 'address_geolocation', '46.1550208,15.8738792', '46.15877915,15.873934392'),
  ('entities', '887161128', 'address_geolocation', '48.7363056,19.1458275', '48.736074231,19.145864024'),
  ('entities', '887275879', 'address_geolocation', '54.9596431,10.3901211', '55.393224766,10.373069705'),
  ('entities', '887451740', 'address_geolocation', '52.0928695,5.116119432468736', '52.09285102,5.1160736406'),
  ('entities', '887760879', 'address_geolocation', '46.6233369,14.3140319', '46.623599686,14.314106216'),
  ('entities', '887760879', 'related_nuts_code_nuts_code', 'AT130', 'AT211'),
  ('entities', '887901917', 'address_geolocation', '50.07429,14.4346', '50.080487789,14.405236446'),
  ('entities', '888059445', 'address_city', 'STRASBOURG', 'Strasbourg'),
  ('entities', '888171771', 'address_postal_code', '20312', '020312'),
  ('entities', '888539207', 'address_postal_code', '8100', '08100'),
  ('entities', '888650369', 'address_postal_code', '9000', '09000'),
  ('entities', '889989551', 'address_city', 'COPENHAGEN', 'Copenhagen'),
  ('entities', '890635668', 'address_postal_code', '3400', '03400'),
  ('entities', '890715111', 'address_geolocation', '52.0928695,5.116119432468736', '52.09285102,5.1160736406'),
  ('entities', '890735287', 'address_geolocation', '55.472298,8.453135', '55.472298216,8.4531353547'),
  ('entities', '890805515', 'address_postal_code', '6560', '06560'),
  ('entities', '891434657', 'address_city', 'İzmir', 'IZMIR'),
  ('entities', '891434657', 'short_name', 'ISZU WATER AND SEWERAGE ADMINISTRATION', 'IZSU WATER AND SEWERAGE ADMINISTRATION'),
  ('entities', '891569390', 'address_geolocation', '43.9507269,4.8449731', '43.950671993,4.8454400081'),
  ('entities', '891632925', 'address_geolocation', '52.5285625,13.3767164', '52.528509825,13.376725881'),
  ('entities', '891703056', 'address_postal_code', '8020', '08020'),
  ('entities', '891782596', 'address_geolocation', '59.9133301,10.7389701', '59.859118913,10.798389851'),
  ('entities', '892041489', 'address_city', 'Tikob', 'TIKOB'),
  ('entities', '892096779', 'address_geolocation', '69.6444816,18.9453845', '69.644481628,18.945384491'),
  ('entities', '892157501', 'address_geolocation', '51.4136273,21.1620906', '51.396724238,21.179121119'),
  ('entities', '893633841', 'address_geolocation', '52.508050898,13.329194539', '52.505456657,13.336273559'),
  ('entities', '893633841', 'address_postal_code', '10623', '10787'),
  ('entities', '893633841', 'address_street', 'Hardenbergstrasse 32', 'Budapester Str. 46'),
  ('entities', '894026012', 'address_postal_code', '8005', '08005'),
  ('entities', '894895326', 'address_geolocation', '39.6383092,22.4160706', '39.639778093,22.417841477'),
  ('entities', '896192119', 'address_geolocation', '43.5132237,16.2462633', '43.5204266,16.459238'),
  ('entities', '896192119', 'related_nuts_code_nuts_code', 'HR034', 'HR035'),
  ('entities', '896567509', 'legal_name', 'LIBRA AI TECHNOLOGIES PRIVATE IDIOTIKI KEFALAIOUCHIKI ETAIREIA', 'Libra AI Technologies ANONYMI ETAIREIA'),
  ('entities', '896567509', 'short_name', 'LIBRA AI TECHONOLOGIES PRIVATE COMPANY', 'LIBRA AI TECHNLOGIES SOCIETE ANONYME'),
  ('entities', '897171237', 'address_geolocation', '46.949222,7.44587', '47.403627014,8.608148428'),
  ('entities', '897440703', 'address_geolocation', '41.65272895,-0.8769063497176873', '41.652779669,-0.876943899'),
  ('entities', '899127436', 'address_geolocation', '41.0096334,28.9651646', '41.1226451,29.04046963'),
  ('entities', '899786163', 'address_city', 'Larnaca', 'LARNACA'),
  ('entities', '899786163', 'address_geolocation', '34.92291,33.6233', '34.913055005,33.637390991'),
  ('entities', '900031573', 'address_postal_code', '6510', '06510'),
  ('entities', '900351479', 'address_geolocation', '47.5275446,21.6206146', '47.527528893,21.620567963'),
  ('entities', '900395420', 'address_geolocation', '61.6868055,27.2756838', '61.687888122,27.269994424'),
  ('entities', '900476900', 'address_city', 'Helsinki', 'HELSINKI'),
  ('entities', '900476900', 'address_geolocation', '60.16952,24.93545', '60.196949761,24.928001326'),
  ('entities', '900476900', 'address_postal_code', '240', '00240'),
  ('entities', '900638308', 'address_geolocation', '48.302084750000006,14.269276383558314', '48.302065152,14.269309805'),
  ('entities', '900826682', 'address_geolocation', '45.4511547,9.1799266', '45.447753619,9.179698587'),
  ('entities', '900981203', 'address_postal_code', '8005', '08005'),
  ('entities', '901323613', 'address_postal_code', '50586', '050586'),
  ('entities', '902877359', 'address_geolocation', '55.672104,12.578912', '55.67210397,12.578911945'),
  ('entities', '903042065', 'address_geolocation', '46.1657676,15.920716146983825', '46.165775566,15.920730473'),
  ('entities', '904326927', 'address_geolocation', '51.98769685,4.376983897147495', '51.987448378,4.3770570794'),
  ('entities', '904482903', 'address_geolocation', '46.3911574,16.44805700591132', '46.391664001,16.446970243'),
  ('entities', '905662714', 'address_geolocation', '52.5132378,13.4159972', '52.513227939,13.415723691'),
  ('entities', '906147035', 'address_postal_code', '100', '00100'),
  ('entities', '907047195', 'address_postal_code', '8018', '08018'),
  ('entities', '907081727', 'address_geolocation', '56.6452101,23.71073219155133', '56.65,23.71278'),
  ('entities', '907142934', 'address_geolocation', '34.6880013,32.9612463', '34.683024988,33.04820296'),
  ('entities', '907143613', 'address_postal_code', '8027', '08027'),
  ('entities', '907490485', 'address_geolocation', '59.43621,24.74817', '58.64806,25.03611'),
  ('entities', '907490485', 'related_nuts_code_nuts_code', 'EE001', 'EE004'),
  ('entities', '907549752', 'legal_name', 'FEDERATION EUROPEENNE DES GEOLOGUES', 'FEDERATION EUROPEENNE DES GEOLOGUES EUROPEAN FEDERATION OF GEOLOGISTS ET FEDERACION EUROPEA DE GEOLOGOS'),
  ('entities', '907678859', 'address_postal_code', '8403', '08403'),
  ('entities', '908292384', 'address_geolocation', '45.7384474,4.9318048', '45.73844699,4.9318049592'),
  ('entities', '909584812', 'address_city', 'Porto', 'PORTO'),
  ('entities', '909584812', 'address_geolocation', '41.14961,-8.61099', '41.153413393,-8.61131729'),
  ('entities', '909584812', 'address_postal_code', '4000 270', '4000-270'),
  ('entities', '909584812', 'short_name', '', 'ADEPORTO'),
  ('entities', '911244676', 'address_geolocation', '59.43621,24.74817', '59.43795816,24.758550341'),
  ('entities', '912219914', 'address_postal_code', '4109', '04109'),
  ('entities', '912450871', 'address_city', '', 'MYKONOS'),
  ('entities', '912450871', 'address_geolocation', '38.9953683,21.9877132', '37.445032,25.436729'),
  ('entities', '912450871', 'address_postal_code', '', '846 00'),
  ('entities', '912450871', 'address_street', '', 'ANO MERA LIA BEACH'),
  ('entities', '912450871', 'related_nuts_code_nuts_code', '', 'EL422'),
  ('entities', '912450871', 'vat_number', '', 'EL115675273'),
  ('entities', '912518383', 'address_geolocation', '52.5177,13.38949', '47.563052991,9.7053040144'),
  ('entities', '912518383', 'related_nuts_code_nuts_code', 'DE300', 'DE27A'),
  ('entities', '912924134', 'address_postal_code', '198', '00198'),
  ('entities', '913695963', 'address_geolocation', '35.1659936,33.3366249', '35.16610198,33.377306989'),
  ('entities', '915444388', 'address_geolocation', '43.8751374,18.40203682841668', '43.854461701,18.416373329'),
  ('entities', '915444388', 'related_nuts_code_nuts_code', 'BA', 'BA0'),
  ('entities', '915866629', 'address_geolocation', '39.2270384,9.1095224', '39.227038179,9.1095216056'),
  ('entities', '915866629', 'address_postal_code', '9123', '09123'),
  ('entities', '916073433', 'address_postal_code', '10731', '010731'),
  ('entities', '916720132', 'address_city', 'Limassol', 'LIMASSOL'),
  ('entities', '916720132', 'address_geolocation', '34.68406,33.03794', '34.69767,33.0355456'),
  ('entities', '917148969', 'address_city', 'Madrid', 'MADRID'),
  ('entities', '917148969', 'address_geolocation', '40.4167047,-3.7035825', '40.429330911,-3.65200326'),
  ('entities', '917167593', 'address_geolocation', '48.2113066,16.3673437', '48.196911159,16.337954791'),
  ('entities', '917167593', 'address_postal_code', '1010', '1150 Wien'),
  ('entities', '917167593', 'address_street', 'AM HOF 6A', 'Europaplatz 2'),
  ('entities', '917167593', 'legal_name', 'VERBUND ENERGY4BUSINESS GMBH', 'VERBUND Solutions GmbH'),
  ('entities', '917167593', 'short_name', 'VERBUND VEB', 'VERBUND Solutions GmbH'),
  ('entities', '917167593', 'vat_number', 'ATU45644600', 'ATU68613734'),
  ('entities', '917739408', 'address_postal_code', '8930', '08930'),
  ('entities', '917950286', 'address_geolocation', '38.736967669,-9.206814289', '38.738057981,-9.206489832'),
  ('entities', '918145741', 'address_geolocation', '43.259072849999995,-4.266472145922846', '43.25963,-4.265683'),
  ('entities', '919124762', 'address_geolocation', '46.0932121,11.1187301', '46.06787,11.12108'),
  ('entities', '919672424', 'address_geolocation', '41.0096334,28.9651646', '40.99398888,29.03760068'),
  ('entities', '919818312', 'address_postal_code', '8002', '08002'),
  ('entities', '919927825', 'address_geolocation', '48.32957845,16.034789201831686', '48.328482312,16.03648112'),
  ('entities', '920168870', 'address_geolocation', '48.1461389,11.6037343', '48.146156011,11.603714978'),
  ('entities', '920168870', 'related_nuts_code_nuts_code', 'DE300', 'DE212'),
  ('entities', '920413116', 'address_geolocation', '45.4536498,12.454432259295986', '45.4725636,12.5122097'),
  ('entities', '920448812', 'vat_number', 'SI29335833', 'SI77436466'),
  ('entities', '920867270', 'address_postal_code', '6800', '06800'),
  ('entities', '925581664', 'address_geolocation', '51.5073219,-0.1276473', '51.5279635,-0.0771653'),
  ('entities', '926149308', 'address_geolocation', '13.0838684,-16.2945899', '12.569254,-16.2729332'),
  ('entities', '926686882', 'address_geolocation', '41.31588575,19.900912164461147', '41.3275,19.81889'),
  ('entities', '926787277', 'vat_number', '', 'FR53500201983'),
  ('entities', '927784243', 'address_postal_code', '9127', '09127'),
  ('entities', '928030235', 'address_postal_code', '8290', '08290'),
  ('entities', '928046531', 'address_postal_code', '9010', '09010'),
  ('entities', '928623875', 'address_geolocation', '47.5171699,19.0560034', '47.517076911,19.056057799'),
  ('entities', '929362239', 'address_geolocation', '52.2635434,5.1629973', '52.263543784,5.1629972109'),
  ('entities', '929371163', 'address_geolocation', '42.6978634,23.3221789', '42.673967198,23.369380731'),
  ('entities', '929744807', 'address_postal_code', '8172', '08172'),
  ('entities', '929853350', 'address_postal_code', '8007', '08007'),
  ('entities', '930696183', 'address_postal_code', '5001', '05001'),
  ('entities', '932749285', 'address_geolocation', '38.52432875,-8.892627769970703', '38.524474684,-8.892307103'),
  ('entities', '932760440', 'address_postal_code', '2150', '02150'),
  ('entities', '934437667', 'address_geolocation', '41.9960924,21.4316495', '41.99646,21.43141'),
  ('entities', '934451926', 'address_city', 'CASTELO BRANCO', 'Castelo Branco'),
  ('entities', '934887262', 'address_postal_code', '790', '00790'),
  ('entities', '935861045', 'address_postal_code', '8029', '08029'),
  ('entities', '936105873', 'address_geolocation', '63.438414,10.40056', '63.438414234,10.40056'),
  ('entities', '936789432', 'address_city', 'EVORA', 'Uniao das Freguesias de Evora'),
  ('entities', '936789432', 'address_geolocation', '38.5677923,-7.909230035497835', '38.56807634,-7.909422072'),
  ('entities', '936789432', 'related_nuts_code_nuts_code', 'PT', 'PT1C4'),
  ('entities', '937224574', 'address_postal_code', '6420', '06420'),
  ('entities', '937252025', 'address_geolocation', '50.4652392,-3.521136', '50.468531,-3.531933'),
  ('entities', '937383072', 'address_geolocation', '55.63813115,9.699756477744808', '55.710681344,9.5290560599'),
  ('entities', '937459605', 'address_city', 'Las Rozas De Madrid', 'LAS ROZAS DE MADRID'),
  ('entities', '937459605', 'address_geolocation', '40.49292,-3.87371', '40.546500613,-3.926783252'),
  ('entities', '937657194', 'legal_name', 'E3-MODELLING AE', 'WSP HELLAS MONOPROSOPI ANONYMI ETAIREIA'),
  ('entities', '937657194', 'short_name', '', 'WSP HELLAS'),
  ('entities', '937664954', 'address_city', 'Barcelona', 'BARCELONA'),
  ('entities', '937664954', 'address_geolocation', '41.38879,2.15899', '41.339078,2.1320511'),
  ('entities', '937664954', 'address_postal_code', '8040', '08040'),
  ('entities', '938047328', 'address_city', 'Madrid', 'MADRID'),
  ('entities', '938047328', 'address_geolocation', '40.4165,-3.70256', '40.411765124,-3.698329871'),
  ('entities', '938113482', 'address_geolocation', '39.3262345,-4.8380649', '39.398883235,-0.396313857'),
  ('entities', '938217272', 'address_city', 'Berlin', 'BERLIN'),
  ('entities', '938217272', 'address_geolocation', '52.52437,13.41053', '52.510860806,13.372005696'),
  ('entities', '938699847', 'address_city', 'Quito', 'QUITO'),
  ('entities', '938699847', 'address_geolocation', '-0.22985,-78.52495', '-0.19530748,-78.4360903'),
  ('entities', '938727492', 'address_postal_code', '9601', '09601'),
  ('entities', '939180676', 'address_geolocation', '44.1724166,28.6208196629799', '44.177911298,28.652192805'),
  ('entities', '940021472', 'address_city', 'PTUJ', 'Ptuj'),
  ('entities', '940021472', 'address_geolocation', '46.420219700000004,15.87011913846154', '46.420199604,15.87008735'),
  ('entities', '943824454', 'address_geolocation', '37.9929043,-1.1301125', '37.993192611,-1.130597033'),
  ('entities', '944939857', 'address_geolocation', '47.362127,8.5139441', '47.362173767,8.5143619722'),
  ('entities', '945145400', 'address_geolocation', '49.688089250000004,8.607872499635508', '49.68369,8.61839'),
  ('entities', '945228529', 'address_geolocation', '42.00002005,2.2841079368597184', '41.999944794,2.2836073592'),
  ('entities', '945228529', 'address_postal_code', '8560', '08560'),
  ('entities', '947904080', 'address_postal_code', '8007', '08007'),
  ('entities', '948053945', 'address_geolocation', '50.8462133,4.3693974', '50.846213284,4.3693974448'),
  ('entities', '949379741', 'address_city', 'Portalegre', 'PORTALEGRE'),
  ('entities', '949379741', 'address_postal_code', '7300-901', '7300-110'),
  ('entities', '949379741', 'address_street', 'Praça do Municipio', 'PRACA DO MUNICIPIO'),
  ('entities', '949379741', 'legal_name', 'INSTITUTO POLITÉCNICO DE PORTALEGRE', 'UNIVERSIDADE POLITECNICA DE PORTALEGRE'),
  ('entities', '949379741', 'short_name', 'INSTITUTO POLITÉCNICO DE PORTALEGRE', 'UNIVERSIDADE POLITECNICA DE PORTALEGRE'),
  ('entities', '949621465', 'address_geolocation', '64.2841667,27.6875', '64.215721299,27.709647458'),
  ('entities', '949718562', 'address_geolocation', '41.9858852,12.4926112', '41.912994912,12.475549082'),
  ('entities', '949718562', 'address_postal_code', '196', '00196'),
  ('entities', '949821091', 'address_city', 'Barcelona', 'BARCELONA'),
  ('entities', '949821091', 'address_geolocation', '41.5484633,2.0882865', '41.378532956,2.1089440035'),
  ('entities', '949821091', 'address_postal_code', '8028', '08028'),
  ('entities', '949987737', 'address_city', 'Steinhausen', 'STEINHAUSEN'),
  ('entities', '949987737', 'address_geolocation', '47.1951,8.48581', '47.187990778,8.481354289'),
  ('entities', '950034976', 'address_geolocation', '46.6627639,16.16422293194615', '46.662499638,16.163923599'),
  ('entities', '950510179', 'address_postal_code', '6410', '06410'),
  ('entities', '950583317', 'address_geolocation', '48.178555,16.105452', '48.206352493,15.625551779'),
  ('entities', '950599031', 'address_geolocation', '47.75163125,8.955182182728375', '47.74194,8.97098'),
  ('entities', '950601553', 'address_city', 'Madrid', 'MADRID'),
  ('entities', '950601553', 'address_geolocation', '40.4167047,-3.7035825', '40.499634585,-3.660580797'),
  ('entities', '950650926', 'address_geolocation', '45.0791144,14.1563337', '45.090136493,14.122300862'),
  ('entities', '950742785', 'address_geolocation', '41.8729401,12.48418528609705', '41.875671219,12.480479066'),
  ('entities', '950742785', 'address_postal_code', '154', '00154'),
  ('entities', '950897306', 'address_postal_code', '8401', '08401'),
  ('entities', '950934360', 'address_geolocation', '53.151799,8.2075867', '53.151035995,8.2077600007'),
  ('entities', '951026025', 'address_city', 'Badajoz', 'BADAJOZ'),
  ('entities', '951026025', 'address_geolocation', '38.87789,-6.97061', '38.8785497,-6.9701578'),
  ('entities', '951026025', 'address_postal_code', '6071', '06071'),
  ('entities', '951250192', 'address_geolocation', '64.2841667,27.6875', '64.223879363,27.73316733'),
  ('entities', '951387835', 'address_city', 'Vratsa', 'VRATSA'),
  ('entities', '951387835', 'address_geolocation', '42.6073975,25.4856617', '43.205079787,23.54950213'),
  ('entities', '951450206', 'address_postal_code', '9129', '09129'),
  ('entities', '951517330', 'address_geolocation', '50.1011454,19.9153328', '50.101145324,19.915332794'),
  ('entities', '951527224', 'address_geolocation', '55.619740500000006,13.009005607254565', '55.611977016,12.994843774'),
  ('entities', '951660114', 'address_postal_code', '184', '00184'),
  ('entities', '951719381', 'address_geolocation', '53.1022745,8.8547292', '53.101463742,8.8504745021'),
  ('entities', '951807845', 'address_geolocation', '50.9652139,5.4949076', '50.965276626,5.4948618195'),
  ('entities', '952362006', 'address_geolocation', '39.6383092,22.4160706', '39.635756081,22.415207085'),
  ('entities', '952406432', 'address_geolocation', '45.29664665,12.034016276732675', '37.49223,15.07041'),
  ('entities', '952853408', 'address_city', 'Madrid', 'MADRID'),
  ('entities', '952853408', 'address_geolocation', '40.4165,-3.70256', '40.453714244,-3.717360144'),
  ('entities', '953068069', 'address_geolocation', '36.91561815,14.645084751193414', '36.922908484,14.721677767'),
  ('entities', '953071367', 'legal_name', 'FUNDACION PATRIMONIO NATURAL DE CASTILLA Y LEON', 'FUNDACION DEL PATRIMONIO NATURAL DE CASTILLA Y LEON'),
  ('entities', '953071367', 'short_name', '', 'FPNCYL'),
  ('entities', '953476342', 'address_geolocation', '37.9226935,23.750136050000002', '37.995401913,23.778898476'),
  ('entities', '953720200', 'address_postal_code', '2138', '02138'),
  ('entities', '954154469', 'address_geolocation', '38.0580379,-1.206233', '38.089622007,-1.221698346'),
  ('entities', '954900496', 'address_city', 'Santa Cruz De La Palma', 'SANTA CRUZ DE LA PALMA'),
  ('entities', '954900496', 'address_geolocation', '28.68351,-17.76421', '28.691413682,-17.76104836'),
  ('entities', '955902409', 'address_postal_code', '6902', '06902'),
  ('entities', '957056418', 'address_geolocation', '47.6372669,26.2384533', '47.639793037,26.246053742'),
  ('entities', '957184458', 'address_postal_code', '21154', '021154'),
  ('entities', '957944453', 'address_postal_code', '8005', '08005'),
  ('entities', '958114300', 'address_city', 'Berlin', 'BERLIN'),
  ('entities', '958114300', 'address_geolocation', '52.5285625,13.3767164', '52.52090023,13.388767994'),
  ('entities', '958114300', 'address_postal_code', '10115', '10117'),
  ('entities', '958114300', 'address_street', 'INVALIDENSTRASSE 91', 'FRIEDRICHSTRASSE 102'),
  ('entities', '959248327', 'address_geolocation', '44.0591175,12.5639675', '44.059868133,12.56401546'),
  ('entities', '959320495', 'address_postal_code', '30925', '030925'),
  ('entities', '960782479', 'address_geolocation', '38.734374997,-9.160160936', '38.732840128,-9.160498374'),
  ('entities', '960804401', 'address_geolocation', '46.164133449999994,15.86944496902611', '46.164148807,15.869302217'),
  ('entities', '960848342', 'address_city', 'Pori', 'PORI'),
  ('entities', '960848342', 'address_geolocation', '61.48333,21.78333', '61.487417389,21.798879123'),
  ('entities', '960848342', 'address_street', 'GALLEN-KALLELANKATU 8', 'Yrjönkatu 6'),
  ('entities', '961820476', 'address_postal_code', '8029', '08029'),
  ('entities', '964126457', 'address_postal_code', '9123', '09123'),
  ('entities', '964360324', 'address_postal_code', '23973', '023973'),
  ('entities', '965891857', 'address_postal_code', '21088', '021088'),
  ('entities', '965934440', 'address_city', 'Nicosia', 'NICOSIA'),
  ('entities', '965934440', 'address_geolocation', '35.17531,33.3642', '35.142763948,33.379032123'),
  ('entities', '967250439', 'address_geolocation', '44.194478149999995,28.65088103288378', '44.193227717,28.650224818'),
  ('entities', '968991589', 'address_postal_code', '1116', '01116'),
  ('entities', '969778453', 'address_geolocation', '55.396092,10.388069', '55.396021472,10.38857765'),
  ('entities', '972702033', 'address_postal_code', '8038', '08038'),
  ('entities', '973346404', 'related_nuts_code_nuts_code', 'ES417', 'ES416'),
  ('entities', '983310438', 'address_geolocation', '40.41985,-3.70161', '36.720531568,-4.414970605'),
  ('entities', '983310438', 'related_nuts_code_nuts_code', 'ES300', 'ES617'),
  ('entities', '984134259', 'address_geolocation', '46.56253685,15.649759886404695', '46.562536935,15.649785956'),
  ('entities', '984462119', 'address_geolocation', '46.0696407,23.5831641', '46.069781485,23.583079615'),
  ('entities', '986128482', 'address_city', 'Tallinn', 'TALLINN'),
  ('entities', '986224803', 'address_geolocation', '37.6596781,-8.6208887', '38.0123726,-7.8730489'),
  ('entities', '986311327', 'address_postal_code', '101', '00101'),
  ('entities', '986405514', 'address_postal_code', '8034', '08034'),
  ('entities', '986593888', 'address_postal_code', '11186', '011186'),
  ('entities', '986762086', 'legal_name', 'INSTITUTO POLITECNICO DE CASTELO BRANCO', 'UNIVERSIDADE POLITECNICA DE CASTELO BRANCO'),
  ('entities', '986762086', 'short_name', 'IPCB', 'UPCB'),
  ('entities', '987762059', 'address_postal_code', '6420', '06420'),
  ('entities', '987914058', 'address_geolocation', '45.7822205,21.2150623', '45.78403171,21.21872558'),
  ('entities', '988262094', 'address_geolocation', '48.4008273,11.7439565', '48.395611005,11.730754036'),
  ('entities', '990744033', 'address_geolocation', '39.2932397,23.1428984', '37.871524556,23.858606188'),
  ('entities', '990744033', 'address_postal_code', '19 400', '194 00'),
  ('entities', '991816077', 'address_postal_code', '1300', '01300'),
  ('entities', '994187921', 'address_geolocation', '41.1934395,-8.6077323', '41.21860146,-8.611384255'),
  ('entities', '994187921', 'related_nuts_code_nuts_code', 'PT', 'PT11A'),
  ('entities', '994216051', 'address_postal_code', '37', '0037'),
  ('entities', '994416065', 'address_city', 'Renens Vd', 'RENENS VD'),
  ('entities', '994416065', 'address_geolocation', '46.5425,6.58984', '46.534733617,6.5834852152'),
  ('entities', '994575630', 'address_city', 'Warszawa', 'WARSZAWA'),
  ('entities', '994575630', 'address_geolocation', '52.24313515,21.0004043119436', '52.243049737,21.000575433'),
  ('entities', '994801543', 'address_geolocation', '56.9493977,24.1051846', '56.946,24.10589'),
  ('entities', '995373940', 'address_geolocation', '28.07458055,-15.45148206898348', '28.0796843,-15.4518393'),
  ('entities', '995380051', 'address_geolocation', '48.5741509,7.7534894', '48.572802958,7.7542455105'),
  ('entities', '995992024', 'address_postal_code', '8018', '08018'),
  ('entities', '996125981', 'related_nuts_code_nuts_code', 'EL301', 'EL303'),
  ('entities', '996312415', 'address_geolocation', '48.2007809,15.633549803952413', '48.201441703,15.633259274'),
  ('entities', '996409512', 'address_city', 'Wien', 'VIENNA'),
  ('entities', '996435993', 'address_postal_code', '8930', '08930'),
  ('entities', '996445790', 'address_postal_code', '161', '00161'),
  ('entities', '996500401', 'address_geolocation', '45.53988015,10.219183082500965', '45.539629128,10.220253722'),
  ('entities', '996697893', 'address_postal_code', '271', '00271'),
  ('entities', '996700415', 'address_geolocation', '48.19829335,15.63287292840177', '48.19841395,15.632894074'),
  ('entities', '996793729', 'address_postal_code', '20396', '020396'),
  ('entities', '997054077', 'address_geolocation', '41.4264848,2.1806779', '41.436467036,2.1617256022'),
  ('entities', '997054077', 'address_postal_code', '8031', '08031'),
  ('entities', '997385720', 'address_city', 'Graz', 'GRAZ'),
  ('entities', '997385720', 'address_geolocation', '47.06667,15.45', '47.069219419,15.437759597'),
  ('entities', '997474572', 'address_postal_code', '8221', '08221'),
  ('entities', '997513178', 'address_city', 'Madrid', 'MADRID'),
  ('entities', '997513178', 'address_geolocation', '40.4165,-3.70256', '40.418321993,-3.691980077'),
  ('entities', '997534324', 'address_postal_code', '130', '00130'),
  ('entities', '997594173', 'address_postal_code', '7100', '07100'),
  ('entities', '997628123', 'address_postal_code', '8002', '08002'),
  ('entities', '997664207', 'address_postal_code', '99', '00099'),
  ('entities', '997697866', 'address_geolocation', '42.887630045181936,-8.518360044353088', '42.888640094,-8.519763393'),
  ('entities', '997723959', 'address_geolocation', '40.2257849,28.866084315871404', '40.2208601,28.8676422'),
  ('entities', '997723959', 'related_nuts_code_nuts_code', 'TR', 'TR411'),
  ('entities', '997826585', 'address_geolocation', '59.948769864,10.730819558', '59.948817096,10.730918716'),
  ('entities', '997826585', 'address_postal_code', '855', '0855'),
  ('entities', '997911169', 'address_geolocation', '50.074166,14.4513947', '50.07429,14.4346'),
  ('entities', '998171129', 'address_postal_code', '60031', '060031'),
  ('entities', '998189850', 'address_geolocation', '40.41985,-3.70161', '37.431882246,-5.859458347'),
  ('entities', '998189850', 'related_nuts_code_nuts_code', 'ES', 'ES618'),
  ('entities', '998214876', 'address_city', 'Destelbergen', 'DESTELBERGEN'),
  ('entities', '998214876', 'address_geolocation', '51.05952,3.79899', '51.071436238,3.8139583933'),
  ('entities', '998224285', 'address_postal_code', '8940', '08940'),
  ('entities', '998239805', 'address_city', 'Toulouse', 'TOULOUSE'),
  ('entities', '998239805', 'address_postal_code', '31076', '31300'),
  ('entities', '998239805', 'legal_name', 'SOLAGRO ASSOCIATION', 'SOLAGRO'),
  ('entities', '998253579', 'address_city', 'Leioa', 'LEIOA'),
  ('entities', '998253579', 'address_geolocation', '43.32686,-2.98884', '43.3261105,-2.9877314'),
  ('entities', '998268905', 'address_postal_code', '8034', '08034'),
  ('entities', '998325941', 'address_postal_code', '185', '00185'),
  ('entities', '998341364', 'address_geolocation', '52.5177,13.38949', '47.998198992,7.8535769823'),
  ('entities', '998341364', 'related_nuts_code_nuts_code', 'DE300', 'DE131'),
  ('entities', '998341461', 'address_city', 'San Michele All''Adige', 'SAN MICHELE ALL ADIGE'),
  ('entities', '998341461', 'address_street', 'VIA EDMONDO MACH 1', 'VIA E MACH 1'),
  ('entities', '998383462', 'address_street', 'CALLE PEDRO CERBUNA  12 4 DCHA', 'CALLE PEDRO CERBUAN 12 PLANTA 4 PUERTA DCHA'),
  ('entities', '998391222', 'address_geolocation', '41.0096334,28.9651646', '41.0129952,28.9747973'),
  ('entities', '998403929', 'address_city', 'Sydney', 'SYDNEY'),
  ('entities', '998403929', 'address_geolocation', '-33.86785,151.20732', '-33.88451833,151.18321241'),
  ('entities', '998473769', 'address_geolocation', '59.436049852,24.733422652', '59.427935541,24.749694944'),
  ('entities', '998518583', 'address_city', 'Allschwil', 'ALLSCHWIL'),
  ('entities', '998518583', 'address_geolocation', '47.55074,7.53599', '47.559968367,7.5502025464'),
  ('entities', '998521008', 'address_geolocation', '50.25841,19.02754', '50.258447412,19.044673666'),
  ('entities', '998767582', 'address_postal_code', '1109', '01109'),
  ('entities', '998813075', 'address_geolocation', '50.07429,14.4346', '49.210209283,16.615877159'),
  ('entities', '998813075', 'related_nuts_code_nuts_code', 'CZ010', 'CZ064'),
  ('entities', '998823842', 'address_city', 'Firenze', 'FIRENZE'),
  ('entities', '998823842', 'address_street', 'Palazzo Strozzi Sacrati - Piazza del Duomo  10', 'PIAZZA DEL DUOMO 10 PALAZZO STROZZI SACRATI'),
  ('entities', '998880005', 'address_geolocation', '40.41985,-3.70161', '41.5042213,2.1000809'),
  ('entities', '998880005', 'address_postal_code', '8193', '08193'),
  ('entities', '998880005', 'related_nuts_code_nuts_code', 'ES300', 'ES511'),
  ('entities', '999422235', 'address_postal_code', '176', '00176'),
  ('entities', '999461617', 'address_postal_code', '24053', '024053'),
  ('entities', '999465594', 'address_postal_code', '7100', '07100'),
  ('entities', '999478883', 'address_postal_code', '456', '0456'),
  ('entities', '999507401', 'address_city', 'Geesthacht', 'GEESTHACHT'),
  ('entities', '999507401', 'address_geolocation', '53.43575,10.3779', '53.403637429,10.426634341'),
  ('entities', '999512736', 'address_postal_code', '186', '00186'),
  ('entities', '999514191', 'address_postal_code', '184', '00184'),
  ('entities', '999514385', 'address_geolocation', '40.41985,-3.70161', '43.3953415,-2.696367'),
  ('entities', '999514385', 'related_nuts_code_nuts_code', 'ES300', 'ES213'),
  ('entities', '999516131', 'address_postal_code', '195', '00195'),
  ('entities', '999516907', 'address_city', 'Zaragoza', 'ZARAGOZA'),
  ('entities', '999516907', 'address_geolocation', '41.65606,-0.87734', '41.669681297,-0.900881924'),
  ('entities', '999541642', 'address_postal_code', '8035', '08035'),
  ('entities', '999550954', 'address_geolocation', '45.4180585,26.3019988', '46.069499263,23.57771557'),
  ('entities', '999586941', 'address_geolocation', '37.941120686,23.66140569', '37.940184073,23.659716278'),
  ('entities', '999591306', 'address_postal_code', '560', '00560'),
  ('entities', '999602073', 'address_city', 'Vejle', 'VEJLE'),
  ('entities', '999602073', 'address_geolocation', '55.70927,9.5357', '55.704788238,9.5247947842'),
  ('entities', '999604110', 'address_geolocation', '43.2916949,-2.885882', '43.286458595,-1.985466835'),
  ('entities', '999615944', 'address_geolocation', '41.403519700000004,2.1895203510900862', '41.403937607,2.1901991621'),
  ('entities', '999615944', 'address_postal_code', '8018', '08018'),
  ('entities', '999628069', 'address_postal_code', '9050', '09050'),
  ('entities', '999628457', 'address_postal_code', '13686', '013686'),
  ('entities', '999630494', 'address_geolocation', '40.41985,-3.70161', '42.1717757,-8.6801005'),
  ('entities', '999630494', 'related_nuts_code_nuts_code', 'ES300', 'ES114'),
  ('entities', '999643492', 'address_geolocation', '39.905992525,32.721576381', '39.905814929,32.71690119'),
  ('entities', '999643492', 'address_postal_code', '6800', '06800'),
  ('entities', '999655520', 'address_postal_code', '8034', '08034'),
  ('entities', '999703438', 'address_postal_code', '8009', '08009'),
  ('entities', '999735157', 'address_postal_code', '144', '00144'),
  ('entities', '999750289', 'address_geolocation', '50.1197128,8.641274718451179', '50.119872759,8.641153429'),
  ('entities', '999778225', 'address_postal_code', '1008', '01008'),
  ('entities', '999808780', 'address_postal_code', '187', '00187'),
  ('entities', '999822069', 'address_geolocation', '37.367051599999996,-5.983852229511027', '37.360536119,-5.981282415'),
  ('entities', '999823524', 'address_geolocation', '62.835579949999996,27.65191789741483', '62.835718558,27.65240258'),
  ('entities', '999825270', 'address_city', 'San Cristobal de La Laguna', 'SAN CRISTOBAL DE LA LAGUNA'),
  ('entities', '999837977', 'address_geolocation', '40.41985,-3.70161', '41.93131486,2.2459905512'),
  ('entities', '999837977', 'address_postal_code', '8500', '08500'),
  ('entities', '999837977', 'related_nuts_code_nuts_code', 'ES300', 'ES511'),
  ('entities', '999841663', 'address_postal_code', '9124', '09124'),
  ('entities', '999841760', 'address_city', 'Freiburg', 'FREIBURG'),
  ('entities', '999846707', 'address_geolocation', '40.41985,-3.70161', '39.587585363,2.6503210727'),
  ('entities', '999846707', 'address_postal_code', '7122', '07122'),
  ('entities', '999846707', 'related_nuts_code_nuts_code', 'ES300', 'ES532'),
  ('entities', '999852236', 'address_geolocation', '58.398095,15.5765436', '58.4187012,15.6229248'),
  ('entities', '999852430', 'address_city', 'Rostock', 'ROSTOCK'),
  ('entities', '999852430', 'legal_name', 'UNIVERSITAET ROSTOCK', 'UNIVERSITAT ROSTOCK'),
  ('entities', '999858832', 'address_city', 'Badajoz', 'BADAJOZ'),
  ('entities', '999858832', 'address_geolocation', '38.87789,-6.97061', '38.885454251,-7.008853223'),
  ('entities', '999858832', 'address_postal_code', '6006', '06006'),
  ('entities', '999861936', 'address_geolocation', '45.06963419,7.689080037', '45.069425062,7.6897332387'),
  ('entities', '999872703', 'address_geolocation', '40.41985,-3.70161', '37.884912588,-4.787334141'),
  ('entities', '999872703', 'related_nuts_code_nuts_code', 'ES300', 'ES613'),
  ('entities', '999876971', 'address_city', 'Bilbao', 'BILBAO'),
  ('entities', '999876971', 'address_geolocation', '43.26271,-2.92528', '43.270428667,-2.937521284'),
  ('entities', '999880560', 'address_city', 'Tarragona', 'TARRAGONA'),
  ('entities', '999880560', 'address_geolocation', '41.11667,1.25', '41.119617229,1.2603139528'),
  ('entities', '999882112', 'address_geolocation', '52.7206961,8.2935964', '52.721172018,8.2938030028'),
  ('entities', '999891812', 'address_geolocation', '46.5553083,15.667138476020408', '46.553107545,15.651499217'),
  ('entities', '999893752', 'address_geolocation', '45.201910597,9.1397464132', '45.186747189,9.1558602029'),
  ('entities', '999894916', 'address_geolocation', '41.14961,-8.61099', '41.147247185,-8.615600178'),
  ('entities', '999895983', 'address_city', 'Girona', 'GIRONA'),
  ('entities', '999895983', 'address_geolocation', '41.98311,2.82493', '41.985907118,2.8273334554'),
  ('entities', '999896371', 'address_postal_code', '1100', '01100'),
  ('entities', '999897729', 'address_postal_code', '1069', '01069'),
  ('entities', '999904034', 'address_city', 'Aalborg', 'AALBORG'),
  ('entities', '999904034', 'address_geolocation', '57.048,9.9187', '57.013960461,9.9844693346'),
  ('entities', '999933328', 'address_geolocation', '56.655870699999994,23.733903707568807', '56.65541278,23.733257'),
  ('entities', '999947296', 'address_city', 'Las Palmas De Gran Canaria', 'LAS PALMAS DE GRAN CANARIA'),
  ('entities', '999947296', 'address_geolocation', '28.09973,-15.41343', '28.110722908,-15.41707851'),
  ('entities', '999960488', 'address_postal_code', '144', '00144'),
  ('entities', '999976105', 'address_geolocation', '50.84773,4.35718', '50.640782183,5.5763438929'),
  ('entities', '999976105', 'related_nuts_code_nuts_code', 'BE100', 'BE332'),
  ('entities', '999976202', 'address_postal_code', '8034', '08034'),
  ('entities', '999978821', 'address_postal_code', '161', '00161'),
  ('entities', '999979500', 'address_postal_code', '185', '00185'),
  ('entities', '999986096', 'address_city', 'Gent', 'GENT'),
  ('entities', '999986096', 'address_geolocation', '51.05,3.71667', '51.047334495,3.7281872163'),
  ('entities', '999986484', 'address_postal_code', '8193', '08193'),
  ('entities', '999987357', 'address_geolocation', '48.23659255,16.337481854887923', '48.23656615,16.3376662'),
  ('entities', '999988521', 'address_postal_code', '196', '00196'),
  ('entities', '999990655', 'address_city', 'Kongens Lyngby', 'KONGENS LYNGBY'),
  ('entities', '999990655', 'address_geolocation', '55.7718649,12.5051413', '55.785937214,12.524128832'),
  ('entities', '999991722', 'address_geolocation', '40.4165,-3.70256', '40.441188119,-3.687579159'),
  ('entities', '999992304', 'address_city', 'Bruxelles / Brussel', 'BRUSSELS'),
  ('entities', '999994535', 'address_city', 'Helsinki', 'HELSINGIN YLIOPISTO'),
  ('entities', '999994535', 'address_geolocation', '60.169481,24.950862', '60.169485617,24.950119408'),
  ('entities', '999994535', 'address_postal_code', '14', '00014'),
  ('entities', '999994632', 'address_city', 'Leipzig', 'LEIPZIG'),
  ('entities', '999994632', 'address_geolocation', '51.33962,12.37129', '51.351722512,12.428913932'),
  ('entities', '999994632', 'address_postal_code', '4318', '04318'),
  -- project_entities: 47 values
  ('project_entities', '101093968|881998109', 'ec_contribution', '1498787.5', '845595.62'),
  ('project_entities', '101093968|881998109', 'net_ec_contribution', '905800', '499788.91'),
  ('project_entities', '101093968|881998109', 'terminated', '0', '1'),
  ('project_entities', '101093968|881998109', 'total_cost', '2141125', '1207993.74'),
  ('project_entities', '101093968|889667511', 'net_ec_contribution', '592987.5', '345806.71'),
  ('project_entities', '101093968|889667511', 'terminated', '0', '1'),
  ('project_entities', '101093968|890772438', 'ec_contribution', '137500', '68673.95'),
  ('project_entities', '101093968|890772438', 'net_ec_contribution', '137500', '68673.95'),
  ('project_entities', '101093968|890772438', 'terminated', '0', '1'),
  ('project_entities', '101093968|890772438', 'total_cost', '137500', '68673.95'),
  ('project_entities', '101093968|987834033', 'ec_contribution', '1179500', '1994346.48'),
  ('project_entities', '101093968|987834033', 'net_ec_contribution', '1179500', '1994346.48'),
  ('project_entities', '101093968|987834033', 'total_cost', '1179500', '1994346.48'),
  ('project_entities', '101093968|997381452', 'ec_contribution', '1063750', '248903.52'),
  ('project_entities', '101093968|997381452', 'net_ec_contribution', '1063750', '248903.52'),
  ('project_entities', '101093968|997381452', 'terminated', '0', '1'),
  ('project_entities', '101093968|997381452', 'total_cost', '1063750', '248903.52'),
  ('project_entities', '101112731|885001423', 'sme', '0', '1'),
  ('project_entities', '101112731|887040848', 'ec_contribution', '141625', '37156.51'),
  ('project_entities', '101112731|887040848', 'net_ec_contribution', '141625', '37156.51'),
  ('project_entities', '101112731|887040848', 'terminated', '0', '1'),
  ('project_entities', '101112731|887040848', 'total_cost', '141625', '37156.51'),
  ('project_entities', '101112731|912450871', 'sme', '0', '1'),
  ('project_entities', '101112731|953068069', 'ec_contribution', '71250', '76259.99'),
  ('project_entities', '101112731|953068069', 'net_ec_contribution', '71250', '76259.99'),
  ('project_entities', '101112731|953068069', 'total_cost', '71250', '76259.99'),
  ('project_entities', '101112731|989813803', 'ec_contribution', '235943.75', '243433.76'),
  ('project_entities', '101112731|989813803', 'net_ec_contribution', '235943.75', '243433.76'),
  ('project_entities', '101112731|989813803', 'total_cost', '337062.51', '347762.51'),
  ('project_entities', '101112731|998122338', 'ec_contribution', '42500', '0'),
  ('project_entities', '101112731|998122338', 'net_ec_contribution', '42500', '0'),
  ('project_entities', '101112731|998122338', 'terminated', '0', '1'),
  ('project_entities', '101112731|998122338', 'total_cost', '42500', '0'),
  ('project_entities', '101112731|999874061', 'ec_contribution', '265625', '295625'),
  ('project_entities', '101112731|999874061', 'net_ec_contribution', '265625', '295625'),
  ('project_entities', '101112731|999874061', 'total_cost', '265625', '295625'),
  ('project_entities', '101112972|878875582', 'total_cost', '781750', '547225'),
  ('project_entities', '101156116|880771253', 'ec_contribution', '537500', '0'),
  ('project_entities', '101156116|880771253', 'net_ec_contribution', '537500', '0'),
  ('project_entities', '101156116|880771253', 'terminated', '0', '1'),
  ('project_entities', '101156116|880771253', 'total_cost', '537500', '0'),
  ('project_entities', '101156116|881085533', 'ec_contribution', '671250', '993750'),
  ('project_entities', '101156116|881085533', 'net_ec_contribution', '671250', '993750'),
  ('project_entities', '101156116|881085533', 'total_cost', '671250', '993750'),
  ('project_entities', '101156116|919993106', 'ec_contribution', '1246875', '1461875'),
  ('project_entities', '101156116|919993106', 'net_ec_contribution', '1246875', '1461875'),
  ('project_entities', '101156116|919993106', 'total_cost', '1246875', '1461875');

do $$
declare
  c record;
  target text;
  row_filter text;
  is_number boolean;
  cur text;
  n integer;
begin
  for c in select * from refresh_change order by tbl, key, field loop
    if c.tbl = 'project_entities' then
      target := 'project_entities';
      row_filter := format(
        'project_id = (select id from public.projects_cordis where cordis_id = %L)
         and entity_id = (select id from public.entities_cordis where cordis_id = %L)',
        split_part(c.key, '|', 1), split_part(c.key, '|', 2));
    else
      target := c.tbl || '_cordis';
      row_filter := format('cordis_id = %L', c.key);
    end if;
    is_number := c.field in ('total_cost', 'ec_contribution', 'net_ec_contribution', 'sme', 'terminated');

    execute format('select %I::text from public.%I where %s for update', c.field, target, row_filter) into cur;
    get diagnostics n = row_count;

    if n = 0 then
      update refresh_change set result = 'row missing' where tbl = c.tbl and key = c.key and field = c.field;
    elsif cur is not null and (case when is_number then cur::float8 = c.new_value::float8 else cur = c.new_value end) then
      update refresh_change set result = 'already applied' where tbl = c.tbl and key = c.key and field = c.field;
    elsif (case when is_number then cur::float8 is not distinct from c.old_value::float8
                else btrim(coalesce(cur, '')) = c.old_value end) then
      execute format('update public.%I set %I = %s where %s', target, c.field,
        case when is_number then c.new_value else quote_literal(c.new_value) end, row_filter);
      update refresh_change set result = 'updated' where tbl = c.tbl and key = c.key and field = c.field;
    else
      update refresh_change set result = 'SKIPPED: edited since review', found_value = cur
      where tbl = c.tbl and key = c.key and field = c.field;
    end if;
  end loop;
end $$;

-- New entities
insert into public.entities_cordis (
  cordis_id, vat_number, legal_name, short_name, address_street, address_city, address_postal_code,
  address_country, address_geolocation, organization_activity_type_id,
  related_region_name, related_region_nuts_code, related_region_iso_code, related_nuts_code_nuts_code
)
select v.cordis_id, v.vat, v.legal, v.short, v.street, v.city, v.postcode, v.country, v.geo, t.id,
       v.region, v.country, v.country, v.nuts
from (values
  ('938989101', 'DK33157274', 'The Danish Environmental Protection Agency', 'DEPA', 'Tolderlundsvej 5', 'Odense', '5000',
   'DK', '55.404740495,10.388025451', 'Public bodies', 'Denmark', 'DK031'),
  ('860218214', 'IT05807260285', 'FONDAZIONE ITALIANA PER LA GESTIONE FORESTALE RESPONSABILE ETS', 'FONDAZIONE FSC ITALIA',
   'VIA UGO FOSCOLO 12', 'PADOVA', '35131', 'IT', '45.40797,11.88586', 'Other', 'Italy', 'ITH36')
) as v (cordis_id, vat, legal, short, street, city, postcode, country, geo, activity, region, nuts)
join public.aux_entity_types t on t.name = v.activity
on conflict (cordis_id) do nothing;

-- New participations
insert into public.project_entities (
  project_id, entity_id, type, entity_order, total_cost, ec_contribution, net_ec_contribution, sme, terminated
)
select p.id, e.id, 'participant', v.entity_order, v.cost, v.cost, v.cost, 0, 0
from (values
  ('101093968', '938989101', 62, 68826.05::float8),   -- RESIST / DEPA
  ('101112731', '897743925', 54, 104468.49::float8)   -- CARDIMED / Municipality of West Lesvos
) as v (project, entity, entity_order, cost)
join public.projects_cordis p on p.cordis_id = v.project
join public.entities_cordis e on e.cordis_id = v.entity
on conflict (project_id, entity_id) do nothing;

-- DRYAD: swap FSC Italia, only while the old participation is as reviewed
with old_row as (
  delete from public.project_entities pe
  using public.projects_cordis p, public.entities_cordis e
  where p.id = pe.project_id and e.id = pe.entity_id
    and p.cordis_id = '101156076' and e.cordis_id = '888617680'
    and pe.type = 'participant' and pe.total_cost = 135000 and pe.ec_contribution = 94500
  returning pe.project_id
)
insert into public.project_entities (
  project_id, entity_id, type, entity_order, total_cost, ec_contribution, net_ec_contribution, sme, terminated
)
select o.project_id, e.id, 'participant', 20, 135000, 94500, 94500, 0, 0
from old_row o
join public.entities_cordis e on e.cordis_id = '860218214'
on conflict (project_id, entity_id) do nothing;

update public.mission_actor_entities m
set entity_id = n.id
from public.entities_cordis o, public.entities_cordis n
where m.actor_id = 'X0760' and m.entity_id = o.id
  and o.cordis_id = '888617680' and n.cordis_id = '860218214'
  and not exists (select 1 from public.project_entities pe where pe.entity_id = o.id);

-- Report
select tbl, result, count(*) from refresh_change group by tbl, result order by tbl, result;

select tbl, key, field, old_value, new_value, found_value, result
from refresh_change where result not in ('updated', 'already applied') order by tbl, key, field;

select p.acronym, e.cordis_id, e.short_name, pe.entity_order, pe.total_cost, pe.ec_contribution, m.actor_id
from public.project_entities pe
join public.projects_cordis p on p.id = pe.project_id
join public.entities_cordis e on e.id = pe.entity_id
left join public.mission_actor_entities m on m.entity_id = e.id
where (p.cordis_id, e.cordis_id) in (
  ('101093968', '938989101'), ('101112731', '897743925'), ('101156076', '860218214'), ('101156076', '888617680'))
order by p.acronym, e.cordis_id;

commit;
