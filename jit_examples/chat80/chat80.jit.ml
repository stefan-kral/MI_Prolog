[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "user"
(* user:city/3: 76 facts *)
let k2 : Jit.fact_table = Jit.fact_table [|
  [| (`Atom "belle_mead" : plTerm); (`Atom "united_states" : plTerm); (`Int (Z.of_int (8)) : plTerm) |];
  [| (`Atom "athens" : plTerm); (`Atom "greece" : plTerm); (`Int (Z.of_int (1368)) : plTerm) |];
  [| (`Atom "bangkok" : plTerm); (`Atom "thailand" : plTerm); (`Int (Z.of_int (1178)) : plTerm) |];
  [| (`Atom "barcelona" : plTerm); (`Atom "spain" : plTerm); (`Int (Z.of_int (1280)) : plTerm) |];
  [| (`Atom "berlin" : plTerm); (`Atom "east_germany" : plTerm); (`Int (Z.of_int (3481)) : plTerm) |];
  [| (`Atom "birmingham" : plTerm); (`Atom "united_kingdom" : plTerm); (`Int (Z.of_int (1112)) : plTerm) |];
  [| (`Atom "bombay" : plTerm); (`Atom "india" : plTerm); (`Int (Z.of_int (2839)) : plTerm) |];
  [| (`Atom "brussels" : plTerm); (`Atom "belgium" : plTerm); (`Int (Z.of_int (986)) : plTerm) |];
  [| (`Atom "bucharest" : plTerm); (`Atom "romania" : plTerm); (`Int (Z.of_int (1237)) : plTerm) |];
  [| (`Atom "budapest" : plTerm); (`Atom "hungary" : plTerm); (`Int (Z.of_int (1757)) : plTerm) |];
  [| (`Atom "buenos_aires" : plTerm); (`Atom "argentina" : plTerm); (`Int (Z.of_int (3404)) : plTerm) |];
  [| (`Atom "cairo" : plTerm); (`Atom "egypt" : plTerm); (`Int (Z.of_int (2373)) : plTerm) |];
  [| (`Atom "calcutta" : plTerm); (`Atom "india" : plTerm); (`Int (Z.of_int (2549)) : plTerm) |];
  [| (`Atom "canton" : plTerm); (`Atom "china" : plTerm); (`Int (Z.of_int (1496)) : plTerm) |];
  [| (`Atom "caracas" : plTerm); (`Atom "venezuela" : plTerm); (`Int (Z.of_int (488)) : plTerm) |];
  [| (`Atom "chicago" : plTerm); (`Atom "united_states" : plTerm); (`Int (Z.of_int (3621)) : plTerm) |];
  [| (`Atom "chungking" : plTerm); (`Atom "china" : plTerm); (`Int (Z.of_int (1100)) : plTerm) |];
  [| (`Atom "dairen" : plTerm); (`Atom "china" : plTerm); (`Int (Z.of_int (544)) : plTerm) |];
  [| (`Atom "delhi" : plTerm); (`Atom "india" : plTerm); (`Int (Z.of_int (1744)) : plTerm) |];
  [| (`Atom "detroit" : plTerm); (`Atom "united_states" : plTerm); (`Int (Z.of_int (1850)) : plTerm) |];
  [| (`Atom "glasgow" : plTerm); (`Atom "united_kingdom" : plTerm); (`Int (Z.of_int (1090)) : plTerm) |];
  [| (`Atom "hamburg" : plTerm); (`Atom "west_germany" : plTerm); (`Int (Z.of_int (1700)) : plTerm) |];
  [| (`Atom "harbin" : plTerm); (`Atom "china" : plTerm); (`Int (Z.of_int (760)) : plTerm) |];
  [| (`Atom "hongkong_city" : plTerm); (`Atom "hongkong" : plTerm); (`Int (Z.of_int (2440)) : plTerm) |];
  [| (`Atom "hyderabad" : plTerm); (`Atom "india" : plTerm); (`Int (Z.of_int (1086)) : plTerm) |];
  [| (`Atom "istanbul" : plTerm); (`Atom "turkey" : plTerm); (`Int (Z.of_int (1215)) : plTerm) |];
  [| (`Atom "jakarta" : plTerm); (`Atom "indonesia" : plTerm); (`Int (Z.of_int (533)) : plTerm) |];
  [| (`Atom "johannesburg" : plTerm); (`Atom "south_africa" : plTerm); (`Int (Z.of_int (880)) : plTerm) |];
  [| (`Atom "karachi" : plTerm); (`Atom "pakistan" : plTerm); (`Int (Z.of_int (1126)) : plTerm) |];
  [| (`Atom "kiev" : plTerm); (`Atom "soviet_union" : plTerm); (`Int (Z.of_int (991)) : plTerm) |];
  [| (`Atom "kobe" : plTerm); (`Atom "japan" : plTerm); (`Int (Z.of_int (765)) : plTerm) |];
  [| (`Atom "kowloon" : plTerm); (`Atom "china" : plTerm); (`Int (Z.of_int (547)) : plTerm) |];
  [| (`Atom "kyoto" : plTerm); (`Atom "japan" : plTerm); (`Int (Z.of_int (1204)) : plTerm) |];
  [| (`Atom "leningrad" : plTerm); (`Atom "soviet_union" : plTerm); (`Int (Z.of_int (2800)) : plTerm) |];
  [| (`Atom "lima" : plTerm); (`Atom "peru" : plTerm); (`Int (Z.of_int (835)) : plTerm) |];
  [| (`Atom "london" : plTerm); (`Atom "united_kingdom" : plTerm); (`Int (Z.of_int (8346)) : plTerm) |];
  [| (`Atom "los_angeles" : plTerm); (`Atom "united_states" : plTerm); (`Int (Z.of_int (1970)) : plTerm) |];
  [| (`Atom "madras" : plTerm); (`Atom "india" : plTerm); (`Int (Z.of_int (1416)) : plTerm) |];
  [| (`Atom "madrid" : plTerm); (`Atom "spain" : plTerm); (`Int (Z.of_int (1700)) : plTerm) |];
  [| (`Atom "manila" : plTerm); (`Atom "philippines" : plTerm); (`Int (Z.of_int (1025)) : plTerm) |];
  [| (`Atom "melbourne" : plTerm); (`Atom "australia" : plTerm); (`Int (Z.of_int (1595)) : plTerm) |];
  [| (`Atom "mexico_city" : plTerm); (`Atom "mexico" : plTerm); (`Int (Z.of_int (3796)) : plTerm) |];
  [| (`Atom "milan" : plTerm); (`Atom "italy" : plTerm); (`Int (Z.of_int (1269)) : plTerm) |];
  [| (`Atom "montreal" : plTerm); (`Atom "canada" : plTerm); (`Int (Z.of_int (1109)) : plTerm) |];
  [| (`Atom "moscow" : plTerm); (`Atom "soviet_union" : plTerm); (`Int (Z.of_int (4800)) : plTerm) |];
  [| (`Atom "mukden" : plTerm); (`Atom "china" : plTerm); (`Int (Z.of_int (1551)) : plTerm) |];
  [| (`Atom "nagoya" : plTerm); (`Atom "japan" : plTerm); (`Int (Z.of_int (1337)) : plTerm) |];
  [| (`Atom "nanking" : plTerm); (`Atom "japan" : plTerm); (`Int (Z.of_int (1020)) : plTerm) |];
  [| (`Atom "naples" : plTerm); (`Atom "italy" : plTerm); (`Int (Z.of_int (1012)) : plTerm) |];
  [| (`Atom "new_york" : plTerm); (`Atom "united_states" : plTerm); (`Int (Z.of_int (7795)) : plTerm) |];
  [| (`Atom "osaka" : plTerm); (`Atom "japan" : plTerm); (`Int (Z.of_int (2547)) : plTerm) |];
  [| (`Atom "paris" : plTerm); (`Atom "france" : plTerm); (`Int (Z.of_int (2850)) : plTerm) |];
  [| (`Atom "peking" : plTerm); (`Atom "china" : plTerm); (`Int (Z.of_int (2031)) : plTerm) |];
  [| (`Atom "philadelphia" : plTerm); (`Atom "united_states" : plTerm); (`Int (Z.of_int (2072)) : plTerm) |];
  [| (`Atom "pusan" : plTerm); (`Atom "south_korea" : plTerm); (`Int (Z.of_int (474)) : plTerm) |];
  [| (`Atom "rio_de_janeiro" : plTerm); (`Atom "brazil" : plTerm); (`Int (Z.of_int (2413)) : plTerm) |];
  [| (`Atom "rome" : plTerm); (`Atom "italy" : plTerm); (`Int (Z.of_int (1760)) : plTerm) |];
  [| (`Atom "saigon" : plTerm); (`Atom "vietnam" : plTerm); (`Int (Z.of_int (695)) : plTerm) |];
  [| (`Atom "santiago" : plTerm); (`Atom "chile" : plTerm); (`Int (Z.of_int (1350)) : plTerm) |];
  [| (`Atom "sao_paulo" : plTerm); (`Atom "brazil" : plTerm); (`Int (Z.of_int (2228)) : plTerm) |];
  [| (`Atom "seoul" : plTerm); (`Atom "south_korea" : plTerm); (`Int (Z.of_int (1446)) : plTerm) |];
  [| (`Atom "shanghai" : plTerm); (`Atom "china" : plTerm); (`Int (Z.of_int (5407)) : plTerm) |];
  [| (`Atom "sian" : plTerm); (`Atom "china" : plTerm); (`Int (Z.of_int (629)) : plTerm) |];
  [| (`Atom "singapore_city" : plTerm); (`Atom "singapore" : plTerm); (`Int (Z.of_int (1264)) : plTerm) |];
  [| (`Atom "sydney" : plTerm); (`Atom "australia" : plTerm); (`Int (Z.of_int (1898)) : plTerm) |];
  [| (`Atom "tehran" : plTerm); (`Atom "iran" : plTerm); (`Int (Z.of_int (1010)) : plTerm) |];
  [| (`Atom "tientsin" : plTerm); (`Atom "china" : plTerm); (`Int (Z.of_int (1795)) : plTerm) |];
  [| (`Atom "tokyo" : plTerm); (`Atom "japan" : plTerm); (`Int (Z.of_int (8535)) : plTerm) |];
  [| (`Atom "toronto" : plTerm); (`Atom "canada" : plTerm); (`Int (Z.of_int (668)) : plTerm) |];
  [| (`Atom "vienna" : plTerm); (`Atom "austria" : plTerm); (`Int (Z.of_int (1766)) : plTerm) |];
  [| (`Atom "warsaw" : plTerm); (`Atom "poland" : plTerm); (`Int (Z.of_int (965)) : plTerm) |];
  [| (`Atom "yokohama" : plTerm); (`Atom "japan" : plTerm); (`Int (Z.of_int (1143)) : plTerm) |];
  [| (`Atom "toronto" : plTerm); (`Atom "canada" : plTerm); (`Int (Z.of_int (668)) : plTerm) |];
  [| (`Atom "vienna" : plTerm); (`Atom "austria" : plTerm); (`Int (Z.of_int (1766)) : plTerm) |];
  [| (`Atom "warsaw" : plTerm); (`Atom "poland" : plTerm); (`Int (Z.of_int (965)) : plTerm) |];
  [| (`Atom "yokohama" : plTerm); (`Atom "japan" : plTerm); (`Int (Z.of_int (1143)) : plTerm) |];
|]
let r3 = Jit.find_ref "user" "findall" 3
(* user:contains0/2: 332 facts *)
let k10 : Jit.fact_table = Jit.fact_table [|
  [| (`Atom "africa" : plTerm); (`Atom "central_africa" : plTerm) |];
  [| (`Atom "africa" : plTerm); (`Atom "east_africa" : plTerm) |];
  [| (`Atom "africa" : plTerm); (`Atom "north_africa" : plTerm) |];
  [| (`Atom "africa" : plTerm); (`Atom "southern_africa" : plTerm) |];
  [| (`Atom "africa" : plTerm); (`Atom "west_africa" : plTerm) |];
  [| (`Atom "america" : plTerm); (`Atom "caribbean" : plTerm) |];
  [| (`Atom "america" : plTerm); (`Atom "central_america" : plTerm) |];
  [| (`Atom "america" : plTerm); (`Atom "north_america" : plTerm) |];
  [| (`Atom "america" : plTerm); (`Atom "south_america" : plTerm) |];
  [| (`Atom "asia" : plTerm); (`Atom "far_east" : plTerm) |];
  [| (`Atom "asia" : plTerm); (`Atom "indian_subcontinent" : plTerm) |];
  [| (`Atom "asia" : plTerm); (`Atom "middle_east" : plTerm) |];
  [| (`Atom "asia" : plTerm); (`Atom "northern_asia" : plTerm) |];
  [| (`Atom "asia" : plTerm); (`Atom "southeast_east" : plTerm) |];
  [| (`Atom "australasia" : plTerm); (`Atom "australia" : plTerm) |];
  [| (`Atom "australasia" : plTerm); (`Atom "fiji" : plTerm) |];
  [| (`Atom "australasia" : plTerm); (`Atom "new_zealand" : plTerm) |];
  [| (`Atom "australasia" : plTerm); (`Atom "papua_new_guinea" : plTerm) |];
  [| (`Atom "australasia" : plTerm); (`Atom "tonga" : plTerm) |];
  [| (`Atom "australasia" : plTerm); (`Atom "western_samoa" : plTerm) |];
  [| (`Atom "europe" : plTerm); (`Atom "eastern_europe" : plTerm) |];
  [| (`Atom "europe" : plTerm); (`Atom "scandinavia" : plTerm) |];
  [| (`Atom "europe" : plTerm); (`Atom "southern_europe" : plTerm) |];
  [| (`Atom "europe" : plTerm); (`Atom "western_europe" : plTerm) |];
  [| (`Atom "scandinavia" : plTerm); (`Atom "denmark" : plTerm) |];
  [| (`Atom "scandinavia" : plTerm); (`Atom "finland" : plTerm) |];
  [| (`Atom "scandinavia" : plTerm); (`Atom "norway" : plTerm) |];
  [| (`Atom "scandinavia" : plTerm); (`Atom "sweden" : plTerm) |];
  [| (`Atom "western_europe" : plTerm); (`Atom "austria" : plTerm) |];
  [| (`Atom "western_europe" : plTerm); (`Atom "belgium" : plTerm) |];
  [| (`Atom "western_europe" : plTerm); (`Atom "eire" : plTerm) |];
  [| (`Atom "western_europe" : plTerm); (`Atom "france" : plTerm) |];
  [| (`Atom "western_europe" : plTerm); (`Atom "iceland" : plTerm) |];
  [| (`Atom "western_europe" : plTerm); (`Atom "liechtenstein" : plTerm) |];
  [| (`Atom "western_europe" : plTerm); (`Atom "luxembourg" : plTerm) |];
  [| (`Atom "western_europe" : plTerm); (`Atom "netherlands" : plTerm) |];
  [| (`Atom "western_europe" : plTerm); (`Atom "switzerland" : plTerm) |];
  [| (`Atom "western_europe" : plTerm); (`Atom "united_kingdom" : plTerm) |];
  [| (`Atom "western_europe" : plTerm); (`Atom "west_germany" : plTerm) |];
  [| (`Atom "eastern_europe" : plTerm); (`Atom "bulgaria" : plTerm) |];
  [| (`Atom "eastern_europe" : plTerm); (`Atom "czechoslovakia" : plTerm) |];
  [| (`Atom "eastern_europe" : plTerm); (`Atom "east_germany" : plTerm) |];
  [| (`Atom "eastern_europe" : plTerm); (`Atom "hungary" : plTerm) |];
  [| (`Atom "eastern_europe" : plTerm); (`Atom "poland" : plTerm) |];
  [| (`Atom "eastern_europe" : plTerm); (`Atom "romania" : plTerm) |];
  [| (`Atom "southern_europe" : plTerm); (`Atom "albania" : plTerm) |];
  [| (`Atom "southern_europe" : plTerm); (`Atom "andorra" : plTerm) |];
  [| (`Atom "southern_europe" : plTerm); (`Atom "cyprus" : plTerm) |];
  [| (`Atom "southern_europe" : plTerm); (`Atom "greece" : plTerm) |];
  [| (`Atom "southern_europe" : plTerm); (`Atom "italy" : plTerm) |];
  [| (`Atom "southern_europe" : plTerm); (`Atom "malta" : plTerm) |];
  [| (`Atom "southern_europe" : plTerm); (`Atom "monaco" : plTerm) |];
  [| (`Atom "southern_europe" : plTerm); (`Atom "portugal" : plTerm) |];
  [| (`Atom "southern_europe" : plTerm); (`Atom "san_marino" : plTerm) |];
  [| (`Atom "southern_europe" : plTerm); (`Atom "spain" : plTerm) |];
  [| (`Atom "southern_europe" : plTerm); (`Atom "yugoslavia" : plTerm) |];
  [| (`Atom "north_america" : plTerm); (`Atom "canada" : plTerm) |];
  [| (`Atom "north_america" : plTerm); (`Atom "united_states" : plTerm) |];
  [| (`Atom "central_america" : plTerm); (`Atom "belize" : plTerm) |];
  [| (`Atom "central_america" : plTerm); (`Atom "costa_rica" : plTerm) |];
  [| (`Atom "central_america" : plTerm); (`Atom "el_salvador" : plTerm) |];
  [| (`Atom "central_america" : plTerm); (`Atom "guatemala" : plTerm) |];
  [| (`Atom "central_america" : plTerm); (`Atom "honduras" : plTerm) |];
  [| (`Atom "central_america" : plTerm); (`Atom "mexico" : plTerm) |];
  [| (`Atom "central_america" : plTerm); (`Atom "nicaragua" : plTerm) |];
  [| (`Atom "central_america" : plTerm); (`Atom "panama" : plTerm) |];
  [| (`Atom "caribbean" : plTerm); (`Atom "bahamas" : plTerm) |];
  [| (`Atom "caribbean" : plTerm); (`Atom "barbados" : plTerm) |];
  [| (`Atom "caribbean" : plTerm); (`Atom "cuba" : plTerm) |];
  [| (`Atom "caribbean" : plTerm); (`Atom "dominican_republic" : plTerm) |];
  [| (`Atom "caribbean" : plTerm); (`Atom "grenada" : plTerm) |];
  [| (`Atom "caribbean" : plTerm); (`Atom "haiti" : plTerm) |];
  [| (`Atom "caribbean" : plTerm); (`Atom "jamaica" : plTerm) |];
  [| (`Atom "caribbean" : plTerm); (`Atom "trinidad_and_tobago" : plTerm) |];
  [| (`Atom "south_america" : plTerm); (`Atom "argentina" : plTerm) |];
  [| (`Atom "south_america" : plTerm); (`Atom "bolivia" : plTerm) |];
  [| (`Atom "south_america" : plTerm); (`Atom "brazil" : plTerm) |];
  [| (`Atom "south_america" : plTerm); (`Atom "chile" : plTerm) |];
  [| (`Atom "south_america" : plTerm); (`Atom "colombia" : plTerm) |];
  [| (`Atom "south_america" : plTerm); (`Atom "ecuador" : plTerm) |];
  [| (`Atom "south_america" : plTerm); (`Atom "french_guiana" : plTerm) |];
  [| (`Atom "south_america" : plTerm); (`Atom "guyana" : plTerm) |];
  [| (`Atom "south_america" : plTerm); (`Atom "paraguay" : plTerm) |];
  [| (`Atom "south_america" : plTerm); (`Atom "peru" : plTerm) |];
  [| (`Atom "south_america" : plTerm); (`Atom "surinam" : plTerm) |];
  [| (`Atom "south_america" : plTerm); (`Atom "uruguay" : plTerm) |];
  [| (`Atom "south_america" : plTerm); (`Atom "venezuela" : plTerm) |];
  [| (`Atom "north_africa" : plTerm); (`Atom "algeria" : plTerm) |];
  [| (`Atom "north_africa" : plTerm); (`Atom "egypt" : plTerm) |];
  [| (`Atom "north_africa" : plTerm); (`Atom "libya" : plTerm) |];
  [| (`Atom "north_africa" : plTerm); (`Atom "morocco" : plTerm) |];
  [| (`Atom "north_africa" : plTerm); (`Atom "tunisia" : plTerm) |];
  [| (`Atom "west_africa" : plTerm); (`Atom "cameroon" : plTerm) |];
  [| (`Atom "west_africa" : plTerm); (`Atom "dahomey" : plTerm) |];
  [| (`Atom "west_africa" : plTerm); (`Atom "equatorial_guinea" : plTerm) |];
  [| (`Atom "west_africa" : plTerm); (`Atom "gambia" : plTerm) |];
  [| (`Atom "west_africa" : plTerm); (`Atom "ghana" : plTerm) |];
  [| (`Atom "west_africa" : plTerm); (`Atom "guinea" : plTerm) |];
  [| (`Atom "west_africa" : plTerm); (`Atom "guinea_bissau" : plTerm) |];
  [| (`Atom "west_africa" : plTerm); (`Atom "ivory_coast" : plTerm) |];
  [| (`Atom "west_africa" : plTerm); (`Atom "liberia" : plTerm) |];
  [| (`Atom "west_africa" : plTerm); (`Atom "mali" : plTerm) |];
  [| (`Atom "west_africa" : plTerm); (`Atom "mauritania" : plTerm) |];
  [| (`Atom "west_africa" : plTerm); (`Atom "niger" : plTerm) |];
  [| (`Atom "west_africa" : plTerm); (`Atom "nigeria" : plTerm) |];
  [| (`Atom "west_africa" : plTerm); (`Atom "senegal" : plTerm) |];
  [| (`Atom "west_africa" : plTerm); (`Atom "sierra_leone" : plTerm) |];
  [| (`Atom "west_africa" : plTerm); (`Atom "togo" : plTerm) |];
  [| (`Atom "west_africa" : plTerm); (`Atom "upper_volta" : plTerm) |];
  [| (`Atom "central_africa" : plTerm); (`Atom "burundi" : plTerm) |];
  [| (`Atom "central_africa" : plTerm); (`Atom "central_african_republic" : plTerm) |];
  [| (`Atom "central_africa" : plTerm); (`Atom "chad" : plTerm) |];
  [| (`Atom "central_africa" : plTerm); (`Atom "congo" : plTerm) |];
  [| (`Atom "central_africa" : plTerm); (`Atom "gabon" : plTerm) |];
  [| (`Atom "central_africa" : plTerm); (`Atom "rwanda" : plTerm) |];
  [| (`Atom "central_africa" : plTerm); (`Atom "sudan" : plTerm) |];
  [| (`Atom "central_africa" : plTerm); (`Atom "zaire" : plTerm) |];
  [| (`Atom "east_africa" : plTerm); (`Atom "djibouti" : plTerm) |];
  [| (`Atom "east_africa" : plTerm); (`Atom "ethiopia" : plTerm) |];
  [| (`Atom "east_africa" : plTerm); (`Atom "kenya" : plTerm) |];
  [| (`Atom "east_africa" : plTerm); (`Atom "seychelles" : plTerm) |];
  [| (`Atom "east_africa" : plTerm); (`Atom "somalia" : plTerm) |];
  [| (`Atom "east_africa" : plTerm); (`Atom "tanzania" : plTerm) |];
  [| (`Atom "east_africa" : plTerm); (`Atom "uganda" : plTerm) |];
  [| (`Atom "southern_africa" : plTerm); (`Atom "angola" : plTerm) |];
  [| (`Atom "southern_africa" : plTerm); (`Atom "botswana" : plTerm) |];
  [| (`Atom "southern_africa" : plTerm); (`Atom "lesotho" : plTerm) |];
  [| (`Atom "southern_africa" : plTerm); (`Atom "malagasy" : plTerm) |];
  [| (`Atom "southern_africa" : plTerm); (`Atom "malawi" : plTerm) |];
  [| (`Atom "southern_africa" : plTerm); (`Atom "mauritius" : plTerm) |];
  [| (`Atom "southern_africa" : plTerm); (`Atom "mozambique" : plTerm) |];
  [| (`Atom "southern_africa" : plTerm); (`Atom "south_africa" : plTerm) |];
  [| (`Atom "southern_africa" : plTerm); (`Atom "swaziland" : plTerm) |];
  [| (`Atom "southern_africa" : plTerm); (`Atom "zambia" : plTerm) |];
  [| (`Atom "southern_africa" : plTerm); (`Atom "zimbabwe" : plTerm) |];
  [| (`Atom "middle_east" : plTerm); (`Atom "bahrain" : plTerm) |];
  [| (`Atom "middle_east" : plTerm); (`Atom "iran" : plTerm) |];
  [| (`Atom "middle_east" : plTerm); (`Atom "iraq" : plTerm) |];
  [| (`Atom "middle_east" : plTerm); (`Atom "israel" : plTerm) |];
  [| (`Atom "middle_east" : plTerm); (`Atom "jordan" : plTerm) |];
  [| (`Atom "middle_east" : plTerm); (`Atom "kuwait" : plTerm) |];
  [| (`Atom "middle_east" : plTerm); (`Atom "lebanon" : plTerm) |];
  [| (`Atom "middle_east" : plTerm); (`Atom "oman" : plTerm) |];
  [| (`Atom "middle_east" : plTerm); (`Atom "qatar" : plTerm) |];
  [| (`Atom "middle_east" : plTerm); (`Atom "saudi_arabia" : plTerm) |];
  [| (`Atom "middle_east" : plTerm); (`Atom "south_yemen" : plTerm) |];
  [| (`Atom "middle_east" : plTerm); (`Atom "syria" : plTerm) |];
  [| (`Atom "middle_east" : plTerm); (`Atom "turkey" : plTerm) |];
  [| (`Atom "middle_east" : plTerm); (`Atom "united_arab_emirates" : plTerm) |];
  [| (`Atom "middle_east" : plTerm); (`Atom "yemen" : plTerm) |];
  [| (`Atom "indian_subcontinent" : plTerm); (`Atom "afghanistan" : plTerm) |];
  [| (`Atom "indian_subcontinent" : plTerm); (`Atom "bangladesh" : plTerm) |];
  [| (`Atom "indian_subcontinent" : plTerm); (`Atom "bhutan" : plTerm) |];
  [| (`Atom "indian_subcontinent" : plTerm); (`Atom "india" : plTerm) |];
  [| (`Atom "indian_subcontinent" : plTerm); (`Atom "maldives" : plTerm) |];
  [| (`Atom "indian_subcontinent" : plTerm); (`Atom "nepal" : plTerm) |];
  [| (`Atom "indian_subcontinent" : plTerm); (`Atom "pakistan" : plTerm) |];
  [| (`Atom "indian_subcontinent" : plTerm); (`Atom "sri_lanka" : plTerm) |];
  [| (`Atom "southeast_east" : plTerm); (`Atom "burma" : plTerm) |];
  [| (`Atom "southeast_east" : plTerm); (`Atom "cambodia" : plTerm) |];
  [| (`Atom "southeast_east" : plTerm); (`Atom "indonesia" : plTerm) |];
  [| (`Atom "southeast_east" : plTerm); (`Atom "laos" : plTerm) |];
  [| (`Atom "southeast_east" : plTerm); (`Atom "malaysia" : plTerm) |];
  [| (`Atom "southeast_east" : plTerm); (`Atom "philippines" : plTerm) |];
  [| (`Atom "southeast_east" : plTerm); (`Atom "singapore" : plTerm) |];
  [| (`Atom "southeast_east" : plTerm); (`Atom "thailand" : plTerm) |];
  [| (`Atom "southeast_east" : plTerm); (`Atom "vietnam" : plTerm) |];
  [| (`Atom "far_east" : plTerm); (`Atom "china" : plTerm) |];
  [| (`Atom "far_east" : plTerm); (`Atom "japan" : plTerm) |];
  [| (`Atom "far_east" : plTerm); (`Atom "north_korea" : plTerm) |];
  [| (`Atom "far_east" : plTerm); (`Atom "south_korea" : plTerm) |];
  [| (`Atom "far_east" : plTerm); (`Atom "taiwan" : plTerm) |];
  [| (`Atom "northern_asia" : plTerm); (`Atom "mongolia" : plTerm) |];
  [| (`Atom "northern_asia" : plTerm); (`Atom "soviet_union" : plTerm) |];
  [| (`Atom "afghanistan" : plTerm); (`Atom "amu_darya" : plTerm) |];
  [| (`Atom "angola" : plTerm); (`Atom "cubango" : plTerm) |];
  [| (`Atom "angola" : plTerm); (`Atom "zambesi" : plTerm) |];
  [| (`Atom "argentina" : plTerm); (`Atom "buenos_aires" : plTerm) |];
  [| (`Atom "argentina" : plTerm); (`Atom "parana" : plTerm) |];
  [| (`Atom "australia" : plTerm); (`Atom "melbourne" : plTerm) |];
  [| (`Atom "australia" : plTerm); (`Atom "murray" : plTerm) |];
  [| (`Atom "australia" : plTerm); (`Atom "sydney" : plTerm) |];
  [| (`Atom "austria" : plTerm); (`Atom "danube" : plTerm) |];
  [| (`Atom "austria" : plTerm); (`Atom "vienna" : plTerm) |];
  [| (`Atom "bangladesh" : plTerm); (`Atom "brahmaputra" : plTerm) |];
  [| (`Atom "belgium" : plTerm); (`Atom "brussels" : plTerm) |];
  [| (`Atom "brazil" : plTerm); (`Atom "amazon" : plTerm) |];
  [| (`Atom "brazil" : plTerm); (`Atom "parana" : plTerm) |];
  [| (`Atom "brazil" : plTerm); (`Atom "rio_de_janeiro" : plTerm) |];
  [| (`Atom "brazil" : plTerm); (`Atom "sao_paulo" : plTerm) |];
  [| (`Atom "burma" : plTerm); (`Atom "irrawaddy" : plTerm) |];
  [| (`Atom "burma" : plTerm); (`Atom "salween" : plTerm) |];
  [| (`Atom "cambodia" : plTerm); (`Atom "mekong" : plTerm) |];
  [| (`Atom "canada" : plTerm); (`Atom "mackenzie" : plTerm) |];
  [| (`Atom "canada" : plTerm); (`Atom "montreal" : plTerm) |];
  [| (`Atom "canada" : plTerm); (`Atom "toronto" : plTerm) |];
  [| (`Atom "canada" : plTerm); (`Atom "yukon" : plTerm) |];
  [| (`Atom "chile" : plTerm); (`Atom "santiago" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "amur" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "brahmaputra" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "canton" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "chungking" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "dairen" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "ganges" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "harbin" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "hwang_ho" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "indus" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "kowloon" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "mekong" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "mukden" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "peking" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "salween" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "shanghai" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "sian" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "tientsin" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "yangtze" : plTerm) |];
  [| (`Atom "colombia" : plTerm); (`Atom "orinoco" : plTerm) |];
  [| (`Atom "czechoslovakia" : plTerm); (`Atom "danube" : plTerm) |];
  [| (`Atom "czechoslovakia" : plTerm); (`Atom "elbe" : plTerm) |];
  [| (`Atom "czechoslovakia" : plTerm); (`Atom "oder" : plTerm) |];
  [| (`Atom "east_germany" : plTerm); (`Atom "berlin" : plTerm) |];
  [| (`Atom "east_germany" : plTerm); (`Atom "elbe" : plTerm) |];
  [| (`Atom "egypt" : plTerm); (`Atom "cairo" : plTerm) |];
  [| (`Atom "egypt" : plTerm); (`Atom "nile" : plTerm) |];
  [| (`Atom "france" : plTerm); (`Atom "paris" : plTerm) |];
  [| (`Atom "france" : plTerm); (`Atom "rhone" : plTerm) |];
  [| (`Atom "ghana" : plTerm); (`Atom "volta" : plTerm) |];
  [| (`Atom "greece" : plTerm); (`Atom "athens" : plTerm) |];
  [| (`Atom "guinea" : plTerm); (`Atom "niger_river" : plTerm) |];
  [| (`Atom "guinea" : plTerm); (`Atom "senegal_river" : plTerm) |];
  [| (`Atom "hungary" : plTerm); (`Atom "budapest" : plTerm) |];
  [| (`Atom "hungary" : plTerm); (`Atom "danube" : plTerm) |];
  [| (`Atom "india" : plTerm); (`Atom "bombay" : plTerm) |];
  [| (`Atom "india" : plTerm); (`Atom "calcutta" : plTerm) |];
  [| (`Atom "india" : plTerm); (`Atom "delhi" : plTerm) |];
  [| (`Atom "india" : plTerm); (`Atom "ganges" : plTerm) |];
  [| (`Atom "india" : plTerm); (`Atom "hyderabad" : plTerm) |];
  [| (`Atom "india" : plTerm); (`Atom "indus" : plTerm) |];
  [| (`Atom "india" : plTerm); (`Atom "madras" : plTerm) |];
  [| (`Atom "indonesia" : plTerm); (`Atom "jakarta" : plTerm) |];
  [| (`Atom "iran" : plTerm); (`Atom "tehran" : plTerm) |];
  [| (`Atom "iraq" : plTerm); (`Atom "euphrates" : plTerm) |];
  [| (`Atom "italy" : plTerm); (`Atom "milan" : plTerm) |];
  [| (`Atom "italy" : plTerm); (`Atom "naples" : plTerm) |];
  [| (`Atom "italy" : plTerm); (`Atom "rome" : plTerm) |];
  [| (`Atom "japan" : plTerm); (`Atom "kobe" : plTerm) |];
  [| (`Atom "japan" : plTerm); (`Atom "kyoto" : plTerm) |];
  [| (`Atom "japan" : plTerm); (`Atom "nagoya" : plTerm) |];
  [| (`Atom "japan" : plTerm); (`Atom "nanking" : plTerm) |];
  [| (`Atom "japan" : plTerm); (`Atom "osaka" : plTerm) |];
  [| (`Atom "japan" : plTerm); (`Atom "tokyo" : plTerm) |];
  [| (`Atom "japan" : plTerm); (`Atom "yokohama" : plTerm) |];
  [| (`Atom "laos" : plTerm); (`Atom "mekong" : plTerm) |];
  [| (`Atom "lesotho" : plTerm); (`Atom "orange" : plTerm) |];
  [| (`Atom "mali" : plTerm); (`Atom "niger_river" : plTerm) |];
  [| (`Atom "mali" : plTerm); (`Atom "senegal_river" : plTerm) |];
  [| (`Atom "mexico" : plTerm); (`Atom "colorado" : plTerm) |];
  [| (`Atom "mexico" : plTerm); (`Atom "mexico_city" : plTerm) |];
  [| (`Atom "mexico" : plTerm); (`Atom "rio_grande" : plTerm) |];
  [| (`Atom "mongolia" : plTerm); (`Atom "amur" : plTerm) |];
  [| (`Atom "mongolia" : plTerm); (`Atom "yenisei" : plTerm) |];
  [| (`Atom "mozambique" : plTerm); (`Atom "limpopo" : plTerm) |];
  [| (`Atom "mozambique" : plTerm); (`Atom "zambesi" : plTerm) |];
  [| (`Atom "netherlands" : plTerm); (`Atom "rhine" : plTerm) |];
  [| (`Atom "niger" : plTerm); (`Atom "niger_river" : plTerm) |];
  [| (`Atom "nigeria" : plTerm); (`Atom "niger_river" : plTerm) |];
  [| (`Atom "pakistan" : plTerm); (`Atom "indus" : plTerm) |];
  [| (`Atom "pakistan" : plTerm); (`Atom "karachi" : plTerm) |];
  [| (`Atom "paraguay" : plTerm); (`Atom "parana" : plTerm) |];
  [| (`Atom "peru" : plTerm); (`Atom "amazon" : plTerm) |];
  [| (`Atom "peru" : plTerm); (`Atom "lima" : plTerm) |];
  [| (`Atom "philippines" : plTerm); (`Atom "manila" : plTerm) |];
  [| (`Atom "poland" : plTerm); (`Atom "oder" : plTerm) |];
  [| (`Atom "poland" : plTerm); (`Atom "vistula" : plTerm) |];
  [| (`Atom "poland" : plTerm); (`Atom "warsaw" : plTerm) |];
  [| (`Atom "portugal" : plTerm); (`Atom "tagus" : plTerm) |];
  [| (`Atom "romania" : plTerm); (`Atom "bucharest" : plTerm) |];
  [| (`Atom "romania" : plTerm); (`Atom "danube" : plTerm) |];
  [| (`Atom "senegal" : plTerm); (`Atom "senegal_river" : plTerm) |];
  [| (`Atom "singapore" : plTerm); (`Atom "singapore_city" : plTerm) |];
  [| (`Atom "south_africa" : plTerm); (`Atom "cubango" : plTerm) |];
  [| (`Atom "south_africa" : plTerm); (`Atom "johannesburg" : plTerm) |];
  [| (`Atom "south_africa" : plTerm); (`Atom "limpopo" : plTerm) |];
  [| (`Atom "south_africa" : plTerm); (`Atom "orange" : plTerm) |];
  [| (`Atom "south_korea" : plTerm); (`Atom "pusan" : plTerm) |];
  [| (`Atom "south_korea" : plTerm); (`Atom "seoul" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "amu_darya" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "amur" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "don" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "kiev" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "lena" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "leningrad" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "moscow" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "ob" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "volga" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "yenisei" : plTerm) |];
  [| (`Atom "spain" : plTerm); (`Atom "barcelona" : plTerm) |];
  [| (`Atom "spain" : plTerm); (`Atom "madrid" : plTerm) |];
  [| (`Atom "spain" : plTerm); (`Atom "tagus" : plTerm) |];
  [| (`Atom "sudan" : plTerm); (`Atom "nile" : plTerm) |];
  [| (`Atom "switzerland" : plTerm); (`Atom "rhine" : plTerm) |];
  [| (`Atom "switzerland" : plTerm); (`Atom "rhone" : plTerm) |];
  [| (`Atom "syria" : plTerm); (`Atom "euphrates" : plTerm) |];
  [| (`Atom "thailand" : plTerm); (`Atom "bangkok" : plTerm) |];
  [| (`Atom "turkey" : plTerm); (`Atom "euphrates" : plTerm) |];
  [| (`Atom "turkey" : plTerm); (`Atom "istanbul" : plTerm) |];
  [| (`Atom "uganda" : plTerm); (`Atom "nile" : plTerm) |];
  [| (`Atom "united_kingdom" : plTerm); (`Atom "birmingham" : plTerm) |];
  [| (`Atom "united_kingdom" : plTerm); (`Atom "glasgow" : plTerm) |];
  [| (`Atom "united_kingdom" : plTerm); (`Atom "london" : plTerm) |];
  [| (`Atom "united_states" : plTerm); (`Atom "chicago" : plTerm) |];
  [| (`Atom "united_states" : plTerm); (`Atom "colorado" : plTerm) |];
  [| (`Atom "united_states" : plTerm); (`Atom "detroit" : plTerm) |];
  [| (`Atom "united_states" : plTerm); (`Atom "los_angeles" : plTerm) |];
  [| (`Atom "united_states" : plTerm); (`Atom "mississippi" : plTerm) |];
  [| (`Atom "united_states" : plTerm); (`Atom "new_york" : plTerm) |];
  [| (`Atom "united_states" : plTerm); (`Atom "philadelphia" : plTerm) |];
  [| (`Atom "united_states" : plTerm); (`Atom "rio_grande" : plTerm) |];
  [| (`Atom "united_states" : plTerm); (`Atom "yukon" : plTerm) |];
  [| (`Atom "upper_volta" : plTerm); (`Atom "volta" : plTerm) |];
  [| (`Atom "venezuela" : plTerm); (`Atom "caracas" : plTerm) |];
  [| (`Atom "venezuela" : plTerm); (`Atom "orinoco" : plTerm) |];
  [| (`Atom "vietnam" : plTerm); (`Atom "mekong" : plTerm) |];
  [| (`Atom "vietnam" : plTerm); (`Atom "saigon" : plTerm) |];
  [| (`Atom "west_germany" : plTerm); (`Atom "danube" : plTerm) |];
  [| (`Atom "west_germany" : plTerm); (`Atom "elbe" : plTerm) |];
  [| (`Atom "west_germany" : plTerm); (`Atom "hamburg" : plTerm) |];
  [| (`Atom "west_germany" : plTerm); (`Atom "rhine" : plTerm) |];
  [| (`Atom "yugoslavia" : plTerm); (`Atom "danube" : plTerm) |];
  [| (`Atom "zaire" : plTerm); (`Atom "congo_river" : plTerm) |];
  [| (`Atom "zambia" : plTerm); (`Atom "congo_river" : plTerm) |];
  [| (`Atom "zambia" : plTerm); (`Atom "zambesi" : plTerm) |];
|]
(* user:country/10: 156 facts *)
let k11 : Jit.fact_table = Jit.fact_table [|
  [| (`Atom "afghanistan" : plTerm); (`Atom "indian_subcontinent" : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (-65)) : plTerm); (`Int (Z.of_int (254)) : plTerm); (`Int (Z.of_int (861)) : plTerm); (`Int (Z.of_int (18)) : plTerm); (`Int (Z.of_int (290)) : plTerm); (`Atom "kabul" : plTerm); (`Atom "afghani" : plTerm) |];
  [| (`Atom "albania" : plTerm); (`Atom "southern_europe" : plTerm); (`Int (Z.of_int (41)) : plTerm); (`Int (Z.of_int (-20)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (100)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (350)) : plTerm); (`Atom "tirana" : plTerm); (`Atom "lek" : plTerm) |];
  [| (`Atom "algeria" : plTerm); (`Atom "north_africa" : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (-11)) : plTerm); (`Int (Z.of_int (919)) : plTerm); (`Int (Z.of_int (951)) : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (770)) : plTerm); (`Atom "algiers" : plTerm); (`Atom "dinar" : plTerm) |];
  [| (`Atom "andorra" : plTerm); (`Atom "southern_europe" : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (-1)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (179)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (25)) : plTerm); (`Atom "andorra_la_villa" : plTerm); (`Atom "franc_peseta" : plTerm) |];
  [| (`Atom "angola" : plTerm); (`Atom "southern_africa" : plTerm); (`Int (Z.of_int (-12)) : plTerm); (`Int (Z.of_int (-18)) : plTerm); (`Int (Z.of_int (481)) : plTerm); (`Int (Z.of_int (351)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (810)) : plTerm); (`Atom "luanda" : plTerm); (`Atom "?" : plTerm) |];
  [| (`Atom "argentina" : plTerm); (`Atom "south_america" : plTerm); (`Int (Z.of_int (-35)) : plTerm); (`Int (Z.of_int (66)) : plTerm); (`Int (Z.of_int (1072)) : plTerm); (`Int (Z.of_int (67)) : plTerm); (`Int (Z.of_int (23)) : plTerm); (`Int (Z.of_int (920)) : plTerm); (`Atom "buenos_aires" : plTerm); (`Atom "peso" : plTerm) |];
  [| (`Atom "australia" : plTerm); (`Atom "australasia" : plTerm); (`Int (Z.of_int (-23)) : plTerm); (`Int (Z.of_int (-135)) : plTerm); (`Int (Z.of_int (2967)) : plTerm); (`Int (Z.of_int (909)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (268)) : plTerm); (`Atom "canberra" : plTerm); (`Atom "australian_dollar" : plTerm) |];
  [| (`Atom "austria" : plTerm); (`Atom "western_europe" : plTerm); (`Int (Z.of_int (47)) : plTerm); (`Int (Z.of_int (-14)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (374)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (520)) : plTerm); (`Atom "vienna" : plTerm); (`Atom "schilling" : plTerm) |];
  [| (`Atom "bahamas" : plTerm); (`Atom "caribbean" : plTerm); (`Int (Z.of_int (24)) : plTerm); (`Int (Z.of_int (74)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (404)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (190)) : plTerm); (`Atom "nassau" : plTerm); (`Atom "bahamian_dollar" : plTerm) |];
  [| (`Atom "bahrain" : plTerm); (`Atom "middle_east" : plTerm); (`Int (Z.of_int (26)) : plTerm); (`Int (Z.of_int (-50)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (231)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (230)) : plTerm); (`Atom "manama" : plTerm); (`Atom "dinar" : plTerm) |];
  [| (`Atom "bangladesh" : plTerm); (`Atom "indian_subcontinent" : plTerm); (`Int (Z.of_int (24)) : plTerm); (`Int (Z.of_int (-90)) : plTerm); (`Int (Z.of_int (55)) : plTerm); (`Int (Z.of_int (126)) : plTerm); (`Int (Z.of_int (71)) : plTerm); (`Int (Z.of_int (317)) : plTerm); (`Atom "dacca" : plTerm); (`Atom "taka" : plTerm) |];
  [| (`Atom "barbados" : plTerm); (`Atom "caribbean" : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (59)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (166)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (240)) : plTerm); (`Atom "bridgetown" : plTerm); (`Atom "east_carribean_dollar" : plTerm) |];
  [| (`Atom "belgium" : plTerm); (`Atom "western_europe" : plTerm); (`Int (Z.of_int (51)) : plTerm); (`Int (Z.of_int (-5)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (779)) : plTerm); (`Int (Z.of_int (9)) : plTerm); (`Int (Z.of_int (711)) : plTerm); (`Atom "brussels" : plTerm); (`Atom "franc" : plTerm) |];
  [| (`Atom "belize" : plTerm); (`Atom "central_america" : plTerm); (`Int (Z.of_int (17)) : plTerm); (`Int (Z.of_int (88)) : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (866)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (82)) : plTerm); (`Atom "belize_town" : plTerm); (`Atom "?" : plTerm) |];
  [| (`Atom "bhutan" : plTerm); (`Atom "indian_subcontinent" : plTerm); (`Int (Z.of_int (27)) : plTerm); (`Int (Z.of_int (-90)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (305)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (150)) : plTerm); (`Atom "thimphu" : plTerm); (`Atom "indian_rupee" : plTerm) |];
  [| (`Atom "bolivia" : plTerm); (`Atom "south_america" : plTerm); (`Int (Z.of_int (-17)) : plTerm); (`Int (Z.of_int (64)) : plTerm); (`Int (Z.of_int (424)) : plTerm); (`Int (Z.of_int (162)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (330)) : plTerm); (`Atom "sucre" : plTerm); (`Atom "peso" : plTerm) |];
  [| (`Atom "botswana" : plTerm); (`Atom "southern_africa" : plTerm); (`Int (Z.of_int (-22)) : plTerm); (`Int (Z.of_int (-24)) : plTerm); (`Int (Z.of_int (219)) : plTerm); (`Int (Z.of_int (815)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (650)) : plTerm); (`Atom "gaborone" : plTerm); (`Atom "south_african_rand" : plTerm) |];
  [| (`Atom "brazil" : plTerm); (`Atom "south_america" : plTerm); (`Int (Z.of_int (-13)) : plTerm); (`Int (Z.of_int (53)) : plTerm); (`Int (Z.of_int (3286)) : plTerm); (`Int (Z.of_int (470)) : plTerm); (`Int (Z.of_int (105)) : plTerm); (`Int (Z.of_int (137)) : plTerm); (`Atom "brasilia" : plTerm); (`Atom "cruzeiro" : plTerm) |];
  [| (`Atom "bulgaria" : plTerm); (`Atom "eastern_europe" : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (-25)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (829)) : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (620)) : plTerm); (`Atom "sofia" : plTerm); (`Atom "lev" : plTerm) |];
  [| (`Atom "burma" : plTerm); (`Atom "southeast_east" : plTerm); (`Int (Z.of_int (21)) : plTerm); (`Int (Z.of_int (-96)) : plTerm); (`Int (Z.of_int (261)) : plTerm); (`Int (Z.of_int (789)) : plTerm); (`Int (Z.of_int (29)) : plTerm); (`Int (Z.of_int (560)) : plTerm); (`Atom "rangoon" : plTerm); (`Atom "kyat" : plTerm) |];
  [| (`Atom "burundi" : plTerm); (`Atom "central_africa" : plTerm); (`Int (Z.of_int (-3)) : plTerm); (`Int (Z.of_int (-30)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (739)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (600)) : plTerm); (`Atom "bujumbura" : plTerm); (`Atom "franc" : plTerm) |];
  [| (`Atom "cambodia" : plTerm); (`Atom "southeast_east" : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (-105)) : plTerm); (`Int (Z.of_int (69)) : plTerm); (`Int (Z.of_int (898)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (640)) : plTerm); (`Atom "phnom_penh" : plTerm); (`Atom "riel" : plTerm) |];
  [| (`Atom "cameroon" : plTerm); (`Atom "west_africa" : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (-12)) : plTerm); (`Int (Z.of_int (183)) : plTerm); (`Int (Z.of_int (568)) : plTerm); (`Int (Z.of_int (6)) : plTerm); (`Int (Z.of_int (170)) : plTerm); (`Atom "yaounde" : plTerm); (`Atom "cfa_franc" : plTerm) |];
  [| (`Atom "canada" : plTerm); (`Atom "north_america" : plTerm); (`Int (Z.of_int (60)) : plTerm); (`Int (Z.of_int (100)) : plTerm); (`Int (Z.of_int (3851)) : plTerm); (`Int (Z.of_int (809)) : plTerm); (`Int (Z.of_int (22)) : plTerm); (`Int (Z.of_int (47)) : plTerm); (`Atom "ottawa" : plTerm); (`Atom "canadian_dollar" : plTerm) |];
  [| (`Atom "central_african_republic" : plTerm); (`Atom "central_africa" : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (-20)) : plTerm); (`Int (Z.of_int (241)) : plTerm); (`Int (Z.of_int (313)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (720)) : plTerm); (`Atom "bangui" : plTerm); (`Atom "cfa_franc" : plTerm) |];
  [| (`Atom "chad" : plTerm); (`Atom "central_africa" : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (-17)) : plTerm); (`Int (Z.of_int (495)) : plTerm); (`Int (Z.of_int (752)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (870)) : plTerm); (`Atom "n_djamena" : plTerm); (`Atom "cfa_franc" : plTerm) |];
  [| (`Atom "chile" : plTerm); (`Atom "south_america" : plTerm); (`Int (Z.of_int (-35)) : plTerm); (`Int (Z.of_int (71)) : plTerm); (`Int (Z.of_int (286)) : plTerm); (`Int (Z.of_int (396)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (230)) : plTerm); (`Atom "santiago" : plTerm); (`Atom "escudo" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "far_east" : plTerm); (`Int (Z.of_int (30)) : plTerm); (`Int (Z.of_int (-110)) : plTerm); (`Int (Z.of_int (3691)) : plTerm); (`Int (Z.of_int (502)) : plTerm); (`Int (Z.of_int (840)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Atom "peking" : plTerm); (`Atom "yuan" : plTerm) |];
  [| (`Atom "colombia" : plTerm); (`Atom "south_america" : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (73)) : plTerm); (`Int (Z.of_int (455)) : plTerm); (`Int (Z.of_int (335)) : plTerm); (`Int (Z.of_int (23)) : plTerm); (`Int (Z.of_int (210)) : plTerm); (`Atom "bogota" : plTerm); (`Atom "peso" : plTerm) |];
  [| (`Atom "congo" : plTerm); (`Atom "central_africa" : plTerm); (`Int (Z.of_int (-1)) : plTerm); (`Int (Z.of_int (-16)) : plTerm); (`Int (Z.of_int (132)) : plTerm); (`Int (Z.of_int (46)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Atom "brazzaville" : plTerm); (`Atom "cfa_franc" : plTerm) |];
  [| (`Atom "costa_rica" : plTerm); (`Atom "central_america" : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (84)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (653)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (890)) : plTerm); (`Atom "san_jose" : plTerm); (`Atom "colon" : plTerm) |];
  [| (`Atom "cuba" : plTerm); (`Atom "caribbean" : plTerm); (`Int (Z.of_int (22)) : plTerm); (`Int (Z.of_int (79)) : plTerm); (`Int (Z.of_int (44)) : plTerm); (`Int (Z.of_int (218)) : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (870)) : plTerm); (`Atom "havana" : plTerm); (`Atom "peso" : plTerm) |];
  [| (`Atom "cyprus" : plTerm); (`Atom "southern_europe" : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (-33)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (572)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (660)) : plTerm); (`Atom "nicosia" : plTerm); (`Atom "pound" : plTerm) |];
  [| (`Atom "czechoslovakia" : plTerm); (`Atom "eastern_europe" : plTerm); (`Int (Z.of_int (49)) : plTerm); (`Int (Z.of_int (-17)) : plTerm); (`Int (Z.of_int (49)) : plTerm); (`Int (Z.of_int (371)) : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (580)) : plTerm); (`Atom "prague" : plTerm); (`Atom "koruna" : plTerm) |];
  [| (`Atom "dahomey" : plTerm); (`Atom "west_africa" : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (-2)) : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (483)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (910)) : plTerm); (`Atom "porto_novo" : plTerm); (`Atom "cfa_franc" : plTerm) |];
  [| (`Atom "denmark" : plTerm); (`Atom "scandinavia" : plTerm); (`Int (Z.of_int (55)) : plTerm); (`Int (Z.of_int (-9)) : plTerm); (`Int (Z.of_int (16)) : plTerm); (`Int (Z.of_int (615)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (130)) : plTerm); (`Atom "copenhagen" : plTerm); (`Atom "krone" : plTerm) |];
  [| (`Atom "djibouti" : plTerm); (`Atom "east_africa" : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (-42)) : plTerm); (`Int (Z.of_int (9)) : plTerm); (`Int (Z.of_int (71)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (45)) : plTerm); (`Atom "djibouti" : plTerm); (`Atom "?" : plTerm) |];
  [| (`Atom "dominican_republic" : plTerm); (`Atom "caribbean" : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (70)) : plTerm); (`Int (Z.of_int (18)) : plTerm); (`Int (Z.of_int (704)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (430)) : plTerm); (`Atom "santa_domingo" : plTerm); (`Atom "peso" : plTerm) |];
  [| (`Atom "east_germany" : plTerm); (`Atom "eastern_europe" : plTerm); (`Int (Z.of_int (52)) : plTerm); (`Int (Z.of_int (-12)) : plTerm); (`Int (Z.of_int (40)) : plTerm); (`Int (Z.of_int (646)) : plTerm); (`Int (Z.of_int (16)) : plTerm); (`Int (Z.of_int (980)) : plTerm); (`Atom "east_berlin" : plTerm); (`Atom "ddr_mark" : plTerm) |];
  [| (`Atom "ecuador" : plTerm); (`Atom "south_america" : plTerm); (`Int (Z.of_int (-2)) : plTerm); (`Int (Z.of_int (78)) : plTerm); (`Int (Z.of_int (105)) : plTerm); (`Int (Z.of_int (685)) : plTerm); (`Int (Z.of_int (6)) : plTerm); (`Int (Z.of_int (730)) : plTerm); (`Atom "quito" : plTerm); (`Atom "sucre" : plTerm) |];
  [| (`Atom "egypt" : plTerm); (`Atom "north_africa" : plTerm); (`Int (Z.of_int (28)) : plTerm); (`Int (Z.of_int (-31)) : plTerm); (`Int (Z.of_int (386)) : plTerm); (`Int (Z.of_int (872)) : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (620)) : plTerm); (`Atom "cairo" : plTerm); (`Atom "egyptian_pound" : plTerm) |];
  [| (`Atom "eire" : plTerm); (`Atom "western_europe" : plTerm); (`Int (Z.of_int (53)) : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (26)) : plTerm); (`Int (Z.of_int (600)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (30)) : plTerm); (`Atom "dublin" : plTerm); (`Atom "irish_pound" : plTerm) |];
  [| (`Atom "el_salvador" : plTerm); (`Atom "central_america" : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (89)) : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (260)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (860)) : plTerm); (`Atom "san_salvador" : plTerm); (`Atom "colon" : plTerm) |];
  [| (`Atom "equatorial_guinea" : plTerm); (`Atom "west_africa" : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (-10)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (832)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (300)) : plTerm); (`Atom "santa_isabel" : plTerm); (`Atom "peveta" : plTerm) |];
  [| (`Atom "ethiopia" : plTerm); (`Atom "east_africa" : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (-40)) : plTerm); (`Int (Z.of_int (457)) : plTerm); (`Int (Z.of_int (142)) : plTerm); (`Int (Z.of_int (26)) : plTerm); (`Int (Z.of_int (80)) : plTerm); (`Atom "addis_ababa" : plTerm); (`Atom "ethiopean_dollar" : plTerm) |];
  [| (`Atom "fiji" : plTerm); (`Atom "australasia" : plTerm); (`Int (Z.of_int (-17)) : plTerm); (`Int (Z.of_int (-179)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (55)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (550)) : plTerm); (`Atom "suva" : plTerm); (`Atom "fiji_dollar" : plTerm) |];
  [| (`Atom "finland" : plTerm); (`Atom "scandinavia" : plTerm); (`Int (Z.of_int (65)) : plTerm); (`Int (Z.of_int (-27)) : plTerm); (`Int (Z.of_int (130)) : plTerm); (`Int (Z.of_int (119)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (660)) : plTerm); (`Atom "helsinki" : plTerm); (`Atom "markka" : plTerm) |];
  [| (`Atom "france" : plTerm); (`Atom "western_europe" : plTerm); (`Int (Z.of_int (47)) : plTerm); (`Int (Z.of_int (-3)) : plTerm); (`Int (Z.of_int (212)) : plTerm); (`Int (Z.of_int (973)) : plTerm); (`Int (Z.of_int (52)) : plTerm); (`Int (Z.of_int (350)) : plTerm); (`Atom "paris" : plTerm); (`Atom "franc" : plTerm) |];
  [| (`Atom "french_guiana" : plTerm); (`Atom "south_america" : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (53)) : plTerm); (`Int (Z.of_int (34)) : plTerm); (`Int (Z.of_int (740)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (27)) : plTerm); (`Atom "cayenne" : plTerm); (`Atom "?" : plTerm) |];
  [| (`Atom "gabon" : plTerm); (`Atom "central_africa" : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (-10)) : plTerm); (`Int (Z.of_int (102)) : plTerm); (`Int (Z.of_int (317)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (520)) : plTerm); (`Atom "libreville" : plTerm); (`Atom "cfa_franc" : plTerm) |];
  [| (`Atom "gambia" : plTerm); (`Atom "west_africa" : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (16)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (490)) : plTerm); (`Atom "banjul" : plTerm); (`Atom "dalasi" : plTerm) |];
  [| (`Atom "ghana" : plTerm); (`Atom "west_africa" : plTerm); (`Int (Z.of_int (6)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (92)) : plTerm); (`Int (Z.of_int (100)) : plTerm); (`Int (Z.of_int (9)) : plTerm); (`Int (Z.of_int (360)) : plTerm); (`Atom "accra" : plTerm); (`Atom "cedi" : plTerm) |];
  [| (`Atom "greece" : plTerm); (`Atom "southern_europe" : plTerm); (`Int (Z.of_int (40)) : plTerm); (`Int (Z.of_int (-23)) : plTerm); (`Int (Z.of_int (50)) : plTerm); (`Int (Z.of_int (547)) : plTerm); (`Int (Z.of_int (9)) : plTerm); (`Int (Z.of_int (30)) : plTerm); (`Atom "athens" : plTerm); (`Atom "drachma" : plTerm) |];
  [| (`Atom "grenada" : plTerm); (`Atom "caribbean" : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (61)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (133)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (100)) : plTerm); (`Atom "st_georges" : plTerm); (`Atom "east_caribbean_dollar" : plTerm) |];
  [| (`Atom "guatemala" : plTerm); (`Atom "central_america" : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (90)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (540)) : plTerm); (`Atom "guatamala_city" : plTerm); (`Atom "quetzal" : plTerm) |];
  [| (`Atom "guinea" : plTerm); (`Atom "west_africa" : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (94)) : plTerm); (`Int (Z.of_int (925)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (210)) : plTerm); (`Atom "conakry" : plTerm); (`Atom "syli" : plTerm) |];
  [| (`Atom "guinea_bissau" : plTerm); (`Atom "west_africa" : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (948)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (510)) : plTerm); (`Atom "bissau" : plTerm); (`Atom "pataca" : plTerm) |];
  [| (`Atom "guyana" : plTerm); (`Atom "south_america" : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (59)) : plTerm); (`Int (Z.of_int (83)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (760)) : plTerm); (`Atom "georgetown" : plTerm); (`Atom "guyana_dollar" : plTerm) |];
  [| (`Atom "haiti" : plTerm); (`Atom "caribbean" : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (72)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (714)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (200)) : plTerm); (`Atom "port_au_prince" : plTerm); (`Atom "gourde" : plTerm) |];
  [| (`Atom "honduras" : plTerm); (`Atom "central_america" : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (86)) : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (277)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (780)) : plTerm); (`Atom "tegucigalpa" : plTerm); (`Atom "lempira" : plTerm) |];
  [| (`Atom "hungary" : plTerm); (`Atom "eastern_europe" : plTerm); (`Int (Z.of_int (47)) : plTerm); (`Int (Z.of_int (-19)) : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (919)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (410)) : plTerm); (`Atom "budapest" : plTerm); (`Atom "forint" : plTerm) |];
  [| (`Atom "iceland" : plTerm); (`Atom "western_europe" : plTerm); (`Int (Z.of_int (65)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (39)) : plTerm); (`Int (Z.of_int (702)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (210)) : plTerm); (`Atom "reykjavik" : plTerm); (`Atom "krona" : plTerm) |];
  [| (`Atom "india" : plTerm); (`Atom "indian_subcontinent" : plTerm); (`Int (Z.of_int (20)) : plTerm); (`Int (Z.of_int (-80)) : plTerm); (`Int (Z.of_int (1229)) : plTerm); (`Int (Z.of_int (919)) : plTerm); (`Int (Z.of_int (574)) : plTerm); (`Int (Z.of_int (220)) : plTerm); (`Atom "new_delhi" : plTerm); (`Atom "rupee" : plTerm) |];
  [| (`Atom "indonesia" : plTerm); (`Atom "southeast_east" : plTerm); (`Int (Z.of_int (-5)) : plTerm); (`Int (Z.of_int (-115)) : plTerm); (`Int (Z.of_int (735)) : plTerm); (`Int (Z.of_int (268)) : plTerm); (`Int (Z.of_int (124)) : plTerm); (`Int (Z.of_int (600)) : plTerm); (`Atom "jakarta" : plTerm); (`Atom "rupiah" : plTerm) |];
  [| (`Atom "iran" : plTerm); (`Atom "middle_east" : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (-53)) : plTerm); (`Int (Z.of_int (636)) : plTerm); (`Int (Z.of_int (363)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Atom "tehran" : plTerm); (`Atom "rial" : plTerm) |];
  [| (`Atom "iraq" : plTerm); (`Atom "middle_east" : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (-44)) : plTerm); (`Int (Z.of_int (167)) : plTerm); (`Int (Z.of_int (567)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (410)) : plTerm); (`Atom "baghdad" : plTerm); (`Atom "dinar" : plTerm) |];
  [| (`Atom "israel" : plTerm); (`Atom "middle_east" : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (-35)) : plTerm); (`Int (Z.of_int (34)) : plTerm); (`Int (Z.of_int (493)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (228)) : plTerm); (`Atom "jerusalem" : plTerm); (`Atom "israeli_pound" : plTerm) |];
  [| (`Atom "italy" : plTerm); (`Atom "southern_europe" : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (-13)) : plTerm); (`Int (Z.of_int (116)) : plTerm); (`Int (Z.of_int (303)) : plTerm); (`Int (Z.of_int (55)) : plTerm); (`Int (Z.of_int (262)) : plTerm); (`Atom "rome" : plTerm); (`Atom "lira" : plTerm) |];
  [| (`Atom "ivory_coast" : plTerm); (`Atom "west_africa" : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (124)) : plTerm); (`Int (Z.of_int (503)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (640)) : plTerm); (`Atom "abidjan" : plTerm); (`Atom "cfa_franc" : plTerm) |];
  [| (`Atom "jamaica" : plTerm); (`Atom "caribbean" : plTerm); (`Int (Z.of_int (18)) : plTerm); (`Int (Z.of_int (77)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (411)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (980)) : plTerm); (`Atom "kingston" : plTerm); (`Atom "jamaican_dollar" : plTerm) |];
  [| (`Atom "japan" : plTerm); (`Atom "far_east" : plTerm); (`Int (Z.of_int (36)) : plTerm); (`Int (Z.of_int (-136)) : plTerm); (`Int (Z.of_int (143)) : plTerm); (`Int (Z.of_int (574)) : plTerm); (`Int (Z.of_int (108)) : plTerm); (`Int (Z.of_int (710)) : plTerm); (`Atom "tokyo" : plTerm); (`Atom "yen" : plTerm) |];
  [| (`Atom "jordan" : plTerm); (`Atom "middle_east" : plTerm); (`Int (Z.of_int (31)) : plTerm); (`Int (Z.of_int (-36)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (297)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (560)) : plTerm); (`Atom "amman" : plTerm); (`Atom "dinar" : plTerm) |];
  [| (`Atom "kenya" : plTerm); (`Atom "east_africa" : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (-38)) : plTerm); (`Int (Z.of_int (224)) : plTerm); (`Int (Z.of_int (960)) : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (480)) : plTerm); (`Atom "nairobi" : plTerm); (`Atom "kenya_shilling" : plTerm) |];
  [| (`Atom "kuwait" : plTerm); (`Atom "middle_east" : plTerm); (`Int (Z.of_int (29)) : plTerm); (`Int (Z.of_int (-47)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (780)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (880)) : plTerm); (`Atom "kuwait_city" : plTerm); (`Atom "kuwaiti_dinar" : plTerm) |];
  [| (`Atom "laos" : plTerm); (`Atom "southeast_east" : plTerm); (`Int (Z.of_int (18)) : plTerm); (`Int (Z.of_int (-105)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (180)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (180)) : plTerm); (`Atom "vientiane" : plTerm); (`Atom "kip" : plTerm) |];
  [| (`Atom "lebanon" : plTerm); (`Atom "middle_east" : plTerm); (`Int (Z.of_int (34)) : plTerm); (`Int (Z.of_int (-36)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (213)) : plTerm); (`Atom "beirut" : plTerm); (`Atom "lebanese_pound" : plTerm) |];
  [| (`Atom "lesotho" : plTerm); (`Atom "southern_africa" : plTerm); (`Int (Z.of_int (-30)) : plTerm); (`Int (Z.of_int (-28)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (716)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (200)) : plTerm); (`Atom "masero" : plTerm); (`Atom "rand" : plTerm) |];
  [| (`Atom "liberia" : plTerm); (`Atom "west_africa" : plTerm); (`Int (Z.of_int (6)) : plTerm); (`Int (Z.of_int (9)) : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (660)) : plTerm); (`Atom "monrovia" : plTerm); (`Atom "us_dollar" : plTerm) |];
  [| (`Atom "libya" : plTerm); (`Atom "north_africa" : plTerm); (`Int (Z.of_int (28)) : plTerm); (`Int (Z.of_int (-17)) : plTerm); (`Int (Z.of_int (679)) : plTerm); (`Int (Z.of_int (536)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (257)) : plTerm); (`Atom "tripoli" : plTerm); (`Atom "libyan_dinar" : plTerm) |];
  [| (`Atom "liechtenstein" : plTerm); (`Atom "western_europe" : plTerm); (`Int (Z.of_int (47)) : plTerm); (`Int (Z.of_int (-9)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (62)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (23)) : plTerm); (`Atom "vaduz" : plTerm); (`Atom "swiss_franc" : plTerm) |];
  [| (`Atom "luxembourg" : plTerm); (`Atom "western_europe" : plTerm); (`Int (Z.of_int (50)) : plTerm); (`Int (Z.of_int (-6)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (999)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (350)) : plTerm); (`Atom "luxembourg" : plTerm); (`Atom "luxembourg_franc" : plTerm) |];
  [| (`Atom "malagasy" : plTerm); (`Atom "southern_africa" : plTerm); (`Int (Z.of_int (-20)) : plTerm); (`Int (Z.of_int (-47)) : plTerm); (`Int (Z.of_int (203)) : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (655)) : plTerm); (`Atom "tananarive" : plTerm); (`Atom "ariary" : plTerm) |];
  [| (`Atom "malawi" : plTerm); (`Atom "southern_africa" : plTerm); (`Int (Z.of_int (-13)) : plTerm); (`Int (Z.of_int (-34)) : plTerm); (`Int (Z.of_int (45)) : plTerm); (`Int (Z.of_int (747)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (790)) : plTerm); (`Atom "zomba" : plTerm); (`Atom "kwacha" : plTerm) |];
  [| (`Atom "malaysia" : plTerm); (`Atom "southeast_east" : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (-110)) : plTerm); (`Int (Z.of_int (128)) : plTerm); (`Int (Z.of_int (328)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (920)) : plTerm); (`Atom "kuala_lumpa" : plTerm); (`Atom "malaysian_dollar" : plTerm) |];
  [| (`Atom "maldives" : plTerm); (`Atom "indian_subcontinent" : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (-73)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (115)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (123)) : plTerm); (`Atom "male" : plTerm); (`Atom "rupee" : plTerm) |];
  [| (`Atom "mali" : plTerm); (`Atom "west_africa" : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (464)) : plTerm); (`Int (Z.of_int (873)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (380)) : plTerm); (`Atom "bamako" : plTerm); (`Atom "mali_franc" : plTerm) |];
  [| (`Atom "malta" : plTerm); (`Atom "southern_europe" : plTerm); (`Int (Z.of_int (36)) : plTerm); (`Int (Z.of_int (-14)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (122)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (319)) : plTerm); (`Atom "valetta" : plTerm); (`Atom "pound" : plTerm) |];
  [| (`Atom "mauritania" : plTerm); (`Atom "west_africa" : plTerm); (`Int (Z.of_int (21)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (419)) : plTerm); (`Int (Z.of_int (229)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (260)) : plTerm); (`Atom "nouakchott" : plTerm); (`Atom "ouguiya" : plTerm) |];
  [| (`Atom "mauritius" : plTerm); (`Atom "southern_africa" : plTerm); (`Int (Z.of_int (-20)) : plTerm); (`Int (Z.of_int (-57)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (787)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (870)) : plTerm); (`Atom "port_louis" : plTerm); (`Atom "rupee" : plTerm) |];
  [| (`Atom "mexico" : plTerm); (`Atom "central_america" : plTerm); (`Int (Z.of_int (20)) : plTerm); (`Int (Z.of_int (100)) : plTerm); (`Int (Z.of_int (761)) : plTerm); (`Int (Z.of_int (601)) : plTerm); (`Int (Z.of_int (54)) : plTerm); (`Int (Z.of_int (300)) : plTerm); (`Atom "mexico_city" : plTerm); (`Atom "peso" : plTerm) |];
  [| (`Atom "monaco" : plTerm); (`Atom "southern_europe" : plTerm); (`Int (Z.of_int (44)) : plTerm); (`Int (Z.of_int (-7)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (30)) : plTerm); (`Atom "monaco" : plTerm); (`Atom "french_franc" : plTerm) |];
  [| (`Atom "mongolia" : plTerm); (`Atom "northern_asia" : plTerm); (`Int (Z.of_int (47)) : plTerm); (`Int (Z.of_int (-103)) : plTerm); (`Int (Z.of_int (604)) : plTerm); (`Int (Z.of_int (247)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (360)) : plTerm); (`Atom "ulan_bator" : plTerm); (`Atom "tighrik" : plTerm) |];
  [| (`Atom "morocco" : plTerm); (`Atom "north_africa" : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (6)) : plTerm); (`Int (Z.of_int (171)) : plTerm); (`Int (Z.of_int (953)) : plTerm); (`Int (Z.of_int (16)) : plTerm); (`Int (Z.of_int (310)) : plTerm); (`Atom "rabat" : plTerm); (`Atom "dirham" : plTerm) |];
  [| (`Atom "mozambique" : plTerm); (`Atom "southern_africa" : plTerm); (`Int (Z.of_int (-19)) : plTerm); (`Int (Z.of_int (-35)) : plTerm); (`Int (Z.of_int (303)) : plTerm); (`Int (Z.of_int (373)) : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (820)) : plTerm); (`Atom "maputo" : plTerm); (`Atom "?" : plTerm) |];
  [| (`Atom "nepal" : plTerm); (`Atom "indian_subcontinent" : plTerm); (`Int (Z.of_int (28)) : plTerm); (`Int (Z.of_int (-84)) : plTerm); (`Int (Z.of_int (54)) : plTerm); (`Int (Z.of_int (362)) : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (20)) : plTerm); (`Atom "katmandu" : plTerm); (`Atom "nepalese_rupee" : plTerm) |];
  [| (`Atom "netherlands" : plTerm); (`Atom "western_europe" : plTerm); (`Int (Z.of_int (52)) : plTerm); (`Int (Z.of_int (-5)) : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (192)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (500)) : plTerm); (`Atom "amsterdam" : plTerm); (`Atom "guilder" : plTerm) |];
  [| (`Atom "new_zealand" : plTerm); (`Atom "australasia" : plTerm); (`Int (Z.of_int (-40)) : plTerm); (`Int (Z.of_int (-176)) : plTerm); (`Int (Z.of_int (103)) : plTerm); (`Int (Z.of_int (736)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (962)) : plTerm); (`Atom "wellington" : plTerm); (`Atom "new_zealand_dollar" : plTerm) |];
  [| (`Atom "nicaragua" : plTerm); (`Atom "central_america" : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (85)) : plTerm); (`Int (Z.of_int (57)) : plTerm); (`Int (Z.of_int (143)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Atom "managua" : plTerm); (`Atom "cordoba" : plTerm) |];
  [| (`Atom "niger" : plTerm); (`Atom "west_africa" : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (-10)) : plTerm); (`Int (Z.of_int (489)) : plTerm); (`Int (Z.of_int (206)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (300)) : plTerm); (`Atom "niamey" : plTerm); (`Atom "cfa_franc" : plTerm) |];
  [| (`Atom "nigeria" : plTerm); (`Atom "west_africa" : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (-8)) : plTerm); (`Int (Z.of_int (356)) : plTerm); (`Int (Z.of_int (669)) : plTerm); (`Int (Z.of_int (79)) : plTerm); (`Int (Z.of_int (759)) : plTerm); (`Atom "lagos" : plTerm); (`Atom "naira" : plTerm) |];
  [| (`Atom "north_korea" : plTerm); (`Atom "far_east" : plTerm); (`Int (Z.of_int (40)) : plTerm); (`Int (Z.of_int (-127)) : plTerm); (`Int (Z.of_int (46)) : plTerm); (`Int (Z.of_int (768)) : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (90)) : plTerm); (`Atom "pvongvang" : plTerm); (`Atom "won" : plTerm) |];
  [| (`Atom "norway" : plTerm); (`Atom "scandinavia" : plTerm); (`Int (Z.of_int (64)) : plTerm); (`Int (Z.of_int (-11)) : plTerm); (`Int (Z.of_int (125)) : plTerm); (`Int (Z.of_int (181)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (960)) : plTerm); (`Atom "oslo" : plTerm); (`Atom "krone" : plTerm) |];
  [| (`Atom "oman" : plTerm); (`Atom "middle_east" : plTerm); (`Int (Z.of_int (23)) : plTerm); (`Int (Z.of_int (-58)) : plTerm); (`Int (Z.of_int (82)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (720)) : plTerm); (`Atom "muscat" : plTerm); (`Atom "riyal_omani" : plTerm) |];
  [| (`Atom "pakistan" : plTerm); (`Atom "indian_subcontinent" : plTerm); (`Int (Z.of_int (30)) : plTerm); (`Int (Z.of_int (-70)) : plTerm); (`Int (Z.of_int (342)) : plTerm); (`Int (Z.of_int (750)) : plTerm); (`Int (Z.of_int (66)) : plTerm); (`Int (Z.of_int (750)) : plTerm); (`Atom "islamad" : plTerm); (`Atom "rupee" : plTerm) |];
  [| (`Atom "panama" : plTerm); (`Atom "central_america" : plTerm); (`Int (Z.of_int (9)) : plTerm); (`Int (Z.of_int (80)) : plTerm); (`Int (Z.of_int (28)) : plTerm); (`Int (Z.of_int (753)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (570)) : plTerm); (`Atom "panama" : plTerm); (`Atom "balboa" : plTerm) |];
  [| (`Atom "papua_new_guinea" : plTerm); (`Atom "australasia" : plTerm); (`Int (Z.of_int (-8)) : plTerm); (`Int (Z.of_int (-145)) : plTerm); (`Int (Z.of_int (183)) : plTerm); (`Int (Z.of_int (540)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (580)) : plTerm); (`Atom "port_harcourt" : plTerm); (`Atom "australian_dollar" : plTerm) |];
  [| (`Atom "paraguay" : plTerm); (`Atom "south_america" : plTerm); (`Int (Z.of_int (-23)) : plTerm); (`Int (Z.of_int (57)) : plTerm); (`Int (Z.of_int (157)) : plTerm); (`Int (Z.of_int (47)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (670)) : plTerm); (`Atom "asuncion" : plTerm); (`Atom "guarani" : plTerm) |];
  [| (`Atom "peru" : plTerm); (`Atom "south_america" : plTerm); (`Int (Z.of_int (-8)) : plTerm); (`Int (Z.of_int (75)) : plTerm); (`Int (Z.of_int (496)) : plTerm); (`Int (Z.of_int (222)) : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (910)) : plTerm); (`Atom "lima" : plTerm); (`Atom "sol" : plTerm) |];
  [| (`Atom "philippines" : plTerm); (`Atom "southeast_east" : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (-123)) : plTerm); (`Int (Z.of_int (115)) : plTerm); (`Int (Z.of_int (707)) : plTerm); (`Int (Z.of_int (40)) : plTerm); (`Int (Z.of_int (220)) : plTerm); (`Atom "quezon_city" : plTerm); (`Atom "piso" : plTerm) |];
  [| (`Atom "poland" : plTerm); (`Atom "eastern_europe" : plTerm); (`Int (Z.of_int (52)) : plTerm); (`Int (Z.of_int (-20)) : plTerm); (`Int (Z.of_int (120)) : plTerm); (`Int (Z.of_int (359)) : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (360)) : plTerm); (`Atom "warsaw" : plTerm); (`Atom "zloty" : plTerm) |];
  [| (`Atom "portugal" : plTerm); (`Atom "southern_europe" : plTerm); (`Int (Z.of_int (40)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (340)) : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (560)) : plTerm); (`Atom "lisbon" : plTerm); (`Atom "escudo" : plTerm) |];
  [| (`Atom "qatar" : plTerm); (`Atom "middle_east" : plTerm); (`Int (Z.of_int (25)) : plTerm); (`Int (Z.of_int (-51)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (115)) : plTerm); (`Atom "doha" : plTerm); (`Atom "riyal" : plTerm) |];
  [| (`Atom "romania" : plTerm); (`Atom "eastern_europe" : plTerm); (`Int (Z.of_int (46)) : plTerm); (`Int (Z.of_int (-25)) : plTerm); (`Int (Z.of_int (91)) : plTerm); (`Int (Z.of_int (699)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (690)) : plTerm); (`Atom "bucharest" : plTerm); (`Atom "leu" : plTerm) |];
  [| (`Atom "rwanda" : plTerm); (`Atom "central_africa" : plTerm); (`Int (Z.of_int (-2)) : plTerm); (`Int (Z.of_int (-30)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (169)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (980)) : plTerm); (`Atom "kigali" : plTerm); (`Atom "rwanda_franc" : plTerm) |];
  [| (`Atom "san_marino" : plTerm); (`Atom "southern_europe" : plTerm); (`Int (Z.of_int (44)) : plTerm); (`Int (Z.of_int (-12)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (24)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (20)) : plTerm); (`Atom "san_marino" : plTerm); (`Atom "italian_lira" : plTerm) |];
  [| (`Atom "saudi_arabia" : plTerm); (`Atom "middle_east" : plTerm); (`Int (Z.of_int (26)) : plTerm); (`Int (Z.of_int (-44)) : plTerm); (`Int (Z.of_int (873)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (100)) : plTerm); (`Atom "riyadh" : plTerm); (`Atom "riyal" : plTerm) |];
  [| (`Atom "senegal" : plTerm); (`Atom "west_africa" : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (76)) : plTerm); (`Int (Z.of_int (124)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (230)) : plTerm); (`Atom "dakar" : plTerm); (`Atom "cfa_franc" : plTerm) |];
  [| (`Atom "seychelles" : plTerm); (`Atom "east_africa" : plTerm); (`Int (Z.of_int (-4)) : plTerm); (`Int (Z.of_int (-55)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (40)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (156)) : plTerm); (`Atom "victoria" : plTerm); (`Atom "rupee" : plTerm) |];
  [| (`Atom "sierra_leone" : plTerm); (`Atom "west_africa" : plTerm); (`Int (Z.of_int (9)) : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (27)) : plTerm); (`Int (Z.of_int (925)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (860)) : plTerm); (`Atom "freetown" : plTerm); (`Atom "leone" : plTerm) |];
  [| (`Atom "singapore" : plTerm); (`Atom "southeast_east" : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (-104)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (226)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (190)) : plTerm); (`Atom "singapore" : plTerm); (`Atom "singapore_dollar" : plTerm) |];
  [| (`Atom "somalia" : plTerm); (`Atom "east_africa" : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (-47)) : plTerm); (`Int (Z.of_int (246)) : plTerm); (`Int (Z.of_int (155)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (100)) : plTerm); (`Atom "mogadishu" : plTerm); (`Atom "somali_shilling" : plTerm) |];
  [| (`Atom "south_africa" : plTerm); (`Atom "southern_africa" : plTerm); (`Int (Z.of_int (-30)) : plTerm); (`Int (Z.of_int (-25)) : plTerm); (`Int (Z.of_int (471)) : plTerm); (`Int (Z.of_int (819)) : plTerm); (`Int (Z.of_int (23)) : plTerm); (`Int (Z.of_int (720)) : plTerm); (`Atom "pretoria" : plTerm); (`Atom "rand" : plTerm) |];
  [| (`Atom "south_korea" : plTerm); (`Atom "far_east" : plTerm); (`Int (Z.of_int (36)) : plTerm); (`Int (Z.of_int (-128)) : plTerm); (`Int (Z.of_int (38)) : plTerm); (`Int (Z.of_int (31)) : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (333)) : plTerm); (`Atom "seoul" : plTerm); (`Atom "won" : plTerm) |];
  [| (`Atom "south_yemen" : plTerm); (`Atom "middle_east" : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (-48)) : plTerm); (`Int (Z.of_int (111)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (600)) : plTerm); (`Atom "aden" : plTerm); (`Atom "dinar" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "northern_asia" : plTerm); (`Int (Z.of_int (57)) : plTerm); (`Int (Z.of_int (-80)) : plTerm); (`Int (Z.of_int (8347)) : plTerm); (`Int (Z.of_int (250)) : plTerm); (`Int (Z.of_int (250)) : plTerm); (`Int (Z.of_int (900)) : plTerm); (`Atom "moscow" : plTerm); (`Atom "ruble" : plTerm) |];
  [| (`Atom "spain" : plTerm); (`Atom "southern_europe" : plTerm); (`Int (Z.of_int (40)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (194)) : plTerm); (`Int (Z.of_int (883)) : plTerm); (`Int (Z.of_int (34)) : plTerm); (`Int (Z.of_int (860)) : plTerm); (`Atom "madrid" : plTerm); (`Atom "peseta" : plTerm) |];
  [| (`Atom "sri_lanka" : plTerm); (`Atom "indian_subcontinent" : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (-81)) : plTerm); (`Int (Z.of_int (25)) : plTerm); (`Int (Z.of_int (332)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (250)) : plTerm); (`Atom "colombo" : plTerm); (`Atom "rupee" : plTerm) |];
  [| (`Atom "sudan" : plTerm); (`Atom "central_africa" : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (-30)) : plTerm); (`Int (Z.of_int (967)) : plTerm); (`Int (Z.of_int (491)) : plTerm); (`Int (Z.of_int (16)) : plTerm); (`Int (Z.of_int (900)) : plTerm); (`Atom "khartoum" : plTerm); (`Atom "pound" : plTerm) |];
  [| (`Atom "surinam" : plTerm); (`Atom "south_america" : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (55)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (208)) : plTerm); (`Atom "paramaribo" : plTerm); (`Atom "?" : plTerm) |];
  [| (`Atom "swaziland" : plTerm); (`Atom "southern_africa" : plTerm); (`Int (Z.of_int (-26)) : plTerm); (`Int (Z.of_int (-31)) : plTerm); (`Int (Z.of_int (6)) : plTerm); (`Int (Z.of_int (705)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (460)) : plTerm); (`Atom "mbabane" : plTerm); (`Atom "lilageru" : plTerm) |];
  [| (`Atom "sweden" : plTerm); (`Atom "scandinavia" : plTerm); (`Int (Z.of_int (63)) : plTerm); (`Int (Z.of_int (-15)) : plTerm); (`Int (Z.of_int (173)) : plTerm); (`Int (Z.of_int (665)) : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (144)) : plTerm); (`Atom "stockholm" : plTerm); (`Atom "krona" : plTerm) |];
  [| (`Atom "switzerland" : plTerm); (`Atom "western_europe" : plTerm); (`Int (Z.of_int (46)) : plTerm); (`Int (Z.of_int (-8)) : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (941)) : plTerm); (`Int (Z.of_int (6)) : plTerm); (`Int (Z.of_int (440)) : plTerm); (`Atom "bern" : plTerm); (`Atom "franc" : plTerm) |];
  [| (`Atom "syria" : plTerm); (`Atom "middle_east" : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (-38)) : plTerm); (`Int (Z.of_int (71)) : plTerm); (`Int (Z.of_int (498)) : plTerm); (`Int (Z.of_int (6)) : plTerm); (`Int (Z.of_int (895)) : plTerm); (`Atom "damascus" : plTerm); (`Atom "syrian_pound" : plTerm) |];
  [| (`Atom "taiwan" : plTerm); (`Atom "far_east" : plTerm); (`Int (Z.of_int (23)) : plTerm); (`Int (Z.of_int (-121)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (592)) : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (737)) : plTerm); (`Atom "taipei" : plTerm); (`Atom "taiwan_dollar" : plTerm) |];
  [| (`Atom "tanzania" : plTerm); (`Atom "east_africa" : plTerm); (`Int (Z.of_int (-7)) : plTerm); (`Int (Z.of_int (-34)) : plTerm); (`Int (Z.of_int (363)) : plTerm); (`Int (Z.of_int (708)) : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Atom "dar_es_salaam" : plTerm); (`Atom "tanzanian_shilling" : plTerm) |];
  [| (`Atom "thailand" : plTerm); (`Atom "southeast_east" : plTerm); (`Int (Z.of_int (16)) : plTerm); (`Int (Z.of_int (-102)) : plTerm); (`Int (Z.of_int (198)) : plTerm); (`Int (Z.of_int (455)) : plTerm); (`Int (Z.of_int (39)) : plTerm); (`Int (Z.of_int (950)) : plTerm); (`Atom "bangkok" : plTerm); (`Atom "baht" : plTerm) |];
  [| (`Atom "togo" : plTerm); (`Atom "west_africa" : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (-1)) : plTerm); (`Int (Z.of_int (21)) : plTerm); (`Int (Z.of_int (853)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (120)) : plTerm); (`Atom "lome" : plTerm); (`Atom "cfa_franc" : plTerm) |];
  [| (`Atom "tonga" : plTerm); (`Atom "australasia" : plTerm); (`Int (Z.of_int (-20)) : plTerm); (`Int (Z.of_int (173)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (269)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (90)) : plTerm); (`Atom "nukualofa" : plTerm); (`Atom "pa_anga" : plTerm) |];
  [| (`Atom "trinidad_and_tobago" : plTerm); (`Atom "caribbean" : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (61)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (979)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (510)) : plTerm); (`Atom "port_of_spain" : plTerm); (`Atom "trinidad_and_tobago_dollar" : plTerm) |];
  [| (`Atom "tunisia" : plTerm); (`Atom "north_africa" : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (-9)) : plTerm); (`Int (Z.of_int (63)) : plTerm); (`Int (Z.of_int (378)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (510)) : plTerm); (`Atom "tunis" : plTerm); (`Atom "dinar" : plTerm) |];
  [| (`Atom "turkey" : plTerm); (`Atom "middle_east" : plTerm); (`Int (Z.of_int (39)) : plTerm); (`Int (Z.of_int (-36)) : plTerm); (`Int (Z.of_int (301)) : plTerm); (`Int (Z.of_int (380)) : plTerm); (`Int (Z.of_int (37)) : plTerm); (`Int (Z.of_int (930)) : plTerm); (`Atom "ankara" : plTerm); (`Atom "lira" : plTerm) |];
  [| (`Atom "uganda" : plTerm); (`Atom "east_africa" : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (-32)) : plTerm); (`Int (Z.of_int (91)) : plTerm); (`Int (Z.of_int (134)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (810)) : plTerm); (`Atom "kampala" : plTerm); (`Atom "uganda_shilling" : plTerm) |];
  [| (`Atom "united_arab_emirates" : plTerm); (`Atom "middle_east" : plTerm); (`Int (Z.of_int (24)) : plTerm); (`Int (Z.of_int (-54)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (278)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (210)) : plTerm); (`Atom "abu_dhabi" : plTerm); (`Atom "dirham" : plTerm) |];
  [| (`Atom "united_kingdom" : plTerm); (`Atom "western_europe" : plTerm); (`Int (Z.of_int (54)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (94)) : plTerm); (`Int (Z.of_int (209)) : plTerm); (`Int (Z.of_int (55)) : plTerm); (`Int (Z.of_int (930)) : plTerm); (`Atom "london" : plTerm); (`Atom "pound" : plTerm) |];
  [| (`Atom "united_states" : plTerm); (`Atom "north_america" : plTerm); (`Int (Z.of_int (37)) : plTerm); (`Int (Z.of_int (96)) : plTerm); (`Int (Z.of_int (3615)) : plTerm); (`Int (Z.of_int (122)) : plTerm); (`Int (Z.of_int (211)) : plTerm); (`Int (Z.of_int (210)) : plTerm); (`Atom "washington" : plTerm); (`Atom "dollar" : plTerm) |];
  [| (`Atom "upper_volta" : plTerm); (`Atom "west_africa" : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (105)) : plTerm); (`Int (Z.of_int (869)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (740)) : plTerm); (`Atom "ouagadougou" : plTerm); (`Atom "cfa_franc" : plTerm) |];
  [| (`Atom "uruguay" : plTerm); (`Atom "south_america" : plTerm); (`Int (Z.of_int (-32)) : plTerm); (`Int (Z.of_int (55)) : plTerm); (`Int (Z.of_int (68)) : plTerm); (`Int (Z.of_int (548)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (990)) : plTerm); (`Atom "montevideo" : plTerm); (`Atom "peso" : plTerm) |];
  [| (`Atom "venezuela" : plTerm); (`Atom "south_america" : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (65)) : plTerm); (`Int (Z.of_int (352)) : plTerm); (`Int (Z.of_int (143)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (520)) : plTerm); (`Atom "caracas" : plTerm); (`Atom "bolivar" : plTerm) |];
  [| (`Atom "vietnam" : plTerm); (`Atom "southeast_east" : plTerm); (`Int (Z.of_int (17)) : plTerm); (`Int (Z.of_int (-107)) : plTerm); (`Int (Z.of_int (126)) : plTerm); (`Int (Z.of_int (436)) : plTerm); (`Int (Z.of_int (41)) : plTerm); (`Int (Z.of_int (850)) : plTerm); (`Atom "hanoi" : plTerm); (`Atom "dong" : plTerm) |];
  [| (`Atom "west_germany" : plTerm); (`Atom "western_europe" : plTerm); (`Int (Z.of_int (52)) : plTerm); (`Int (Z.of_int (-9)) : plTerm); (`Int (Z.of_int (95)) : plTerm); (`Int (Z.of_int (815)) : plTerm); (`Int (Z.of_int (61)) : plTerm); (`Int (Z.of_int (970)) : plTerm); (`Atom "bonn" : plTerm); (`Atom "deutsche_mark" : plTerm) |];
  [| (`Atom "western_samoa" : plTerm); (`Atom "australasia" : plTerm); (`Int (Z.of_int (-14)) : plTerm); (`Int (Z.of_int (172)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (133)) : plTerm); (`Int (Z.of_int (0)) : plTerm); (`Int (Z.of_int (150)) : plTerm); (`Atom "apia" : plTerm); (`Atom "tala" : plTerm) |];
  [| (`Atom "yemen" : plTerm); (`Atom "middle_east" : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (-44)) : plTerm); (`Int (Z.of_int (75)) : plTerm); (`Int (Z.of_int (289)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (600)) : plTerm); (`Atom "sana" : plTerm); (`Atom "rial" : plTerm) |];
  [| (`Atom "yugoslavia" : plTerm); (`Atom "southern_europe" : plTerm); (`Int (Z.of_int (44)) : plTerm); (`Int (Z.of_int (-20)) : plTerm); (`Int (Z.of_int (98)) : plTerm); (`Int (Z.of_int (766)) : plTerm); (`Int (Z.of_int (21)) : plTerm); (`Int (Z.of_int (126)) : plTerm); (`Atom "belgrade" : plTerm); (`Atom "dinar" : plTerm) |];
  [| (`Atom "zaire" : plTerm); (`Atom "central_africa" : plTerm); (`Int (Z.of_int (-3)) : plTerm); (`Int (Z.of_int (-23)) : plTerm); (`Int (Z.of_int (905)) : plTerm); (`Int (Z.of_int (63)) : plTerm); (`Int (Z.of_int (23)) : plTerm); (`Int (Z.of_int (560)) : plTerm); (`Atom "kinshasa" : plTerm); (`Atom "zaire" : plTerm) |];
  [| (`Atom "zambia" : plTerm); (`Atom "southern_africa" : plTerm); (`Int (Z.of_int (-15)) : plTerm); (`Int (Z.of_int (-28)) : plTerm); (`Int (Z.of_int (290)) : plTerm); (`Int (Z.of_int (724)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (640)) : plTerm); (`Atom "lusaka" : plTerm); (`Atom "kwacha" : plTerm) |];
  [| (`Atom "zimbabwe" : plTerm); (`Atom "southern_africa" : plTerm); (`Int (Z.of_int (-20)) : plTerm); (`Int (Z.of_int (-30)) : plTerm); (`Int (Z.of_int (150)) : plTerm); (`Int (Z.of_int (333)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (690)) : plTerm); (`Atom "salisbury" : plTerm); (`Atom "rhodesian_dollar" : plTerm) |];
|]
let o13 = Jit.op2 "+"
(* user:borders/2: 856 facts *)
let k14 : Jit.fact_table = Jit.fact_table [|
  [| (`Atom "albania" : plTerm); (`Atom "greece" : plTerm) |];
  [| (`Atom "albania" : plTerm); (`Atom "yugoslavia" : plTerm) |];
  [| (`Atom "albania" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "andorra" : plTerm); (`Atom "france" : plTerm) |];
  [| (`Atom "andorra" : plTerm); (`Atom "spain" : plTerm) |];
  [| (`Atom "austria" : plTerm); (`Atom "czechoslovakia" : plTerm) |];
  [| (`Atom "austria" : plTerm); (`Atom "hungary" : plTerm) |];
  [| (`Atom "austria" : plTerm); (`Atom "italy" : plTerm) |];
  [| (`Atom "austria" : plTerm); (`Atom "liechtenstein" : plTerm) |];
  [| (`Atom "austria" : plTerm); (`Atom "switzerland" : plTerm) |];
  [| (`Atom "austria" : plTerm); (`Atom "west_germany" : plTerm) |];
  [| (`Atom "austria" : plTerm); (`Atom "yugoslavia" : plTerm) |];
  [| (`Atom "belgium" : plTerm); (`Atom "france" : plTerm) |];
  [| (`Atom "belgium" : plTerm); (`Atom "luxembourg" : plTerm) |];
  [| (`Atom "belgium" : plTerm); (`Atom "netherlands" : plTerm) |];
  [| (`Atom "belgium" : plTerm); (`Atom "west_germany" : plTerm) |];
  [| (`Atom "belgium" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "bulgaria" : plTerm); (`Atom "greece" : plTerm) |];
  [| (`Atom "bulgaria" : plTerm); (`Atom "romania" : plTerm) |];
  [| (`Atom "bulgaria" : plTerm); (`Atom "turkey" : plTerm) |];
  [| (`Atom "bulgaria" : plTerm); (`Atom "yugoslavia" : plTerm) |];
  [| (`Atom "bulgaria" : plTerm); (`Atom "black_sea" : plTerm) |];
  [| (`Atom "cyprus" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "czechoslovakia" : plTerm); (`Atom "austria" : plTerm) |];
  [| (`Atom "czechoslovakia" : plTerm); (`Atom "east_germany" : plTerm) |];
  [| (`Atom "czechoslovakia" : plTerm); (`Atom "hungary" : plTerm) |];
  [| (`Atom "czechoslovakia" : plTerm); (`Atom "poland" : plTerm) |];
  [| (`Atom "czechoslovakia" : plTerm); (`Atom "soviet_union" : plTerm) |];
  [| (`Atom "czechoslovakia" : plTerm); (`Atom "west_germany" : plTerm) |];
  [| (`Atom "denmark" : plTerm); (`Atom "west_germany" : plTerm) |];
  [| (`Atom "denmark" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "denmark" : plTerm); (`Atom "baltic" : plTerm) |];
  [| (`Atom "eire" : plTerm); (`Atom "united_kingdom" : plTerm) |];
  [| (`Atom "eire" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "finland" : plTerm); (`Atom "norway" : plTerm) |];
  [| (`Atom "finland" : plTerm); (`Atom "soviet_union" : plTerm) |];
  [| (`Atom "finland" : plTerm); (`Atom "sweden" : plTerm) |];
  [| (`Atom "finland" : plTerm); (`Atom "baltic" : plTerm) |];
  [| (`Atom "france" : plTerm); (`Atom "andorra" : plTerm) |];
  [| (`Atom "france" : plTerm); (`Atom "belgium" : plTerm) |];
  [| (`Atom "france" : plTerm); (`Atom "italy" : plTerm) |];
  [| (`Atom "france" : plTerm); (`Atom "luxembourg" : plTerm) |];
  [| (`Atom "france" : plTerm); (`Atom "monaco" : plTerm) |];
  [| (`Atom "france" : plTerm); (`Atom "spain" : plTerm) |];
  [| (`Atom "france" : plTerm); (`Atom "switzerland" : plTerm) |];
  [| (`Atom "france" : plTerm); (`Atom "west_germany" : plTerm) |];
  [| (`Atom "france" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "france" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "east_germany" : plTerm); (`Atom "czechoslovakia" : plTerm) |];
  [| (`Atom "east_germany" : plTerm); (`Atom "poland" : plTerm) |];
  [| (`Atom "east_germany" : plTerm); (`Atom "west_germany" : plTerm) |];
  [| (`Atom "east_germany" : plTerm); (`Atom "baltic" : plTerm) |];
  [| (`Atom "greece" : plTerm); (`Atom "albania" : plTerm) |];
  [| (`Atom "greece" : plTerm); (`Atom "bulgaria" : plTerm) |];
  [| (`Atom "greece" : plTerm); (`Atom "turkey" : plTerm) |];
  [| (`Atom "greece" : plTerm); (`Atom "yugoslavia" : plTerm) |];
  [| (`Atom "greece" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "hungary" : plTerm); (`Atom "austria" : plTerm) |];
  [| (`Atom "hungary" : plTerm); (`Atom "czechoslovakia" : plTerm) |];
  [| (`Atom "hungary" : plTerm); (`Atom "romania" : plTerm) |];
  [| (`Atom "hungary" : plTerm); (`Atom "soviet_union" : plTerm) |];
  [| (`Atom "hungary" : plTerm); (`Atom "yugoslavia" : plTerm) |];
  [| (`Atom "iceland" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "italy" : plTerm); (`Atom "austria" : plTerm) |];
  [| (`Atom "italy" : plTerm); (`Atom "france" : plTerm) |];
  [| (`Atom "italy" : plTerm); (`Atom "san_marino" : plTerm) |];
  [| (`Atom "italy" : plTerm); (`Atom "switzerland" : plTerm) |];
  [| (`Atom "italy" : plTerm); (`Atom "yugoslavia" : plTerm) |];
  [| (`Atom "italy" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "liechtenstein" : plTerm); (`Atom "austria" : plTerm) |];
  [| (`Atom "liechtenstein" : plTerm); (`Atom "switzerland" : plTerm) |];
  [| (`Atom "luxembourg" : plTerm); (`Atom "belgium" : plTerm) |];
  [| (`Atom "luxembourg" : plTerm); (`Atom "france" : plTerm) |];
  [| (`Atom "luxembourg" : plTerm); (`Atom "west_germany" : plTerm) |];
  [| (`Atom "malta" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "monaco" : plTerm); (`Atom "france" : plTerm) |];
  [| (`Atom "monaco" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "netherlands" : plTerm); (`Atom "belgium" : plTerm) |];
  [| (`Atom "netherlands" : plTerm); (`Atom "west_germany" : plTerm) |];
  [| (`Atom "netherlands" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "norway" : plTerm); (`Atom "finland" : plTerm) |];
  [| (`Atom "norway" : plTerm); (`Atom "sweden" : plTerm) |];
  [| (`Atom "norway" : plTerm); (`Atom "soviet_union" : plTerm) |];
  [| (`Atom "norway" : plTerm); (`Atom "arctic_ocean" : plTerm) |];
  [| (`Atom "norway" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "poland" : plTerm); (`Atom "czechoslovakia" : plTerm) |];
  [| (`Atom "poland" : plTerm); (`Atom "east_germany" : plTerm) |];
  [| (`Atom "poland" : plTerm); (`Atom "soviet_union" : plTerm) |];
  [| (`Atom "poland" : plTerm); (`Atom "baltic" : plTerm) |];
  [| (`Atom "portugal" : plTerm); (`Atom "spain" : plTerm) |];
  [| (`Atom "portugal" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "romania" : plTerm); (`Atom "bulgaria" : plTerm) |];
  [| (`Atom "romania" : plTerm); (`Atom "hungary" : plTerm) |];
  [| (`Atom "romania" : plTerm); (`Atom "soviet_union" : plTerm) |];
  [| (`Atom "romania" : plTerm); (`Atom "yugoslavia" : plTerm) |];
  [| (`Atom "romania" : plTerm); (`Atom "black_sea" : plTerm) |];
  [| (`Atom "san_marino" : plTerm); (`Atom "italy" : plTerm) |];
  [| (`Atom "san_marino" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "spain" : plTerm); (`Atom "andorra" : plTerm) |];
  [| (`Atom "spain" : plTerm); (`Atom "france" : plTerm) |];
  [| (`Atom "spain" : plTerm); (`Atom "portugal" : plTerm) |];
  [| (`Atom "spain" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "spain" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "sweden" : plTerm); (`Atom "finland" : plTerm) |];
  [| (`Atom "sweden" : plTerm); (`Atom "norway" : plTerm) |];
  [| (`Atom "sweden" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "sweden" : plTerm); (`Atom "baltic" : plTerm) |];
  [| (`Atom "switzerland" : plTerm); (`Atom "austria" : plTerm) |];
  [| (`Atom "switzerland" : plTerm); (`Atom "france" : plTerm) |];
  [| (`Atom "switzerland" : plTerm); (`Atom "italy" : plTerm) |];
  [| (`Atom "switzerland" : plTerm); (`Atom "liechtenstein" : plTerm) |];
  [| (`Atom "switzerland" : plTerm); (`Atom "west_germany" : plTerm) |];
  [| (`Atom "west_germany" : plTerm); (`Atom "austria" : plTerm) |];
  [| (`Atom "west_germany" : plTerm); (`Atom "belgium" : plTerm) |];
  [| (`Atom "west_germany" : plTerm); (`Atom "czechoslovakia" : plTerm) |];
  [| (`Atom "west_germany" : plTerm); (`Atom "denmark" : plTerm) |];
  [| (`Atom "west_germany" : plTerm); (`Atom "east_germany" : plTerm) |];
  [| (`Atom "west_germany" : plTerm); (`Atom "france" : plTerm) |];
  [| (`Atom "west_germany" : plTerm); (`Atom "luxembourg" : plTerm) |];
  [| (`Atom "west_germany" : plTerm); (`Atom "netherlands" : plTerm) |];
  [| (`Atom "west_germany" : plTerm); (`Atom "switzerland" : plTerm) |];
  [| (`Atom "west_germany" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "west_germany" : plTerm); (`Atom "baltic" : plTerm) |];
  [| (`Atom "united_kingdom" : plTerm); (`Atom "eire" : plTerm) |];
  [| (`Atom "united_kingdom" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "yugoslavia" : plTerm); (`Atom "albania" : plTerm) |];
  [| (`Atom "yugoslavia" : plTerm); (`Atom "austria" : plTerm) |];
  [| (`Atom "yugoslavia" : plTerm); (`Atom "bulgaria" : plTerm) |];
  [| (`Atom "yugoslavia" : plTerm); (`Atom "greece" : plTerm) |];
  [| (`Atom "yugoslavia" : plTerm); (`Atom "hungary" : plTerm) |];
  [| (`Atom "yugoslavia" : plTerm); (`Atom "italy" : plTerm) |];
  [| (`Atom "yugoslavia" : plTerm); (`Atom "romania" : plTerm) |];
  [| (`Atom "yugoslavia" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "afghanistan" : plTerm); (`Atom "china" : plTerm) |];
  [| (`Atom "afghanistan" : plTerm); (`Atom "iran" : plTerm) |];
  [| (`Atom "afghanistan" : plTerm); (`Atom "pakistan" : plTerm) |];
  [| (`Atom "afghanistan" : plTerm); (`Atom "soviet_union" : plTerm) |];
  [| (`Atom "bahrain" : plTerm); (`Atom "persian_gulf" : plTerm) |];
  [| (`Atom "bangladesh" : plTerm); (`Atom "burma" : plTerm) |];
  [| (`Atom "bangladesh" : plTerm); (`Atom "india" : plTerm) |];
  [| (`Atom "bangladesh" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "bhutan" : plTerm); (`Atom "china" : plTerm) |];
  [| (`Atom "bhutan" : plTerm); (`Atom "india" : plTerm) |];
  [| (`Atom "burma" : plTerm); (`Atom "bangladesh" : plTerm) |];
  [| (`Atom "burma" : plTerm); (`Atom "china" : plTerm) |];
  [| (`Atom "burma" : plTerm); (`Atom "india" : plTerm) |];
  [| (`Atom "burma" : plTerm); (`Atom "laos" : plTerm) |];
  [| (`Atom "burma" : plTerm); (`Atom "thailand" : plTerm) |];
  [| (`Atom "burma" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "cambodia" : plTerm); (`Atom "laos" : plTerm) |];
  [| (`Atom "cambodia" : plTerm); (`Atom "thailand" : plTerm) |];
  [| (`Atom "cambodia" : plTerm); (`Atom "vietnam" : plTerm) |];
  [| (`Atom "cambodia" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "afghanistan" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "bhutan" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "burma" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "india" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "laos" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "mongolia" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "nepal" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "north_korea" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "pakistan" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "soviet_union" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "vietnam" : plTerm) |];
  [| (`Atom "china" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "india" : plTerm); (`Atom "bangladesh" : plTerm) |];
  [| (`Atom "india" : plTerm); (`Atom "bhutan" : plTerm) |];
  [| (`Atom "india" : plTerm); (`Atom "burma" : plTerm) |];
  [| (`Atom "india" : plTerm); (`Atom "china" : plTerm) |];
  [| (`Atom "india" : plTerm); (`Atom "nepal" : plTerm) |];
  [| (`Atom "india" : plTerm); (`Atom "pakistan" : plTerm) |];
  [| (`Atom "india" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "indonesia" : plTerm); (`Atom "malaysia" : plTerm) |];
  [| (`Atom "indonesia" : plTerm); (`Atom "papua_new_guinea" : plTerm) |];
  [| (`Atom "indonesia" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "indonesia" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "iran" : plTerm); (`Atom "afghanistan" : plTerm) |];
  [| (`Atom "iran" : plTerm); (`Atom "iraq" : plTerm) |];
  [| (`Atom "iran" : plTerm); (`Atom "pakistan" : plTerm) |];
  [| (`Atom "iran" : plTerm); (`Atom "soviet_union" : plTerm) |];
  [| (`Atom "iran" : plTerm); (`Atom "turkey" : plTerm) |];
  [| (`Atom "iran" : plTerm); (`Atom "caspian" : plTerm) |];
  [| (`Atom "iran" : plTerm); (`Atom "persian_gulf" : plTerm) |];
  [| (`Atom "iran" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "iraq" : plTerm); (`Atom "iran" : plTerm) |];
  [| (`Atom "iraq" : plTerm); (`Atom "jordan" : plTerm) |];
  [| (`Atom "iraq" : plTerm); (`Atom "kuwait" : plTerm) |];
  [| (`Atom "iraq" : plTerm); (`Atom "saudi_arabia" : plTerm) |];
  [| (`Atom "iraq" : plTerm); (`Atom "syria" : plTerm) |];
  [| (`Atom "iraq" : plTerm); (`Atom "turkey" : plTerm) |];
  [| (`Atom "iraq" : plTerm); (`Atom "persian_gulf" : plTerm) |];
  [| (`Atom "israel" : plTerm); (`Atom "egypt" : plTerm) |];
  [| (`Atom "israel" : plTerm); (`Atom "jordan" : plTerm) |];
  [| (`Atom "laos" : plTerm); (`Atom "burma" : plTerm) |];
  [| (`Atom "laos" : plTerm); (`Atom "cambodia" : plTerm) |];
  [| (`Atom "laos" : plTerm); (`Atom "china" : plTerm) |];
  [| (`Atom "laos" : plTerm); (`Atom "thailand" : plTerm) |];
  [| (`Atom "laos" : plTerm); (`Atom "vietnam" : plTerm) |];
  [| (`Atom "israel" : plTerm); (`Atom "lebanon" : plTerm) |];
  [| (`Atom "israel" : plTerm); (`Atom "syria" : plTerm) |];
  [| (`Atom "israel" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "israel" : plTerm); (`Atom "red_sea" : plTerm) |];
  [| (`Atom "japan" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "jordan" : plTerm); (`Atom "iraq" : plTerm) |];
  [| (`Atom "jordan" : plTerm); (`Atom "israel" : plTerm) |];
  [| (`Atom "jordan" : plTerm); (`Atom "saudi_arabia" : plTerm) |];
  [| (`Atom "jordan" : plTerm); (`Atom "syria" : plTerm) |];
  [| (`Atom "jordan" : plTerm); (`Atom "red_sea" : plTerm) |];
  [| (`Atom "kuwait" : plTerm); (`Atom "iraq" : plTerm) |];
  [| (`Atom "kuwait" : plTerm); (`Atom "saudi_arabia" : plTerm) |];
  [| (`Atom "kuwait" : plTerm); (`Atom "persian_gulf" : plTerm) |];
  [| (`Atom "lebanon" : plTerm); (`Atom "israel" : plTerm) |];
  [| (`Atom "lebanon" : plTerm); (`Atom "syria" : plTerm) |];
  [| (`Atom "lebanon" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "malaysia" : plTerm); (`Atom "indonesia" : plTerm) |];
  [| (`Atom "malaysia" : plTerm); (`Atom "singapore" : plTerm) |];
  [| (`Atom "malaysia" : plTerm); (`Atom "thailand" : plTerm) |];
  [| (`Atom "malaysia" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "malaysia" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "maldives" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "mongolia" : plTerm); (`Atom "china" : plTerm) |];
  [| (`Atom "mongolia" : plTerm); (`Atom "soviet_union" : plTerm) |];
  [| (`Atom "nepal" : plTerm); (`Atom "china" : plTerm) |];
  [| (`Atom "nepal" : plTerm); (`Atom "india" : plTerm) |];
  [| (`Atom "north_korea" : plTerm); (`Atom "china" : plTerm) |];
  [| (`Atom "north_korea" : plTerm); (`Atom "south_korea" : plTerm) |];
  [| (`Atom "north_korea" : plTerm); (`Atom "soviet_union" : plTerm) |];
  [| (`Atom "north_korea" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "oman" : plTerm); (`Atom "saudi_arabia" : plTerm) |];
  [| (`Atom "oman" : plTerm); (`Atom "united_arab_emirates" : plTerm) |];
  [| (`Atom "oman" : plTerm); (`Atom "south_yemen" : plTerm) |];
  [| (`Atom "oman" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "pakistan" : plTerm); (`Atom "afghanistan" : plTerm) |];
  [| (`Atom "pakistan" : plTerm); (`Atom "china" : plTerm) |];
  [| (`Atom "pakistan" : plTerm); (`Atom "india" : plTerm) |];
  [| (`Atom "pakistan" : plTerm); (`Atom "iran" : plTerm) |];
  [| (`Atom "pakistan" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "philippines" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "qatar" : plTerm); (`Atom "saudi_arabia" : plTerm) |];
  [| (`Atom "qatar" : plTerm); (`Atom "united_arab_emirates" : plTerm) |];
  [| (`Atom "qatar" : plTerm); (`Atom "persian_gulf" : plTerm) |];
  [| (`Atom "saudi_arabia" : plTerm); (`Atom "iraq" : plTerm) |];
  [| (`Atom "saudi_arabia" : plTerm); (`Atom "jordan" : plTerm) |];
  [| (`Atom "saudi_arabia" : plTerm); (`Atom "kuwait" : plTerm) |];
  [| (`Atom "saudi_arabia" : plTerm); (`Atom "oman" : plTerm) |];
  [| (`Atom "saudi_arabia" : plTerm); (`Atom "qatar" : plTerm) |];
  [| (`Atom "saudi_arabia" : plTerm); (`Atom "south_yemen" : plTerm) |];
  [| (`Atom "saudi_arabia" : plTerm); (`Atom "united_arab_emirates" : plTerm) |];
  [| (`Atom "saudi_arabia" : plTerm); (`Atom "yemen" : plTerm) |];
  [| (`Atom "saudi_arabia" : plTerm); (`Atom "persian_gulf" : plTerm) |];
  [| (`Atom "saudi_arabia" : plTerm); (`Atom "red_sea" : plTerm) |];
  [| (`Atom "singapore" : plTerm); (`Atom "malaysia" : plTerm) |];
  [| (`Atom "singapore" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "south_korea" : plTerm); (`Atom "north_korea" : plTerm) |];
  [| (`Atom "south_korea" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "south_yemen" : plTerm); (`Atom "oman" : plTerm) |];
  [| (`Atom "south_yemen" : plTerm); (`Atom "saudi_arabia" : plTerm) |];
  [| (`Atom "south_yemen" : plTerm); (`Atom "yemen" : plTerm) |];
  [| (`Atom "south_yemen" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "afghanistan" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "china" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "czechoslovakia" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "finland" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "hungary" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "iran" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "mongolia" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "north_korea" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "norway" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "poland" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "romania" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "turkey" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "arctic_ocean" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "baltic" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "black_sea" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "caspian" : plTerm) |];
  [| (`Atom "soviet_union" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "sri_lanka" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "syria" : plTerm); (`Atom "iraq" : plTerm) |];
  [| (`Atom "syria" : plTerm); (`Atom "israel" : plTerm) |];
  [| (`Atom "syria" : plTerm); (`Atom "jordan" : plTerm) |];
  [| (`Atom "syria" : plTerm); (`Atom "lebanon" : plTerm) |];
  [| (`Atom "syria" : plTerm); (`Atom "turkey" : plTerm) |];
  [| (`Atom "syria" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "taiwan" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "thailand" : plTerm); (`Atom "burma" : plTerm) |];
  [| (`Atom "thailand" : plTerm); (`Atom "cambodia" : plTerm) |];
  [| (`Atom "thailand" : plTerm); (`Atom "laos" : plTerm) |];
  [| (`Atom "thailand" : plTerm); (`Atom "malaysia" : plTerm) |];
  [| (`Atom "thailand" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "thailand" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "turkey" : plTerm); (`Atom "bulgaria" : plTerm) |];
  [| (`Atom "turkey" : plTerm); (`Atom "greece" : plTerm) |];
  [| (`Atom "turkey" : plTerm); (`Atom "iran" : plTerm) |];
  [| (`Atom "turkey" : plTerm); (`Atom "iraq" : plTerm) |];
  [| (`Atom "turkey" : plTerm); (`Atom "soviet_union" : plTerm) |];
  [| (`Atom "turkey" : plTerm); (`Atom "syria" : plTerm) |];
  [| (`Atom "turkey" : plTerm); (`Atom "black_sea" : plTerm) |];
  [| (`Atom "turkey" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "united_arab_emirates" : plTerm); (`Atom "oman" : plTerm) |];
  [| (`Atom "united_arab_emirates" : plTerm); (`Atom "qatar" : plTerm) |];
  [| (`Atom "united_arab_emirates" : plTerm); (`Atom "saudi_arabia" : plTerm) |];
  [| (`Atom "united_arab_emirates" : plTerm); (`Atom "persian_gulf" : plTerm) |];
  [| (`Atom "vietnam" : plTerm); (`Atom "cambodia" : plTerm) |];
  [| (`Atom "vietnam" : plTerm); (`Atom "china" : plTerm) |];
  [| (`Atom "vietnam" : plTerm); (`Atom "laos" : plTerm) |];
  [| (`Atom "vietnam" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "yemen" : plTerm); (`Atom "south_yemen" : plTerm) |];
  [| (`Atom "yemen" : plTerm); (`Atom "saudi_arabia" : plTerm) |];
  [| (`Atom "yemen" : plTerm); (`Atom "red_sea" : plTerm) |];
  [| (`Atom "algeria" : plTerm); (`Atom "libya" : plTerm) |];
  [| (`Atom "algeria" : plTerm); (`Atom "mali" : plTerm) |];
  [| (`Atom "algeria" : plTerm); (`Atom "mauritania" : plTerm) |];
  [| (`Atom "algeria" : plTerm); (`Atom "morocco" : plTerm) |];
  [| (`Atom "algeria" : plTerm); (`Atom "niger" : plTerm) |];
  [| (`Atom "algeria" : plTerm); (`Atom "tunisia" : plTerm) |];
  [| (`Atom "algeria" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "angola" : plTerm); (`Atom "congo" : plTerm) |];
  [| (`Atom "angola" : plTerm); (`Atom "south_africa" : plTerm) |];
  [| (`Atom "angola" : plTerm); (`Atom "zaire" : plTerm) |];
  [| (`Atom "angola" : plTerm); (`Atom "zambia" : plTerm) |];
  [| (`Atom "angola" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "botswana" : plTerm); (`Atom "south_africa" : plTerm) |];
  [| (`Atom "botswana" : plTerm); (`Atom "zimbabwe" : plTerm) |];
  [| (`Atom "burundi" : plTerm); (`Atom "rwanda" : plTerm) |];
  [| (`Atom "burundi" : plTerm); (`Atom "tanzania" : plTerm) |];
  [| (`Atom "burundi" : plTerm); (`Atom "zaire" : plTerm) |];
  [| (`Atom "cameroon" : plTerm); (`Atom "central_african_republic" : plTerm) |];
  [| (`Atom "cameroon" : plTerm); (`Atom "chad" : plTerm) |];
  [| (`Atom "cameroon" : plTerm); (`Atom "congo" : plTerm) |];
  [| (`Atom "cameroon" : plTerm); (`Atom "equatorial_guinea" : plTerm) |];
  [| (`Atom "cameroon" : plTerm); (`Atom "gabon" : plTerm) |];
  [| (`Atom "cameroon" : plTerm); (`Atom "nigeria" : plTerm) |];
  [| (`Atom "cameroon" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "central_african_republic" : plTerm); (`Atom "cameroon" : plTerm) |];
  [| (`Atom "central_african_republic" : plTerm); (`Atom "chad" : plTerm) |];
  [| (`Atom "central_african_republic" : plTerm); (`Atom "congo" : plTerm) |];
  [| (`Atom "central_african_republic" : plTerm); (`Atom "sudan" : plTerm) |];
  [| (`Atom "central_african_republic" : plTerm); (`Atom "zaire" : plTerm) |];
  [| (`Atom "chad" : plTerm); (`Atom "cameroon" : plTerm) |];
  [| (`Atom "chad" : plTerm); (`Atom "central_african_republic" : plTerm) |];
  [| (`Atom "chad" : plTerm); (`Atom "libya" : plTerm) |];
  [| (`Atom "chad" : plTerm); (`Atom "niger" : plTerm) |];
  [| (`Atom "chad" : plTerm); (`Atom "nigeria" : plTerm) |];
  [| (`Atom "chad" : plTerm); (`Atom "sudan" : plTerm) |];
  [| (`Atom "congo" : plTerm); (`Atom "angola" : plTerm) |];
  [| (`Atom "congo" : plTerm); (`Atom "cameroon" : plTerm) |];
  [| (`Atom "congo" : plTerm); (`Atom "central_african_republic" : plTerm) |];
  [| (`Atom "congo" : plTerm); (`Atom "gabon" : plTerm) |];
  [| (`Atom "congo" : plTerm); (`Atom "zaire" : plTerm) |];
  [| (`Atom "congo" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "dahomey" : plTerm); (`Atom "niger" : plTerm) |];
  [| (`Atom "dahomey" : plTerm); (`Atom "nigeria" : plTerm) |];
  [| (`Atom "dahomey" : plTerm); (`Atom "togo" : plTerm) |];
  [| (`Atom "dahomey" : plTerm); (`Atom "upper_volta" : plTerm) |];
  [| (`Atom "dahomey" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "djibouti" : plTerm); (`Atom "ethiopia" : plTerm) |];
  [| (`Atom "djibouti" : plTerm); (`Atom "somalia" : plTerm) |];
  [| (`Atom "djibouti" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "egypt" : plTerm); (`Atom "israel" : plTerm) |];
  [| (`Atom "egypt" : plTerm); (`Atom "libya" : plTerm) |];
  [| (`Atom "egypt" : plTerm); (`Atom "sudan" : plTerm) |];
  [| (`Atom "egypt" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "egypt" : plTerm); (`Atom "red_sea" : plTerm) |];
  [| (`Atom "equatorial_guinea" : plTerm); (`Atom "cameroon" : plTerm) |];
  [| (`Atom "equatorial_guinea" : plTerm); (`Atom "gabon" : plTerm) |];
  [| (`Atom "equatorial_guinea" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "ethiopia" : plTerm); (`Atom "djibouti" : plTerm) |];
  [| (`Atom "ethiopia" : plTerm); (`Atom "kenya" : plTerm) |];
  [| (`Atom "ethiopia" : plTerm); (`Atom "somalia" : plTerm) |];
  [| (`Atom "ethiopia" : plTerm); (`Atom "sudan" : plTerm) |];
  [| (`Atom "ethiopia" : plTerm); (`Atom "red_sea" : plTerm) |];
  [| (`Atom "gabon" : plTerm); (`Atom "cameroon" : plTerm) |];
  [| (`Atom "gabon" : plTerm); (`Atom "congo" : plTerm) |];
  [| (`Atom "gabon" : plTerm); (`Atom "equatorial_guinea" : plTerm) |];
  [| (`Atom "gabon" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "gambia" : plTerm); (`Atom "senegal" : plTerm) |];
  [| (`Atom "gambia" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "ghana" : plTerm); (`Atom "ivory_coast" : plTerm) |];
  [| (`Atom "ghana" : plTerm); (`Atom "togo" : plTerm) |];
  [| (`Atom "ghana" : plTerm); (`Atom "upper_volta" : plTerm) |];
  [| (`Atom "ghana" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "guinea" : plTerm); (`Atom "guinea_bissau" : plTerm) |];
  [| (`Atom "guinea" : plTerm); (`Atom "ivory_coast" : plTerm) |];
  [| (`Atom "guinea" : plTerm); (`Atom "liberia" : plTerm) |];
  [| (`Atom "guinea" : plTerm); (`Atom "mali" : plTerm) |];
  [| (`Atom "guinea" : plTerm); (`Atom "senegal" : plTerm) |];
  [| (`Atom "guinea" : plTerm); (`Atom "sierra_leone" : plTerm) |];
  [| (`Atom "guinea" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "guinea_bissau" : plTerm); (`Atom "guinea" : plTerm) |];
  [| (`Atom "guinea_bissau" : plTerm); (`Atom "senegal" : plTerm) |];
  [| (`Atom "guinea_bissau" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "ivory_coast" : plTerm); (`Atom "ghana" : plTerm) |];
  [| (`Atom "ivory_coast" : plTerm); (`Atom "guinea" : plTerm) |];
  [| (`Atom "ivory_coast" : plTerm); (`Atom "liberia" : plTerm) |];
  [| (`Atom "ivory_coast" : plTerm); (`Atom "mali" : plTerm) |];
  [| (`Atom "ivory_coast" : plTerm); (`Atom "upper_volta" : plTerm) |];
  [| (`Atom "ivory_coast" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "kenya" : plTerm); (`Atom "ethiopia" : plTerm) |];
  [| (`Atom "kenya" : plTerm); (`Atom "somalia" : plTerm) |];
  [| (`Atom "kenya" : plTerm); (`Atom "sudan" : plTerm) |];
  [| (`Atom "kenya" : plTerm); (`Atom "tanzania" : plTerm) |];
  [| (`Atom "kenya" : plTerm); (`Atom "uganda" : plTerm) |];
  [| (`Atom "kenya" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "lesotho" : plTerm); (`Atom "south_africa" : plTerm) |];
  [| (`Atom "liberia" : plTerm); (`Atom "ivory_coast" : plTerm) |];
  [| (`Atom "liberia" : plTerm); (`Atom "guinea" : plTerm) |];
  [| (`Atom "liberia" : plTerm); (`Atom "sierra_leone" : plTerm) |];
  [| (`Atom "liberia" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "libya" : plTerm); (`Atom "algeria" : plTerm) |];
  [| (`Atom "libya" : plTerm); (`Atom "chad" : plTerm) |];
  [| (`Atom "libya" : plTerm); (`Atom "egypt" : plTerm) |];
  [| (`Atom "libya" : plTerm); (`Atom "niger" : plTerm) |];
  [| (`Atom "libya" : plTerm); (`Atom "sudan" : plTerm) |];
  [| (`Atom "libya" : plTerm); (`Atom "tunisia" : plTerm) |];
  [| (`Atom "libya" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "malagasy" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "malawi" : plTerm); (`Atom "mozambique" : plTerm) |];
  [| (`Atom "malawi" : plTerm); (`Atom "tanzania" : plTerm) |];
  [| (`Atom "malawi" : plTerm); (`Atom "zambia" : plTerm) |];
  [| (`Atom "mali" : plTerm); (`Atom "algeria" : plTerm) |];
  [| (`Atom "mali" : plTerm); (`Atom "guinea" : plTerm) |];
  [| (`Atom "mali" : plTerm); (`Atom "ivory_coast" : plTerm) |];
  [| (`Atom "mali" : plTerm); (`Atom "mauritania" : plTerm) |];
  [| (`Atom "mali" : plTerm); (`Atom "niger" : plTerm) |];
  [| (`Atom "mali" : plTerm); (`Atom "senegal" : plTerm) |];
  [| (`Atom "mali" : plTerm); (`Atom "upper_volta" : plTerm) |];
  [| (`Atom "mauritania" : plTerm); (`Atom "algeria" : plTerm) |];
  [| (`Atom "mauritania" : plTerm); (`Atom "mali" : plTerm) |];
  [| (`Atom "mauritania" : plTerm); (`Atom "morocco" : plTerm) |];
  [| (`Atom "mauritania" : plTerm); (`Atom "senegal" : plTerm) |];
  [| (`Atom "mauritania" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "mauritius" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "morocco" : plTerm); (`Atom "algeria" : plTerm) |];
  [| (`Atom "morocco" : plTerm); (`Atom "mauritania" : plTerm) |];
  [| (`Atom "morocco" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "morocco" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "mozambique" : plTerm); (`Atom "malawi" : plTerm) |];
  [| (`Atom "mozambique" : plTerm); (`Atom "south_africa" : plTerm) |];
  [| (`Atom "mozambique" : plTerm); (`Atom "swaziland" : plTerm) |];
  [| (`Atom "mozambique" : plTerm); (`Atom "tanzania" : plTerm) |];
  [| (`Atom "mozambique" : plTerm); (`Atom "zambia" : plTerm) |];
  [| (`Atom "mozambique" : plTerm); (`Atom "zimbabwe" : plTerm) |];
  [| (`Atom "mozambique" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "niger" : plTerm); (`Atom "algeria" : plTerm) |];
  [| (`Atom "niger" : plTerm); (`Atom "chad" : plTerm) |];
  [| (`Atom "niger" : plTerm); (`Atom "dahomey" : plTerm) |];
  [| (`Atom "niger" : plTerm); (`Atom "libya" : plTerm) |];
  [| (`Atom "niger" : plTerm); (`Atom "mali" : plTerm) |];
  [| (`Atom "niger" : plTerm); (`Atom "nigeria" : plTerm) |];
  [| (`Atom "niger" : plTerm); (`Atom "upper_volta" : plTerm) |];
  [| (`Atom "nigeria" : plTerm); (`Atom "cameroon" : plTerm) |];
  [| (`Atom "nigeria" : plTerm); (`Atom "chad" : plTerm) |];
  [| (`Atom "nigeria" : plTerm); (`Atom "dahomey" : plTerm) |];
  [| (`Atom "nigeria" : plTerm); (`Atom "niger" : plTerm) |];
  [| (`Atom "nigeria" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "rwanda" : plTerm); (`Atom "burundi" : plTerm) |];
  [| (`Atom "rwanda" : plTerm); (`Atom "tanzania" : plTerm) |];
  [| (`Atom "rwanda" : plTerm); (`Atom "uganda" : plTerm) |];
  [| (`Atom "rwanda" : plTerm); (`Atom "zaire" : plTerm) |];
  [| (`Atom "senegal" : plTerm); (`Atom "gambia" : plTerm) |];
  [| (`Atom "senegal" : plTerm); (`Atom "guinea" : plTerm) |];
  [| (`Atom "senegal" : plTerm); (`Atom "guinea_bissau" : plTerm) |];
  [| (`Atom "senegal" : plTerm); (`Atom "mali" : plTerm) |];
  [| (`Atom "senegal" : plTerm); (`Atom "mauritania" : plTerm) |];
  [| (`Atom "senegal" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "seychelles" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "sierra_leone" : plTerm); (`Atom "guinea" : plTerm) |];
  [| (`Atom "sierra_leone" : plTerm); (`Atom "liberia" : plTerm) |];
  [| (`Atom "sierra_leone" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "somalia" : plTerm); (`Atom "djibouti" : plTerm) |];
  [| (`Atom "somalia" : plTerm); (`Atom "ethiopia" : plTerm) |];
  [| (`Atom "somalia" : plTerm); (`Atom "kenya" : plTerm) |];
  [| (`Atom "somalia" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "south_africa" : plTerm); (`Atom "angola" : plTerm) |];
  [| (`Atom "south_africa" : plTerm); (`Atom "botswana" : plTerm) |];
  [| (`Atom "south_africa" : plTerm); (`Atom "lesotho" : plTerm) |];
  [| (`Atom "south_africa" : plTerm); (`Atom "mozambique" : plTerm) |];
  [| (`Atom "south_africa" : plTerm); (`Atom "swaziland" : plTerm) |];
  [| (`Atom "south_africa" : plTerm); (`Atom "zambia" : plTerm) |];
  [| (`Atom "south_africa" : plTerm); (`Atom "zimbabwe" : plTerm) |];
  [| (`Atom "south_africa" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "south_africa" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "sudan" : plTerm); (`Atom "chad" : plTerm) |];
  [| (`Atom "sudan" : plTerm); (`Atom "central_african_republic" : plTerm) |];
  [| (`Atom "sudan" : plTerm); (`Atom "egypt" : plTerm) |];
  [| (`Atom "sudan" : plTerm); (`Atom "ethiopia" : plTerm) |];
  [| (`Atom "sudan" : plTerm); (`Atom "kenya" : plTerm) |];
  [| (`Atom "sudan" : plTerm); (`Atom "libya" : plTerm) |];
  [| (`Atom "sudan" : plTerm); (`Atom "uganda" : plTerm) |];
  [| (`Atom "sudan" : plTerm); (`Atom "zaire" : plTerm) |];
  [| (`Atom "sudan" : plTerm); (`Atom "red_sea" : plTerm) |];
  [| (`Atom "swaziland" : plTerm); (`Atom "mozambique" : plTerm) |];
  [| (`Atom "swaziland" : plTerm); (`Atom "south_africa" : plTerm) |];
  [| (`Atom "tanzania" : plTerm); (`Atom "burundi" : plTerm) |];
  [| (`Atom "tanzania" : plTerm); (`Atom "kenya" : plTerm) |];
  [| (`Atom "tanzania" : plTerm); (`Atom "malawi" : plTerm) |];
  [| (`Atom "tanzania" : plTerm); (`Atom "mozambique" : plTerm) |];
  [| (`Atom "tanzania" : plTerm); (`Atom "rwanda" : plTerm) |];
  [| (`Atom "tanzania" : plTerm); (`Atom "uganda" : plTerm) |];
  [| (`Atom "tanzania" : plTerm); (`Atom "zaire" : plTerm) |];
  [| (`Atom "tanzania" : plTerm); (`Atom "zambia" : plTerm) |];
  [| (`Atom "tanzania" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "togo" : plTerm); (`Atom "dahomey" : plTerm) |];
  [| (`Atom "togo" : plTerm); (`Atom "ghana" : plTerm) |];
  [| (`Atom "togo" : plTerm); (`Atom "upper_volta" : plTerm) |];
  [| (`Atom "togo" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "tunisia" : plTerm); (`Atom "algeria" : plTerm) |];
  [| (`Atom "tunisia" : plTerm); (`Atom "libya" : plTerm) |];
  [| (`Atom "tunisia" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "uganda" : plTerm); (`Atom "kenya" : plTerm) |];
  [| (`Atom "uganda" : plTerm); (`Atom "rwanda" : plTerm) |];
  [| (`Atom "uganda" : plTerm); (`Atom "sudan" : plTerm) |];
  [| (`Atom "uganda" : plTerm); (`Atom "tanzania" : plTerm) |];
  [| (`Atom "uganda" : plTerm); (`Atom "zaire" : plTerm) |];
  [| (`Atom "upper_volta" : plTerm); (`Atom "dahomey" : plTerm) |];
  [| (`Atom "upper_volta" : plTerm); (`Atom "ghana" : plTerm) |];
  [| (`Atom "upper_volta" : plTerm); (`Atom "ivory_coast" : plTerm) |];
  [| (`Atom "upper_volta" : plTerm); (`Atom "mali" : plTerm) |];
  [| (`Atom "upper_volta" : plTerm); (`Atom "niger" : plTerm) |];
  [| (`Atom "upper_volta" : plTerm); (`Atom "togo" : plTerm) |];
  [| (`Atom "zaire" : plTerm); (`Atom "angola" : plTerm) |];
  [| (`Atom "zaire" : plTerm); (`Atom "burundi" : plTerm) |];
  [| (`Atom "zaire" : plTerm); (`Atom "central_african_republic" : plTerm) |];
  [| (`Atom "zaire" : plTerm); (`Atom "congo" : plTerm) |];
  [| (`Atom "zaire" : plTerm); (`Atom "rwanda" : plTerm) |];
  [| (`Atom "zaire" : plTerm); (`Atom "sudan" : plTerm) |];
  [| (`Atom "zaire" : plTerm); (`Atom "tanzania" : plTerm) |];
  [| (`Atom "zaire" : plTerm); (`Atom "uganda" : plTerm) |];
  [| (`Atom "zaire" : plTerm); (`Atom "zambia" : plTerm) |];
  [| (`Atom "zaire" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "zambia" : plTerm); (`Atom "angola" : plTerm) |];
  [| (`Atom "zambia" : plTerm); (`Atom "malawi" : plTerm) |];
  [| (`Atom "zambia" : plTerm); (`Atom "mozambique" : plTerm) |];
  [| (`Atom "zambia" : plTerm); (`Atom "south_africa" : plTerm) |];
  [| (`Atom "zambia" : plTerm); (`Atom "tanzania" : plTerm) |];
  [| (`Atom "zambia" : plTerm); (`Atom "zaire" : plTerm) |];
  [| (`Atom "zambia" : plTerm); (`Atom "zimbabwe" : plTerm) |];
  [| (`Atom "zimbabwe" : plTerm); (`Atom "botswana" : plTerm) |];
  [| (`Atom "zimbabwe" : plTerm); (`Atom "mozambique" : plTerm) |];
  [| (`Atom "zimbabwe" : plTerm); (`Atom "south_africa" : plTerm) |];
  [| (`Atom "zimbabwe" : plTerm); (`Atom "zambia" : plTerm) |];
  [| (`Atom "argentina" : plTerm); (`Atom "bolivia" : plTerm) |];
  [| (`Atom "argentina" : plTerm); (`Atom "brazil" : plTerm) |];
  [| (`Atom "argentina" : plTerm); (`Atom "chile" : plTerm) |];
  [| (`Atom "argentina" : plTerm); (`Atom "paraguay" : plTerm) |];
  [| (`Atom "argentina" : plTerm); (`Atom "uruguay" : plTerm) |];
  [| (`Atom "argentina" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "bahamas" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "barbados" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "belize" : plTerm); (`Atom "guatemala" : plTerm) |];
  [| (`Atom "belize" : plTerm); (`Atom "mexico" : plTerm) |];
  [| (`Atom "belize" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "bolivia" : plTerm); (`Atom "argentina" : plTerm) |];
  [| (`Atom "bolivia" : plTerm); (`Atom "brazil" : plTerm) |];
  [| (`Atom "bolivia" : plTerm); (`Atom "chile" : plTerm) |];
  [| (`Atom "bolivia" : plTerm); (`Atom "paraguay" : plTerm) |];
  [| (`Atom "bolivia" : plTerm); (`Atom "peru" : plTerm) |];
  [| (`Atom "brazil" : plTerm); (`Atom "argentina" : plTerm) |];
  [| (`Atom "brazil" : plTerm); (`Atom "bolivia" : plTerm) |];
  [| (`Atom "brazil" : plTerm); (`Atom "colombia" : plTerm) |];
  [| (`Atom "brazil" : plTerm); (`Atom "french_guiana" : plTerm) |];
  [| (`Atom "brazil" : plTerm); (`Atom "guyana" : plTerm) |];
  [| (`Atom "brazil" : plTerm); (`Atom "paraguay" : plTerm) |];
  [| (`Atom "brazil" : plTerm); (`Atom "peru" : plTerm) |];
  [| (`Atom "brazil" : plTerm); (`Atom "surinam" : plTerm) |];
  [| (`Atom "brazil" : plTerm); (`Atom "uruguay" : plTerm) |];
  [| (`Atom "brazil" : plTerm); (`Atom "venezuela" : plTerm) |];
  [| (`Atom "brazil" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "canada" : plTerm); (`Atom "united_states" : plTerm) |];
  [| (`Atom "canada" : plTerm); (`Atom "arctic_ocean" : plTerm) |];
  [| (`Atom "canada" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "canada" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "chile" : plTerm); (`Atom "argentina" : plTerm) |];
  [| (`Atom "chile" : plTerm); (`Atom "bolivia" : plTerm) |];
  [| (`Atom "chile" : plTerm); (`Atom "peru" : plTerm) |];
  [| (`Atom "chile" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "colombia" : plTerm); (`Atom "brazil" : plTerm) |];
  [| (`Atom "colombia" : plTerm); (`Atom "ecuador" : plTerm) |];
  [| (`Atom "colombia" : plTerm); (`Atom "panama" : plTerm) |];
  [| (`Atom "colombia" : plTerm); (`Atom "peru" : plTerm) |];
  [| (`Atom "colombia" : plTerm); (`Atom "venezuela" : plTerm) |];
  [| (`Atom "colombia" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "colombia" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "costa_rica" : plTerm); (`Atom "nicaragua" : plTerm) |];
  [| (`Atom "costa_rica" : plTerm); (`Atom "panama" : plTerm) |];
  [| (`Atom "costa_rica" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "costa_rica" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "cuba" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "dominican_republic" : plTerm); (`Atom "haiti" : plTerm) |];
  [| (`Atom "dominican_republic" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "ecuador" : plTerm); (`Atom "colombia" : plTerm) |];
  [| (`Atom "ecuador" : plTerm); (`Atom "peru" : plTerm) |];
  [| (`Atom "ecuador" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "el_salvador" : plTerm); (`Atom "guatemala" : plTerm) |];
  [| (`Atom "el_salvador" : plTerm); (`Atom "honduras" : plTerm) |];
  [| (`Atom "el_salvador" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "french_guiana" : plTerm); (`Atom "brazil" : plTerm) |];
  [| (`Atom "french_guiana" : plTerm); (`Atom "surinam" : plTerm) |];
  [| (`Atom "greenland" : plTerm); (`Atom "arctic_ocean" : plTerm) |];
  [| (`Atom "greenland" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "grenada" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "guatemala" : plTerm); (`Atom "belize" : plTerm) |];
  [| (`Atom "guatemala" : plTerm); (`Atom "el_salvador" : plTerm) |];
  [| (`Atom "guatemala" : plTerm); (`Atom "honduras" : plTerm) |];
  [| (`Atom "guatemala" : plTerm); (`Atom "mexico" : plTerm) |];
  [| (`Atom "guatemala" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "guatemala" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "guyana" : plTerm); (`Atom "brazil" : plTerm) |];
  [| (`Atom "guyana" : plTerm); (`Atom "surinam" : plTerm) |];
  [| (`Atom "guyana" : plTerm); (`Atom "venezuela" : plTerm) |];
  [| (`Atom "guyana" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "haiti" : plTerm); (`Atom "dominican_republic" : plTerm) |];
  [| (`Atom "haiti" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "honduras" : plTerm); (`Atom "el_salvador" : plTerm) |];
  [| (`Atom "honduras" : plTerm); (`Atom "guatemala" : plTerm) |];
  [| (`Atom "honduras" : plTerm); (`Atom "nicaragua" : plTerm) |];
  [| (`Atom "honduras" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "honduras" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "jamaica" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "mexico" : plTerm); (`Atom "belize" : plTerm) |];
  [| (`Atom "mexico" : plTerm); (`Atom "guatemala" : plTerm) |];
  [| (`Atom "mexico" : plTerm); (`Atom "united_states" : plTerm) |];
  [| (`Atom "mexico" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "mexico" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "nicaragua" : plTerm); (`Atom "costa_rica" : plTerm) |];
  [| (`Atom "nicaragua" : plTerm); (`Atom "honduras" : plTerm) |];
  [| (`Atom "nicaragua" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "nicaragua" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "panama" : plTerm); (`Atom "colombia" : plTerm) |];
  [| (`Atom "panama" : plTerm); (`Atom "costa_rica" : plTerm) |];
  [| (`Atom "panama" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "panama" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "paraguay" : plTerm); (`Atom "argentina" : plTerm) |];
  [| (`Atom "paraguay" : plTerm); (`Atom "bolivia" : plTerm) |];
  [| (`Atom "paraguay" : plTerm); (`Atom "brazil" : plTerm) |];
  [| (`Atom "peru" : plTerm); (`Atom "bolivia" : plTerm) |];
  [| (`Atom "peru" : plTerm); (`Atom "brazil" : plTerm) |];
  [| (`Atom "peru" : plTerm); (`Atom "chile" : plTerm) |];
  [| (`Atom "peru" : plTerm); (`Atom "colombia" : plTerm) |];
  [| (`Atom "peru" : plTerm); (`Atom "ecuador" : plTerm) |];
  [| (`Atom "peru" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "surinam" : plTerm); (`Atom "brazil" : plTerm) |];
  [| (`Atom "surinam" : plTerm); (`Atom "french_guiana" : plTerm) |];
  [| (`Atom "surinam" : plTerm); (`Atom "guyana" : plTerm) |];
  [| (`Atom "trinidad_and_tobago" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "united_states" : plTerm); (`Atom "canada" : plTerm) |];
  [| (`Atom "united_states" : plTerm); (`Atom "mexico" : plTerm) |];
  [| (`Atom "united_states" : plTerm); (`Atom "arctic_ocean" : plTerm) |];
  [| (`Atom "united_states" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "united_states" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "uruguay" : plTerm); (`Atom "argentina" : plTerm) |];
  [| (`Atom "uruguay" : plTerm); (`Atom "brazil" : plTerm) |];
  [| (`Atom "uruguay" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "venezuela" : plTerm); (`Atom "brazil" : plTerm) |];
  [| (`Atom "venezuela" : plTerm); (`Atom "colombia" : plTerm) |];
  [| (`Atom "venezuela" : plTerm); (`Atom "guyana" : plTerm) |];
  [| (`Atom "venezuela" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "australia" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "australia" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "fiji" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "new_zealand" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "papua_new_guinea" : plTerm); (`Atom "indonesia" : plTerm) |];
  [| (`Atom "papua_new_guinea" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "tonga" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "western_samoa" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "antarctica" : plTerm); (`Atom "southern_ocean" : plTerm) |];
  [| (`Atom "arctic_ocean" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "arctic_ocean" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "arctic_ocean" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "southern_ocean" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "baltic" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "southern_ocean" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "persian_gulf" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "red_sea" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "arctic_ocean" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "southern_ocean" : plTerm) |];
  [| (`Atom "southern_ocean" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "southern_ocean" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "southern_ocean" : plTerm); (`Atom "pacific" : plTerm) |];
  [| (`Atom "baltic" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "black_sea" : plTerm); (`Atom "mediterranean" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "atlantic" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "black_sea" : plTerm) |];
  [| (`Atom "persian_gulf" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "red_sea" : plTerm); (`Atom "indian_ocean" : plTerm) |];
  [| (`Atom "arctic_ocean" : plTerm); (`Atom "norway" : plTerm) |];
  [| (`Atom "arctic_ocean" : plTerm); (`Atom "soviet_union" : plTerm) |];
  [| (`Atom "arctic_ocean" : plTerm); (`Atom "canada" : plTerm) |];
  [| (`Atom "arctic_ocean" : plTerm); (`Atom "greenland" : plTerm) |];
  [| (`Atom "arctic_ocean" : plTerm); (`Atom "united_states" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "belgium" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "denmark" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "eire" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "france" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "iceland" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "netherlands" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "norway" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "portugal" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "spain" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "sweden" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "west_germany" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "united_kingdom" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "angola" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "cameroon" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "congo" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "dahomey" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "equatorial_guinea" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "gabon" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "gambia" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "ghana" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "guinea" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "guinea_bissau" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "ivory_coast" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "liberia" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "mauritania" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "morocco" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "nigeria" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "senegal" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "sierra_leone" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "south_africa" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "togo" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "zaire" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "argentina" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "bahamas" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "barbados" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "belize" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "brazil" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "canada" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "colombia" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "costa_rica" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "cuba" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "dominican_republic" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "french_guiana" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "greenland" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "grenada" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "guatemala" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "guyana" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "haiti" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "honduras" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "jamaica" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "mexico" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "nicaragua" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "panama" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "surinam" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "trinidad_and_tobago" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "united_states" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "uruguay" : plTerm) |];
  [| (`Atom "atlantic" : plTerm); (`Atom "venezuela" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "bangladesh" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "burma" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "india" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "indonesia" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "iran" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "malaysia" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "maldives" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "oman" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "pakistan" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "south_yemen" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "sri_lanka" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "thailand" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "djibouti" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "kenya" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "malagasy" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "mauritius" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "mozambique" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "seychelles" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "somalia" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "south_africa" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "tanzania" : plTerm) |];
  [| (`Atom "indian_ocean" : plTerm); (`Atom "australia" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "cambodia" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "china" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "indonesia" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "japan" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "malaysia" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "north_korea" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "philippines" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "singapore" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "south_korea" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "soviet_union" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "taiwan" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "thailand" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "vietnam" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "canada" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "chile" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "colombia" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "costa_rica" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "ecuador" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "el_salvador" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "guatemala" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "honduras" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "mexico" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "nicaragua" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "panama" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "peru" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "united_states" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "australia" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "fiji" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "new_zealand" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "papua_new_guinea" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "tonga" : plTerm) |];
  [| (`Atom "pacific" : plTerm); (`Atom "western_samoa" : plTerm) |];
  [| (`Atom "southern_ocean" : plTerm); (`Atom "antarctica" : plTerm) |];
  [| (`Atom "baltic" : plTerm); (`Atom "denmark" : plTerm) |];
  [| (`Atom "baltic" : plTerm); (`Atom "finland" : plTerm) |];
  [| (`Atom "baltic" : plTerm); (`Atom "east_germany" : plTerm) |];
  [| (`Atom "baltic" : plTerm); (`Atom "poland" : plTerm) |];
  [| (`Atom "baltic" : plTerm); (`Atom "sweden" : plTerm) |];
  [| (`Atom "baltic" : plTerm); (`Atom "west_germany" : plTerm) |];
  [| (`Atom "baltic" : plTerm); (`Atom "soviet_union" : plTerm) |];
  [| (`Atom "black_sea" : plTerm); (`Atom "bulgaria" : plTerm) |];
  [| (`Atom "black_sea" : plTerm); (`Atom "romania" : plTerm) |];
  [| (`Atom "black_sea" : plTerm); (`Atom "soviet_union" : plTerm) |];
  [| (`Atom "black_sea" : plTerm); (`Atom "turkey" : plTerm) |];
  [| (`Atom "caspian" : plTerm); (`Atom "iran" : plTerm) |];
  [| (`Atom "caspian" : plTerm); (`Atom "soviet_union" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "albania" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "cyprus" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "france" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "greece" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "italy" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "malta" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "monaco" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "san_marino" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "spain" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "yugoslavia" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "israel" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "lebanon" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "syria" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "turkey" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "algeria" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "egypt" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "libya" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "morocco" : plTerm) |];
  [| (`Atom "mediterranean" : plTerm); (`Atom "tunisia" : plTerm) |];
  [| (`Atom "persian_gulf" : plTerm); (`Atom "bahrain" : plTerm) |];
  [| (`Atom "persian_gulf" : plTerm); (`Atom "iran" : plTerm) |];
  [| (`Atom "persian_gulf" : plTerm); (`Atom "iraq" : plTerm) |];
  [| (`Atom "persian_gulf" : plTerm); (`Atom "kuwait" : plTerm) |];
  [| (`Atom "persian_gulf" : plTerm); (`Atom "qatar" : plTerm) |];
  [| (`Atom "persian_gulf" : plTerm); (`Atom "saudi_arabia" : plTerm) |];
  [| (`Atom "persian_gulf" : plTerm); (`Atom "united_arab_emirates" : plTerm) |];
  [| (`Atom "red_sea" : plTerm); (`Atom "israel" : plTerm) |];
  [| (`Atom "red_sea" : plTerm); (`Atom "jordan" : plTerm) |];
  [| (`Atom "red_sea" : plTerm); (`Atom "saudi_arabia" : plTerm) |];
  [| (`Atom "red_sea" : plTerm); (`Atom "yemen" : plTerm) |];
  [| (`Atom "red_sea" : plTerm); (`Atom "egypt" : plTerm) |];
  [| (`Atom "red_sea" : plTerm); (`Atom "ethiopia" : plTerm) |];
  [| (`Atom "red_sea" : plTerm); (`Atom "sudan" : plTerm) |];
