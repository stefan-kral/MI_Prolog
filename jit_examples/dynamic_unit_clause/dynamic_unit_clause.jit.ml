[@@@warning "-a"]
open MI_Pl
open Jit.Status
(* [97,74,13,28,39,64,16,34,87,88,78,96,100,23,21,26,60,87,43,81,17,3 ... *)
let k1 : plTerm = (`List ((`Int (Z.of_int (97)) : plTerm), [(`Int (Z.of_int (74)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (28)) : plTerm); (`Int (Z.of_int (39)) : plTerm); (`Int (Z.of_int (64)) : plTerm); (`Int (Z.of_int (16)) : plTerm); (`Int (Z.of_int (34)) : plTerm); (`Int (Z.of_int (87)) : plTerm); (`Int (Z.of_int (88)) : plTerm); (`Int (Z.of_int (78)) : plTerm); (`Int (Z.of_int (96)) : plTerm); (`Int (Z.of_int (100)) : plTerm); (`Int (Z.of_int (23)) : plTerm); (`Int (Z.of_int (21)) : plTerm); (`Int (Z.of_int (26)) : plTerm); (`Int (Z.of_int (60)) : plTerm); (`Int (Z.of_int (87)) : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (81)) : plTerm); (`Int (Z.of_int (17)) : plTerm); (`Int (Z.of_int (34)) : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (48)) : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (31)) : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (76)) : plTerm); (`Int (Z.of_int (38)) : plTerm); (`Int (Z.of_int (31)) : plTerm); (`Int (Z.of_int (70)) : plTerm); (`Int (Z.of_int (30)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (86)) : plTerm); (`Int (Z.of_int (50)) : plTerm); (`Int (Z.of_int (38)) : plTerm); (`Int (Z.of_int (77)) : plTerm); (`Int (Z.of_int (31)) : plTerm); (`Int (Z.of_int (57)) : plTerm); (`Int (Z.of_int (48)) : plTerm); (`Int (Z.of_int (80)) : plTerm); (`Int (Z.of_int (9)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (74)) : plTerm); (`Int (Z.of_int (28)) : plTerm); (`Int (Z.of_int (83)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (60)) : plTerm); (`Int (Z.of_int (79)) : plTerm); (`Int (Z.of_int (20)) : plTerm); (`Int (Z.of_int (36)) : plTerm); (`Int (Z.of_int (92)) : plTerm); (`Int (Z.of_int (85)) : plTerm); (`Int (Z.of_int (62)) : plTerm); (`Int (Z.of_int (66)) : plTerm); (`Int (Z.of_int (34)) : plTerm); (`Int (Z.of_int (29)) : plTerm); (`Int (Z.of_int (24)) : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (27)) : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (58)) : plTerm); (`Int (Z.of_int (47)) : plTerm); (`Int (Z.of_int (91)) : plTerm); (`Int (Z.of_int (39)) : plTerm); (`Int (Z.of_int (87)) : plTerm); (`Int (Z.of_int (72)) : plTerm); (`Int (Z.of_int (58)) : plTerm); (`Int (Z.of_int (91)) : plTerm); (`Int (Z.of_int (38)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (17)) : plTerm); (`Int (Z.of_int (92)) : plTerm); (`Int (Z.of_int (94)) : plTerm); (`Int (Z.of_int (34)) : plTerm); (`Int (Z.of_int (69)) : plTerm); (`Int (Z.of_int (84)) : plTerm); (`Int (Z.of_int (76)) : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (41)) : plTerm); (`Int (Z.of_int (57)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (95)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (77)) : plTerm); (`Int (Z.of_int (51)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (82)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (54)) : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (20)) : plTerm); (`Int (Z.of_int (53)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (46)) : plTerm); (`Int (Z.of_int (57)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (61)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (98)) : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (83)) : plTerm); (`Int (Z.of_int (34)) : plTerm); (`Int (Z.of_int (91)) : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (58)) : plTerm); (`Int (Z.of_int (69)) : plTerm); (`Int (Z.of_int (74)) : plTerm); (`Int (Z.of_int (53)) : plTerm); (`Int (Z.of_int (72)) : plTerm); (`Int (Z.of_int (23)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (64)) : plTerm); (`Int (Z.of_int (63)) : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (9)) : plTerm); (`Int (Z.of_int (77)) : plTerm); (`Int (Z.of_int (98)) : plTerm); (`Int (Z.of_int (67)) : plTerm); (`Int (Z.of_int (70)) : plTerm); (`Int (Z.of_int (94)) : plTerm); (`Int (Z.of_int (71)) : plTerm); (`Int (Z.of_int (45)) : plTerm); (`Int (Z.of_int (87)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (79)) : plTerm); (`Int (Z.of_int (95)) : plTerm); (`Int (Z.of_int (23)) : plTerm); (`Int (Z.of_int (30)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (17)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (45)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (70)) : plTerm); (`Int (Z.of_int (77)) : plTerm); (`Int (Z.of_int (41)) : plTerm); (`Int (Z.of_int (25)) : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (28)) : plTerm); (`Int (Z.of_int (70)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (100)) : plTerm); (`Int (Z.of_int (79)) : plTerm); (`Int (Z.of_int (55)) : plTerm); (`Int (Z.of_int (44)) : plTerm); (`Int (Z.of_int (45)) : plTerm); (`Int (Z.of_int (73)) : plTerm); (`Int (Z.of_int (84)) : plTerm); (`Int (Z.of_int (88)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (94)) : plTerm); (`Int (Z.of_int (28)) : plTerm); (`Int (Z.of_int (58)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (36)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (49)) : plTerm); (`Int (Z.of_int (38)) : plTerm); (`Int (Z.of_int (65)) : plTerm); (`Int (Z.of_int (29)) : plTerm); (`Int (Z.of_int (49)) : plTerm); (`Int (Z.of_int (65)) : plTerm); (`Int (Z.of_int (96)) : plTerm); (`Int (Z.of_int (24)) : plTerm); (`Int (Z.of_int (97)) : plTerm); (`Int (Z.of_int (30)) : plTerm); (`Int (Z.of_int (82)) : plTerm); (`Int (Z.of_int (64)) : plTerm); (`Int (Z.of_int (81)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (79)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (57)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (97)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (83)) : plTerm); (`Int (Z.of_int (26)) : plTerm); (`Int (Z.of_int (84)) : plTerm); (`Int (Z.of_int (85)) : plTerm); (`Int (Z.of_int (48)) : plTerm); (`Int (Z.of_int (50)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (58)) : plTerm); (`Int (Z.of_int (54)) : plTerm); (`Int (Z.of_int (31)) : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (69)) : plTerm); (`Int (Z.of_int (49)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (54)) : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (39)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (68)) : plTerm); (`Int (Z.of_int (38)) : plTerm); (`Int (Z.of_int (94)) : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (26)) : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (99)) : plTerm); (`Int (Z.of_int (99)) : plTerm); (`Int (Z.of_int (66)) : plTerm); (`Int (Z.of_int (92)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (92)) : plTerm); (`Int (Z.of_int (37)) : plTerm); (`Int (Z.of_int (93)) : plTerm); (`Int (Z.of_int (100)) : plTerm); (`Int (Z.of_int (82)) : plTerm); (`Int (Z.of_int (65)) : plTerm); (`Int (Z.of_int (52)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (68)) : plTerm); (`Int (Z.of_int (63)) : plTerm); (`Int (Z.of_int (59)) : plTerm); (`Int (Z.of_int (73)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (81)) : plTerm); (`Int (Z.of_int (79)) : plTerm); (`Int (Z.of_int (38)) : plTerm); (`Int (Z.of_int (9)) : plTerm); (`Int (Z.of_int (18)) : plTerm); (`Int (Z.of_int (48)) : plTerm); (`Int (Z.of_int (26)) : plTerm); (`Int (Z.of_int (64)) : plTerm); (`Int (Z.of_int (41)) : plTerm); (`Int (Z.of_int (34)) : plTerm); (`Int (Z.of_int (78)) : plTerm); (`Int (Z.of_int (93)) : plTerm); (`Int (Z.of_int (30)) : plTerm); (`Int (Z.of_int (96)) : plTerm); (`Int (Z.of_int (70)) : plTerm); (`Int (Z.of_int (60)) : plTerm); (`Int (Z.of_int (36)) : plTerm); (`Int (Z.of_int (83)) : plTerm); (`Int (Z.of_int (88)) : plTerm); (`Int (Z.of_int (98)) : plTerm); (`Int (Z.of_int (95)) : plTerm); (`Int (Z.of_int (68)) : plTerm); (`Int (Z.of_int (88)) : plTerm); (`Int (Z.of_int (66)) : plTerm); (`Int (Z.of_int (87)) : plTerm); (`Int (Z.of_int (84)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (96)) : plTerm); (`Int (Z.of_int (88)) : plTerm); (`Int (Z.of_int (49)) : plTerm); (`Int (Z.of_int (22)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (93)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (39)) : plTerm); (`Int (Z.of_int (46)) : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (40)) : plTerm); (`Int (Z.of_int (94)) : plTerm); (`Int (Z.of_int (28)) : plTerm); (`Int (Z.of_int (64)) : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (58)) : plTerm); (`Int (Z.of_int (44)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (99)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (60)) : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (59)) : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (83)) : plTerm); (`Int (Z.of_int (17)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (58)) : plTerm); (`Int (Z.of_int (85)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (40)) : plTerm); (`Int (Z.of_int (87)) : plTerm); (`Int (Z.of_int (16)) : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (62)) : plTerm); (`Int (Z.of_int (62)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (64)) : plTerm); (`Int (Z.of_int (97)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (49)) : plTerm); (`Int (Z.of_int (25)) : plTerm); (`Int (Z.of_int (50)) : plTerm); (`Int (Z.of_int (59)) : plTerm); (`Int (Z.of_int (77)) : plTerm); (`Int (Z.of_int (84)) : plTerm); (`Int (Z.of_int (24)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (87)) : plTerm); (`Int (Z.of_int (50)) : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (65)) : plTerm); (`Int (Z.of_int (22)) : plTerm); (`Int (Z.of_int (73)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (78)) : plTerm); (`Int (Z.of_int (69)) : plTerm); (`Int (Z.of_int (78)) : plTerm); (`Int (Z.of_int (62)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (82)) : plTerm); (`Int (Z.of_int (72)) : plTerm); (`Int (Z.of_int (69)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (66)) : plTerm); (`Int (Z.of_int (22)) : plTerm); (`Int (Z.of_int (96)) : plTerm); (`Int (Z.of_int (100)) : plTerm); (`Int (Z.of_int (18)) : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (27)) : plTerm); (`Int (Z.of_int (52)) : plTerm); (`Int (Z.of_int (17)) : plTerm); (`Int (Z.of_int (55)) : plTerm); (`Int (Z.of_int (55)) : plTerm); (`Int (Z.of_int (36)) : plTerm); (`Int (Z.of_int (45)) : plTerm); (`Int (Z.of_int (91)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (93)) : plTerm); (`Int (Z.of_int (47)) : plTerm); (`Int (Z.of_int (47)) : plTerm); (`Int (Z.of_int (96)) : plTerm); (`Int (Z.of_int (95)) : plTerm); (`Int (Z.of_int (71)) : plTerm); (`Int (Z.of_int (22)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (37)) : plTerm); (`Int (Z.of_int (27)) : plTerm); (`Int (Z.of_int (60)) : plTerm); (`Int (Z.of_int (55)) : plTerm); (`Int (Z.of_int (81)) : plTerm); (`Int (Z.of_int (57)) : plTerm); (`Int (Z.of_int (29)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (78)) : plTerm); (`Int (Z.of_int (69)) : plTerm); (`Int (Z.of_int (53)) : plTerm); (`Int (Z.of_int (60)) : plTerm); (`Int (Z.of_int (72)) : plTerm); (`Int (Z.of_int (83)) : plTerm); (`Int (Z.of_int (59)) : plTerm); (`Int (Z.of_int (22)) : plTerm); (`Int (Z.of_int (18)) : plTerm); (`Int (Z.of_int (55)) : plTerm); (`Int (Z.of_int (39)) : plTerm); (`Int (Z.of_int (71)) : plTerm); (`Int (Z.of_int (55)) : plTerm); (`Int (Z.of_int (70)) : plTerm); (`Int (Z.of_int (6)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (60)) : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (45)) : plTerm); (`Int (Z.of_int (62)) : plTerm); (`Int (Z.of_int (94)) : plTerm); (`Int (Z.of_int (84)) : plTerm); (`Int (Z.of_int (61)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (18)) : plTerm); (`Int (Z.of_int (80)) : plTerm); (`Int (Z.of_int (68)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (36)) : plTerm); (`Int (Z.of_int (46)) : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (84)) : plTerm); (`Int (Z.of_int (80)) : plTerm); (`Int (Z.of_int (25)) : plTerm); (`Int (Z.of_int (37)) : plTerm); (`Int (Z.of_int (18)) : plTerm); (`Int (Z.of_int (79)) : plTerm); (`Int (Z.of_int (31)) : plTerm); (`Int (Z.of_int (82)) : plTerm); (`Int (Z.of_int (28)) : plTerm); (`Int (Z.of_int (17)) : plTerm); (`Int (Z.of_int (53)) : plTerm); (`Int (Z.of_int (82)) : plTerm); (`Int (Z.of_int (60)) : plTerm); (`Int (Z.of_int (76)) : plTerm); (`Int (Z.of_int (50)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (74)) : plTerm); (`Int (Z.of_int (75)) : plTerm); (`Int (Z.of_int (71)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (71)) : plTerm); (`Int (Z.of_int (41)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (40)) : plTerm); (`Int (Z.of_int (34)) : plTerm); (`Int (Z.of_int (40)) : plTerm); (`Int (Z.of_int (84)) : plTerm); (`Int (Z.of_int (20)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (60)) : plTerm); (`Int (Z.of_int (81)) : plTerm); (`Int (Z.of_int (31)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (79)) : plTerm); (`Int (Z.of_int (22)) : plTerm); (`Int (Z.of_int (54)) : plTerm); (`Int (Z.of_int (72)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (64)) : plTerm); (`Int (Z.of_int (28)) : plTerm); (`Int (Z.of_int (6)) : plTerm); (`Int (Z.of_int (20)) : plTerm); (`Int (Z.of_int (98)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (44)) : plTerm); (`Int (Z.of_int (69)) : plTerm); (`Int (Z.of_int (59)) : plTerm); (`Int (Z.of_int (73)) : plTerm); (`Int (Z.of_int (92)) : plTerm); (`Int (Z.of_int (84)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (31)) : plTerm); (`Int (Z.of_int (86)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (98)) : plTerm); (`Int (Z.of_int (40)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (29)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (80)) : plTerm); (`Int (Z.of_int (88)) : plTerm); (`Int (Z.of_int (31)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (93)) : plTerm); (`Int (Z.of_int (46)) : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (40)) : plTerm); (`Int (Z.of_int (48)) : plTerm); (`Int (Z.of_int (94)) : plTerm); (`Int (Z.of_int (59)) : plTerm); (`Int (Z.of_int (59)) : plTerm); (`Int (Z.of_int (38)) : plTerm); (`Int (Z.of_int (72)) : plTerm); (`Int (Z.of_int (49)) : plTerm); (`Int (Z.of_int (73)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (99)) : plTerm); (`Int (Z.of_int (51)) : plTerm); (`Int (Z.of_int (84)) : plTerm); (`Int (Z.of_int (50)) : plTerm); (`Int (Z.of_int (89)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (20)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (21)) : plTerm); (`Int (Z.of_int (52)) : plTerm); (`Int (Z.of_int (59)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (82)) : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (46)) : plTerm); (`Int (Z.of_int (100)) : plTerm); (`Int (Z.of_int (64)) : plTerm); (`Int (Z.of_int (23)) : plTerm); (`Int (Z.of_int (75)) : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (45)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (77)) : plTerm); (`Int (Z.of_int (49)) : plTerm); (`Int (Z.of_int (89)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (36)) : plTerm); (`Int (Z.of_int (57)) : plTerm); (`Int (Z.of_int (84)) : plTerm); (`Int (Z.of_int (89)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (6)) : plTerm); (`Int (Z.of_int (6)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (27)) : plTerm); (`Int (Z.of_int (75)) : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (31)) : plTerm); (`Int (Z.of_int (87)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (61)) : plTerm); (`Int (Z.of_int (78)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (36)) : plTerm); (`Int (Z.of_int (70)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (31)) : plTerm); (`Int (Z.of_int (100)) : plTerm); (`Int (Z.of_int (71)) : plTerm); (`Int (Z.of_int (67)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (77)) : plTerm); (`Int (Z.of_int (77)) : plTerm); (`Int (Z.of_int (85)) : plTerm); (`Int (Z.of_int (41)) : plTerm); (`Int (Z.of_int (94)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (81)) : plTerm); (`Int (Z.of_int (89)) : plTerm); (`Int (Z.of_int (28)) : plTerm); (`Int (Z.of_int (72)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (6)) : plTerm); (`Int (Z.of_int (82)) : plTerm); (`Int (Z.of_int (98)) : plTerm); (`Int (Z.of_int (95)) : plTerm); (`Int (Z.of_int (98)) : plTerm); (`Int (Z.of_int (61)) : plTerm); (`Int (Z.of_int (90)) : plTerm); (`Int (Z.of_int (38)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (27)) : plTerm); (`Int (Z.of_int (72)) : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (21)) : plTerm); (`Int (Z.of_int (66)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (83)) : plTerm); (`Int (Z.of_int (88)) : plTerm); (`Int (Z.of_int (30)) : plTerm); (`Int (Z.of_int (46)) : plTerm); (`Int (Z.of_int (98)) : plTerm); (`Int (Z.of_int (66)) : plTerm); (`Int (Z.of_int (40)) : plTerm); (`Int (Z.of_int (39)) : plTerm); (`Int (Z.of_int (64)) : plTerm); (`Int (Z.of_int (52)) : plTerm); (`Int (Z.of_int (22)) : plTerm); (`Int (Z.of_int (95)) : plTerm); (`Int (Z.of_int (96)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (44)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (48)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (9)) : plTerm); (`Int (Z.of_int (94)) : plTerm); (`Int (Z.of_int (22)) : plTerm); (`Int (Z.of_int (70)) : plTerm); (`Int (Z.of_int (91)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (36)) : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (84)) : plTerm); (`Int (Z.of_int (16)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (62)) : plTerm); (`Int (Z.of_int (68)) : plTerm); (`Int (Z.of_int (92)) : plTerm); (`Int (Z.of_int (100)) : plTerm); (`Int (Z.of_int (94)) : plTerm); (`Int (Z.of_int (52)) : plTerm); (`Int (Z.of_int (24)) : plTerm); (`Int (Z.of_int (38)) : plTerm); (`Int (Z.of_int (61)) : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (53)) : plTerm); (`Int (Z.of_int (92)) : plTerm); (`Int (Z.of_int (88)) : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (85)) : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (20)) : plTerm); (`Int (Z.of_int (16)) : plTerm); (`Int (Z.of_int (97)) : plTerm); (`Int (Z.of_int (65)) : plTerm); (`Int (Z.of_int (84)) : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (50)) : plTerm); (`Int (Z.of_int (28)) : plTerm); (`Int (Z.of_int (47)) : plTerm); (`Int (Z.of_int (86)) : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (45)) : plTerm); (`Int (Z.of_int (64)) : plTerm); (`Int (Z.of_int (97)) : plTerm); (`Int (Z.of_int (49)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (20)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (61)) : plTerm); (`Int (Z.of_int (44)) : plTerm); (`Int (Z.of_int (71)) : plTerm); (`Int (Z.of_int (73)) : plTerm); (`Int (Z.of_int (47)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (58)) : plTerm); (`Int (Z.of_int (76)) : plTerm); (`Int (Z.of_int (91)) : plTerm); (`Int (Z.of_int (78)) : plTerm); (`Int (Z.of_int (86)) : plTerm); (`Int (Z.of_int (55)) : plTerm); (`Int (Z.of_int (21)) : plTerm); (`Int (Z.of_int (64)) : plTerm); (`Int (Z.of_int (78)) : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (84)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (36)) : plTerm); (`Int (Z.of_int (53)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (58)) : plTerm); (`Int (Z.of_int (50)) : plTerm); (`Int (Z.of_int (22)) : plTerm); (`Int (Z.of_int (89)) : plTerm); (`Int (Z.of_int (72)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (25)) : plTerm); (`Int (Z.of_int (90)) : plTerm); (`Int (Z.of_int (93)) : plTerm); (`Int (Z.of_int (93)) : plTerm); (`Int (Z.of_int (66)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (69)) : plTerm); (`Int (Z.of_int (62)) : plTerm); (`Int (Z.of_int (50)) : plTerm); (`Int (Z.of_int (53)) : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (18)) : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (9)) : plTerm); (`Int (Z.of_int (17)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (92)) : plTerm); (`Int (Z.of_int (81)) : plTerm); (`Int (Z.of_int (91)) : plTerm); (`Int (Z.of_int (28)) : plTerm); (`Int (Z.of_int (25)) : plTerm); (`Int (Z.of_int (55)) : plTerm); (`Int (Z.of_int (37)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (92)) : plTerm); (`Int (Z.of_int (55)) : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (68)) : plTerm); (`Int (Z.of_int (30)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (95)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (70)) : plTerm); (`Int (Z.of_int (80)) : plTerm); (`Int (Z.of_int (78)) : plTerm); (`Int (Z.of_int (81)) : plTerm); (`Int (Z.of_int (50)) : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (6)) : plTerm); (`Int (Z.of_int (92)) : plTerm); (`Int (Z.of_int (60)) : plTerm); (`Int (Z.of_int (62)) : plTerm); (`Int (Z.of_int (85)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (91)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (49)) : plTerm); (`Int (Z.of_int (99)) : plTerm); (`Int (Z.of_int (45)) : plTerm); (`Int (Z.of_int (80)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (91)) : plTerm); (`Int (Z.of_int (59)) : plTerm); (`Int (Z.of_int (70)) : plTerm); (`Int (Z.of_int (44)) : plTerm); (`Int (Z.of_int (76)) : plTerm); (`Int (Z.of_int (48)) : plTerm); (`Int (Z.of_int (92)) : plTerm); (`Int (Z.of_int (98)) : plTerm); (`Int (Z.of_int (60)) : plTerm); (`Int (Z.of_int (87)) : plTerm); (`Int (Z.of_int (87)) : plTerm); (`Int (Z.of_int (81)) : plTerm); (`Int (Z.of_int (75)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (9)) : plTerm); (`Int (Z.of_int (46)) : plTerm); (`Int (Z.of_int (83)) : plTerm); (`Int (Z.of_int (53)) : plTerm); (`Int (Z.of_int (90)) : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (93)) : plTerm); (`Int (Z.of_int (68)) : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (68)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (88)) : plTerm); (`Int (Z.of_int (25)) : plTerm); (`Int (Z.of_int (47)) : plTerm); (`Int (Z.of_int (52)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (47)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (59)) : plTerm); (`Int (Z.of_int (47)) : plTerm); (`Int (Z.of_int (53)) : plTerm); (`Int (Z.of_int (36)) : plTerm); (`Int (Z.of_int (40)) : plTerm); (`Int (Z.of_int (81)) : plTerm); (`Int (Z.of_int (38)) : plTerm); (`Int (Z.of_int (25)) : plTerm); (`Int (Z.of_int (50)) : plTerm); (`Int (Z.of_int (44)) : plTerm); (`Int (Z.of_int (27)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (71)) : plTerm); (`Int (Z.of_int (65)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (21)) : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (51)) : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (95)) : plTerm); (`Int (Z.of_int (53)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (16)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (61)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (99)) : plTerm); (`Int (Z.of_int (40)) : plTerm); (`Int (Z.of_int (29)) : plTerm); (`Int (Z.of_int (87)) : plTerm); (`Int (Z.of_int (41)) : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (63)) : plTerm); (`Int (Z.of_int (67)) : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (87)) : plTerm); (`Int (Z.of_int (50)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (84)) : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (94)) : plTerm); (`Int (Z.of_int (64)) : plTerm); (`Int (Z.of_int (82)) : plTerm); (`Int (Z.of_int (66)) : plTerm); (`Int (Z.of_int (66)) : plTerm); (`Int (Z.of_int (27)) : plTerm); (`Int (Z.of_int (51)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (62)) : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (80)) : plTerm); (`Int (Z.of_int (36)) : plTerm); (`Int (Z.of_int (98)) : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (46)) : plTerm); (`Int (Z.of_int (98)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (48)) : plTerm); (`Int (Z.of_int (89)) : plTerm); (`Int (Z.of_int (64)) : plTerm); (`Int (Z.of_int (9)) : plTerm); (`Int (Z.of_int (72)) : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (90)) : plTerm); (`Int (Z.of_int (83)) : plTerm); (`Int (Z.of_int (80)) : plTerm); (`Int (Z.of_int (84)) : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (87)) : plTerm); (`Int (Z.of_int (97)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (41)) : plTerm); (`Int (Z.of_int (64)) : plTerm); (`Int (Z.of_int (34)) : plTerm); (`Int (Z.of_int (20)) : plTerm); (`Int (Z.of_int (95)) : plTerm); (`Int (Z.of_int (87)) : plTerm); (`Int (Z.of_int (44)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (78)) : plTerm); (`Int (Z.of_int (77)) : plTerm); (`Int (Z.of_int (94)) : plTerm); (`Int (Z.of_int (68)) : plTerm); (`Int (Z.of_int (77)) : plTerm); (`Int (Z.of_int (17)) : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (58)) : plTerm); (`Int (Z.of_int (29)) : plTerm); (`Int (Z.of_int (88)) : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (17)) : plTerm); (`Int (Z.of_int (72)) : plTerm); (`Int (Z.of_int (67)) : plTerm); (`Int (Z.of_int (88)) : plTerm); (`Int (Z.of_int (88)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (94)) : plTerm); (`Int (Z.of_int (36)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (38)) : plTerm); (`Int (Z.of_int (46)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (26)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (46)) : plTerm); (`Int (Z.of_int (73)) : plTerm); (`Int (Z.of_int (70)) : plTerm); (`Int (Z.of_int (83)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (93)) : plTerm); (`Int (Z.of_int (26)) : plTerm); (`Int (Z.of_int (98)) : plTerm); (`Int (Z.of_int (86)) : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (52)) : plTerm); (`Int (Z.of_int (9)) : plTerm); (`Int (Z.of_int (55)) : plTerm); (`Int (Z.of_int (81)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (24)) : plTerm); (`Int (Z.of_int (21)) : plTerm); (`Int (Z.of_int (91)) : plTerm); (`Int (Z.of_int (27)) : plTerm); (`Int (Z.of_int (82)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (73)) : plTerm); (`Int (Z.of_int (52)) : plTerm); (`Int (Z.of_int (74)) : plTerm); (`Int (Z.of_int (100)) : plTerm); (`Int (Z.of_int (68)) : plTerm); (`Int (Z.of_int (22)) : plTerm); (`Int (Z.of_int (87)) : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (100)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (25)) : plTerm); (`Int (Z.of_int (67)) : plTerm); (`Int (Z.of_int (76)) : plTerm); (`Int (Z.of_int (81)) : plTerm); (`Int (Z.of_int (17)) : plTerm); (`Int (Z.of_int (68)) : plTerm); (`Int (Z.of_int (90)) : plTerm); (`Int (Z.of_int (98)) : plTerm); (`Int (Z.of_int (68)) : plTerm); (`Int (Z.of_int (53)) : plTerm); (`Int (Z.of_int (30)) : plTerm); (`Int (Z.of_int (64)) : plTerm); (`Int (Z.of_int (39)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (61)) : plTerm); (`Int (Z.of_int (40)) : plTerm); (`Int (Z.of_int (94)) : plTerm); (`Int (Z.of_int (75)) : plTerm); (`Int (Z.of_int (87)) : plTerm); (`Int (Z.of_int (24)) : plTerm); (`Int (Z.of_int (36)) : plTerm); (`Int (Z.of_int (24)) : plTerm); (`Int (Z.of_int (61)) : plTerm); (`Int (Z.of_int (45)) : plTerm); (`Int (Z.of_int (57)) : plTerm); (`Int (Z.of_int (21)) : plTerm); (`Int (Z.of_int (75)) : plTerm); (`Int (Z.of_int (16)) : plTerm); (`Int (Z.of_int (80)) : plTerm); (`Int (Z.of_int (69)) : plTerm); (`Int (Z.of_int (83)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (25)) : plTerm); (`Int (Z.of_int (50)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (72)) : plTerm); (`Int (Z.of_int (89)) : plTerm); (`Int (Z.of_int (30)) : plTerm); (`Int (Z.of_int (85)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (73)) : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (22)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (79)) : plTerm); (`Int (Z.of_int (75)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (84)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (98)) : plTerm); (`Int (Z.of_int (60)) : plTerm); (`Int (Z.of_int (9)) : plTerm); (`Int (Z.of_int (57)) : plTerm); (`Int (Z.of_int (100)) : plTerm); (`Int (Z.of_int (72)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (88)) : plTerm); (`Int (Z.of_int (88)) : plTerm); (`Int (Z.of_int (85)) : plTerm); (`Int (Z.of_int (41)) : plTerm); (`Int (Z.of_int (63)) : plTerm); (`Int (Z.of_int (96)) : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (65)) : plTerm); (`Int (Z.of_int (46)) : plTerm); (`Int (Z.of_int (76)) : plTerm); (`Int (Z.of_int (76)) : plTerm); (`Int (Z.of_int (72)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (69)) : plTerm); (`Int (Z.of_int (66)) : plTerm); (`Int (Z.of_int (85)) : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (60)) : plTerm); (`Int (Z.of_int (62)) : plTerm); (`Int (Z.of_int (68)) : plTerm); (`Int (Z.of_int (100)) : plTerm); (`Int (Z.of_int (83)) : plTerm); (`Int (Z.of_int (57)) : plTerm); (`Int (Z.of_int (96)) : plTerm); (`Int (Z.of_int (31)) : plTerm); (`Int (Z.of_int (94)) : plTerm); (`Int (Z.of_int (73)) : plTerm); (`Int (Z.of_int (51)) : plTerm); (`Int (Z.of_int (37)) : plTerm); (`Int (Z.of_int (61)) : plTerm); (`Int (Z.of_int (53)) : plTerm); (`Int (Z.of_int (76)) : plTerm); (`Int (Z.of_int (73)) : plTerm); (`Int (Z.of_int (53)) : plTerm); (`Int (Z.of_int (18)) : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (36)) : plTerm); (`Int (Z.of_int (52)) : plTerm); (`Int (Z.of_int (22)) : plTerm); (`Int (Z.of_int (78)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (92)) : plTerm); (`Int (Z.of_int (26)) : plTerm); (`Int (Z.of_int (64)) : plTerm); (`Int (Z.of_int (89)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (85)) : plTerm); (`Int (Z.of_int (57)) : plTerm); (`Int (Z.of_int (14)) : plTerm); (`Int (Z.of_int (46)) : plTerm); (`Int (Z.of_int (23)) : plTerm); (`Int (Z.of_int (21)) : plTerm)]) : plTerm)
let m2 = Jit.module_ "user"
(* [14,89,37,43,33,41,95,98,32,36,86,72,97,18,29,23,40,39,61,80,26,99 ... *)
let k4 : plTerm = (`List ((`Int (Z.of_int (14)) : plTerm), [(`Int (Z.of_int (89)) : plTerm); (`Int (Z.of_int (37)) : plTerm); (`Int (Z.of_int (43)) : plTerm); (`Int (Z.of_int (33)) : plTerm); (`Int (Z.of_int (41)) : plTerm); (`Int (Z.of_int (95)) : plTerm); (`Int (Z.of_int (98)) : plTerm); (`Int (Z.of_int (32)) : plTerm); (`Int (Z.of_int (36)) : plTerm); (`Int (Z.of_int (86)) : plTerm); (`Int (Z.of_int (72)) : plTerm); (`Int (Z.of_int (97)) : plTerm); (`Int (Z.of_int (18)) : plTerm); (`Int (Z.of_int (29)) : plTerm); (`Int (Z.of_int (23)) : plTerm); (`Int (Z.of_int (40)) : plTerm); (`Int (Z.of_int (39)) : plTerm); (`Int (Z.of_int (61)) : plTerm); (`Int (Z.of_int (80)) : plTerm); (`Int (Z.of_int (26)) : plTerm); (`Int (Z.of_int (99)) : plTerm); (`Int (Z.of_int (15)) : plTerm); (`Int (Z.of_int (51)) : plTerm); (`Int (Z.of_int (45)) : plTerm); (`Int (Z.of_int (1)) : plTerm); (`Int (Z.of_int (17)) : plTerm); (`Int (Z.of_int (52)) : plTerm); (`Int (Z.of_int (46)) : plTerm); (`Int (Z.of_int (57)) : plTerm); (`Int (Z.of_int (70)) : plTerm); (`Int (Z.of_int (81)) : plTerm); (`Int (Z.of_int (34)) : plTerm); (`Int (Z.of_int (35)) : plTerm); (`Int (Z.of_int (87)) : plTerm); (`Int (Z.of_int (92)) : plTerm); (`Int (Z.of_int (49)) : plTerm); (`Int (Z.of_int (21)) : plTerm); (`Int (Z.of_int (96)) : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (56)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (100)) : plTerm); (`Int (Z.of_int (9)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (63)) : plTerm); (`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (50)) : plTerm); (`Int (Z.of_int (67)) : plTerm); (`Int (Z.of_int (42)) : plTerm); (`Int (Z.of_int (75)) : plTerm); (`Int (Z.of_int (90)) : plTerm); (`Int (Z.of_int (38)) : plTerm); (`Int (Z.of_int (22)) : plTerm); (`Int (Z.of_int (79)) : plTerm); (`Int (Z.of_int (24)) : plTerm); (`Int (Z.of_int (73)) : plTerm); (`Int (Z.of_int (48)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (82)) : plTerm); (`Int (Z.of_int (88)) : plTerm); (`Int (Z.of_int (6)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (20)) : plTerm); (`Int (Z.of_int (93)) : plTerm); (`Int (Z.of_int (62)) : plTerm); (`Int (Z.of_int (13)) : plTerm); (`Int (Z.of_int (60)) : plTerm); (`Int (Z.of_int (69)) : plTerm); (`Int (Z.of_int (64)) : plTerm); (`Int (Z.of_int (31)) : plTerm); (`Int (Z.of_int (47)) : plTerm); (`Int (Z.of_int (83)) : plTerm); (`Int (Z.of_int (27)) : plTerm); (`Int (Z.of_int (84)) : plTerm); (`Int (Z.of_int (58)) : plTerm); (`Int (Z.of_int (19)) : plTerm); (`Int (Z.of_int (77)) : plTerm); (`Int (Z.of_int (71)) : plTerm); (`Int (Z.of_int (30)) : plTerm); (`Int (Z.of_int (85)) : plTerm); (`Int (Z.of_int (66)) : plTerm); (`Int (Z.of_int (44)) : plTerm); (`Int (Z.of_int (65)) : plTerm); (`Int (Z.of_int (25)) : plTerm); (`Int (Z.of_int (76)) : plTerm); (`Int (Z.of_int (12)) : plTerm); (`Int (Z.of_int (94)) : plTerm); (`Int (Z.of_int (28)) : plTerm); (`Int (Z.of_int (54)) : plTerm); (`Int (Z.of_int (53)) : plTerm); (`Int (Z.of_int (68)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (91)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (55)) : plTerm); (`Int (Z.of_int (16)) : plTerm); (`Int (Z.of_int (78)) : plTerm); (`Int (Z.of_int (59)) : plTerm); (`Int (Z.of_int (74)) : plTerm)]) : plTerm)
let o7 = Jit.op2 "mod"
let o8 = Jit.op2 "+"
let r10 = Jit.find_ref "user" "dynamic_clause" 3



