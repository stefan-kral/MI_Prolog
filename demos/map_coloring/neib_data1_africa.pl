
% borders(CountryA, CountryB) - represents a shared land border

% North Africa
borders(algeria, libya).
borders(algeria, mali).
borders(algeria, mauritania).
borders(algeria, morocco).
borders(algeria, niger).
borders(algeria, tunisia).
borders(egypt, libya).
borders(egypt, sudan).
borders(libya, niger).
borders(libya, sudan).
borders(libya, chad).
borders(libya, tunisia).
borders(morocco, mauritania).
borders(sudan, chad).
borders(sudan, central_african_republic).
borders(sudan, south_sudan).
borders(sudan, ethiopia).
borders(sudan, eritrea).

% West Africa
borders(benin, burkina_faso).
borders(benin, niger).
borders(benin, nigeria).
borders(benin, togo).
borders(burkina_faso, cote_divoire).
borders(burkina_faso, ghana).
borders(burkina_faso, mali).
borders(burkina_faso, niger).
borders(burkina_faso, togo).
borders(cote_divoire, ghana).
borders(cote_divoire, guinea).
borders(cote_divoire, liberia).
borders(cote_divoire, mali).
borders(gambia, senegal).
borders(ghana, togo).
borders(guinea, guinea_bissau).
borders(guinea, liberia).
borders(guinea, mali).
borders(guinea, senegal).
borders(guinea, sierra_leone).
borders(guinea_bissau, senegal).
borders(liberia, sierra_leone).
borders(mali, mauritania).
borders(mali, niger).
borders(mali, senegal).
borders(mauritania, senegal).
borders(niger, nigeria).
borders(niger, chad).

% Central Africa
borders(angola, democratic_republic_of_the_congo).
borders(angola, republic_of_the_congo).
borders(angola, zambia).
borders(angola, namibia).
borders(cameroon, central_african_republic).
borders(cameroon, chad).
borders(cameroon, equatorial_guinea).
borders(cameroon, gabon).
borders(cameroon, nigeria).
borders(cameroon, republic_of_the_congo).
borders(central_african_republic, chad).
borders(central_african_republic, democratic_republic_of_the_congo).
borders(central_african_republic, republic_of_the_congo).
borders(central_african_republic, south_sudan).
borders(chad, nigeria).
borders(democratic_republic_of_the_congo, republic_of_the_congo).
borders(democratic_republic_of_the_congo, rwanda).
borders(democratic_republic_of_the_congo, burundi).
borders(democratic_republic_of_the_congo, tanzania).
borders(democratic_republic_of_the_congo, uganda).
borders(democratic_republic_of_the_congo, zambia).
borders(democratic_republic_of_the_congo, south_sudan).
borders(equatorial_guinea, gabon).

% East Africa
borders(burundi, rwanda).
borders(burundi, tanzania).
borders(djibouti, eritrea).
borders(djibouti, ethiopia).
borders(djibouti, somalia).
borders(eritrea, ethiopia).
borders(ethiopia, kenya).
borders(ethiopia, somalia).
borders(ethiopia, south_sudan).
borders(kenya, somalia).
borders(kenya, south_sudan).
borders(kenya, tanzania).
borders(kenya, uganda).
borders(malawi, mozambique).
borders(malawi, tanzania).
borders(malawi, zambia).
borders(mozambique, eswatini).
borders(mozambique, south_africa).
borders(mozambique, tanzania).
borders(mozambique, zambia).
borders(mozambique, zimbabwe).
borders(rwanda, tanzania).
borders(rwanda, uganda).
borders(south_sudan, uganda).
borders(tanzania, uganda).
borders(tanzania, zambia).
borders(uganda, zambia). % Note: Uganda and Zambia meet at a quadripoint/tripoint area near Lake Tanganyika/DRC/Zambia border region; remove if modeling strict shared land line

% Southern Africa
borders(botswana, namibia).
borders(botswana, south_africa).
borders(botswana, zambia).
borders(botswana, zimbabwe).
borders(eswatini, south_africa).
borders(lesotho, south_africa).
borders(namibia, south_africa).
borders(namibia, zambia).
borders(south_africa, zimbabwe).
borders(zambia, zimbabwe).

% Symmetric adjacency rule
adjacent(X, Y) :- borders(X, Y).
adjacent(X, Y) :- borders(Y, X).

