# CORDIS refresh — three-way comparison (review list, nothing applied)

Generated 2026-12-22. Read-only: production was exported with `begin read only`; nothing was written anywhere.

**Sources**

- *Sept CSV*: `packages/cordis/data/csv/` — what `cordis:push` originally loaded.
- *Production*: read-only export of `projects_cordis`, `entities_cordis`, `project_entities`, `product_projects` on 2026-12-22.
- *CORDIS now*: `https://cordis.europa.eu/project/id/<id>?format=json`, downloaded 2026-12-22 for the 65 projects in `data/sources.csv`. The `?format=xml` export our pipeline uses now returns 404 for every project, so the JSON export was used, mapped field by field as `parse-xml.ts` does.

**How to read it**

- **Candidate**: production still equals Sept, CORDIS has changed since. These are the values a manual update would touch.
  - *visible*: shown on the public site (names, URL, map position ≥ 2 km, NUTS/ISO codes, activity type, costs, role, project fields).
  - *cosmetic*: only case/whitespace changes, map moves under 2 km, participant order, or a leading zero the Sept load dropped (postcodes, one VAT).
  - *admin-only*: fields only shown in `/admin` (VAT, street, city, postcode, country, region name).
- **Protected**: production differs from Sept, i.e. someone edited it in `/admin`. Never overwritten; listed so you can see whether CORDIS now agrees.

## Summary

| Group | Count |
|---|---|
| Candidates · visible | 180 |
| Candidates · cosmetic | 263 |
| Candidates · admin-only | 91 |
| Protected admin edits | 14 |
| Participations new in CORDIS | 3 |
| Participations gone from CORDIS | 1 |
| Entities new in CORDIS (not in production) | 2 |
| Projects with new publications in CORDIS | 10 (81 publications) |
| Projects with publications gone from CORDIS | 5 (21 publications) |
| Projects in production missing from CORDIS download | 0 |

## 1. Visible candidates · projects (2)

| Record | Field | Sept CSV | Production | CORDIS now | Note |
|---|---|---|---|---|---|
| CARDIMED (101112731) | total_cost | 20807715.55 | 20807715.55 | 20810925.54 |  |
| DesirMED (101112972) | total_cost | 17733793.13 | 17733793.13 | 17499268.13 |  |

## 1. Visible candidates · project_entities (47)