(* ==========================================================================
   user:init_dynamic_clause1/1

   %% clause 0:  init_dynamic_clause1([]).
   %% clause 1:  init_dynamic_clause1([V1|V0]):-V2 is(V1+42)mod 31,assertz(dynamic_clause(V1,'Foo',V2)),init_dynamic_clause1(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 ctx cc (plPushAlt (fun alt -> p2_c1_slow a0 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p2_c1_k a0 ah at ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p2_c0_k a0 ctx cc alt)
  | #is_var -> p2_c0 a0 ctx cc (plPushAlt (fun alt -> p2_c1 a0 ctx cc alt) alt)
  | `Nil _ -> p2_c0_k a0 ctx cc alt
  | `Cons (ah, at) -> p2_c1_k a0 ah at ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p2_c1_k a0 ah at ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p2_c1_k a0 ah at ctx cc alt)
  | _ -> plFail alt

(* clause 0:  init_dynamic_clause1([]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c0_slow a0 ctx cc alt in
  (* arg 1: [] *)
  (match pl_deref a0 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain v plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p2_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_nil_b a0 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  init_dynamic_clause1([V1|V0]):-V2 is(V1+42)mod 31,assertz(dynamic_clause(V1,'Foo',V2)),init_dynamic_clause1(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c1_slow a0 ctx cc alt in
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
  p2_c1_body v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p2_c1_k a0 ah at (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  p2_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (Jit.cons v1 v0) alt
  then flush_wakeups (fun alt -> p2_c1_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p2_c1_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: V2 is(V1+42)mod 31 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v2 = (match (Jit.z_floormod (Jit.z_add (Jit.int_of v1) (Z.of_int (42))) (Z.of_int (31))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (42)) : is_number) in o8 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (31)) : is_number) in o7 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk6 = (fun alt ->
      (* jit: init_dynamic_clause1(V0) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: assertz(dynamic_clause(V1,'Foo',V2)) => positional_det(plDx__assertz_1) *)
      (plDx__assertz_1 (((pl_callable "dynamic_clause" [| v1; (`Atom "Foo" : plTerm); v2 |]) :> plTerm)) (ctx_in m2 ctx) alt; (match !pending_wakeups with [] -> kk6 alt | _ -> flush_wakeups kk6 alt)))) alt)


(* ==========================================================================
   user:init_dynamic_clause/1

   %% clause 0:  init_dynamic_clause(V0):-V1=[14,89,37,43,33,41,95,98,32,36,86,72,97,18,29,23,40,39,61,80,26,99,15,51,45,1,17,52,46,57,70,81,34,35,87,92,49,21,96,8,56,3,100,9,4,63,11,50,67,42,75,90,38,22,79,24,73,48,10,82,88,6,5,20,93,62,13,60,69,64,31,47,83,27,84,58,19,77,71,30,85,66,44,65,25,76,12,94,28,54,53,68,2,91,7,55,16,78,59,74],retractall(dynamic_clause(V2,V3,V4)),init_dynamic_clause1(V1),V0=[97,74,13 ...
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p0_c0 a0 ctx cc alt

(* clause 0:  init_dynamic_clause(V0):-V1=[14,89,37,43,33,41,95,98,32,36,86,72,97,18,29,23,40,39,61,80,26,99,15,51,45,1,17,52,46,57,70,81,34,35,87,92,49,21,96,8,56,3,100,9,4,63,11,50,67,42,75,90,38,22,79,24,73,48,10,82,88,6,5,20,93,62,13,60,69,64,31,47,83,27,84,58,19,77,71,30,85,66,44,65,25,76,12,94,28,54,53,68,2,91,7,55,16,78,59,74],retractall(dynamic_clause(V2,V3,V4)),init_dynamic_clause1(V1),V0=[97,74,13 ... *)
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
  let id = Jit.fresh_ids 4 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v1 = plFreeVarWithID (id + 3) in 
  (let kk5 = (fun alt ->
      (let kk3 = (fun alt ->
      (* jit: init_dynamic_clause1(V1) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V0=[97,74,13,28,39,64,16,34,87,88,78,96,100,23,21,26,60, ... => inline_unify *)
      (if pl_unify v0 k1 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: retractall(dynamic_clause(V2,V3,V4)) => positional_det(plDx__retractall_1) *)
      (plDx__retractall_1 (((pl_callable "dynamic_clause" [| v2; v3; v4 |]) :> plTerm)) (ctx_in m2 ctx) alt; (match !pending_wakeups with [] -> kk3 alt | _ -> flush_wakeups kk3 alt)))) in (* jit: V1=[14,89,37,43,33,41,95,98,32,36,86,72,97,18,29,23,40,3 ... => inline_unify *)
      (if pl_unify v1 k4 ctx alt then (match !pending_wakeups with [] -> kk5 alt | _ -> flush_wakeups kk5 alt) else plFail alt))


(* ==========================================================================
   user:dynamic_unit_clause/2

   %% clause 0:  dynamic_unit_clause([],[]).
   %% clause 1:  dynamic_unit_clause([V3|V2],[V1|V0]):-dynamic_clause(V3,'Foo',V1),dynamic_unit_clause(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in  let ah = v3 and at = v2 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p4_c1_k a0 ah at a1 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p4_c0_k a0 a1 ctx cc alt)
  | #is_var -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p4_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p4_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p4_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p4_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  dynamic_unit_clause([],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok9 () =
  (* arg 2: [] *)
  (match pl_deref a1 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain v plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok9 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok9 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p4_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p4_c0_slow a0 a1 ctx cc alt in
  (* arg 2: [] *)
  (match pl_deref a1 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain v plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_nil_b a0 alt
     && Jit.unify_nil_b a1 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  dynamic_unit_clause([V3|V2],[V1|V0]):-dynamic_clause(V3,'Foo',V1),dynamic_unit_clause(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c1_slow a0 a1 ctx cc alt in
  (* arg 1: [V3|V2] *)
  let st, v3, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p4_c1_body v3 v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V3|V2] *)
and p4_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p4_c1_slow a0 a1 ctx cc alt in
  (* arg 1, head: V3 *)
  let v3 = ah in
  (* arg 1, tail: V2 *)
  let v2 = at in
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p4_c1_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 (Jit.cons v3 v2) alt
     && Jit.unify_b a1 (Jit.cons v1 v0) alt
  then flush_wakeups (fun alt -> p4_c1_body v3 v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p4_c1_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: dynamic_clause(V3,'Foo',V1) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r10 [| v3; (`Atom "Foo" : plTerm); v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: dynamic_unit_clause(V2,V0) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-dynamic_unit_clause(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p1_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-dynamic_unit_clause(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p1_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p1_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: dynamic_unit_clause(V1,V0) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0):-init_dynamic_clause(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p3_c0 a0 ctx cc alt

(* clause 0:  data(V0):-init_dynamic_clause(V0). *)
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
  (* jit: init_dynamic_clause(V0) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let () = Jit.register "a0267b1ac276a8da81980729557d6183" (fun () ->
  let batch = "a0267b1ac276a8da81980729557d6183" in
  Jit.install batch "user" "init_dynamic_clause" 1 (fun args ctx cc alt -> p0 args.(0) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "init_dynamic_clause1" 1 (fun args ctx cc alt -> p2 args.(0) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p3 args.(0) ctx cc alt);
  Jit.install batch "user" "dynamic_unit_clause" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  ())