|]



(* ==========================================================================
   user:len/3

   %% clause 0:  len([],V0,V0).
   %% clause 1:  len([V1|V0],V2,V3):-V4 is V2+1,len(V0,V4,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p11_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p11_c1_k a0 ah at a1 a2 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p11_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p11_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p11_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p11_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p11_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p11_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  len([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p11_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok12 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok12 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok12 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p11_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p11_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v0 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  len([V1|V0],V2,V3):-V4 is V2+1,len(V0,V4,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p11_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p11_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p11_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p11_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 (Jit.cons v1 v0) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 v3 alt
  then flush_wakeups (fun alt -> p11_c1_body v1 v0 v2 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p11_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: V4 is V2+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v4 = (match (Jit.z_add (Jit.int_of v2) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v2) in let n2 = (`Int (Z.of_int (1)) : is_number) in o13 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: len(V0,V4,V3) => direct_call(p11) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)


(* ==========================================================================
   user:count/2

   %% clause 0:  count(V1,V0):-findall(x,V1,V2),len(V2,0,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p2_c0 a0 a1 ctx cc alt

(* clause 0:  count(V1,V0):-findall(x,V1,V2),len(V2,0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p2_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p2_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p2_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (* jit: findall(x,V1,V2) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| (`Atom "x" : plTerm); v1; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: len(V2,0,V0) => direct_call(p11) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v2) ((`Int (Z.of_int (0)) : plTerm)) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:q3/1

   %% clause 0:  q3(V0):-count((contains0(V11,V2),country(V1,V2,V3,V4,V5,V6,V7,V8,V9,V10)),V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p0_c0 a0 ctx cc alt

(* clause 0:  q3(V0):-count((contains0(V11,V2),country(V1,V2,V3,V4,V5,V6,V7,V8,V9,V10)),V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p0_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
  then flush_wakeups (fun alt -> p0_c0_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 11 in let v10 = plFreeVarWithID id and v9 = plFreeVarWithID (id + 1) and v8 = plFreeVarWithID (id + 2) and v7 = plFreeVarWithID (id + 3) and v6 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v4 = plFreeVarWithID (id + 6) and v3 = plFreeVarWithID (id + 7) and v1 = plFreeVarWithID (id + 8) and v2 = plFreeVarWithID (id + 9) and v11 = plFreeVarWithID (id + 10) in 
  (* jit: count((contains0(V11,V2),country(V1,V2,V3,V4,V5,V6,V7,V8 ... => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (((pl_callable "," [| ((pl_callable "contains0" [| v11; v2 |]) :> plTerm); ((pl_callable "country" [| v1; v2; v3; v4; v5; v6; v7; v8; v9; v10 |]) :> plTerm) |]) :> plTerm)) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:city/3: 76 ground facts
   ========================================================================== *)
let rec p1 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => fact_table -- 76 ground facts (jit_fact_table 32): one table, each argument indexed on first use *)
      Jit.call_facts k2 [| pl_deref a0; pl_deref a1; pl_deref a2 |] cc alt


(* ==========================================================================
   user:q4/1

   %% clause 0:  q4(V0):-count((country(V1,V3,V4,V5,V6,V7,V8,V9,V10,V11),borders(V2,V1)),V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p3_c0 a0 ctx cc alt

(* clause 0:  q4(V0):-count((country(V1,V3,V4,V5,V6,V7,V8,V9,V10,V11),borders(V2,V1)),V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p3_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
  then flush_wakeups (fun alt -> p3_c0_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p3_c0_body v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 11 in let v2 = plFreeVarWithID id and v11 = plFreeVarWithID (id + 1) and v10 = plFreeVarWithID (id + 2) and v9 = plFreeVarWithID (id + 3) and v8 = plFreeVarWithID (id + 4) and v7 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v5 = plFreeVarWithID (id + 7) and v4 = plFreeVarWithID (id + 8) and v3 = plFreeVarWithID (id + 9) and v1 = plFreeVarWithID (id + 10) in 
  (* jit: count((country(V1,V3,V4,V5,V6,V7,V8,V9,V10,V11),borders( ... => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (((pl_callable "," [| ((pl_callable "country" [| v1; v3; v4; v5; v6; v7; v8; v9; v10; v11 |]) :> plTerm); ((pl_callable "borders" [| v2; v1 |]) :> plTerm) |]) :> plTerm)) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:q2/1

   %% clause 0:  q2(V0):-count((country(V2,V4,V5,V6,V7,V8,V9,V10,V11,V12),city(V1,V2,V3)),V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p12 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p12_c0 a0 ctx cc alt

(* clause 0:  q2(V0):-count((country(V2,V4,V5,V6,V7,V8,V9,V10,V11,V12),city(V1,V2,V3)),V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p12_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
  then flush_wakeups (fun alt -> p12_c0_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p12_c0_body v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 12 in let v3 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v12 = plFreeVarWithID (id + 2) and v11 = plFreeVarWithID (id + 3) and v10 = plFreeVarWithID (id + 4) and v9 = plFreeVarWithID (id + 5) and v8 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v6 = plFreeVarWithID (id + 8) and v5 = plFreeVarWithID (id + 9) and v4 = plFreeVarWithID (id + 10) and v2 = plFreeVarWithID (id + 11) in 
  (* jit: count((country(V2,V4,V5,V6,V7,V8,V9,V10,V11,V12),city(V1 ... => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (((pl_callable "," [| ((pl_callable "country" [| v2; v4; v5; v6; v7; v8; v9; v10; v11; v12 |]) :> plTerm); ((pl_callable "city" [| v1; v2; v3 |]) :> plTerm) |]) :> plTerm)) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:q6/1

   %% clause 0:  q6(V0):-count((country(V2,V4,V5,V6,V7,V8,V9,V10,V1,V11),city(V1,V2,V3)),V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p5_c0 a0 ctx cc alt

(* clause 0:  q6(V0):-count((country(V2,V4,V5,V6,V7,V8,V9,V10,V1,V11),city(V1,V2,V3)),V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p5_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
  then flush_wakeups (fun alt -> p5_c0_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 11 in let v3 = plFreeVarWithID id and v11 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v10 = plFreeVarWithID (id + 3) and v9 = plFreeVarWithID (id + 4) and v8 = plFreeVarWithID (id + 5) and v7 = plFreeVarWithID (id + 6) and v6 = plFreeVarWithID (id + 7) and v5 = plFreeVarWithID (id + 8) and v4 = plFreeVarWithID (id + 9) and v2 = plFreeVarWithID (id + 10) in 
  (* jit: count((country(V2,V4,V5,V6,V7,V8,V9,V10,V1,V11),city(V1, ... => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (((pl_callable "," [| ((pl_callable "country" [| v2; v4; v5; v6; v7; v8; v9; v10; v1; v11 |]) :> plTerm); ((pl_callable "city" [| v1; v2; v3 |]) :> plTerm) |]) :> plTerm)) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:q5/1

   %% clause 0:  q5(V0):-count(contains(europe,V1),V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p8_c0 a0 ctx cc alt

(* clause 0:  q5(V0):-count(contains(europe,V1),V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p8_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
  then flush_wakeups (fun alt -> p8_c0_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p8_c0_body v0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in 
  (* jit: count(contains(europe,V1),V0) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (((pl_callable "contains" [| (`Atom "europe" : plTerm); v1 |]) :> plTerm)) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:q1/1

   %% clause 0:  q1(V0):-count((country(V2,V11,V12,V13,V14,V15,V16,V17,V18,V19),country(V2,V3,V4,V5,V1,V6,V7,V8,V9,V10),V1>1000),V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p9_c0 a0 ctx cc alt

(* clause 0:  q1(V0):-count((country(V2,V11,V12,V13,V14,V15,V16,V17,V18,V19),country(V2,V3,V4,V5,V1,V6,V7,V8,V9,V10),V1>1000),V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p9_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
  then flush_wakeups (fun alt -> p9_c0_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 19 in let v10 = plFreeVarWithID id and v9 = plFreeVarWithID (id + 1) and v8 = plFreeVarWithID (id + 2) and v7 = plFreeVarWithID (id + 3) and v6 = plFreeVarWithID (id + 4) and v1 = plFreeVarWithID (id + 5) and v5 = plFreeVarWithID (id + 6) and v4 = plFreeVarWithID (id + 7) and v3 = plFreeVarWithID (id + 8) and v19 = plFreeVarWithID (id + 9) and v18 = plFreeVarWithID (id + 10) and v17 = plFreeVarWithID (id + 11) and v16 = plFreeVarWithID (id + 12) and v15 = plFreeVarWithID (id + 13) and v14 = plFreeVarWithID (id + 14) and v13 = plFreeVarWithID (id + 15) and v12 = plFreeVarWithID (id + 16) and v11 = plFreeVarWithID (id + 17) and v2 = plFreeVarWithID (id + 18) in 
  (* jit: count((country(V2,V11,V12,V13,V14,V15,V16,V17,V18,V19),c ... => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (((pl_callable "," [| ((pl_callable "country" [| v2; v11; v12; v13; v14; v15; v16; v17; v18; v19 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "country" [| v2; v3; v4; v5; v1; v6; v7; v8; v9; v10 |]) :> plTerm); ((pl_callable ">" [| v1; (`Int (Z.of_int (1000)) : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V6,[V5,V0,V1,V2,V3,V4]):-q1(V5),q2(V0),q3(V1),q4(V2),q5(V3),q6(V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p4_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V6,[V5,V0,V1,V2,V3,V4]):-q1(V5),q2(V0),q3(V1),q4(V2),q5(V3),q6(V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V6 *)
  let v6 = a0 in
  (* arg 2: [V5,V0,V1,V2,V3,V4] *)
  let st, v5, v0, v1, v2, v3, v4 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v5 = head_of_CONS c and t4 = tail_of_CONS c in
        let st, v0, v1, v2, v3, v4 = match pl_deref t4 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t5 = tail_of_CONS c in
              let st, v1, v2, v3, v4 = match pl_deref t5 with
                | #is_CONS as c ->
                    (let v1 = head_of_CONS c and t6 = tail_of_CONS c in
                    let st, v2, v3, v4 = match pl_deref t6 with
                      | #is_CONS as c ->
                          (let v2 = head_of_CONS c and t7 = tail_of_CONS c in
                          let st, v3, v4 = match pl_deref t7 with
                            | #is_CONS as c ->
                                (let v3 = head_of_CONS c and t8 = tail_of_CONS c in
                                let st, v4 = match pl_deref t8 with
                                  | #is_CONS as c ->
                                      (let v4 = head_of_CONS c and t9 = tail_of_CONS c in
                                      ((Jit.match_nil t9), v4))
                                  | `V _ as v ->
                                      let v4 = plFreshVar () in Jit.bind_plain v (Jit.cons v4 Jit.nil); (Ok, v4)
                                  | `AV _ | `Mut _ -> (Slow, Jit.nil)
                                  | _ -> (Fail, Jit.nil) in
                                (st, v3, v4))
                            | `V _ as v ->
                                let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v3 (Jit.cons v4 Jit.nil)); (Ok, v3, v4)
                            | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                            | _ -> (Fail, Jit.nil, Jit.nil) in
                          (st, v2, v3, v4))
                      | `V _ as v ->
                          let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v2 (Jit.cons v3 (Jit.cons v4 Jit.nil))); (Ok, v2, v3, v4)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
                      | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
                    (st, v1, v2, v3, v4))
                | `V _ as v ->
                    let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v4 = plFreeVarWithID (id + 3) in Jit.bind_plain v (Jit.cons v1 (Jit.cons v2 (Jit.cons v3 (Jit.cons v4 Jit.nil)))); (Ok, v1, v2, v3, v4)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
              (st, v0, v1, v2, v3, v4))
          | `V _ as v ->
              let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in Jit.bind_plain v (Jit.cons v0 (Jit.cons v1 (Jit.cons v2 (Jit.cons v3 (Jit.cons v4 Jit.nil))))); (Ok, v0, v1, v2, v3, v4)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        (st, v5, v0, v1, v2, v3, v4))
    | `V _ as v ->
        let id = Jit.fresh_ids 6 in let v5 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) and v4 = plFreeVarWithID (id + 5) in Jit.bind_plain v (Jit.cons v5 (Jit.cons v0 (Jit.cons v1 (Jit.cons v2 (Jit.cons v3 (Jit.cons v4 Jit.nil)))))); (Ok, v5, v0, v1, v2, v3, v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p4_c0_body v6 v5 v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) and v1 = plFreeVarWithID (id + 3) and v2 = plFreeVarWithID (id + 4) and v3 = plFreeVarWithID (id + 5) and v4 = plFreeVarWithID (id + 6) in 
  if Jit.unify_b a0 v6 alt
     && Jit.unify_b a1 (Jit.cons v5 (Jit.cons v0 (Jit.cons v1 (Jit.cons v2 (Jit.cons v3 (Jit.cons v4 Jit.nil)))))) alt
  then flush_wakeups (fun alt -> p4_c0_body v6 v5 v0 v1 v2 v3 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p4_c0_body v6 v5 v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: q1(V5) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: q2(V0) => direct_call(p12) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: q3(V1) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: q4(V2) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: q5(V3) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: q6(V4) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:contains0/2: 332 ground facts
   ========================================================================== *)
let rec p7 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => fact_table -- 332 ground facts (jit_fact_table 32): one table, each argument indexed on first use *)
      Jit.call_facts k10 [| pl_deref a0; pl_deref a1 |] cc alt


(* ==========================================================================
   user:contains/2

   %% clause 0:  contains(V1,V0):-contains0(V1,V0).
   %% clause 1:  contains(V1,V0):-contains0(V1,V2),contains(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p6_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p6_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  contains(V1,V0):-contains0(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p6_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p6_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p6_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: contains0(V1,V0) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  contains(V1,V0):-contains0(V1,V2),contains(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p6_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p6_c1_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p6_c1_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (* jit: contains0(V1,V2) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: contains(V2,V0) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:country/10: 156 ground facts
   ========================================================================== *)
let rec p10 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  (* jit: entry => fact_table -- 156 ground facts (jit_fact_table 32): one table, each argument indexed on first use *)
      Jit.call_facts k11 [| pl_deref a0; pl_deref a1; pl_deref a2; pl_deref a3; pl_deref a4; pl_deref a5; pl_deref a6; pl_deref a7; pl_deref a8; pl_deref a9 |] cc alt


(* ==========================================================================
   user:borders/2: 856 ground facts
   ========================================================================== *)
let rec p13 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => fact_table -- 856 ground facts (jit_fact_table 32): one table, each argument indexed on first use *)
      Jit.call_facts k14 [| pl_deref a0; pl_deref a1 |] cc alt


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p14 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p14_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
  then flush_wakeups cc alt
  else plFail alt

let () = Jit.register "089f2c3423904ba2bbfe2ef21c9d77f3" (fun () ->
  let batch = "089f2c3423904ba2bbfe2ef21c9d77f3" in
  Jit.install batch "user" "q3" 1 (fun args ctx cc alt -> p0 args.(0) ctx cc alt);
  Jit.install batch "user" "city" 3 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "count" 2 (fun args ctx cc alt -> p2 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "q4" 1 (fun args ctx cc alt -> p3 args.(0) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "q6" 1 (fun args ctx cc alt -> p5 args.(0) ctx cc alt);
  Jit.install batch "user" "contains" 2 (fun args ctx cc alt -> p6 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "contains0" 2 (fun args ctx cc alt -> p7 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "q5" 1 (fun args ctx cc alt -> p8 args.(0) ctx cc alt);
  Jit.install batch "user" "q1" 1 (fun args ctx cc alt -> p9 args.(0) ctx cc alt);
  Jit.install batch "user" "country" 10 (fun args ctx cc alt -> p10 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) ctx cc alt);
  Jit.install batch "user" "len" 3 (fun args ctx cc alt -> p11 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "q2" 1 (fun args ctx cc alt -> p12 args.(0) ctx cc alt);
  Jit.install batch "user" "borders" 2 (fun args ctx cc alt -> p13 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p14 args.(0) ctx cc alt);
  ())