| Record | Field | Sept CSV | Production | CORDIS now | Note |
|---|---|---|---|---|---|
| RESIST / OSC AS (101093968 / 881998109) | total_cost | 2141125 | 2141125 | 1207993.74 |  |
| RESIST / OSC AS (101093968 / 881998109) | ec_contribution | 1498787.5 | 1498787.5 | 845595.62 |  |
| RESIST / OSC AS (101093968 / 881998109) | net_ec_contribution | 905800 | 905800 | 499788.91 |  |
| RESIST / OSC AS (101093968 / 881998109) | terminated | 0 | 0 | 1 |  |
| RESIST / AUGMENTCITY AS (101093968 / 889667511) | net_ec_contribution | 592987.5 | 592987.5 | 345806.71 |  |
| RESIST / AUGMENTCITY AS (101093968 / 889667511) | terminated | 0 | 0 | 1 |  |
| RESIST / NATURSTYRELSEN (101093968 / 890772438) | total_cost | 137500 | 137500 | 68673.95 |  |
| RESIST / NATURSTYRELSEN (101093968 / 890772438) | ec_contribution | 137500 | 137500 | 68673.95 |  |
| RESIST / NATURSTYRELSEN (101093968 / 890772438) | net_ec_contribution | 137500 | 137500 | 68673.95 |  |
| RESIST / NATURSTYRELSEN (101093968 / 890772438) | terminated | 0 | 0 | 1 |  |
| RESIST / VIA UC (101093968 / 987834033) | total_cost | 1179500 | 1179500 | 1994346.48 |  |
| RESIST / VIA UC (101093968 / 987834033) | ec_contribution | 1179500 | 1179500 | 1994346.48 |  |
| RESIST / VIA UC (101093968 / 987834033) | net_ec_contribution | 1179500 | 1179500 | 1994346.48 |  |
| RESIST / REGION MIDTJYLLAND (101093968 / 997381452) | total_cost | 1063750 | 1063750 | 248903.52 |  |
| RESIST / REGION MIDTJYLLAND (101093968 / 997381452) | ec_contribution | 1063750 | 1063750 | 248903.52 |  |
| RESIST / REGION MIDTJYLLAND (101093968 / 997381452) | net_ec_contribution | 1063750 | 1063750 | 248903.52 |  |
| RESIST / REGION MIDTJYLLAND (101093968 / 997381452) | terminated | 0 | 0 | 1 |  |
| CARDIMED / EMPAN (101112731 / 885001423) | sme | 0 | 0 | 1 |  |
| CARDIMED / REGION OF NORTH AEGEAN (101112731 / 887040848) | total_cost | 141625 | 141625 | 37156.51 |  |
| CARDIMED / REGION OF NORTH AEGEAN (101112731 / 887040848) | ec_contribution | 141625 | 141625 | 37156.51 |  |
| CARDIMED / REGION OF NORTH AEGEAN (101112731 / 887040848) | net_ec_contribution | 141625 | 141625 | 37156.51 |  |
| CARDIMED / REGION OF NORTH AEGEAN (101112731 / 887040848) | terminated | 0 | 0 | 1 |  |
| CARDIMED / MARINE CONSERVATION GREECE (101112731 / 91245087… | sme | 0 | 0 | 1 |  |
| CARDIMED / SVI.MED. (101112731 / 953068069) | total_cost | 71250 | 71250 | 76259.99 |  |
| CARDIMED / SVI.MED. (101112731 / 953068069) | ec_contribution | 71250 | 71250 | 76259.99 |  |
| CARDIMED / SVI.MED. (101112731 / 953068069) | net_ec_contribution | 71250 | 71250 | 76259.99 |  |
| CARDIMED / IRIDRA (101112731 / 989813803) | total_cost | 337062.51 | 337062.51 | 347762.51 |  |
| CARDIMED / IRIDRA (101112731 / 989813803) | ec_contribution | 235943.75 | 235943.75 | 243433.76 |  |
| CARDIMED / IRIDRA (101112731 / 989813803) | net_ec_contribution | 235943.75 | 235943.75 | 243433.76 |  |
| CARDIMED / Regione Sicilia (101112731 / 998122338) | total_cost | 42500 | 42500 | 0 |  |
| CARDIMED / Regione Sicilia (101112731 / 998122338) | ec_contribution | 42500 | 42500 | 0 |  |
| CARDIMED / Regione Sicilia (101112731 / 998122338) | net_ec_contribution | 42500 | 42500 | 0 |  |
| CARDIMED / Regione Sicilia (101112731 / 998122338) | terminated | 0 | 0 | 1 |  |
| CARDIMED / UNICT (101112731 / 999874061) | total_cost | 265625 | 265625 | 295625 |  |
| CARDIMED / UNICT (101112731 / 999874061) | ec_contribution | 265625 | 265625 | 295625 |  |
| CARDIMED / UNICT (101112731 / 999874061) | net_ec_contribution | 265625 | 265625 | 295625 |  |
| DesirMED / Climate KIC (101112972 / 878875582) | total_cost | 781750 | 781750 | 547225 |  |
| SpongeWorks / EMLICHHEIM WASTE WATER TREATMENT ASSOCIATION … | total_cost | 537500 | 537500 | 0 |  |
| SpongeWorks / EMLICHHEIM WASTE WATER TREATMENT ASSOCIATION … | ec_contribution | 537500 | 537500 | 0 |  |
| SpongeWorks / EMLICHHEIM WASTE WATER TREATMENT ASSOCIATION … | net_ec_contribution | 537500 | 537500 | 0 |  |
| SpongeWorks / EMLICHHEIM WASTE WATER TREATMENT ASSOCIATION … | terminated | 0 | 0 | 1 |  |
| SpongeWorks / LANDKREIS GRAFSCHAFT BENTHEIM (101156116 / 88… | total_cost | 671250 | 671250 | 993750 |  |
| SpongeWorks / LANDKREIS GRAFSCHAFT BENTHEIM (101156116 / 88… | ec_contribution | 671250 | 671250 | 993750 |  |
| SpongeWorks / LANDKREIS GRAFSCHAFT BENTHEIM (101156116 / 88… | net_ec_contribution | 671250 | 671250 | 993750 |  |
| SpongeWorks / DUTCH WATER AUTHORITY VECHTSTROMEN (101156116… | total_cost | 1246875 | 1246875 | 1461875 |  |
| SpongeWorks / DUTCH WATER AUTHORITY VECHTSTROMEN (101156116… | ec_contribution | 1246875 | 1246875 | 1461875 |  |
| SpongeWorks / DUTCH WATER AUTHORITY VECHTSTROMEN (101156116… | net_ec_contribution | 1246875 | 1246875 | 1461875 |  |

## 1. Visible candidates · entities (131)

| Record | Field | Sept CSV | Production | CORDIS now | Note |
|---|---|---|---|---|---|
| OBEC ABELOVA (876914242) | address_geolocation | 48.2447346,18.1144112 | 48.2447346,18.1144112 | 48.410762804,19.432327971 | 99.2 km |
| SAKIU RAJONO SAVIVALDYBES ADMINISTRACIJA (879301994) | address_geolocation | 54.9588991,23.8883751 | 54.9588991,23.8883751 | 54.956209727,23.043106684 | 54.0 km |
| ASSOCIACAO ESTACAO BIOLOGICA DE MERTOLA (881391762) | related_nuts_code_nuts_code | PT | PT | PT1C2 |  |
| NELEN & SCHUURMANS A-HOLDING BV (883089747) | address_geolocation | 52.0880857,5.0433281 | 52.0880857,5.0433281 | 52.09285102,5.1160736406 | 5.0 km |
| TROODOS DEVELOPMENT COMPANY LTD (883214004) | address_geolocation | 35.11168092973064,33.38267683465508 | 35.11168092973064,33.38267683465508 | 34.9972104,32.8991268 | 45.8 km |
| CIM CAVADO (883229912) | address_geolocation | 41.3775928,-8.4675059 | 41.3775928,-8.4675059 | 41.5532106,-8.425880228 | 19.8 km |
| AXA Climate (883425561) | address_geolocation | 48.8908651,2.3107572 | 48.8908651,2.3107572 | 48.871100991,2.3464869719 | 3.4 km |
| FONDAZIONE ALBERITALIA ETS (884987746) | address_geolocation | 39.5470904,16.3291171 | 39.5470904,16.3291171 | 43.9467632,11.9095554 | 611.2 km |
| EMPAN (885001423) | address_geolocation | 46.603354,1.8883335 | 46.603354,1.8883335 | 43.295549021,5.3875609699 | 459.4 km |
| EMPAN (885001423) | related_nuts_code_nuts_code | ∅ | ∅ | FRL04 |  |
| Statsforvalteren i Trondelag (885005206) | address_geolocation | 64.0722438,11.2201159 | 64.0722438,11.2201159 | 64.00801778,11.501356769 | 15.4 km |
| ODENSE FJORD SAMARBEJDET (885086977) | address_geolocation | 55.385109549999996,10.3528549062516 | 55.385109549999996,10.3528549062516 | 55.3962255,10.3905956 | 2.7 km |
| Zalishchyky city council (885150803) | address_geolocation | 49.4871968,31.2718321 | 49.4871968,31.2718321 | 48.63908702,25.732588007 | 414.3 km |
| ICCREA BANCA S.P.A. (885227336) | address_geolocation | 44.2042475,12.0544258 | 44.2042475,12.0544258 | 41.832995094,12.577904525 | 267.1 km |
| SUSTAINADVISORY S.R.L. (885317352) | address_geolocation | 43.8089134,11.0598074 | 43.8089134,11.0598074 | 43.87081098,11.11322302 | 8.1 km |
| TYRSKY-KONSULTOINTI (885319195) | address_geolocation | 60.1674098,24.9425769 | 60.1674098,24.9425769 | 60.208677803,24.867233115 | 6.2 km |
| VANDCENTER SYD AS (887275879) | address_geolocation | 54.9596431,10.3901211 | 54.9596431,10.3901211 | 55.393224766,10.373069705 | 48.2 km |
| BABEG (887760879) | related_nuts_code_nuts_code | AT130 | AT130 | AT211 |  |
| BIOEAST HUB CR, Z. U. (887901917) | address_geolocation | 50.07429,14.4346 | 50.07429,14.4346 | 50.080487789,14.405236446 | 2.2 km; Sept was a placeholder shared by 3 entities |
| ISZU WATER AND SEWERAGE ADMINISTRATION (891434657) | short_name | ISZU WATER AND SEWERAGE ADMINISTRATION | ISZU WATER AND SEWERAGE ADMINISTRATION | IZSU WATER AND SEWERAGE ADMINISTRATION |  |
| CLIMATE RISK ADVISORY AS (891782596) | address_geolocation | 59.9133301,10.7389701 | 59.9133301,10.7389701 | 59.859118913,10.798389851 | 6.9 km |
| Lemal SP ZOO (892157501) | address_geolocation | 51.4136273,21.1620906 | 51.4136273,21.1620906 | 51.396724238,21.179121119 | 2.2 km |
| URBANEX DOO ZA GRADEVINARSTVO (896192119) | address_geolocation | 43.5132237,16.2462633 | 43.5132237,16.2462633 | 43.5204266,16.459238 | 17.2 km |
| URBANEX DOO ZA GRADEVINARSTVO (896192119) | related_nuts_code_nuts_code | HR034 | HR034 | HR035 |  |
| LIBRA AI TECHONOLOGIES PRIVATE COMPANY (896567509) | legal_name | LIBRA AI TECHNOLOGIES PRIVATE IDIOTIKI KEFALAIOUCHIKI ETAIREIA | LIBRA AI TECHNOLOGIES PRIVATE IDIOTIKI KEFALAIOUCHIKI ETAIREIA | Libra AI Technologies ANONYMI ETAIREIA |  |
| LIBRA AI TECHONOLOGIES PRIVATE COMPANY (896567509) | short_name | LIBRA AI TECHONOLOGIES PRIVATE COMPANY | LIBRA AI TECHONOLOGIES PRIVATE COMPANY | LIBRA AI TECHNLOGIES SOCIETE ANONYME |  |
| D4P (897171237) | address_geolocation | 46.949222,7.44587 | 46.949222,7.44587 | 47.403627014,8.608148428 | 101.3 km |
| BSEC (899127436) | address_geolocation | 41.0096334,28.9651646 | 41.0096334,28.9651646 | 41.1226451,29.04046963 | 14.1 km; Sept was a placeholder shared by 3 entities |
| HELSINKI-UUSIMAA REGIONAL COUNCIL (900476900) | address_geolocation | 60.16952,24.93545 | 60.16952,24.93545 | 60.196949761,24.928001326 | 3.1 km |
| LWCY (907142934) | address_geolocation | 34.6880013,32.9612463 | 34.6880013,32.9612463 | 34.683024988,33.04820296 | 8.0 km |
| MITTETULUNDUSUHING POLLUKULTUURIDEKLASTER (907490485) | address_geolocation | 59.43621,24.74817 | 59.43621,24.74817 | 58.64806,25.03611 | 89.2 km |
| MITTETULUNDUSUHING POLLUKULTUURIDEKLASTER (907490485) | related_nuts_code_nuts_code | EE001 | EE001 | EE004 |  |
| EUROPEAN FEDERATION OF GEOLOGISTSFEDERACION EUROPEA DE GEOL… | legal_name | FEDERATION EUROPEENNE DES GEOLOGUES | FEDERATION EUROPEENNE DES GEOLOGUES | FEDERATION EUROPEENNE DES GEOLOGUES EUROPEAN FEDERATION OF GEOLOGISTS… |  |
| EUROPEAN FEDERATION OF GEOLOGISTSFEDERACION EUROPEA DE GEOL… | short_name | EUROPEAN FEDERATION OF GEOLOGISTSFEDERACION EUROPEA DE GEOLOGOS | EUROPEAN FEDERATION OF GEOLOGISTSFEDERACION EUROPEA DE GEOLOGOS | ∅ |  |
| ADEPORTO - AGÊNCIA DE ENERGIA DO PORTO (909584812) | short_name | ∅ | ∅ | ADEPORTO |  |
| MARINE CONSERVATION GREECE (912450871) | address_geolocation | 38.9953683,21.9877132 | 38.9953683,21.9877132 | 37.445032,25.436729 | 347.1 km; Sept was a placeholder shared by 4 entities |
| MARINE CONSERVATION GREECE (912450871) | related_nuts_code_nuts_code | ∅ | ∅ | EL422 |  |
| IN2 DIGITAL INNOVATIONS GMBH (912518383) | address_geolocation | 52.5177,13.38949 | 52.5177,13.38949 | 47.563052991,9.7053040144 | 610.3 km |
| IN2 DIGITAL INNOVATIONS GMBH (912518383) | related_nuts_code_nuts_code | DE300 | DE300 | DE27A |  |
| INNOV-ACTS LIMITED (913695963) | address_geolocation | 35.1659936,33.3366249 | 35.1659936,33.3366249 | 35.16610198,33.377306989 | 3.7 km |
| CENTER FOR ENERGY, ENVIRONMENT AND RESOURCES - CENER 21 (91… | address_geolocation | 43.8751374,18.40203682841668 | 43.8751374,18.40203682841668 | 43.854461701,18.416373329 | 2.6 km |
| CENTER FOR ENERGY, ENVIRONMENT AND RESOURCES - CENER 21 (91… | related_nuts_code_nuts_code | BA | BA | BA0 |  |
| BASURAMA ASOCIACION (917148969) | address_geolocation | 40.4167047,-3.7035825 | 40.4167047,-3.7035825 | 40.429330911,-3.65200326 | 4.6 km |
| VERBUND VEB (917167593) | legal_name | VERBUND ENERGY4BUSINESS GMBH | VERBUND ENERGY4BUSINESS GMBH | VERBUND Solutions GmbH |  |
| VERBUND VEB (917167593) | short_name | VERBUND VEB | VERBUND VEB | VERBUND Solutions GmbH |  |
| VERBUND VEB (917167593) | address_geolocation | 48.2113066,16.3673437 | 48.2113066,16.3673437 | 48.196911159,16.337954791 | 2.7 km |
| WATERJADE SRL (919124762) | address_geolocation | 46.0932121,11.1187301 | 46.0932121,11.1187301 | 46.06787,11.12108 | 2.8 km |
| KM (919672424) | address_geolocation | 41.0096334,28.9651646 | 41.0096334,28.9651646 | 40.99398888,29.03760068 | 6.3 km; Sept was a placeholder shared by 3 entities |
| GENILLARD & CO GMBH (920168870) | related_nuts_code_nuts_code | DE300 | DE300 | DE212 |  |
| Comune di Cavallino Treporti (920413116) | address_geolocation | 45.4536498,12.454432259295986 | 45.4536498,12.454432259295986 | 45.4725636,12.5122097 | 5.0 km |
| ARSO (920448812) | legal_name | MINISTRSTVO ZA OKOLJE, PODNEBJE IN ENERGIJO, AGENCIJA REPUBLIKE SLOVE… | MINISTRSTVO ZA OKOLJE, PODNEBJE IN ENERGIJO, AGENCIJA REPUBLIKE SLOVE… | MINISTRSTVO ZA OKOLJE IN PROSTOR AGENCIJA REPUBLIKE SLOVENIJE ZA OKOL… |  |
| PLUSVALUE (925581664) | address_geolocation | 51.5073219,-0.1276473 | 51.5073219,-0.1276473 | 51.5279635,-0.0771653 | 4.2 km |
| ENTE PARCO NAZIONALE DELL'APPENNINO TOSCO-EMILIANO (9257389… | address_geolocation | 44.29124685,10.194755387474906 | 44.29124685,10.194755387474906 | 41.90085,12.49035 | 324.6 km |
| ENTE PARCO NAZIONALE DELL'APPENNINO TOSCO-EMILIANO (9257389… | related_nuts_code_nuts_code | ITI11 | ITI11 | ITI43 |  |
| UASZ (926149308) | address_geolocation | 13.0838684,-16.2945899 | 13.0838684,-16.2945899 | 12.569254,-16.2729332 | 57.3 km |
| NATIONAL TERRITORIAL PLANNING AGENCY (926686882) | address_geolocation | 41.31588575,19.900912164461147 | 41.31588575,19.900912164461147 | 41.3275,19.81889 | 7.0 km |
| TAKT-IKI (929371163) | address_geolocation | 42.6978634,23.3221789 | 42.6978634,23.3221789 | 42.673967198,23.369380731 | 4.7 km; Sept was a placeholder shared by 4 entities |
| CCI IG (933126518) | address_geolocation | 15.937239049999999,-61.26720107824494 | 15.937239049999999,-61.26720107824494 | 48.85869,2.33452 | 6759.2 km |
| CIMAC - COMUNIDADE INTERMUNICIPAL DO ALENTEJO CENTRAL (9367… | related_nuts_code_nuts_code | PT | PT | PT1C4 |  |
| VEJLE KOMMUNE (937383072) | address_geolocation | 55.63813115,9.699756477744808 | 55.63813115,9.699756477744808 | 55.710681344,9.5290560599 | 13.4 km |
| ICATALIST (937459605) | address_geolocation | 40.49292,-3.87371 | 40.49292,-3.87371 | 40.546500613,-3.926783252 | 7.5 km |
| E3-MODELLING AE (937657194) | legal_name | E3-MODELLING AE | E3-MODELLING AE | WSP HELLAS MONOPROSOPI ANONYMI ETAIREIA |  |
| E3-MODELLING AE (937657194) | short_name | ∅ | ∅ | WSP HELLAS |  |
| AMB (937664954) | address_geolocation | 41.38879,2.15899 | 41.38879,2.15899 | 41.339078,2.1320511 | 6.0 km |
| SEAE (938113482) | address_geolocation | 39.3262345,-4.8380649 | 39.3262345,-4.8380649 | 39.398883235,-0.396313857 | 381.9 km |
| CDP WW Europe (938217272) | address_geolocation | 52.52437,13.41053 | 52.52437,13.41053 | 52.510860806,13.372005696 | 3.0 km |
| USFQ (938699847) | address_geolocation | -0.22985,-78.52495 | -0.22985,-78.52495 | -0.19530748,-78.4360903 | 10.6 km |
| ZMC (939180676) | address_geolocation | 44.1724166,28.6208196629799 | 44.1724166,28.6208196629799 | 44.177911298,28.652192805 | 2.6 km |
| INSTITUTO POLITÉCNICO DE PORTALEGRE (949379741) | legal_name | INSTITUTO POLITÉCNICO DE PORTALEGRE | INSTITUTO POLITÉCNICO DE PORTALEGRE | UNIVERSIDADE POLITECNICA DE PORTALEGRE |  |
| INSTITUTO POLITÉCNICO DE PORTALEGRE (949379741) | short_name | INSTITUTO POLITÉCNICO DE PORTALEGRE | INSTITUTO POLITÉCNICO DE PORTALEGRE | UNIVERSIDADE POLITECNICA DE PORTALEGRE |  |
| KAJAANI UNIVERSITY OF APPLIED SCIENCES LTD (949621465) | address_geolocation | 64.2841667,27.6875 | 64.2841667,27.6875 | 64.215721299,27.709647458 | 7.7 km |
| AMIGO SRL (949718562) | address_geolocation | 41.9858852,12.4926112 | 41.9858852,12.4926112 | 41.912994912,12.475549082 | 8.2 km |
| AB (949821091) | address_geolocation | 41.5484633,2.0882865 | 41.5484633,2.0882865 | 41.378532956,2.1089440035 | 19.0 km |
| NIEDEROSTERREICHISCHE ENERGIE- UNDUMWELTAGENTUR GMBH (95058… | address_geolocation | 48.178555,16.105452 | 48.178555,16.105452 | 48.206352493,15.625551779 | 35.7 km |
| INETUM ES (950601553) | address_geolocation | 40.4167047,-3.7035825 | 40.4167047,-3.7035825 | 40.499634585,-3.660580797 | 9.9 km |
| IRENA - ISTRIAN REGIONAL ENERGY AGENCY LTD (950650926) | address_geolocation | 45.0791144,14.1563337 | 45.0791144,14.1563337 | 45.090136493,14.122300862 | 2.9 km |
| KAJAANIN KAUPUNKI (951250192) | address_geolocation | 64.2841667,27.6875 | 64.2841667,27.6875 | 64.223879363,27.73316733 | 7.1 km |
| CLEANTECH BULGARIA FOUNDATION (951387835) | address_geolocation | 42.6073975,25.4856617 | 42.6073975,25.4856617 | 43.205079787,23.54950213 | 171.1 km |
| MUNICIPALITY OF CATANIA (952406432) | address_geolocation | 45.29664665,12.034016276732675 | 45.29664665,12.034016276732675 | 37.49223,15.07041 | 903.8 km |
| FIC (952853408) | address_geolocation | 40.4165,-3.70256 | 40.4165,-3.70256 | 40.453714244,-3.717360144 | 4.3 km; Sept was a placeholder shared by 7 entities |
| SVI.MED. (953068069) | address_geolocation | 36.91561815,14.645084751193414 | 36.91561815,14.645084751193414 | 36.922908484,14.721677767 | 6.9 km |
| FUNDACION PATRIMONIO NATURAL DE CASTILLA Y LEON (953071367) | legal_name | FUNDACION PATRIMONIO NATURAL DE CASTILLA Y LEON | FUNDACION PATRIMONIO NATURAL DE CASTILLA Y LEON | FUNDACION DEL PATRIMONIO NATURAL DE CASTILLA Y LEON |  |
| FUNDACION PATRIMONIO NATURAL DE CASTILLA Y LEON (953071367) | short_name | ∅ | ∅ | FPNCYL |  |
| NATURAL ENVIRONMENT AND CLIMATE CHANGE AGENCY (953476342) | address_geolocation | 37.9226935,23.750136050000002 | 37.9226935,23.750136050000002 | 37.995401913,23.778898476 | 8.5 km |
| CTCON (954154469) | address_geolocation | 38.0580379,-1.206233 | 38.0580379,-1.206233 | 38.089622007,-1.221698346 | 3.8 km |
| THE CYPRUS INSTITUTE (965934440) | address_geolocation | 35.17531,33.3642 | 35.17531,33.3642 | 35.142763948,33.379032123 | 3.9 km |
| CESEFOR (973346404) | related_nuts_code_nuts_code | ES417 | ES417 | ES416 |  |
| AYUNTAMIENTO DE MALAGA (983310438) | address_geolocation | 40.41985,-3.70161 | 40.41985,-3.70161 | 36.720531568,-4.414970605 | 416.0 km; Sept was a placeholder shared by 12 entities |
| AYUNTAMIENTO DE MALAGA (983310438) | related_nuts_code_nuts_code | ES300 | ES300 | ES617 |  |
| IPBeja (986224803) | address_geolocation | 37.6596781,-8.6208887 | 37.6596781,-8.6208887 | 38.0123726,-7.8730489 | 76.5 km |
| VIDZEMEPLANNING REGION (986260596) | address_geolocation | 57.3115604,25.2606287 | 57.3115604,25.2606287 | 56.91732905,24.244381584 | 75.4 km |
| IPCB (986762086) | legal_name | INSTITUTO POLITECNICO DE CASTELO BRANCO | INSTITUTO POLITECNICO DE CASTELO BRANCO | UNIVERSIDADE POLITECNICA DE CASTELO BRANCO |  |
| IPCB (986762086) | short_name | IPCB | IPCB | UPCB |  |
| TERRA SPATIUM GEOINFORMATION ANDSPACE PRODUCTS AND SERVICES… | address_geolocation | 39.2932397,23.1428984 | 39.2932397,23.1428984 | 37.871524556,23.858606188 | 169.9 km |
| LNEG (994187921) | address_geolocation | 41.1934395,-8.6077323 | 41.1934395,-8.6077323 | 41.21860146,-8.611384255 | 2.8 km |
| LNEG (994187921) | related_nuts_code_nuts_code | PT | PT | PT11A |  |
| TELESTO INFORMATION AND COMMUNICATION TECHNOLOGIES (9961259… | related_nuts_code_nuts_code | EL301 | EL301 | EL303 |  |
| BUU (997723959) | related_nuts_code_nuts_code | TR | TR | TR411 |  |
| CATEC (998189850) | address_geolocation | 40.41985,-3.70161 | 40.41985,-3.70161 | 37.431882246,-5.859458347 | 381.1 km; Sept was a placeholder shared by 12 entities |
| CATEC (998189850) | related_nuts_code_nuts_code | ES | ES | ES618 |  |
| SOLAGRO ASSOCIATION (998239805) | legal_name | SOLAGRO ASSOCIATION | SOLAGRO ASSOCIATION | SOLAGRO |  |
| ICLEI EURO (998341364) | address_geolocation | 52.5177,13.38949 | 52.5177,13.38949 | 47.998198992,7.8535769823 | 637.9 km |
| ICLEI EURO (998341364) | related_nuts_code_nuts_code | DE300 | DE300 | DE131 |  |
| UNSYD (998403929) | address_geolocation | -33.86785,151.20732 | -33.86785,151.20732 | -33.88451833,151.18321241 | 2.9 km |
| Mendelova univerzita v Brně (998813075) | address_geolocation | 50.07429,14.4346 | 50.07429,14.4346 | 49.210209283,16.615877159 | 184.1 km; Sept was a placeholder shared by 3 entities |
| Mendelova univerzita v Brně (998813075) | related_nuts_code_nuts_code | CZ010 | CZ010 | CZ064 |  |
| CREAF - CERCA (998880005) | address_geolocation | 40.41985,-3.70161 | 40.41985,-3.70161 | 41.5042213,2.1000809 | 501.7 km; Sept was a placeholder shared by 12 entities |
| CREAF - CERCA (998880005) | related_nuts_code_nuts_code | ES300 | ES300 | ES511 |  |
| HEREON (999507401) | address_geolocation | 53.43575,10.3779 | 53.43575,10.3779 | 53.403637429,10.426634341 | 4.8 km |
| AZTI (999514385) | address_geolocation | 40.41985,-3.70161 | 40.41985,-3.70161 | 43.3953415,-2.696367 | 341.1 km; Sept was a placeholder shared by 12 entities |
| AZTI (999514385) | related_nuts_code_nuts_code | ES300 | ES300 | ES213 |  |
| CIRCE (999516907) | address_geolocation | 41.65606,-0.87734 | 41.65606,-0.87734 | 41.669681297,-0.900881924 | 2.5 km |
| THE REGIONAL DEVELOPMENT AGENCY ADR CENTRU RDA CENTRU (9995… | address_geolocation | 45.4180585,26.3019988 | 45.4180585,26.3019988 | 46.069499263,23.57771557 | 223.5 km |
| TECNALIA (999604110) | address_geolocation | 43.2916949,-2.885882 | 43.2916949,-2.885882 | 43.286458595,-1.985466835 | 72.9 km |
| UVIGO (999630494) | address_geolocation | 40.41985,-3.70161 | 40.41985,-3.70161 | 42.1717757,-8.6801005 | 459.2 km; Sept was a placeholder shared by 12 entities |
| UVIGO (999630494) | related_nuts_code_nuts_code | ES300 | ES300 | ES114 |  |
| UVIC-UCC (999837977) | address_geolocation | 40.41985,-3.70161 | 40.41985,-3.70161 | 41.93131486,2.2459905512 | 525.3 km; Sept was a placeholder shared by 12 entities |
| UVIC-UCC (999837977) | related_nuts_code_nuts_code | ES300 | ES300 | ES511 |  |
| UNIVERSIDAD DE LAS ISLAS BALEARES (999846707) | address_geolocation | 40.41985,-3.70161 | 40.41985,-3.70161 | 39.587585363,2.6503210727 | 548.8 km; Sept was a placeholder shared by 12 entities |
| UNIVERSIDAD DE LAS ISLAS BALEARES (999846707) | related_nuts_code_nuts_code | ES300 | ES300 | ES532 |  |
| LIU (999852236) | address_geolocation | 58.398095,15.5765436 | 58.398095,15.5765436 | 58.4187012,15.6229248 | 3.5 km |
| UROS (999852430) | legal_name | UNIVERSITAET ROSTOCK | UNIVERSITAET ROSTOCK | UNIVERSITAT ROSTOCK |  |
| UEx (999858832) | address_geolocation | 38.87789,-6.97061 | 38.87789,-6.97061 | 38.885454251,-7.008853223 | 3.4 km |
| UCO (999872703) | address_geolocation | 40.41985,-3.70161 | 40.41985,-3.70161 | 37.884912588,-4.787334141 | 297.0 km; Sept was a placeholder shared by 12 entities |
| UCO (999872703) | related_nuts_code_nuts_code | ES300 | ES300 | ES613 |  |
| UNIPV (999893752) | address_geolocation | 45.201910597,9.1397464132 | 45.201910597,9.1397464132 | 45.186747189,9.1558602029 | 2.1 km |
| AAU (999904034) | address_geolocation | 57.048,9.9187 | 57.048,9.9187 | 57.013960461,9.9844693346 | 5.5 km |
| ULIEGE (999976105) | address_geolocation | 50.84773,4.35718 | 50.84773,4.35718 | 50.640782183,5.5763438929 | 88.8 km; Sept was a placeholder shared by 4 entities |
| ULIEGE (999976105) | related_nuts_code_nuts_code | BE100 | BE100 | BE332 |  |
| CSIC (999991722) | address_geolocation | 40.4165,-3.70256 | 40.4165,-3.70256 | 40.441188119,-3.687579159 | 3.0 km; Sept was a placeholder shared by 7 entities |
| HELMHOLTZ-ZENTRUM FUR UMWELTFORSCHUNG GMBH - UFZ (999994632) | address_geolocation | 51.33962,12.37129 | 51.33962,12.37129 | 51.351722512,12.428913932 | 4.2 km |

## 2. Participations added or removed in CORDIS

These need an insert/delete in `project_entities` (and a new `entities_cordis` row when the entity is new), not an update.

**New in CORDIS**

| Project | Entity | Role | Total cost | EC contribution | Entity exists in production |
|---|---|---|---|---|---|
| RESIST (101093968) | DEPA (938989101) | participant | 68826.05 | 68826.05 | no |
| CARDIMED (101112731) | MUNICIPALITY OF WEST LESVOS (897743925) | participant | 104468.49 | 104468.49 | yes |
| DRYAD (101156076) | FONDAZIONE FSC ITALIA (860218214) | participant | 135000 | 94500 | no |

**Gone from CORDIS** (in production, not in CORDIS now)

| Project | Entity | In Sept CSV |
|---|---|---|
| DRYAD (101156076) | FSC Italia (888617680) | yes |

> DRYAD: *FSC Italia* (888617680) gone and *FONDAZIONE FSC ITALIA* (860218214) new looks like the same partner re-registered under a new CORDIS id. Decide whether to swap the participation or keep the old entity.

## 3. Protected admin edits (14)

| Record | Field | Sept CSV | Production | CORDIS now | Note |
|---|---|---|---|---|---|
| Ethniki AEEGA (884881725) | address_geolocation | ∅ | 37.9839412,23.7283052 | ∅ |  |
| KLP (885152743) | address_geolocation | ∅ | 59.908265,10.75718 | 59.90826528,10.757180225 |  |
| CANTINA TOBLINO SCA (891614689) | address_geolocation | ∅ | 46.0439503,10.9564901 | 46.042979508,10.961057431 |  |
| Dark Matter Laboratories B.V. (897764683) | short_name | ∅ | Dark Matter Laboratories B.V. | ∅ |  |
| CITIES NETWORK FOR SUSTAINABLE DEVELOPMENT AND CIRCULAR ECO… | short_name | ∅ | CITIES NETWORK FOR SUSTAINABLE DEVELOPMENT AND CIRCULAR ECONOMY | ∅ |  |
| GfG Genossenschaft für Gemeinwohl eG (930109915) | short_name | ∅ | GfG Genossenschaft für Gemeinwohl eG | ∅ |  |
| Riga Energy Agency (REA) (937861670) | legal_name | "RIGA MUNICIPAL AGENCY ""RIGA ENERGY AGENCY""" | RIGA MUNICIPAL AGENCY "RIGA ENERGY AGENCY" | RIGA MUNICIPAL AGENCY "RIGA ENERGY AGENCY" | double-quote fix, not an /admin edit |
| MAJOR DEVELOPMENT AGENCY THESSALONIKI SA - ORGANIZATION FOR… | short_name | ∅ | MAJOR DEVELOPMENT AGENCY THESSALONIKI SA - ORGANIZATION FOR LOCAL DEV… | ∅ |  |
| WS (952516430) | short_name | ∅ | WS | ∅ |  |
| DEPARTAMENT DE TERRITORI, HABITATGE I TRANSICIO ECOLOGICA (… | short_name | ∅ | DEPARTAMENT DE TERRITORI, HABITATGE I TRANSICIO ECOLOGICA | ∅ |  |
| THE CYPRUS INSTITUTE (965934440) | short_name | ∅ | THE CYPRUS INSTITUTE | ∅ |  |
| UC (999880075) | short_name | ∅ | UC | ∅ |  |
| NCSR "D" (999978239) | legal_name | "NATIONAL CENTER FOR SCIENTIFIC RESEARCH ""DEMOKRITOS""" | NATIONAL CENTER FOR SCIENTIFIC RESEARCH "DEMOKRITOS" | NATIONAL CENTER FOR SCIENTIFIC RESEARCH "DEMOKRITOS" | double-quote fix, not an /admin edit |
| NCSR "D" (999978239) | short_name | "NCSR ""D""" | NCSR "D" | NCSR "D" | double-quote fix, not an /admin edit |

## 4. Publications

Publications are not part of the value-by-value update; listed for information. `gone` only counts publications that came from the Sept load.

| Project | New in CORDIS | Gone from CORDIS |
|---|---|---|
| MIRACA (101093854) | 17 | 0 |
| CLIMAS (101094021) | 0 | 1 |
| ClimEmpower (101112728) | 4 | 0 |
| SpongeScapes (101112738) | 10 | 0 |
| LAND4CLIMATE (101112781) | 6 | 0 |
| NBRACER (101112836) | 14 | 0 |
| NATALIE (101112859) | 0 | 1 |
| SOTERIA (101112867) | 0 | 1 |
| MountResilience (101112876) | 8 | 0 |
| SpongeBoost (101112906) | 9 | 0 |
| OCEANIDS (101112919) | 0 | 6 |
| DesirMED (101112972) | 9 | 0 |
| healthRiskADAPT (101157458) | 0 | 12 |
| Med-IREN (101157707) | 3 | 0 |
| BLOSSOM (101214563) | 1 | 0 |

## 5. Cosmetic candidates (263)

| Record | Field | Sept CSV | Production | CORDIS now | Note |
|---|---|---|---|---|---|
| Parco Nazionale delle Foreste Casentinesi, Monte Falterona … | address_geolocation | 43.7887437,11.7207709 | 43.7887437,11.7207709 | 43.788650732,11.720872849 | 0.0 km |
| Gemeinsame Region Bucklige Welt - Wechselland (876623145) | address_geolocation | 47.60000565,16.196956426208097 | 47.60000565,16.196956426208097 | 47.60001928,16.197024154 | 0.0 km |
| MUNICIPALITY OF SOFADES (876910362) | address_geolocation | 39.3375294,22.0971809 | 39.3375294,22.0971809 | 39.337667796,22.096849707 | 0.0 km |
| EUSKALMET (877276828) | address_postal_code | 1010 | 1010 | 01010 | leading zero lost in Sept load |
| COMUNE DI ALGHERO (877936816) | address_geolocation | 40.5588807,8.3152883 | 40.5588807,8.3152883 | 40.558364787,8.3156364269 | 0.1 km |
| COMUNE DI ALGHERO (877936816) | address_postal_code | 7041 | 7041 | 07041 | leading zero lost in Sept load |
| UNIA regionalnych zdruzení vlastníkov nestatnych lesov Slov… | address_geolocation | 49.2246073,18.5584577 | 49.2246073,18.5584577 | 49.2231897,18.5584905 | 0.2 km |
| ACEA ATO5 (879064344) | address_postal_code | 3100 | 3100 | 03100 | leading zero lost in Sept load |
| MACS (879560208) | address_postal_code | 8017 | 8017 | 08017 | leading zero lost in Sept load |
| VILNIAUS MIESTO SAVIVALDYBES VISUOMENES SVEIKATOS BIURAS (8… | address_postal_code | 3100 | 3100 | 03100 | leading zero lost in Sept load |
| KLP Skadeforsikring AS (879901842) | address_postal_code | 191 | 191 | 0191 | leading zero lost in Sept load |
| CONSEJERIA DE GESTION FORESTAL Y MUNDO RURAL (879924928) | address_postal_code | 6800 | 6800 | 06800 | leading zero lost in Sept load |
| ELIS Innovation Hub srl (880394311) | address_postal_code | 159 | 159 | 00159 | leading zero lost in Sept load |
| . (880735945) | address_postal_code | 10073 | 10073 | 010073 | leading zero lost in Sept load |
| ADMINISTRATIA DOMENIULUI PUBLIC SECTOR 2 (880859717) | address_postal_code | 23254 | 23254 | 023254 | leading zero lost in Sept load |
| Americares Foundation Inc. (881117058) | vat_number | 61008595 | 61008595 | 061008595 | leading zero lost in Sept load |
| Americares Foundation Inc. (881117058) | address_postal_code | 6902 | 6902 | 06902 | leading zero lost in Sept load |
| ASSOCIACAO ESTACAO BIOLOGICA DE MERTOLA (881391762) | address_geolocation | 37.6377859,-7.6632213 | 37.6377859,-7.6632213 | 37.638844505,-7.662009981 | 0.2 km |
| LIA-GIP D' OCCITANIE (881392247) | address_geolocation | 43.5351336,1.4857078 | 43.5351336,1.4857078 | 43.535752992,1.4855530306 | 0.1 km |
| LUONTOA (881485561) | address_geolocation | 60.182129089,24.947599976 | 60.182129089,24.947599976 | 60.183394128,24.960307109 | 0.7 km |
| LUONTOA (881485561) | address_postal_code | 530 | 530 | 00530 | leading zero lost in Sept load |
| SECTORUL 4 AL MUNICIPIULUI BUCURESTI (883394715) | address_postal_code | 40532 | 40532 | 040532 | leading zero lost in Sept load |
| JAVNA USTANOVA AGENCIJA ZA UPRAVLJANJE ZASTICENIM PRIRODNIM… | address_geolocation | 45.559689500000005,18.675918440045585 | 45.559689500000005,18.675918440045585 | 45.559653158,18.675986938 | 0.0 km |
| HOLLAND FARMING AGRO (883848578) | address_postal_code | 50542 | 50542 | 050542 | leading zero lost in Sept load |
| ASOCIATIA CLIMATO SFERA (883921619) | address_postal_code | 11684 | 11684 | 011684 | leading zero lost in Sept load |
| GEOSPHERE AUSTRIA (883926178) | address_geolocation | 48.2485021,16.3556787 | 48.2485021,16.3556787 | 48.248809766,16.355311953 | 0.0 km |
| NHOOD SERVICES ROMANIA SRL (884283914) | address_postal_code | 11745 | 11745 | 011745 | leading zero lost in Sept load |
| BANCA ETICA BPE (884880852) | address_geolocation | 45.41356605,11.891432980310437 | 45.41356605,11.891432980310437 | 45.416250781,11.878627991 | 1.0 km |
| MAELAB (884944387) | address_geolocation | 48.5757944,7.6871359 | 48.5757944,7.6871359 | 48.575749001,7.6870849764 | 0.0 km |
| Toretei Srl (885036634) | address_geolocation | 41.9287259,12.4930476 | 41.9287259,12.4930476 | 41.928233882,12.493057369 | 0.1 km |
| Toretei Srl (885036634) | address_postal_code | 197 | 197 | 00197 | leading zero lost in Sept load |
| Landesamt für Umweltschutz Sachsen-Anhalt (885046819) | address_postal_code | 6116 | 6116 | 06116 | leading zero lost in Sept load |
| Gjensidige Insurance ASA (885046916) | address_postal_code | 106 | 106 | 0106 | leading zero lost in Sept load |
| KLP (885152743) | address_postal_code | 191 | 191 | 0191 | leading zero lost in Sept load |
| ICCREA BANCA S.P.A. (885227336) | address_postal_code | 178 | 178 | 00178 | leading zero lost in Sept load |
| LähiTapiola Palvelut Oy (885290289) | address_geolocation | 60.170508049999995,24.803361001270552 | 60.170508049999995,24.803361001270552 | 60.17027427,24.803707006 | 0.0 km |
| LähiTapiola Palvelut Oy (885290289) | address_postal_code | 2100 | 2100 | 02100 | leading zero lost in Sept load |
| TYRSKY-KONSULTOINTI (885319195) | address_postal_code | 350 | 350 | 00350 | leading zero lost in Sept load |
| MITIGRATE AS (885638034) | address_postal_code | 349 | 349 | 0349 | leading zero lost in Sept load |
| PORT OF HELSINKI HELSINGFORS HAMN (885707292) | address_postal_code | 141 | 141 | 00141 | leading zero lost in Sept load |
| DRAKOPOULOS SI ASOCIATII (885718059) | address_postal_code | 30167 | 30167 | 030167 | leading zero lost in Sept load |
| ZAGORJE DEVELOPMENT AGENCY (886318101) | address_geolocation | 46.1550208,15.8738792 | 46.1550208,15.8738792 | 46.15877915,15.873934392 | 0.4 km |
| Banskobystrický samosprávny kraj (887161128) | address_geolocation | 48.7363056,19.1458275 | 48.7363056,19.1458275 | 48.736074231,19.145864024 | 0.0 km |
| NELEN & SCHUURMANS TECHNOLOGY BV (887451740) | address_geolocation | 52.0928695,5.116119432468736 | 52.0928695,5.116119432468736 | 52.09285102,5.1160736406 | 0.0 km |
| BABEG (887760879) | address_geolocation | 46.6233369,14.3140319 | 46.6233369,14.3140319 | 46.623599686,14.314106216 | 0.0 km |
| FONDUL ROMAN PENTRU EFICIENTA ENERGIEI (888171771) | address_postal_code | 20312 | 20312 | 020312 | leading zero lost in Sept load |
| CONFAGRICOLTURA NUORO OGLIASTRA (888539207) | address_postal_code | 8100 | 8100 | 08100 | leading zero lost in Sept load |
| CHAMBRE D'AGRICULTURE DE L'ARIEGE (888650369) | address_postal_code | 9000 | 9000 | 09000 | leading zero lost in Sept load |
| CRISISOFT (890635668) | address_postal_code | 3400 | 3400 | 03400 | leading zero lost in Sept load |
| NELEN & SCHUURMANS CONSULTANCY BV (890715111) | address_geolocation | 52.0928695,5.116119432468736 | 52.0928695,5.116119432468736 | 52.09285102,5.1160736406 | 0.0 km |
| ESBJERG KOMMUNE (890735287) | address_geolocation | 55.472298,8.453135 | 55.472298,8.453135 | 55.472298216,8.4531353547 | 0.0 km |
| ENRICH GLOBAL (890805515) | address_postal_code | 6560 | 6560 | 06560 | leading zero lost in Sept load |
| EMPOWER INSIGHT (FRANCE) (891569390) | address_geolocation | 43.9507269,4.8449731 | 43.9507269,4.8449731 | 43.950671993,4.8454400081 | 0.0 km |
| VERBAND KOMMUNALER UNTERNEHMEN EV (891632925) | address_geolocation | 52.5285625,13.3767164 | 52.5285625,13.3767164 | 52.528509825,13.376725881 | 0.0 km |
| INSTITUT MUNICIPAL D URBANISME (891703056) | address_postal_code | 8020 | 8020 | 08020 | leading zero lost in Sept load |
| TROMS OG FINNMARK FYLKESKOMMUNE (892096779) | address_geolocation | 69.6444816,18.9453845 | 69.6444816,18.9453845 | 69.644481628,18.945384491 | 0.0 km |
| CREATIVE CLIMATE CITIES (893633841) | address_geolocation | 52.508050898,13.329194539 | 52.508050898,13.329194539 | 52.505456657,13.336273559 | 0.6 km |
| LOBELIA (894026012) | address_postal_code | 8005 | 8005 | 08005 | leading zero lost in Sept load |
| ReonHydor (894895326) | address_geolocation | 39.6383092,22.4160706 | 39.6383092,22.4160706 | 39.639778093,22.417841477 | 0.2 km |
| DEPARTAMENTO DE MEDIO AMBIENTE Y TURISMO - GOBIERNO DE ARAG… | address_geolocation | 41.65272895,-0.8769063497176873 | 41.65272895,-0.8769063497176873 | 41.652779669,-0.876943899 | 0.0 km |
| CMMI CYPRUS MARINE AND MARITIME INSTITUTE (899786163) | address_geolocation | 34.92291,33.6233 | 34.92291,33.6233 | 34.913055005,33.637390991 | 1.7 km |
| RESOURCE ENVIRONMENT AND CLIMATE (900031573) | address_postal_code | 6510 | 6510 | 06510 | leading zero lost in Sept load |
| EDC DEBRECEN VAROS ES GAZDASAGFEJLESZTESI KOZPONT NONPROFIT… | address_geolocation | 47.5275446,21.6206146 | 47.5275446,21.6206146 | 47.527528893,21.620567963 | 0.0 km |
| KEHA-CENTRE (900395420) | address_geolocation | 61.6868055,27.2756838 | 61.6868055,27.2756838 | 61.687888122,27.269994424 | 0.3 km |
| HELSINKI-UUSIMAA REGIONAL COUNCIL (900476900) | address_postal_code | 240 | 240 | 00240 | leading zero lost in Sept load |
| LUCIA SEEL INTERNATIONAL CONSULTING GMBH (900638308) | address_geolocation | 48.302084750000006,14.269276383558314 | 48.302084750000006,14.269276383558314 | 48.302065152,14.269309805 | 0.0 km |
| BLUE GOLD SRL (900826682) | address_geolocation | 45.4511547,9.1799266 | 45.4511547,9.1799266 | 45.447753619,9.179698587 | 0.4 km |
| MULTICRITERI-MCRIT AIE (900981203) | address_postal_code | 8005 | 8005 | 08005 | leading zero lost in Sept load |
| BUCHAREST NATURE PARK ASSOCIATION (901323613) | address_postal_code | 50586 | 50586 | 050586 | leading zero lost in Sept load |
| BLOXHUB (902877359) | address_geolocation | 55.672104,12.578912 | 55.672104,12.578912 | 55.67210397,12.578911945 | 0.0 km |
| Javna ustanova za upravljanje zasticenim dijelovima prirode… | address_geolocation | 46.1657676,15.920716146983825 | 46.1657676,15.920716146983825 | 46.165775566,15.920730473 | 0.0 km |
| Water & Energy Intelligence B.V. (904326927) | address_geolocation | 51.98769685,4.376983897147495 | 51.98769685,4.376983897147495 | 51.987448378,4.3770570794 | 0.0 km |
| PUBLIC INSTITUTIONFOR THE DEVELOPMENT OF THE MEDIMURJE COUN… | address_geolocation | 46.3911574,16.44805700591132 | 46.3911574,16.44805700591132 | 46.391664001,16.446970243 | 0.1 km |
| Senatsverwaltung für Mobilität, Verkehr, Klimaschutz und Um… | address_geolocation | 52.5132378,13.4159972 | 52.5132378,13.4159972 | 52.513227939,13.415723691 | 0.0 km |
| DEMOS RESEARCH INSTITUTE (906147035) | address_postal_code | 100 | 100 | 00100 | leading zero lost in Sept load |
| ASSOCIACIO REVOLVE MEDITERRANEO (907047195) | address_postal_code | 8018 | 8018 | 08018 | leading zero lost in Sept load |
| JELGAVAS DIGITALAIS CENTRS (907081727) | address_geolocation | 56.6452101,23.71073219155133 | 56.6452101,23.71073219155133 | 56.65,23.71278 | 0.5 km |
| PLAN ESTRATEGIC METROPOLITA DE BARCELONA (907143613) | address_postal_code | 8027 | 8027 | 08027 | leading zero lost in Sept load |
| CONSORCI BESOS TORDERA (907678859) | address_postal_code | 8403 | 8403 | 08403 | leading zero lost in Sept load |
| ATMO AUVERGNE RHONE ALPES (908292384) | address_geolocation | 45.7384474,4.9318048 | 45.7384474,4.9318048 | 45.73844699,4.9318049592 | 0.0 km |
| ADEPORTO - AGÊNCIA DE ENERGIA DO PORTO (909584812) | address_geolocation | 41.14961,-8.61099 | 41.14961,-8.61099 | 41.153413393,-8.61131729 | 0.4 km; Sept was a placeholder shared by 4 entities |
| AIDEAS OU (911244676) | address_geolocation | 59.43621,24.74817 | 59.43621,24.74817 | 59.43795816,24.758550341 | 0.6 km |
| VZS (912219914) | address_postal_code | 4109 | 4109 | 04109 | leading zero lost in Sept load |
| ASL ROMA 1 (912924134) | address_postal_code | 198 | 198 | 00198 | leading zero lost in Sept load |
| AGENZIA FORESTAS - FORESTAS AGENCY (915866629) | address_geolocation | 39.2270384,9.1095224 | 39.2270384,9.1095224 | 39.227038179,9.1095216056 | 0.0 km |
| AGENZIA FORESTAS - FORESTAS AGENCY (915866629) | address_postal_code | 9123 | 9123 | 09123 | leading zero lost in Sept load |
| ROHEALTH - HEALTH AND BIOECONOMY CLUSTER (916073433) | address_postal_code | 10731 | 10731 | 010731 | leading zero lost in Sept load |
| ENGITEC SYSTEMS INTERNATIONAL LIMITED (916720132) | address_geolocation | 34.68406,33.03794 | 34.68406,33.03794 | 34.69767,33.0355456 | 1.5 km |
| CONSORCI DEL BESOS (917739408) | address_postal_code | 8930 | 8930 | 08930 | leading zero lost in Sept load |
| AGENCIA PORTUGUESA DO AMBIENTE IP (917950286) | address_geolocation | 38.736967669,-9.206814289 | 38.736967669,-9.206814289 | 38.738057981,-9.206489832 | 0.1 km |
| CAMBERA (918145741) | address_geolocation | 43.259072849999995,-4.266472145922846 | 43.259072849999995,-4.266472145922846 | 43.25963,-4.265683 | 0.1 km |
| DEPARTAMENT DE LA PRESIDENCIA - GENERALITAT DE CATALUNYA (9… | address_postal_code | 8002 | 8002 | 08002 | leading zero lost in Sept load |
| NATUR IM GARTEN GMBH (919927825) | address_geolocation | 48.32957845,16.034789201831686 | 48.32957845,16.034789201831686 | 48.328482312,16.03648112 | 0.2 km |
| GENILLARD & CO GMBH (920168870) | address_geolocation | 48.1461389,11.6037343 | 48.1461389,11.6037343 | 48.146156011,11.603714978 | 0.0 km |
| CONSEJERIA DE AGRICULTURA, GANADERIA Y MEDIO NATURAL - JUNT… | address_postal_code | 6800 | 6800 | 06800 | leading zero lost in Sept load |
| MEDSEA (927784243) | address_postal_code | 9127 | 9127 | 09127 | leading zero lost in Sept load |
| EURECAT (928030235) | address_postal_code | 8290 | 8290 | 08290 | leading zero lost in Sept load |
| INTERNATIONAL MARINE CENTRE (928046531) | address_postal_code | 9010 | 9010 | 09010 | leading zero lost in Sept load |
| BUDAPEST ASSOCIATION OF PERSONS WITH DISABILITY (928623875) | address_geolocation | 47.5171699,19.0560034 | 47.5171699,19.0560034 | 47.517076911,19.056057799 | 0.0 km |
| STICHTING CLIMATE ADAPTATION SERVICES (929362239) | address_geolocation | 52.2635434,5.1629973 | 52.2635434,5.1629973 | 52.263543784,5.1629972109 | 0.0 km |
| WATER ENVIRONMENT AND BEYOND (WE&B) SCCL (929744807) | address_postal_code | 8172 | 8172 | 08172 | leading zero lost in Sept load |
| IFC (929853350) | address_postal_code | 8007 | 8007 | 08007 | leading zero lost in Sept load |
| COUNTY COUNCIL OF AVILA (930696183) | address_postal_code | 5001 | 5001 | 05001 | leading zero lost in Sept load |
| CAMARA MUNICIPAL DE SETUBAL (932749285) | address_geolocation | 38.52432875,-8.892627769970703 | 38.52432875,-8.892627769970703 | 38.524474684,-8.892307103 | 0.0 km |
| VTT (932760440) | address_postal_code | 2150 | 2150 | 02150 | leading zero lost in Sept load |
| PRIVATE SCIENTIFIC INSTITUTION, INSTITUTE FOR RESEARCH IN E… | address_geolocation | 41.9960924,21.4316495 | 41.9960924,21.4316495 | 41.99646,21.43141 | 0.0 km |
| LUKE (934887262) | address_postal_code | 790 | 790 | 00790 | leading zero lost in Sept load |
| IRIDEON S.L. (935861045) | address_postal_code | 8029 | 8029 | 08029 | leading zero lost in Sept load |
| NORWEGIAN ENVIRONMENT AGENCY (936105873) | address_geolocation | 63.438414,10.40056 | 63.438414,10.40056 | 63.438414234,10.40056 | 0.0 km |
| CIMAC - COMUNIDADE INTERMUNICIPAL DO ALENTEJO CENTRAL (9367… | address_geolocation | 38.5677923,-7.909230035497835 | 38.5677923,-7.909230035497835 | 38.56807634,-7.909422072 | 0.0 km |
| CANKAYA MUNICIPALITY (937224574) | address_postal_code | 6420 | 6420 | 06420 | leading zero lost in Sept load |
| TORBAY COUNCIL (937252025) | address_geolocation | 50.4652392,-3.521136 | 50.4652392,-3.521136 | 50.468531,-3.531933 | 0.8 km |
| AMB (937664954) | address_postal_code | 8040 | 8040 | 08040 | leading zero lost in Sept load |
| CAMBIAMO SOCIEDAD COOPERATIVA MADRILENA (938047328) | address_geolocation | 40.4165,-3.70256 | 40.4165,-3.70256 | 40.411765124,-3.698329871 | 0.6 km; Sept was a placeholder shared by 7 entities |
| VMSA (938727492) | address_postal_code | 9601 | 9601 | 09601 | leading zero lost in Sept load |
| SCIENTIFIC RESEARCH CENTRE BISTRA PTUJ (940021472) | address_geolocation | 46.420219700000004,15.87011913846154 | 46.420219700000004,15.87011913846154 | 46.420199604,15.87008735 | 0.0 km |
| EMUASA (943824454) | address_geolocation | 37.9929043,-1.1301125 | 37.9929043,-1.1301125 | 37.993192611,-1.130597033 | 0.1 km |
| INFRAS AG (944939857) | address_geolocation | 47.362127,8.5139441 | 47.362127,8.5139441 | 47.362173767,8.5143619722 | 0.0 km |
| IFOK GmbH (945145400) | address_geolocation | 49.688089250000004,8.607872499635508 | 49.688089250000004,8.607872499635508 | 49.68369,8.61839 | 0.9 km |
| CERM-MTer (945228529) | address_geolocation | 42.00002005,2.2841079368597184 | 42.00002005,2.2841079368597184 | 41.999944794,2.2836073592 | 0.0 km |
| CERM-MTer (945228529) | address_postal_code | 8560 | 8560 | 08560 | leading zero lost in Sept load |
| DARPA (947904080) | address_postal_code | 8007 | 8007 | 08007 | leading zero lost in Sept load |
| EMBUILD (948053945) | address_geolocation | 50.8462133,4.3693974 | 50.8462133,4.3693974 | 50.846213284,4.3693974448 | 0.0 km |
| AMIGO SRL (949718562) | address_postal_code | 196 | 196 | 00196 | leading zero lost in Sept load |
| AB (949821091) | address_postal_code | 8028 | 8028 | 08028 | leading zero lost in Sept load |
| RESILIENCE GUARD (949987737) | address_geolocation | 47.1951,8.48581 | 47.1951,8.48581 | 47.187990778,8.481354289 | 0.9 km |
| RAZVOJNI CENTER MURSKA SOBOTA (950034976) | address_geolocation | 46.6627639,16.16422293194615 | 46.6627639,16.16422293194615 | 46.662499638,16.163923599 | 0.0 km |
| ENERGIES 2050 (950510179) | address_postal_code | 6410 | 6410 | 06410 | leading zero lost in Sept load |
| ENVIRONMENTAL ACTION GERMANY (950599031) | address_geolocation | 47.75163125,8.955182182728375 | 47.75163125,8.955182182728375 | 47.74194,8.97098 | 1.6 km |
| ACEA ATO2 SPA (950742785) | address_geolocation | 41.8729401,12.48418528609705 | 41.8729401,12.48418528609705 | 41.875671219,12.480479066 | 0.4 km |
| ACEA ATO2 SPA (950742785) | address_postal_code | 154 | 154 | 00154 | leading zero lost in Sept load |
| AJUNTAMENT DE GRANOLLERS (950897306) | address_postal_code | 8401 | 8401 | 08401 | leading zero lost in Sept load |
| LWK NIEDERSACHSEN (950934360) | address_geolocation | 53.151799,8.2075867 | 53.151799,8.2075867 | 53.151035995,8.2077600007 | 0.1 km |
| FUNDECYT PCTEX (951026025) | address_geolocation | 38.87789,-6.97061 | 38.87789,-6.97061 | 38.8785497,-6.9701578 | 0.1 km |
| FUNDECYT PCTEX (951026025) | address_postal_code | 6071 | 6071 | 06071 | leading zero lost in Sept load |
| CRITERIA (951450206) | address_postal_code | 9129 | 9129 | 09129 | leading zero lost in Sept load |
| FUNDACJA SENDZIMIRA (951517330) | address_geolocation | 50.1011454,19.9153328 | 50.1011454,19.9153328 | 50.101145324,19.915332794 | 0.0 km |
| SBHUB (951527224) | address_geolocation | 55.619740500000006,13.009005607254565 | 55.619740500000006,13.009005607254565 | 55.611977016,12.994843774 | 1.2 km |
| UNIONE NAZIONALE COMUNI COMUNITA ENTI MONTANI (951660114) | address_postal_code | 184 | 184 | 00184 | leading zero lost in Sept load |
| OHB DS (951719381) | address_geolocation | 53.1022745,8.8547292 | 53.1022745,8.8547292 | 53.101463742,8.8504745021 | 0.3 km |
| CITY OF GENK (951807845) | address_geolocation | 50.9652139,5.4949076 | 50.9652139,5.4949076 | 50.965276626,5.4948618195 | 0.0 km |
| REGION OF THESSALY (952362006) | address_geolocation | 39.6383092,22.4160706 | 39.6383092,22.4160706 | 39.635756081,22.415207085 | 0.3 km |
| HARVARD GLOBAL (953720200) | address_postal_code | 2138 | 2138 | 02138 | leading zero lost in Sept load |
| LPRC (954900496) | address_geolocation | 28.68351,-17.76421 | 28.68351,-17.76421 | 28.691413682,-17.76104836 | 0.9 km |
| TECHNICAL UNIT OT THE EURO-MEDITERRANEAN INFORMATION SYSTEM… | address_postal_code | 6902 | 6902 | 06902 | leading zero lost in Sept load |
| Municipiul Suceava (957056418) | address_geolocation | 47.6372669,26.2384533 | 47.6372669,26.2384533 | 47.639793037,26.246053742 | 0.6 km |
| URBASOFIA (957184458) | address_postal_code | 21154 | 21154 | 021154 | leading zero lost in Sept load |
| IAAC (957944453) | address_postal_code | 8005 | 8005 | 08005 | leading zero lost in Sept load |
| aconium (958114300) | address_geolocation | 52.5285625,13.3767164 | 52.5285625,13.3767164 | 52.52090023,13.388767994 | 1.2 km |
| GECOSISTEMA SRL (959248327) | address_geolocation | 44.0591175,12.5639675 | 44.0591175,12.5639675 | 44.059868133,12.56401546 | 0.1 km |
| WWF Romania (959320495) | address_postal_code | 30925 | 30925 | 030925 | leading zero lost in Sept load |
| UNL (960782479) | address_geolocation | 38.734374997,-9.160160936 | 38.734374997,-9.160160936 | 38.732840128,-9.160498374 | 0.2 km |
| KRAPINSKO-ZAGORSKA ZUPANIJA (960804401) | address_geolocation | 46.164133449999994,15.86944496902611 | 46.164133449999994,15.86944496902611 | 46.164148807,15.869302217 | 0.0 km |
| PRIZZTECH LTD (960848342) | address_geolocation | 61.48333,21.78333 | 61.48333,21.78333 | 61.487417389,21.798879123 | 0.9 km |
| DEPARTAMENT DE TERRITORI, HABITATGE I TRANSICIO ECOLOGICA (… | address_postal_code | 8029 | 8029 | 08029 | leading zero lost in Sept load |
| RAS (964126457) | address_postal_code | 9123 | 9123 | 09123 | leading zero lost in Sept load |
| BDG (964360324) | address_postal_code | 23973 | 23973 | 023973 | leading zero lost in Sept load |
| PRIMARIA SECTORULUI 2 BUCURESTI (965891857) | address_postal_code | 21088 | 21088 | 021088 | leading zero lost in Sept load |
| BSUN (967250439) | address_geolocation | 44.194478149999995,28.65088103288378 | 44.194478149999995,28.65088103288378 | 44.193227717,28.650224818 | 0.1 km |
| METBALTIC (968991589) | address_postal_code | 1116 | 1116 | 01116 | leading zero lost in Sept load |
| ODENSE KOMMUNE (969778453) | address_geolocation | 55.396092,10.388069 | 55.396092,10.388069 | 55.396021472,10.38857765 | 0.0 km |
| AQUA (972702033) | address_postal_code | 8038 | 8038 | 08038 | leading zero lost in Sept load |
| MO MARIBOR (984134259) | address_geolocation | 46.56253685,15.649759886404695 | 46.56253685,15.649759886404695 | 46.562536935,15.649785956 | 0.0 km |
| ALEA (984462119) | address_geolocation | 46.0696407,23.5831641 | 46.0696407,23.5831641 | 46.069781485,23.583079615 | 0.0 km |
| FGRID (986311327) | address_postal_code | 101 | 101 | 00101 | leading zero lost in Sept load |
| CENTRE INTERNATIONAL D INVESTIGACIO DELS RECURSOS COSTANERS… | address_postal_code | 8034 | 8034 | 08034 | leading zero lost in Sept load |
| EIP (986593888) | address_postal_code | 11186 | 11186 | 011186 | leading zero lost in Sept load |
| TRCS (987762059) | address_postal_code | 6420 | 6420 | 06420 | leading zero lost in Sept load |
| UNIVERSITY OF LIFE SCIENCES KING MIHAI I FROM TIMISOARA (98… | address_geolocation | 45.7822205,21.2150623 | 45.7822205,21.2150623 | 45.78403171,21.21872558 | 0.3 km |
| HSWT (988262094) | address_geolocation | 48.4008273,11.7439565 | 48.4008273,11.7439565 | 48.395611005,11.730754036 | 1.1 km |
| LAUREA UNIVERSITY OF APPLIED SCIENCES (991816077) | address_postal_code | 1300 | 1300 | 01300 | leading zero lost in Sept load |
| OSLO KOMMUNE (994216051) | address_postal_code | 37 | 37 | 0037 | leading zero lost in Sept load |
| Quantis Sarl (994416065) | address_geolocation | 46.5425,6.58984 | 46.5425,6.58984 | 46.534733617,6.5834852152 | 1.0 km |
| CITY OF WARSAW (994575630) | address_geolocation | 52.24313515,21.0004043119436 | 52.24313515,21.0004043119436 | 52.243049737,21.000575433 | 0.0 km |
| GREEN LIBERTY (994801543) | address_geolocation | 56.9493977,24.1051846 | 56.9493977,24.1051846 | 56.946,24.10589 | 0.4 km |
| elittoral (995373940) | address_geolocation | 28.07458055,-15.45148206898348 | 28.07458055,-15.45148206898348 | 28.0796843,-15.4518393 | 0.6 km |
| EUROMETROPOLE DE STRASBOURG (995380051) | address_geolocation | 48.5741509,7.7534894 | 48.5741509,7.7534894 | 48.572802958,7.7542455105 | 0.2 km |
| FUOC UNIVERSITAT OBERTA DE CATALUNYA UOC (995992024) | address_postal_code | 8018 | 8018 | 08018 | leading zero lost in Sept load |
| AMT DER NIEDEROSTERREICHISCHEN LANDESREGIERUNG (996312415) | address_geolocation | 48.2007809,15.633549803952413 | 48.2007809,15.633549803952413 | 48.201441703,15.633259274 | 0.1 km |
| IREC-CERCA (996435993) | address_postal_code | 8930 | 8930 | 08930 | leading zero lost in Sept load |
| MINISTRY OF INFRASTRUCTURE AND TRANSPORT (996445790) | address_postal_code | 161 | 161 | 00161 | leading zero lost in Sept load |
| CBS (996500401) | address_geolocation | 45.53988015,10.219183082500965 | 45.53988015,10.219183082500965 | 45.539629128,10.220253722 | 0.1 km |
| FINNISH INSTITUTE FOR HEALTH AND WELFARE (996697893) | address_postal_code | 271 | 271 | 00271 | leading zero lost in Sept load |
| ECOPLUS (996700415) | address_geolocation | 48.19829335,15.63287292840177 | 48.19829335,15.63287292840177 | 48.19841395,15.632894074 | 0.0 km |
| UTCB TECHNICAL UNIVERSITY OF CIVIL ENGINEERING BUCHAREST (9… | address_postal_code | 20396 | 20396 | 020396 | leading zero lost in Sept load |
| isardSAT (997054077) | address_geolocation | 41.4264848,2.1806779 | 41.4264848,2.1806779 | 41.436467036,2.1617256022 | 1.9 km |
| isardSAT (997054077) | address_postal_code | 8031 | 8031 | 08031 | leading zero lost in Sept load |
| AMT DER STEIERMARK LANDESREGIERUNG (997385720) | address_geolocation | 47.06667,15.45 | 47.06667,15.45 | 47.069219419,15.437759597 | 1.0 km |
| AYUNTAMIENTO DE TERRASSA (997474572) | address_postal_code | 8221 | 8221 | 08221 | leading zero lost in Sept load |
| AYUNTAMIENTO DE MADRID (997513178) | address_geolocation | 40.4165,-3.70256 | 40.4165,-3.70256 | 40.418321993,-3.691980077 | 0.9 km; Sept was a placeholder shared by 7 entities |
| RADIO- JATELEVISIOTEKNIIKAN TUTKIMUS RTT (997534324) | address_postal_code | 130 | 130 | 00130 | leading zero lost in Sept load |
| AGENZIA PER LA RICERCA IN AGRICOLTURA DELLA REGIONE AUTONOM… | address_postal_code | 7100 | 7100 | 07100 | leading zero lost in Sept load |
| AJUNTAMENT DE BARCELONA (997628123) | address_postal_code | 8002 | 8002 | 08002 | leading zero lost in Sept load |
| HELSINGFORS STADCITY OF HELSINKI (997664207) | address_postal_code | 99 | 99 | 00099 | leading zero lost in Sept load |
| CONSELLERIA DE MEDIO AMBIENTE E CAMBIO CLIMATICO (997697866) | address_geolocation | 42.887630045181936,-8.518360044353088 | 42.887630045181936,-8.518360044353088 | 42.888640094,-8.519763393 | 0.2 km |
| BUU (997723959) | address_geolocation | 40.2257849,28.866084315871404 | 40.2257849,28.866084315871404 | 40.2208601,28.8676422 | 0.6 km |
| NORWEGIAN INSTITUTE FOR WATER RESEARCH (997826585) | address_geolocation | 59.948769864,10.730819558 | 59.948769864,10.730819558 | 59.948817096,10.730918716 | 0.0 km |
| NORWEGIAN INSTITUTE FOR WATER RESEARCH (997826585) | address_postal_code | 855 | 855 | 0855 | leading zero lost in Sept load |
| ENVIROS (997911169) | address_geolocation | 50.074166,14.4513947 | 50.074166,14.4513947 | 50.07429,14.4346 | 1.2 km |
| INSTITUTUL NATIONAL DE CERCERTARE DEZVOLTARE PENTRU STIINTE… | address_postal_code | 60031 | 60031 | 060031 | leading zero lost in Sept load |
| VIAVERDA (998214876) | address_geolocation | 51.05952,3.79899 | 51.05952,3.79899 | 51.071436238,3.8139583933 | 1.7 km |
| CETAQUA (998224285) | address_postal_code | 8940 | 8940 | 08940 | leading zero lost in Sept load |
| BC3 (998253579) | address_geolocation | 43.32686,-2.98884 | 43.32686,-2.98884 | 43.3261105,-2.9877314 | 0.1 km |
| HYDS (998268905) | address_postal_code | 8034 | 8034 | 08034 | leading zero lost in Sept load |
| DEEP BLUE (998325941) | address_postal_code | 185 | 185 | 00185 | leading zero lost in Sept load |
| ISTANBUL UNIVERSITY IU (998391222) | address_geolocation | 41.0096334,28.9651646 | 41.0096334,28.9651646 | 41.0129952,28.9747973 | 0.9 km; Sept was a placeholder shared by 3 entities |
| FOREST UNION EPFU (998473769) | address_geolocation | 59.436049852,24.733422652 | 59.436049852,24.733422652 | 59.427935541,24.749694944 | 1.3 km |
| SWISS TPH SWISS TROPICAL AND PUBLIC HEALTH INSTITUTE (99851… | address_geolocation | 47.55074,7.53599 | 47.55074,7.53599 | 47.559968367,7.5502025464 | 1.5 km |
| UNIWERSYTET EKONOMICZNY W KATOWICACH (998521008) | address_geolocation | 50.25841,19.02754 | 50.25841,19.02754 | 50.258447412,19.044673666 | 1.2 km |
| ZSK (998767582) | address_postal_code | 1109 | 1109 | 01109 | leading zero lost in Sept load |
| CREAF - CERCA (998880005) | address_postal_code | 8193 | 8193 | 08193 | leading zero lost in Sept load |
| A SUD (999422235) | address_postal_code | 176 | 176 | 00176 | leading zero lost in Sept load |
| NATIONAL RESEARCH DEVELOPMENT INSTITUTE MARINE (999461617) | address_postal_code | 24053 | 24053 | 024053 | leading zero lost in Sept load |
| UNISS (999465594) | address_postal_code | 7100 | 7100 | 07100 | leading zero lost in Sept load |
| NORWEGIAN INSTITUTE OF PUBLIC HEALTH NIPH (999478883) | address_postal_code | 456 | 456 | 0456 | leading zero lost in Sept load |
| ROMA CAPITALE (999512736) | address_postal_code | 186 | 186 | 00186 | leading zero lost in Sept load |
| APRE (999514191) | address_postal_code | 184 | 184 | 00184 | leading zero lost in Sept load |
| TECNIC (999516131) | address_postal_code | 195 | 195 | 00195 | leading zero lost in Sept load |
| VHIR (999541642) | address_postal_code | 8035 | 8035 | 08035 | leading zero lost in Sept load |
| UNIVERSITY OF PIRAEUS (999586941) | address_geolocation | 37.941120686,23.66140569 | 37.941120686,23.66140569 | 37.940184073,23.659716278 | 0.2 km |
| FMI (999591306) | address_postal_code | 560 | 560 | 00560 | leading zero lost in Sept load |
| REGION OF SOUTHERN DENMARK (999602073) | address_geolocation | 55.70927,9.5357 | 55.70927,9.5357 | 55.704788238,9.5247947842 | 0.8 km |
| SOCIEDAD GENERAL DE AGUAS DE BARCELONA SA (999615944) | address_geolocation | 41.403519700000004,2.1895203510900862 | 41.403519700000004,2.1895203510900862 | 41.403937607,2.1901991621 | 0.1 km |
| SOCIEDAD GENERAL DE AGUAS DE BARCELONA SA (999615944) | address_postal_code | 8018 | 8018 | 08018 | leading zero lost in Sept load |
| CRS4 (999628069) | address_postal_code | 9050 | 9050 | 09050 | leading zero lost in Sept load |
| ANM (999628457) | address_postal_code | 13686 | 13686 | 013686 | leading zero lost in Sept load |
| METU (999643492) | address_geolocation | 39.905992525,32.721576381 | 39.905992525,32.721576381 | 39.905814929,32.71690119 | 0.4 km |
| METU (999643492) | address_postal_code | 6800 | 6800 | 06800 | leading zero lost in Sept load |
| BSC CNS (999655520) | address_postal_code | 8034 | 8034 | 08034 | leading zero lost in Sept load |
| ISP (999703438) | address_postal_code | 8009 | 8009 | 08009 | leading zero lost in Sept load |
| META (999735157) | address_postal_code | 144 | 144 | 00144 | leading zero lost in Sept load |
| INSTITUTE FOR RURAL DEVELOPMENT RESEARCH - IFLS (999750289) | address_geolocation | 50.1197128,8.641274718451179 | 50.1197128,8.641274718451179 | 50.119872759,8.641153429 | 0.0 km |
| INDUSTRIA, TRANTSIZIO ENERGETIKO ETA JASANGARRITASUN SAILA … | address_postal_code | 1008 | 1008 | 01008 | leading zero lost in Sept load |
| ANSA (999808780) | address_postal_code | 187 | 187 | 00187 | leading zero lost in Sept load |
| CONSEJERÍA DE SOSTENIBILIDAD Y MEDIO AMBIENTE (999822069) | address_geolocation | 37.367051599999996,-5.983852229511027 | 37.367051599999996,-5.983852229511027 | 37.360536119,-5.981282415 | 0.8 km |
| PELASTUSOPISTO (999823524) | address_geolocation | 62.835579949999996,27.65191789741483 | 62.835579949999996,27.65191789741483 | 62.835718558,27.65240258 | 0.0 km |
| UVIC-UCC (999837977) | address_postal_code | 8500 | 8500 | 08500 | leading zero lost in Sept load |
| UNICA (999841663) | address_postal_code | 9124 | 9124 | 09124 | leading zero lost in Sept load |
| UNIVERSIDAD DE LAS ISLAS BALEARES (999846707) | address_postal_code | 7122 | 7122 | 07122 | leading zero lost in Sept load |
| UEx (999858832) | address_postal_code | 6006 | 6006 | 06006 | leading zero lost in Sept load |
| UNITO (999861936) | address_geolocation | 45.06963419,7.689080037 | 45.06963419,7.689080037 | 45.069425062,7.6897332387 | 0.1 km |
| UDEUSTO (999876971) | address_geolocation | 43.26271,-2.92528 | 43.26271,-2.92528 | 43.270428667,-2.937521284 | 1.3 km |
| URV (999880560) | address_geolocation | 41.11667,1.25 | 41.11667,1.25 | 41.119617229,1.2603139528 | 0.9 km |
| UNIVERSITAET VECHTA (999882112) | address_geolocation | 52.7206961,8.2935964 | 52.7206961,8.2935964 | 52.721172018,8.2938030028 | 0.1 km |
| RRA Podravje - Maribor (999891812) | address_geolocation | 46.5553083,15.667138476020408 | 46.5553083,15.667138476020408 | 46.553107545,15.651499217 | 1.2 km |
| U PORTO (999894916) | address_geolocation | 41.14961,-8.61099 | 41.14961,-8.61099 | 41.147247185,-8.615600178 | 0.5 km; Sept was a placeholder shared by 4 entities |
| UNIVERSITAT DE GIRONA (999895983) | address_geolocation | 41.98311,2.82493 | 41.98311,2.82493 | 41.985907118,2.8273334554 | 0.4 km |
| UNITUS (999896371) | address_postal_code | 1100 | 1100 | 01100 | leading zero lost in Sept load |
| TUD (999897729) | address_postal_code | 1069 | 1069 | 01069 | leading zero lost in Sept load |
| LBTU (999933328) | address_geolocation | 56.655870699999994,23.733903707568807 | 56.655870699999994,23.733903707568807 | 56.65541278,23.733257 | 0.1 km |
| ITC (999947296) | address_geolocation | 28.09973,-15.41343 | 28.09973,-15.41343 | 28.110722908,-15.41707851 | 1.3 km |
| ENG (999960488) | address_postal_code | 144 | 144 | 00144 | leading zero lost in Sept load |
| UPC (999976202) | address_postal_code | 8034 | 8034 | 08034 | leading zero lost in Sept load |
| ISTITUTO SUPERIORE DI SANITA (999978821) | address_postal_code | 161 | 161 | 00161 | leading zero lost in Sept load |
| CNR (999979500) | address_postal_code | 185 | 185 | 00185 | leading zero lost in Sept load |
| UGent (999986096) | address_geolocation | 51.05,3.71667 | 51.05,3.71667 | 51.047334495,3.7281872163 | 0.9 km |
| UAB (999986484) | address_postal_code | 8193 | 8193 | 08193 | leading zero lost in Sept load |
| BOKU (999987357) | address_geolocation | 48.23659255,16.337481854887923 | 48.23659255,16.337481854887923 | 48.23656615,16.3376662 | 0.0 km |
| ENEA (999988521) | address_postal_code | 196 | 196 | 00196 | leading zero lost in Sept load |
| TECHNICAL UNIVERSITY OF DENMARK DTU (999990655) | address_geolocation | 55.7718649,12.5051413 | 55.7718649,12.5051413 | 55.785937214,12.524128832 | 2.0 km |
| HELSINGIN YLIOPISTO (999994535) | address_geolocation | 60.169481,24.950862 | 60.169481,24.950862 | 60.169485617,24.950119408 | 0.0 km |
| HELSINGIN YLIOPISTO (999994535) | address_postal_code | 14 | 14 | 00014 | leading zero lost in Sept load |
| HELMHOLTZ-ZENTRUM FUR UMWELTFORSCHUNG GMBH - UFZ (999994632) | address_postal_code | 4318 | 4318 | 04318 | leading zero lost in Sept load |

## 6. Admin-only candidates (91)

| Record | Field | Sept CSV | Production | CORDIS now | Note |
|---|---|---|---|---|---|
| CARBON NEUTRAL CITIES ALLIANCE (876293442) | address_city | Bruxelles / Brussel | Bruxelles / Brussel | BRUSSELS |  |
| ASSOCIACAO ESTACAO BIOLOGICA DE MERTOLA (881391762) | address_city | MERTOLA | MERTOLA | Mértola |  |
| LUONTOA (881485561) | address_street | TOINEN LINJA 13 B 31 | TOINEN LINJA 13 B 31 | c/o Leipatehdas Helsinki Oy Kaikukatu 4 B |  |
| GEOSPHERE AUSTRIA (883926178) | address_city | Wien | Wien | WIEN | case/spacing only |
| EMPAN (885001423) | vat_number | ∅ | ∅ | FR75887630531 |  |
| EMPAN (885001423) | address_street | ∅ | ∅ | 2 RUE HORACE BERTIN |  |
| EMPAN (885001423) | address_city | ∅ | ∅ | Marseille |  |
| EMPAN (885001423) | address_postal_code | ∅ | ∅ | 13005 |  |
| ODENSE FJORD SAMARBEJDET (885086977) | address_street | C/O VANDCENTER SYD VANDAERKSVEJ 7 | C/O VANDCENTER SYD VANDAERKSVEJ 7 | C/O KLIMA - OG MILJOFORVALTNINGEN |  |
| ICCREA BANCA S.P.A. (885227336) | address_city | ROMA | ROMA | Roma | case/spacing only |
| AGENCE DU CLIMAT, LE GUICHET DES SOLUTIONS (888059445) | address_city | STRASBOURG | STRASBOURG | Strasbourg | case/spacing only |
| FONDEN WORLD CLIMATE FOUNDATION (889989551) | address_city | COPENHAGEN | COPENHAGEN | Copenhagen | case/spacing only |
| ISZU WATER AND SEWERAGE ADMINISTRATION (891434657) | address_city | İzmir | İzmir | IZMIR |  |
| LNH WATER APS (892041489) | address_city | Tikob | Tikob | TIKOB | case/spacing only |
| CREATIVE CLIMATE CITIES (893633841) | address_street | Hardenbergstrasse 32 | Hardenbergstrasse 32 | Budapester Str. 46 |  |
| CREATIVE CLIMATE CITIES (893633841) | address_postal_code | 10623 | 10623 | 10787 |  |
| CMMI CYPRUS MARINE AND MARITIME INSTITUTE (899786163) | address_city | Larnaca | Larnaca | LARNACA | case/spacing only |
| HELSINKI-UUSIMAA REGIONAL COUNCIL (900476900) | address_city | Helsinki | Helsinki | HELSINKI | case/spacing only |
| ADEPORTO - AGÊNCIA DE ENERGIA DO PORTO (909584812) | address_city | Porto | Porto | PORTO | case/spacing only |
| ADEPORTO - AGÊNCIA DE ENERGIA DO PORTO (909584812) | address_postal_code | 4000 270 | 4000 270 | 4000-270 |  |
| MARINE CONSERVATION GREECE (912450871) | vat_number | ∅ | ∅ | EL115675273 |  |
| MARINE CONSERVATION GREECE (912450871) | address_street | ∅ | ∅ | ANO MERA LIA BEACH |  |
| MARINE CONSERVATION GREECE (912450871) | address_city | ∅ | ∅ | MYKONOS |  |
| MARINE CONSERVATION GREECE (912450871) | address_postal_code | ∅ | ∅ | 846 00 |  |
| ENGITEC SYSTEMS INTERNATIONAL LIMITED (916720132) | address_city | Limassol | Limassol | LIMASSOL | case/spacing only |
| BASURAMA ASOCIACION (917148969) | address_city | Madrid | Madrid | MADRID | case/spacing only |
| VERBUND VEB (917167593) | vat_number | ATU45644600 | ATU45644600 | ATU68613734 |  |
| VERBUND VEB (917167593) | address_street | AM HOF 6A | AM HOF 6A | Europaplatz 2 |  |
| VERBUND VEB (917167593) | address_postal_code | 1010 | 1010 | 1150 Wien |  |
| ARSO (920448812) | vat_number | SI29335833 | SI29335833 | SI77436466 |  |
| I4CE (926787277) | vat_number | ∅ | ∅ | FR53500201983 |  |
| COMUNIDADE INTERMUNICIPAL DA BEIRA BAIXA (934451926) | address_city | CASTELO BRANCO | CASTELO BRANCO | Castelo Branco | case/spacing only |
| CIMAC - COMUNIDADE INTERMUNICIPAL DO ALENTEJO CENTRAL (9367… | address_city | EVORA | EVORA | Uniao das Freguesias de Evora |  |
| ICATALIST (937459605) | address_city | Las Rozas De Madrid | Las Rozas De Madrid | LAS ROZAS DE MADRID | case/spacing only |
| AMB (937664954) | address_city | Barcelona | Barcelona | BARCELONA | case/spacing only |
| CAMBIAMO SOCIEDAD COOPERATIVA MADRILENA (938047328) | address_city | Madrid | Madrid | MADRID | case/spacing only |
| CDP WW Europe (938217272) | address_city | Berlin | Berlin | BERLIN | case/spacing only |
| USFQ (938699847) | address_city | Quito | Quito | QUITO | case/spacing only |
| SCIENTIFIC RESEARCH CENTRE BISTRA PTUJ (940021472) | address_city | PTUJ | PTUJ | Ptuj | case/spacing only |
| INSTITUTO POLITÉCNICO DE PORTALEGRE (949379741) | address_street | Praça do Municipio | Praça do Municipio | PRACA DO MUNICIPIO |  |
| INSTITUTO POLITÉCNICO DE PORTALEGRE (949379741) | address_city | Portalegre | Portalegre | PORTALEGRE | case/spacing only |
| INSTITUTO POLITÉCNICO DE PORTALEGRE (949379741) | address_postal_code | 7300-901 | 7300-901 | 7300-110 |  |
| AB (949821091) | address_city | Barcelona | Barcelona | BARCELONA | case/spacing only |
| RESILIENCE GUARD (949987737) | address_city | Steinhausen | Steinhausen | STEINHAUSEN | case/spacing only |
| INETUM ES (950601553) | address_city | Madrid | Madrid | MADRID | case/spacing only |
| FUNDECYT PCTEX (951026025) | address_city | Badajoz | Badajoz | BADAJOZ | case/spacing only |
| CLEANTECH BULGARIA FOUNDATION (951387835) | address_city | Vratsa | Vratsa | VRATSA | case/spacing only |
| FIC (952853408) | address_city | Madrid | Madrid | MADRID | case/spacing only |
| LPRC (954900496) | address_city | Santa Cruz De La Palma | Santa Cruz De La Palma | SANTA CRUZ DE LA PALMA | case/spacing only |
| aconium (958114300) | address_street | INVALIDENSTRASSE 91 | INVALIDENSTRASSE 91 | FRIEDRICHSTRASSE 102 |  |
| aconium (958114300) | address_city | Berlin | Berlin | BERLIN | case/spacing only |
| aconium (958114300) | address_postal_code | 10115 | 10115 | 10117 |  |
| PRIZZTECH LTD (960848342) | address_street | GALLEN-KALLELANKATU 8 | GALLEN-KALLELANKATU 8 | Yrjönkatu 6 |  |
| PRIZZTECH LTD (960848342) | address_city | Pori | Pori | PORI | case/spacing only |
| THE CYPRUS INSTITUTE (965934440) | address_city | Nicosia | Nicosia | NICOSIA | case/spacing only |
| TALLINNA LINN (986128482) | address_city | Tallinn | Tallinn | TALLINN | case/spacing only |
| TERRA SPATIUM GEOINFORMATION ANDSPACE PRODUCTS AND SERVICES… | address_postal_code | 19 400 | 19 400 | 194 00 |  |
| Quantis Sarl (994416065) | address_city | Renens Vd | Renens Vd | RENENS VD | case/spacing only |
| CITY OF WARSAW (994575630) | address_city | Warszawa | Warszawa | WARSZAWA | case/spacing only |
| FEDERAL MINISTRY AGRICULTURE FORESTRY, CLIMATE ENVIRONMENTA… | address_city | Wien | Wien | VIENNA |  |
| AMT DER STEIERMARK LANDESREGIERUNG (997385720) | address_city | Graz | Graz | GRAZ | case/spacing only |
| AYUNTAMIENTO DE MADRID (997513178) | address_city | Madrid | Madrid | MADRID | case/spacing only |
| VIAVERDA (998214876) | address_city | Destelbergen | Destelbergen | DESTELBERGEN | case/spacing only |
| SOLAGRO ASSOCIATION (998239805) | vat_number | FR9332451090800050 | FR9332451090800050 | ∅ |  |
| SOLAGRO ASSOCIATION (998239805) | address_city | Toulouse | Toulouse | TOULOUSE | case/spacing only |
| SOLAGRO ASSOCIATION (998239805) | address_postal_code | 31076 | 31076 | 31300 |  |
| BC3 (998253579) | address_city | Leioa | Leioa | LEIOA | case/spacing only |
| FEM (998341461) | address_street | VIA EDMONDO MACH 1 | VIA EDMONDO MACH 1 | VIA E MACH 1 |  |
| FEM (998341461) | address_city | San Michele All'Adige | San Michele All'Adige | SAN MICHELE ALL ADIGE |  |
| FNCA (998383462) | address_street | CALLE PEDRO CERBUNA  12 4 DCHA | CALLE PEDRO CERBUNA  12 4 DCHA | CALLE PEDRO CERBUAN 12 PLANTA 4 PUERTA DCHA |  |
| UNSYD (998403929) | address_city | Sydney | Sydney | SYDNEY | case/spacing only |
| SWISS TPH SWISS TROPICAL AND PUBLIC HEALTH INSTITUTE (99851… | address_city | Allschwil | Allschwil | ALLSCHWIL | case/spacing only |
| RT (998823842) | address_street | Palazzo Strozzi Sacrati - Piazza del Duomo  10 | Palazzo Strozzi Sacrati - Piazza del Duomo  10 | PIAZZA DEL DUOMO 10 PALAZZO STROZZI SACRATI |  |
| RT (998823842) | address_city | Firenze | Firenze | FIRENZE | case/spacing only |
| HEREON (999507401) | address_city | Geesthacht | Geesthacht | GEESTHACHT | case/spacing only |
| CIRCE (999516907) | address_city | Zaragoza | Zaragoza | ZARAGOZA | case/spacing only |
| REGION OF SOUTHERN DENMARK (999602073) | address_city | Vejle | Vejle | VEJLE | case/spacing only |
| UNIVERSITYOF LA LAGUNA (999825270) | address_city | San Cristobal de La Laguna | San Cristobal de La Laguna | SAN CRISTOBAL DE LA LAGUNA | case/spacing only |
| UFR (999841760) | address_city | Freiburg | Freiburg | FREIBURG | case/spacing only |
| UROS (999852430) | address_city | Rostock | Rostock | ROSTOCK | case/spacing only |
| UEx (999858832) | address_city | Badajoz | Badajoz | BADAJOZ | case/spacing only |
| UDEUSTO (999876971) | address_city | Bilbao | Bilbao | BILBAO | case/spacing only |
| URV (999880560) | address_city | Tarragona | Tarragona | TARRAGONA | case/spacing only |
| UNIVERSITAT DE GIRONA (999895983) | address_city | Girona | Girona | GIRONA | case/spacing only |
| AAU (999904034) | address_city | Aalborg | Aalborg | AALBORG | case/spacing only |
| ITC (999947296) | address_city | Las Palmas De Gran Canaria | Las Palmas De Gran Canaria | LAS PALMAS DE GRAN CANARIA | case/spacing only |
| UGent (999986096) | address_city | Gent | Gent | GENT | case/spacing only |
| TECHNICAL UNIVERSITY OF DENMARK DTU (999990655) | address_city | Kongens Lyngby | Kongens Lyngby | KONGENS LYNGBY | case/spacing only |
| JRC (999992304) | address_city | Bruxelles / Brussel | Bruxelles / Brussel | BRUSSELS |  |
| HELSINGIN YLIOPISTO (999994535) | address_city | Helsinki | Helsinki | HELSINGIN YLIOPISTO |  |
| HELMHOLTZ-ZENTRUM FUR UMWELTFORSCHUNG GMBH - UFZ (999994632) | address_city | Leipzig | Leipzig | LEIPZIG | case/spacing only |

## Files

- Every differing value as CSV: `data/audit_output/cordis_refresh_review_2026-12-22.csv`.
- Raw inputs (gitignored): `data/tmp/refresh-2026-12-22/json/` (CORDIS) and `data/tmp/refresh-2026-12-22/prod/` (production export).
