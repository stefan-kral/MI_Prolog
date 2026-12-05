[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "user"
(* dummy *)
let k5 : plTerm = (`Atom "dummy" : plTerm)
(* dummy *)
let k6 : plTerm = (`Atom "dummy" : plTerm)
(* dummy *)
let k7 : plTerm = (`Atom "dummy" : plTerm)
(* dummy *)
let k8 : plTerm = (`Atom "dummy" : plTerm)
(* 0 *)
let k9 : plTerm = (plIntTerm 0)
(* 0 *)
let k10 : plTerm = (plIntTerm 0)
(* true *)
let k11 : plTerm = (`Atom "true" : plTerm)
(* true *)
let k12 : plTerm = (`Atom "true" : plTerm)
(* < *)
let k13 : plTerm = (`Atom "<" : plTerm)
(* < *)
let k14 : plTerm = (`Atom "<" : plTerm)
(* = *)
let k15 : plTerm = (`Atom "=" : plTerm)
(* = *)
let k17 : plTerm = (`Atom "=" : plTerm)
(* > *)
let k18 : plTerm = (`Atom ">" : plTerm)
(* > *)
let k19 : plTerm = (`Atom ">" : plTerm)
let r20 = Jit.find_ref "user" "sort" 2
(* 1 *)
let k21 : plTerm = (plIntTerm 1)
(* 1 *)
let k22 : plTerm = (plIntTerm 1)
let s24 = Jit.find_semidet "user" "functor" 3
(* yes *)
let k25 : plTerm = (`Atom "yes" : plTerm)
(* ground *)
let k26 : plTerm = (`Atom "ground" : plTerm)
(* yes *)
let k27 : plTerm = (`Atom "yes" : plTerm)
(* ground *)
let k28 : plTerm = (`Atom "ground" : plTerm)
(* no *)
let k29 : plTerm = (`Atom "no" : plTerm)
(* yes *)
let k30 : plTerm = (`Atom "yes" : plTerm)
(* no *)
let k31 : plTerm = (`Atom "no" : plTerm)
(* yes *)
let k32 : plTerm = (`Atom "yes" : plTerm)
(* uninit *)
let k33 : plTerm = (`Atom "uninit" : plTerm)
(* no *)
let k34 : plTerm = (`Atom "no" : plTerm)
(* yes *)
let k35 : plTerm = (`Atom "yes" : plTerm)
(* no *)
let k36 : plTerm = (`Atom "no" : plTerm)
(* yes *)
let k37 : plTerm = (`Atom "yes" : plTerm)
(* uninit *)
let k38 : plTerm = (`Atom "uninit" : plTerm)
(* no *)
let k39 : plTerm = (`Atom "no" : plTerm)
(* yes *)
let k40 : plTerm = (`Atom "yes" : plTerm)
(* no *)
let k41 : plTerm = (`Atom "no" : plTerm)
(* no *)
let k42 : plTerm = (`Atom "no" : plTerm)
(* uninit *)
let k43 : plTerm = (`Atom "uninit" : plTerm)
(* no *)
let k44 : plTerm = (`Atom "no" : plTerm)
(* yes *)
let k45 : plTerm = (`Atom "yes" : plTerm)
(* no *)
let k46 : plTerm = (`Atom "no" : plTerm)
(* no *)
let k47 : plTerm = (`Atom "no" : plTerm)
(* uninit *)
let k48 : plTerm = (`Atom "uninit" : plTerm)
(* no *)
let k49 : plTerm = (`Atom "no" : plTerm)
(* yes *)
let k50 : plTerm = (`Atom "yes" : plTerm)
(* no *)
let k51 : plTerm = (`Atom "no" : plTerm)
(* yes *)
let k52 : plTerm = (`Atom "yes" : plTerm)
(* any *)
let k53 : plTerm = (`Atom "any" : plTerm)
(* no *)
let k54 : plTerm = (`Atom "no" : plTerm)
(* yes *)
let k55 : plTerm = (`Atom "yes" : plTerm)
(* no *)
let k56 : plTerm = (`Atom "no" : plTerm)
(* yes *)
let k57 : plTerm = (`Atom "yes" : plTerm)
(* any *)
let k58 : plTerm = (`Atom "any" : plTerm)
(* no *)
let k59 : plTerm = (`Atom "no" : plTerm)
(* yes *)
let k60 : plTerm = (`Atom "yes" : plTerm)
(* yes *)
let k61 : plTerm = (`Atom "yes" : plTerm)
(* any *)
let k62 : plTerm = (`Atom "any" : plTerm)
(* no *)
let k63 : plTerm = (`Atom "no" : plTerm)
(* yes *)
let k64 : plTerm = (`Atom "yes" : plTerm)
(* yes *)
let k65 : plTerm = (`Atom "yes" : plTerm)
(* any *)
let k66 : plTerm = (`Atom "any" : plTerm)
(* no *)
let k67 : plTerm = (`Atom "no" : plTerm)
(* no *)
let k68 : plTerm = (`Atom "no" : plTerm)
(* any *)
let k69 : plTerm = (`Atom "any" : plTerm)
(* no *)
let k70 : plTerm = (`Atom "no" : plTerm)
(* no *)
let k71 : plTerm = (`Atom "no" : plTerm)
(* any *)
let k72 : plTerm = (`Atom "any" : plTerm)
(* part/4 *)
let k73 : plTerm = ((pl_callable "/" [| (`Atom "part" : plTerm); (plIntTerm 4) |]) :> plTerm)
(* true *)
let k74 : plTerm = (`Atom "true" : plTerm)
(* fail *)
let k75 : plTerm = (`Atom "fail" : plTerm)
(* true *)
let k76 : plTerm = (`Atom "true" : plTerm)
(* '$cut_part/4_1'/5 *)
let k77 : plTerm = ((pl_callable "/" [| (`Atom "$cut_part/4_1" : plTerm); (plIntTerm 5) |]) :> plTerm)
(* true *)
let k78 : plTerm = (`Atom "true" : plTerm)
(* true *)
let k79 : plTerm = (`Atom "true" : plTerm)
(* fail *)
let k80 : plTerm = (`Atom "fail" : plTerm)
(* true *)
let k81 : plTerm = (`Atom "true" : plTerm)
(* '$fac_$cut_part/4_1/5_2'/6 *)
let k82 : plTerm = ((pl_callable "/" [| (`Atom "$fac_$cut_part/4_1/5_2" : plTerm); (plIntTerm 6) |]) :> plTerm)
(* true *)
let k83 : plTerm = (`Atom "true" : plTerm)
(* true *)
let k84 : plTerm = (`Atom "true" : plTerm)
(* fail *)
let k85 : plTerm = (`Atom "fail" : plTerm)
(* true *)
let k86 : plTerm = (`Atom "true" : plTerm)
(* 1 *)
let k87 : plTerm = (plIntTerm 1)
(* 1 *)
let k88 : plTerm = (plIntTerm 1)
(* 1 *)
let k89 : plTerm = (plIntTerm 1)
(* qsort/3 *)
let k90 : plTerm = ((pl_callable "/" [| (`Atom "qsort" : plTerm); (plIntTerm 3) |]) :> plTerm)
(* true *)
let k91 : plTerm = (`Atom "true" : plTerm)
(* true *)
let k92 : plTerm = (`Atom "true" : plTerm)
(* fail *)
let k93 : plTerm = (`Atom "fail" : plTerm)
(* true *)
let k94 : plTerm = (`Atom "true" : plTerm)
(* 1 *)
let k95 : plTerm = (plIntTerm 1)
(* main/0 *)
let k96 : plTerm = ((pl_callable "/" [| (`Atom "main" : plTerm); (plIntTerm 0) |]) :> plTerm)
(* main *)
let k97 : plTerm = (`Atom "main" : plTerm)
(* [1,2] *)
let k98 : plTerm = (Jit.cons_chain [(plIntTerm 1); (plIntTerm 2)] (`Nil () : plTerm))
(* true *)
let k99 : plTerm = (`Atom "true" : plTerm)
(* fail *)
let k100 : plTerm = (`Atom "fail" : plTerm)
(* main:-true *)
let k101 : plTerm = ((pl_callable ":-" [| (`Atom "main" : plTerm); (`Atom "true" : plTerm) |]) :> plTerm)
(* 1 *)
let k102 : plTerm = (plIntTerm 1)
(* part/4 *)
let k103 : plTerm = ((pl_callable "/" [| (`Atom "part" : plTerm); (plIntTerm 4) |]) :> plTerm)
(* true *)
let k104 : plTerm = (`Atom "true" : plTerm)
(* fail *)
let k105 : plTerm = (`Atom "fail" : plTerm)
(* true *)
let k106 : plTerm = (`Atom "true" : plTerm)
(* '$cut_part/4_1'/5 *)
let k107 : plTerm = ((pl_callable "/" [| (`Atom "$cut_part/4_1" : plTerm); (plIntTerm 5) |]) :> plTerm)
(* true *)
let k108 : plTerm = (`Atom "true" : plTerm)
(* true *)
let k109 : plTerm = (`Atom "true" : plTerm)
(* fail *)
let k110 : plTerm = (`Atom "fail" : plTerm)
(* true *)
let k111 : plTerm = (`Atom "true" : plTerm)
(* '$fac_$cut_part/4_1/5_2'/6 *)
let k112 : plTerm = ((pl_callable "/" [| (`Atom "$fac_$cut_part/4_1/5_2" : plTerm); (plIntTerm 6) |]) :> plTerm)
(* true *)
let k113 : plTerm = (`Atom "true" : plTerm)
(* true *)
let k114 : plTerm = (`Atom "true" : plTerm)
(* fail *)
let k115 : plTerm = (`Atom "fail" : plTerm)
(* true *)
let k116 : plTerm = (`Atom "true" : plTerm)
(* 1 *)
let k117 : plTerm = (plIntTerm 1)
(* 1 *)
let k118 : plTerm = (plIntTerm 1)
(* 1 *)
let k119 : plTerm = (plIntTerm 1)
(* qsort/3 *)
let k120 : plTerm = ((pl_callable "/" [| (`Atom "qsort" : plTerm); (plIntTerm 3) |]) :> plTerm)
(* true *)
let k121 : plTerm = (`Atom "true" : plTerm)
(* true *)
let k122 : plTerm = (`Atom "true" : plTerm)
(* fail *)
let k123 : plTerm = (`Atom "fail" : plTerm)
(* true *)
let k124 : plTerm = (`Atom "true" : plTerm)
(* 1 *)
let k125 : plTerm = (plIntTerm 1)
(* main/0 *)
let k126 : plTerm = ((pl_callable "/" [| (`Atom "main" : plTerm); (plIntTerm 0) |]) :> plTerm)
(* main *)
let k127 : plTerm = (`Atom "main" : plTerm)
(* [1,2] *)
let k128 : plTerm = (Jit.cons_chain [(plIntTerm 1); (plIntTerm 2)] (`Nil () : plTerm))
(* true *)
let k129 : plTerm = (`Atom "true" : plTerm)
(* fail *)
let k130 : plTerm = (`Atom "fail" : plTerm)
(* main:-true *)
let k131 : plTerm = ((pl_callable ":-" [| (`Atom "main" : plTerm); (`Atom "true" : plTerm) |]) :> plTerm)
(* 1 *)
let k132 : plTerm = (plIntTerm 1)
(* < *)
let k133 : plTerm = (`Atom "<" : plTerm)
(* < *)
let k134 : plTerm = (`Atom "<" : plTerm)
(* = *)
let k135 : plTerm = (`Atom "=" : plTerm)
(* = *)
let k136 : plTerm = (`Atom "=" : plTerm)
(* > *)
let k137 : plTerm = (`Atom ">" : plTerm)
(* > *)
let k138 : plTerm = (`Atom ">" : plTerm)
(* fail *)
let k139 : plTerm = (`Atom "fail" : plTerm)
(* fail *)
let k140 : plTerm = (`Atom "fail" : plTerm)
(* < *)
let k141 : plTerm = (`Atom "<" : plTerm)
(* < *)
let k142 : plTerm = (`Atom "<" : plTerm)
(* > *)
let k143 : plTerm = (`Atom ">" : plTerm)
(* > *)
let k144 : plTerm = (`Atom ">" : plTerm)
let r145 = Jit.find_ref "user" "compare" 3
(* fail *)
let k146 : plTerm = (`Atom "fail" : plTerm)
(* fail *)
let k147 : plTerm = (`Atom "fail" : plTerm)
(* 1 *)
let k148 : plTerm = (plIntTerm 1)
(* 1 *)
let k149 : plTerm = (plIntTerm 1)
let k152 : plTerm = (Jit.me_cmp "=<")
let k153 : is_number = (Jit.num_const (plIntTerm 0))
let k154 : Z.t = (Z.of_string "0")
let k156 : plTerm = (Jit.me_cmp ">")
let k157 : is_number = (Jit.num_const (plIntTerm 0))
let k158 : Z.t = (Z.of_string "0")
(* yes *)
let k159 : plTerm = (`Atom "yes" : plTerm)
(* yes *)
let k160 : plTerm = (`Atom "yes" : plTerm)
(* no *)
let k161 : plTerm = (`Atom "no" : plTerm)
(* no *)
let k162 : plTerm = (`Atom "no" : plTerm)
(* unknown *)
let k163 : plTerm = (`Atom "unknown" : plTerm)
(* unknown *)
let k164 : plTerm = (`Atom "unknown" : plTerm)
(* unknown *)
let k165 : plTerm = (`Atom "unknown" : plTerm)
(* unknown *)
let k166 : plTerm = (`Atom "unknown" : plTerm)
(* any *)
let k167 : plTerm = (`Atom "any" : plTerm)
(* any *)
let k168 : plTerm = (`Atom "any" : plTerm)
(* any *)
let k169 : plTerm = (`Atom "any" : plTerm)
(* any *)
let k170 : plTerm = (`Atom "any" : plTerm)
(* any *)
let k171 : plTerm = (`Atom "any" : plTerm)
(* any *)
let k172 : plTerm = (`Atom "any" : plTerm)
(* any *)
let k173 : plTerm = (`Atom "any" : plTerm)
(* any *)
let k174 : plTerm = (`Atom "any" : plTerm)
(* uninit *)
let k175 : plTerm = (`Atom "uninit" : plTerm)
(* uninit *)
let k176 : plTerm = (`Atom "uninit" : plTerm)
(* uninit *)
let k177 : plTerm = (`Atom "uninit" : plTerm)
(* uninit *)
let k178 : plTerm = (`Atom "uninit" : plTerm)
(* uninit *)
let k179 : plTerm = (`Atom "uninit" : plTerm)
(* uninit *)
let k180 : plTerm = (`Atom "uninit" : plTerm)
(* ground *)
let k181 : plTerm = (`Atom "ground" : plTerm)
(* ground *)
let k182 : plTerm = (`Atom "ground" : plTerm)
(* ground *)
let k183 : plTerm = (`Atom "ground" : plTerm)
(* ground *)
let k184 : plTerm = (`Atom "ground" : plTerm)
(* ground *)
let k185 : plTerm = (`Atom "ground" : plTerm)
(* ground *)
let k186 : plTerm = (`Atom "ground" : plTerm)
(* uninit *)
let k187 : plTerm = (`Atom "uninit" : plTerm)
(* ground *)
let k188 : plTerm = (`Atom "ground" : plTerm)
(* any *)
let k189 : plTerm = (`Atom "any" : plTerm)
(* uninit *)
let k190 : plTerm = (`Atom "uninit" : plTerm)
(* ground *)
let k191 : plTerm = (`Atom "ground" : plTerm)
(* any *)
let k192 : plTerm = (`Atom "any" : plTerm)
(* ground *)
let k193 : plTerm = (`Atom "ground" : plTerm)
(* uninit *)
let k194 : plTerm = (`Atom "uninit" : plTerm)
(* any *)
let k195 : plTerm = (`Atom "any" : plTerm)
(* ground *)
let k196 : plTerm = (`Atom "ground" : plTerm)
(* uninit *)
let k197 : plTerm = (`Atom "uninit" : plTerm)
(* any *)
let k198 : plTerm = (`Atom "any" : plTerm)
let k200 : plTerm = (Jit.me_cmp ">")
let o202 = Jit.op2 "+"
let k203 : is_number = (Jit.num_const (plIntTerm 1))
let k204 : Z.t = (Z.of_string "1")
let s206 = Jit.find_semidet "user" "arg" 3
let k209 : plTerm = (Jit.me_cmp "=<")
let k211 : is_number = (Jit.num_const (plIntTerm 1))
let k212 : Z.t = (Z.of_string "1")
let k214 : plTerm = (Jit.me_cmp "=<")
(* unknown *)
let k218 : plTerm = (`Atom "unknown" : plTerm)
(* unknown *)
let k219 : plTerm = (`Atom "unknown" : plTerm)
(* ground *)
let k220 : plTerm = (`Atom "ground" : plTerm)
(* ground *)
let k221 : plTerm = (`Atom "ground" : plTerm)
(* uninit *)
let k222 : plTerm = (`Atom "uninit" : plTerm)
(* uninit *)
let k223 : plTerm = (`Atom "uninit" : plTerm)
let s226 = Jit.find_semidet "user" "nonvar" 1
let s228 = Jit.find_semidet "user" "var" 1
(* 1 *)
let k232 : plTerm = (plIntTerm 1)
(* 1 *)
let k233 : plTerm = (plIntTerm 1)
let k236 : is_number = (Jit.num_const (plIntTerm 1))
let k237 : Z.t = (Z.of_string "1")
let s239 = Jit.find_semidet "user" "\\==" 2
(* < *)
let k242 : plTerm = (`Atom "<" : plTerm)
(* < *)
let k244 : plTerm = (`Atom "<" : plTerm)
(* = *)
let k245 : plTerm = (`Atom "=" : plTerm)
(* = *)
let k246 : plTerm = (`Atom "=" : plTerm)
(* > *)
let k247 : plTerm = (`Atom ">" : plTerm)
(* > *)
let k248 : plTerm = (`Atom ">" : plTerm)
let k250 : plTerm = (Jit.me_cmp ">")
let k252 : is_number = (Jit.num_const (plIntTerm 1))
let k253 : Z.t = (Z.of_string "1")
let k257 : plTerm = (Jit.me_cmp "=<")
(* leaf *)
let k258 : plTerm = (`Atom "leaf" : plTerm)
(* leaf *)
let k259 : plTerm = (`Atom "leaf" : plTerm)
let k262 : plTerm = (Jit.me_cmp "=<")
let k263 : is_number = (Jit.num_const (plIntTerm 0))
let k264 : Z.t = (Z.of_string "0")
let k270 : plTerm = (Jit.me_cmp ">")
let k271 : is_number = (Jit.num_const (plIntTerm 0))
let k272 : Z.t = (Z.of_string "0")
let r273 = Jit.find_ref "user" "keysort" 2
(* = *)
let k275 : plTerm = (`Atom "=" : plTerm)
(* = *)
let k276 : plTerm = (`Atom "=" : plTerm)
(* > *)
let k277 : plTerm = (`Atom ">" : plTerm)
(* > *)
let k278 : plTerm = (`Atom ">" : plTerm)
(* true *)
let k279 : plTerm = (`Atom "true" : plTerm)
(* true *)
let k280 : plTerm = (`Atom "true" : plTerm)
let k283 : plTerm = (Jit.me_cmp ">")
let k286 : is_number = (Jit.num_const (plIntTerm 1))
let k287 : Z.t = (Z.of_string "1")
let k293 : plTerm = (Jit.me_cmp "=<")
(* 1 *)
let k296 : plTerm = (plIntTerm 1)
(* true *)
let k297 : plTerm = (`Atom "true" : plTerm)
(* 1 *)
let k298 : plTerm = (plIntTerm 1)
(* true *)
let k299 : plTerm = (`Atom "true" : plTerm)
(* 1 *)
let k304 : plTerm = (plIntTerm 1)
(* 1 *)
let k305 : plTerm = (plIntTerm 1)
let k310 : plTerm = (Jit.me_cmp ">")
let k312 : is_number = (Jit.num_const (plIntTerm 1))
let k313 : Z.t = (Z.of_string "1")
let k317 : plTerm = (Jit.me_cmp "=<")
let k320 : plTerm = (Jit.me_cmp ">")
let k322 : is_number = (Jit.num_const (plIntTerm 1))
let k323 : Z.t = (Z.of_string "1")
let k326 : plTerm = (Jit.me_cmp "=<")
let s330 = Jit.find_semidet "user" "==" 2
(* < *)
let k347 : plTerm = (`Atom "<" : plTerm)
(* < *)
let k352 : plTerm = (`Atom "<" : plTerm)
(* = *)
let k353 : plTerm = (`Atom "=" : plTerm)
(* = *)
let k356 : plTerm = (`Atom "=" : plTerm)
(* > *)
let k357 : plTerm = (`Atom ">" : plTerm)
(* > *)
let k359 : plTerm = (`Atom ">" : plTerm)
(* < *)
let k360 : plTerm = (`Atom "<" : plTerm)
(* < *)
let k362 : plTerm = (`Atom "<" : plTerm)
(* = *)
let k363 : plTerm = (`Atom "=" : plTerm)
(* = *)
let k365 : plTerm = (`Atom "=" : plTerm)
(* > *)
let k366 : plTerm = (`Atom ">" : plTerm)
(* > *)
let k368 : plTerm = (`Atom ">" : plTerm)
(* leaf *)
let k369 : plTerm = (`Atom "leaf" : plTerm)
(* leaf *)
let k373 : plTerm = (`Atom "leaf" : plTerm)
(* leaf *)
let k375 : plTerm = (`Atom "leaf" : plTerm)
(* leaf *)
let k376 : plTerm = (`Atom "leaf" : plTerm)
(* leaf *)
let k377 : plTerm = (`Atom "leaf" : plTerm)
(* leaf *)
let k378 : plTerm = (`Atom "leaf" : plTerm)
(* leaf *)
let k379 : plTerm = (`Atom "leaf" : plTerm)
(* leaf *)
let k380 : plTerm = (`Atom "leaf" : plTerm)
(* 1 *)
let k383 : plTerm = (plIntTerm 1)
(* 1 *)
let k384 : plTerm = (plIntTerm 1)
let k389 : plTerm = (Jit.me_cmp ">")
let k391 : is_number = (Jit.num_const (plIntTerm 1))
let k392 : Z.t = (Z.of_string "1")
let k397 : plTerm = (Jit.me_cmp "=<")
(* = *)
let k398 : plTerm = (`Atom "=" : plTerm)
(* = *)
let k399 : plTerm = (`Atom "=" : plTerm)
(* > *)
let k400 : plTerm = (`Atom ">" : plTerm)
(* > *)
let k401 : plTerm = (`Atom ">" : plTerm)
(* yes *)
let k402 : plTerm = (`Atom "yes" : plTerm)
(* yes *)
let k403 : plTerm = (`Atom "yes" : plTerm)
(* no *)
let k404 : plTerm = (`Atom "no" : plTerm)
(* no *)
let k405 : plTerm = (`Atom "no" : plTerm)
let o408 = Jit.op2 "-"
let k409 : is_number = (Jit.num_const (plIntTerm 1))
let k410 : Z.t = (Z.of_string "1")
let k417 : is_number = (Jit.num_const (plIntTerm 1))
let k418 : Z.t = (Z.of_string "1")
(* uninit *)
let k424 : plTerm = (`Atom "uninit" : plTerm)
(* uninit *)
let k427 : plTerm = (`Atom "uninit" : plTerm)
(* ground *)
let k428 : plTerm = (`Atom "ground" : plTerm)
(* ground *)
let k431 : plTerm = (`Atom "ground" : plTerm)



(* ==========================================================================
   user:make_key/2

   %% clause 0:  make_key([],[]).
   %% clause 1:  make_key([V1|V2],[V1-dummy|V0]):-make_key(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p0_c0 a0 a1 ctx cc alt
  | #is_CONS -> p0_c1 a0 a1 ctx cc alt
  | _ -> plFail alt

(* clause 0:  make_key([],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 ctx cc alt | Ok ->
  p0_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 Jit.nil (fun alt -> flush_wakeups (fun alt -> p0_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  make_key([V1|V2],[V1-dummy|V0]):-make_key(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V1|V2] *)
  let st, v1, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v1, v2)
    | `V _ as v ->
        let v1 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v2); (Ok, v1, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p0_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V1-dummy|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h2 = head_of_CONS c and v0 = tail_of_CONS c in
        let st = match pl_deref h2 with
          | `Pair (x3, x4) ->
              (match Jit.unify_sync v1 x3 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x4 k5 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "-" [| v1; k6 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "-" 2 in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "-" [| v1; k7 |]) :> plTerm) v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p0_c1_slow a0 a1 ctx cc alt | Ok ->
  p0_c1_body v1 v2 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v2) (fun alt -> Jit.unify a1 (Jit.cons ((pl_callable "-" [| v1; k8 |]) :> plTerm) v0) (fun alt -> flush_wakeups (fun alt -> p0_c1_body v1 v2 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c1_body v1 v2 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:varbag/3

   %% clause 0:  varbag(V0,V1,V2):-(var(V0),V1=V4),(!,V4=V3),V3=[V0|V2].
   %% clause 1:  varbag(V0,V1,V2):-((nonvar(V0),!,functor(V0,V5,V3)),V1=V4),varbag(V0,1,V3,V4,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p51 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p51_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p51_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  varbag(V0,V1,V2):-(var(V0),V1=V4),(!,V4=V3),V3=[V0|V2]. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p51_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p51_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p51_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p51_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p51_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p51_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (let kk303 = (fun alt ->
      (let kk302 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk301 = (fun alt ->
      (if pl_unify v3 (Jit.cons v0 v2) ctx alt then cc alt else plFail alt)) in (if pl_unify v4 v3 ctx alt then (match !pending_wakeups with [] -> kk301 alt | _ -> flush_wakeups kk301 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk301 = (fun alt ->
      (if pl_unify v3 (Jit.cons v0 v2) ctx alt then cc alt else plFail alt)) in (if pl_unify v4 v3 ctx alt then (match !pending_wakeups with [] -> kk301 alt | _ -> flush_wakeups kk301 alt) else plFail alt))), cp)))) in (if pl_unify v1 v4 ctx alt then (match !pending_wakeups with [] -> kk302 alt | _ -> flush_wakeups kk302 alt) else plFail alt))) in (if s228 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk303 alt | _ -> flush_wakeups kk303 alt) else plFail alt))

(* clause 1:  varbag(V0,V1,V2):-((nonvar(V0),!,functor(V0,V5,V3)),V1=V4),varbag(V0,1,V3,V4,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p51_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p51_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p51_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p51_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p51_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p51_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in 
  (let kk308 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk307 = (fun alt ->
      (let kk306 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p48 (v0) (k305) (v3) (v4) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v1 v4 ctx alt then (match !pending_wakeups with [] -> kk306 alt | _ -> flush_wakeups kk306 alt) else plFail alt))) in (if s24 [| v0; v5; v3 |] ctx alt then (match !pending_wakeups with [] -> kk307 alt | _ -> flush_wakeups kk307 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk307 = (fun alt ->
      (let kk306 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p48 (v0) (k305) (v3) (v4) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v1 v4 ctx alt then (match !pending_wakeups with [] -> kk306 alt | _ -> flush_wakeups kk306 alt) else plFail alt))) in (if s24 [| v0; v5; v3 |] ctx alt then (match !pending_wakeups with [] -> kk307 alt | _ -> flush_wakeups kk307 alt) else plFail alt))), cp)))) in (if s226 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk308 alt | _ -> flush_wakeups kk308 alt) else plFail alt))

(* ==========================================================================
   user:varbag/5

   %% clause 0:  varbag(V0,V1,V2,V3,V4):-(V1>V2,V3=V5),!,V5=V4.
   %% clause 1:  varbag(V0,V1,V2,V3,V4):-(V1=<V2,V3=V11),(!,V11=V10),(arg(V1,V0,V8),V10=V9),varbag(V8,V9,V7),(V5isV1+1,V7=V6),varbag(V0,V5,V2,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p48 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p48_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p48_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)

(* clause 0:  varbag(V0,V1,V2,V3,V4):-(V1>V2,V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p48_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p48_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p48_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p48_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p48_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p48_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (let kk282 = (fun alt ->
      (let kk281 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)), cp)))) in (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk281 alt | _ -> flush_wakeups kk281 alt) else plFail alt))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk282 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k283 v2) in let n1 = (BasicArithmetic.num ~me:k283 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k283 n1 (>) n2 then kk282 alt else plFail alt) in general ()))

(* clause 1:  varbag(V0,V1,V2,V3,V4):-(V1=<V2,V3=V11),(!,V11=V10),(arg(V1,V0,V8),V10=V9),varbag(V8,V9,V7),(V5isV1+1,V7=V6),varbag(V0,V5,V2,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p48_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p48_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p48_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p48_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p48_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p48_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
  (let kk292 = (fun alt ->
      (let kk291 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk290 = (fun alt ->
      (let kk289 = (fun alt ->
      (let kk288 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p51 (v8) (v9) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk285 = (fun alt ->
      (let kk284 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p48 (v0) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk284 alt | _ -> flush_wakeups kk284 alt) else plFail alt))) in (match (try Some (Z.add (Jit.int_of v1) k287) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk285 alt | _ -> flush_wakeups kk285 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k286 in o202 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk285 alt | _ -> flush_wakeups kk285 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) in (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk288 alt | _ -> flush_wakeups kk288 alt) else plFail alt))) in (if s206 [| v1; v0; v8 |] ctx alt then (match !pending_wakeups with [] -> kk289 alt | _ -> flush_wakeups kk289 alt) else plFail alt))) in (if pl_unify v11 v10 ctx alt then (match !pending_wakeups with [] -> kk290 alt | _ -> flush_wakeups kk290 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk290 = (fun alt ->
      (let kk289 = (fun alt ->
      (let kk288 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p51 (v8) (v9) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk285 = (fun alt ->
      (let kk284 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p48 (v0) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk284 alt | _ -> flush_wakeups kk284 alt) else plFail alt))) in (match (try Some (Z.add (Jit.int_of v1) k287) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk285 alt | _ -> flush_wakeups kk285 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k286 in o202 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk285 alt | _ -> flush_wakeups kk285 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) in (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk288 alt | _ -> flush_wakeups kk288 alt) else plFail alt))) in (if s206 [| v1; v0; v8 |] ctx alt then (match !pending_wakeups with [] -> kk289 alt | _ -> flush_wakeups kk289 alt) else plFail alt))) in (if pl_unify v11 v10 ctx alt then (match !pending_wakeups with [] -> kk290 alt | _ -> flush_wakeups kk290 alt) else plFail alt))), cp)))) in (if pl_unify v3 v11 ctx alt then (match !pending_wakeups with [] -> kk291 alt | _ -> flush_wakeups kk291 alt) else plFail alt))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk292 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k293 v2) in let n1 = (BasicArithmetic.num ~me:k293 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k293 n1 (<=) n2 then kk292 alt else plFail alt) in general ()))


(* ==========================================================================
   user:varbag/2

   %% clause 0:  varbag(V1,V0):-varbag(V1,V0,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p1_c0 a0 a1 ctx cc alt

(* clause 0:  varbag(V1,V0):-varbag(V1,V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p51 (v1) (v0) (Jit.nil) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:get_entry_modes/6

   %% clause 0:  get_entry_modes(V0,V1,V2,V3,V4,[]):-V1>V2,!.
   %% clause 1:  get_entry_modes(V0,V1,V2,V3,V4,[V6|V5]):-V1=<V2,arg(V1,V4,V0),!,arg(V1,V3,V6),V7isV1+1,get_entry_modes(V0,V7,V2,V3,V4,V5).
   %% clause 2:  get_entry_modes(V0,V1,V2,V3,V4,V5):-V1=<V2,!,V6isV1+1,get_entry_modes(V0,V6,V2,V3,V4,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p22 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p22_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)

(* clause 0:  get_entry_modes(V0,V1,V2,V3,V4,[]):-V1>V2,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: [] *)
  match Jit.match_atomic a5 Jit.nil with
  | Fail -> plFail alt | Slow -> p22_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p22_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 Jit.nil (fun alt -> flush_wakeups (fun alt -> p22_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk199 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk199 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k200 v2) in let n1 = (BasicArithmetic.num ~me:k200 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k200 n1 (>) n2 then kk199 alt else plFail alt) in general ()))

(* clause 1:  get_entry_modes(V0,V1,V2,V3,V4,[V6|V5]):-V1=<V2,arg(V1,V4,V0),!,arg(V1,V3,V6),V7isV1+1,get_entry_modes(V0,V7,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: [V6|V5] *)
  let st, v6, v5 = match pl_deref a5 with
    | #is_CONS as c ->
        let v6 = head_of_CONS c and v5 = tail_of_CONS c in
        (Ok, v6, v5)
    | `V _ as v ->
        let v6 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v6 v5); (Ok, v6, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p22_c1_body v0 v1 v2 v3 v4 v6 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 (Jit.cons v6 v5) (fun alt -> flush_wakeups (fun alt -> p22_c1_body v0 v1 v2 v3 v4 v6 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c1_body v0 v1 v2 v3 v4 v6 v5 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in 
  (let kk208 = (fun alt ->
      (let kk207 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk205 = (fun alt ->
      (let kk201 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) (v7) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v1) k204) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v7 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk201 alt | _ -> flush_wakeups kk201 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k203 in o202 ~me:Jit.me_is n1 n2) in if pl_unify v7 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk201 alt | _ -> flush_wakeups kk201 alt) else plFail alt) in general ()))) in (if s206 [| v1; v3; v6 |] ctx alt then (match !pending_wakeups with [] -> kk205 alt | _ -> flush_wakeups kk205 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk205 = (fun alt ->
      (let kk201 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) (v7) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v1) k204) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v7 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk201 alt | _ -> flush_wakeups kk201 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k203 in o202 ~me:Jit.me_is n1 n2) in if pl_unify v7 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk201 alt | _ -> flush_wakeups kk201 alt) else plFail alt) in general ()))) in (if s206 [| v1; v3; v6 |] ctx alt then (match !pending_wakeups with [] -> kk205 alt | _ -> flush_wakeups kk205 alt) else plFail alt))), cp)))) in (if s206 [| v1; v4; v0 |] ctx alt then (match !pending_wakeups with [] -> kk207 alt | _ -> flush_wakeups kk207 alt) else plFail alt))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk208 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k209 v2) in let n1 = (BasicArithmetic.num ~me:k209 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k209 n1 (<=) n2 then kk208 alt else plFail alt) in general ()))

(* clause 2:  get_entry_modes(V0,V1,V2,V3,V4,V5):-V1=<V2,!,V6isV1+1,get_entry_modes(V0,V6,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  p22_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p22_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c2_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in 
  (let kk213 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk210 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) (v6) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v1) k212) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk210 alt | _ -> flush_wakeups kk210 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k211 in o202 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk210 alt | _ -> flush_wakeups kk210 alt) else plFail alt) in general ()))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk210 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) (v6) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v1) k212) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk210 alt | _ -> flush_wakeups kk210 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k211 in o202 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk210 alt | _ -> flush_wakeups kk210 alt) else plFail alt) in general ()))), cp)))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk213 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k214 v2) in let n1 = (BasicArithmetic.num ~me:k214 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k214 n1 (<=) n2 then kk213 alt else plFail alt) in general ()))


(* ==========================================================================
   user:get_entry_modes/4

   %% clause 0:  get_entry_modes(V0,V1,V2,V3):-functor(V1,V6,V5),get_entry_modes(V0,1,V5,V1,V2,V4),sort(V4,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p18 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p18_c0 a0 a1 a2 a3 ctx cc alt

(* clause 0:  get_entry_modes(V0,V1,V2,V3):-functor(V1,V6,V5),get_entry_modes(V0,1,V5,V1,V2,V4),sort(V4,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p18_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p18_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  (let kk150 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) (k149) (v5) (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r20 [| v4; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (if s24 [| v1; v6; v5 |] ctx alt then (match !pending_wakeups with [] -> kk150 alt | _ -> flush_wakeups kk150 alt) else plFail alt))


(* ==========================================================================
   user:varset/2

   %% clause 0:  varset(V1,V0):-varbag(V1,V2),sort(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p29 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p29_c0 a0 a1 ctx cc alt

(* clause 0:  varset(V1,V0):-varbag(V1,V2),sort(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p29_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p29_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p29_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p29_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p29_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p29_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r20 [| v2; v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:unionv/3

   %% clause 0:  unionv([],V0,V0).
   %% clause 1:  unionv([V1|V0],V2,V3):-unionv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p30 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p30_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p30_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p30_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p30_c1 a0 a1 a2 ctx cc alt
  | _ -> plFail alt

(* clause 0:  unionv([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p30_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p30_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p30_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p30_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p30_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p30_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p30_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p30_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  unionv([V1|V0],V2,V3):-unionv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p30_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p30_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p30_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p30_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p30_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p30_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p30_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p69 (v2) (v1) (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:unionv_2/4

   %% clause 0:  unionv_2([],V0,V1,[V0|V1]).
   %% clause 1:  unionv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),unionv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p69 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p69_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p69_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p69_c0 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p69_c1 a0 a1 a2 a3 ctx cc alt
  | _ -> plFail alt

(* clause 0:  unionv_2([],V0,V1,[V0|V1]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p69_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p69_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p69_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0|V1] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h422 = head_of_CONS c and t423 = tail_of_CONS c in
        match Jit.unify_sync v0 h422 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 t423 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p69_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p69_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p69_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 (Jit.cons v0 v1) (fun alt -> flush_wakeups (fun alt -> p69_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p69_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  unionv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),unionv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p69_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p69_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p69_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p69_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p69_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p69_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p69_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r145 [| v5; v2; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p58 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:unionv_3/6

   %% clause 0:  unionv_3(<,V0,V1,V2,V3,[V0|V4]):-unionv_2(V1,V2,V3,V4).
   %% clause 1:  unionv_3(=,V0,V1,V2,V3,[V0|V4]):-unionv(V1,V3,V4).
   %% clause 2:  unionv_3(>,V0,V1,V2,V3,[V2|V4]):-unionv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p58 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p58_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p58_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p58_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p58_c0 a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p58_c1 a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p58_c2 a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  unionv_3(<,V0,V1,V2,V3,[V0|V4]):-unionv_2(V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p58_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p58_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atomic a0 k360 with
  | Fail -> plFail alt | Slow -> p58_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h361 = head_of_CONS c and v4 = tail_of_CONS c in
        match Jit.unify_sync v0 h361 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p58_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p58_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p58_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k362 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p58_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p58_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p69 (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  unionv_3(=,V0,V1,V2,V3,[V0|V4]):-unionv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p58_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p58_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atomic a0 k363 with
  | Fail -> plFail alt | Slow -> p58_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h364 = head_of_CONS c and v4 = tail_of_CONS c in
        match Jit.unify_sync v0 h364 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p58_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p58_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p58_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k365 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p58_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p58_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p30 (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  unionv_3(>,V0,V1,V2,V3,[V2|V4]):-unionv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p58_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p58_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 k366 with
  | Fail -> plFail alt | Slow -> p58_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V2|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h367 = head_of_CONS c and v4 = tail_of_CONS c in
        match Jit.unify_sync v2 h367 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v2 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p58_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p58_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p58_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k368 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v2 v4) (fun alt -> flush_wakeups (fun alt -> p58_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p58_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p69 (v3) (v0) (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:diffv/3

   %% clause 0:  diffv([],V0,[]).
   %% clause 1:  diffv([V1|V0],V2,V3):-diffv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p45 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p45_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p45_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p45_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p45_c1 a0 a1 a2 ctx cc alt
  | _ -> plFail alt

(* clause 0:  diffv([],V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p45_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p45_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p45_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p45_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p45_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p45_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 Jit.nil (fun alt -> flush_wakeups (fun alt -> p45_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p45_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  diffv([V1|V0],V2,V3):-diffv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p45_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p45_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p45_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p45_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p45_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p45_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p45_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p32 (v2) (v1) (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:diffv_2/4

   %% clause 0:  diffv_2([],V0,V1,[V0]).
   %% clause 1:  diffv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),diffv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p32 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p32_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p32_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p32_c0 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p32_c1 a0 a1 a2 a3 ctx cc alt
  | _ -> plFail alt

(* clause 0:  diffv_2([],V0,V1,[V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p32_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p32_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p32_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h240 = head_of_CONS c and t241 = tail_of_CONS c in
        match Jit.unify_sync v0 h240 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic t241 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p32_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p32_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p32_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 (Jit.cons v0 Jit.nil) (fun alt -> flush_wakeups (fun alt -> p32_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p32_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  diffv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),diffv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p32_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p32_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p32_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p32_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p32_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p32_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p32_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r145 [| v5; v2; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:diffv_3/6

   %% clause 0:  diffv_3(<,V0,V1,V2,V3,[V0|V4]):-diffv(V1,[V2|V3],V4).
   %% clause 1:  diffv_3(=,V0,V1,V2,V3,V4):-diffv(V1,V3,V4).
   %% clause 2:  diffv_3(>,V0,V1,V2,V3,V4):-diffv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p33 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p33_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p33_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p33_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p33_c0 a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p33_c1 a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p33_c2 a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  diffv_3(<,V0,V1,V2,V3,[V0|V4]):-diffv(V1,[V2|V3],V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p33_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p33_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atomic a0 k242 with
  | Fail -> plFail alt | Slow -> p33_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h243 = head_of_CONS c and v4 = tail_of_CONS c in
        match Jit.unify_sync v0 h243 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p33_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p33_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p33_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k244 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p33_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p33_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v1) ((Jit.cons v2 v3)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  diffv_3(=,V0,V1,V2,V3,V4):-diffv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p33_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p33_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atomic a0 k245 with
  | Fail -> plFail alt | Slow -> p33_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  p33_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p33_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k246 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p33_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p33_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  diffv_3(>,V0,V1,V2,V3,V4):-diffv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p33_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p33_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 k247 with
  | Fail -> plFail alt | Slow -> p33_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  p33_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p33_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k248 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p33_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p33_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p32 (v3) (v0) (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:includev_2/3

   %% clause 0:  includev_2([],V0,[V0]).
   %% clause 1:  includev_2([V1|V0],V2,V3):-compare(V4,V2,V1),includev_3(V4,V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p23 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p23_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p23_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p23_c1 a0 a1 a2 ctx cc alt
  | _ -> plFail alt

(* clause 0:  includev_2([],V0,[V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p23_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [V0] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h215 = head_of_CONS c and t216 = tail_of_CONS c in
        match Jit.unify_sync v0 h215 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic t216 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p23_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p23_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (Jit.cons v0 Jit.nil) (fun alt -> flush_wakeups (fun alt -> p23_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  includev_2([V1|V0],V2,V3):-compare(V4,V2,V1),includev_3(V4,V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p23_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p23_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p23_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r145 [| v4; v2; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p57 (v4) (v2) (v1) (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:includev_3/5

   %% clause 0:  includev_3(<,V0,V1,V2,[V0,V1|V2]).
   %% clause 1:  includev_3(=,V0,V1,V2,[V1|V2]).
   %% clause 2:  includev_3(>,V0,V1,V2,[V1|V3]):-includev_2(V2,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p57 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p57_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c1 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c2 a0 a1 a2 a3 a4 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p57_c0 a0 a1 a2 a3 a4 ctx cc alt | "=" -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt | ">" -> p57_c2 a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  includev_3(<,V0,V1,V2,[V0,V1|V2]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p57_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p57_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atomic a0 k347 with
  | Fail -> plFail alt | Slow -> p57_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V0,V1|V2] *)
  let st = match pl_deref a4 with
    | #is_CONS as c ->
        (let h348 = head_of_CONS c and t349 = tail_of_CONS c in
        match Jit.unify_sync v0 h348 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref t349 with
          | #is_CONS as c ->
              (let h350 = head_of_CONS c and t351 = tail_of_CONS c in
              match Jit.unify_sync v1 h350 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 t351 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 (Jit.cons v1 v2))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p57_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p57_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p57_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 k352 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 (Jit.cons v0 (Jit.cons v1 v2)) (fun alt -> flush_wakeups (fun alt -> p57_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p57_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  includev_3(=,V0,V1,V2,[V1|V2]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p57_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p57_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atomic a0 k353 with
  | Fail -> plFail alt | Slow -> p57_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V1|V2] *)
  let st = match pl_deref a4 with
    | #is_CONS as c ->
        (let h354 = head_of_CONS c and t355 = tail_of_CONS c in
        match Jit.unify_sync v1 h354 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 t355 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p57_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p57_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p57_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 k356 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 (Jit.cons v1 v2) (fun alt -> flush_wakeups (fun alt -> p57_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p57_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  includev_3(>,V0,V1,V2,[V1|V3]):-includev_2(V2,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p57_c2 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p57_c2_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 k357 with
  | Fail -> plFail alt | Slow -> p57_c2_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V1|V3] *)
  let st, v3 = match pl_deref a4 with
    | #is_CONS as c ->
        (let h358 = head_of_CONS c and v3 = tail_of_CONS c in
        match Jit.unify_sync v1 h358 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p57_c2_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p57_c2_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p57_c2_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 k359 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 (Jit.cons v1 v3) (fun alt -> flush_wakeups (fun alt -> p57_c2_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p57_c2_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v2) (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:includev/3

   %% clause 0:  includev(V0,V1,V2):-includev_2(V1,V0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p46 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p46_c0 a0 a1 a2 ctx cc alt

(* clause 0:  includev(V0,V1,V2):-includev_2(V1,V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p46_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p46_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p46_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p46_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p46_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p46_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v1) (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:set_command/3

   %% clause 0:  set_command(sub(V0),V1,V2):-diffv(V1,[V0],V2).
   %% clause 1:  set_command(add(V0),V1,V2):-includev(V0,V1,V2).
   %% clause 2:  set_command(sub_set(V0),V1,V2):-diffv(V1,V0,V2).
   %% clause 3:  set_command(add_set(V0),V1,V2):-unionv(V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p14 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p14_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p14_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p14_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p14_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("add", 1) -> p14_c1 a0 a1 a2 ctx cc alt | ("add_set", 1) -> p14_c3 a0 a1 a2 ctx cc alt | ("sub", 1) -> p14_c0 a0 a1 a2 ctx cc alt | ("sub_set", 1) -> p14_c2 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  set_command(sub(V0),V1,V2):-diffv(V1,[V0],V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: sub(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("sub", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "sub" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "sub" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p14_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p14_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "sub" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p14_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v1) ((Jit.cons v0 Jit.nil)) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  set_command(add(V0),V1,V2):-includev(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: add(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("add", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "add" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p14_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p14_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "add" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p14_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p46 (v0) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  set_command(sub_set(V0),V1,V2):-diffv(V1,V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: sub_set(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("sub_set", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "sub_set" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "sub_set" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p14_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p14_c2_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "sub_set" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p14_c2_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v1) (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 3:  set_command(add_set(V0),V1,V2):-unionv(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: add_set(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("add_set", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add_set" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "add_set" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p14_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p14_c3_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "add_set" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p14_c3_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c3_body v0 v1 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p30 (v0) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:lub/3

   %% clause 0:  lub(unknown,V0,V0):-!.
   %% clause 1:  lub(V0,unknown,V0):-!.
   %% clause 2:  lub(any,V0,any):-!.
   %% clause 3:  lub(V0,any,any):-!.
   %% clause 4:  lub(uninit,uninit,uninit):-!.
   %% clause 5:  lub(ground,ground,ground):-!.
   %% clause 6:  lub(uninit,ground,any):-!.
   %% clause 7:  lub(ground,uninit,any):-!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p21 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p21_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c7 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "any" -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc alt) alt)) alt) | "ground" -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c7 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | "uninit" -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c6 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | "unknown" -> p21_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc alt) alt)) alt) | _ -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc alt) alt))
  | _ -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  lub(unknown,V0,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: unknown *)
  match Jit.match_atomic a0 k163 with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k164 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p21_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  lub(V0,unknown,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: unknown *)
  match Jit.match_atomic a1 k165 with
  | Fail -> plFail alt | Slow -> p21_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p21_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 k166 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p21_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c1_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  lub(any,V0,any):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: any *)
  match Jit.match_atomic a0 k167 with
  | Fail -> plFail alt | Slow -> p21_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: any *)
  match Jit.match_atomic a2 k168 with
  | Fail -> plFail alt | Slow -> p21_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c2_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k169 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k170 (fun alt -> flush_wakeups (fun alt -> p21_c2_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c2_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  lub(V0,any,any):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: any *)
  match Jit.match_atomic a1 k171 with
  | Fail -> plFail alt | Slow -> p21_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: any *)
  match Jit.match_atomic a2 k172 with
  | Fail -> plFail alt | Slow -> p21_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c3_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 k173 (fun alt -> Jit.unify a2 k174 (fun alt -> flush_wakeups (fun alt -> p21_c3_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c3_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 4:  lub(uninit,uninit,uninit):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: uninit *)
  match Jit.match_atomic a0 k175 with
  | Fail -> plFail alt | Slow -> p21_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: uninit *)
  match Jit.match_atomic a1 k176 with
  | Fail -> plFail alt | Slow -> p21_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: uninit *)
  match Jit.match_atomic a2 k177 with
  | Fail -> plFail alt | Slow -> p21_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 k178 (fun alt -> Jit.unify a1 k179 (fun alt -> Jit.unify a2 k180 (fun alt -> flush_wakeups (fun alt -> p21_c4_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c4_body (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  lub(ground,ground,ground):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: ground *)
  match Jit.match_atomic a0 k181 with
  | Fail -> plFail alt | Slow -> p21_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: ground *)
  match Jit.match_atomic a1 k182 with
  | Fail -> plFail alt | Slow -> p21_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: ground *)
  match Jit.match_atomic a2 k183 with
  | Fail -> plFail alt | Slow -> p21_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 k184 (fun alt -> Jit.unify a1 k185 (fun alt -> Jit.unify a2 k186 (fun alt -> flush_wakeups (fun alt -> p21_c5_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c5_body (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  lub(uninit,ground,any):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c6_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: uninit *)
  match Jit.match_atomic a0 k187 with
  | Fail -> plFail alt | Slow -> p21_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: ground *)
  match Jit.match_atomic a1 k188 with
  | Fail -> plFail alt | Slow -> p21_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: any *)
  match Jit.match_atomic a2 k189 with
  | Fail -> plFail alt | Slow -> p21_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 k190 (fun alt -> Jit.unify a1 k191 (fun alt -> Jit.unify a2 k192 (fun alt -> flush_wakeups (fun alt -> p21_c6_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c6_body (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 7:  lub(ground,uninit,any):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c7 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c7_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: ground *)
  match Jit.match_atomic a0 k193 with
  | Fail -> plFail alt | Slow -> p21_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: uninit *)
  match Jit.match_atomic a1 k194 with
  | Fail -> plFail alt | Slow -> p21_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: any *)
  match Jit.match_atomic a2 k195 with
  | Fail -> plFail alt | Slow -> p21_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c7_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 k196 (fun alt -> Jit.unify a1 k197 (fun alt -> Jit.unify a2 k198 (fun alt -> flush_wakeups (fun alt -> p21_c7_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c7_body (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))


(* ==========================================================================
   user:lub_call/5

   %% clause 0:  lub_call(V0,V1,V2,V3,V4):-V0>V1,!.
   %% clause 1:  lub_call(V0,V1,V2,V3,V4):-V0=<V1,!,arg(V0,V2,V6),arg(V0,V3,V7),arg(V0,V4,V8),lub(V6,V7,V8),V5isV0+1,lub_call(V5,V1,V2,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p64 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> (match !pending_wakeups with _ :: _ -> p64_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p64_c1 a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Not_int -> None) with
    | Some true -> cc alt
    | Some false -> p64_c1 a0 a1 a2 a3 a4 ctx cc alt
    | None -> p64_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p64_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)))

(* clause 0:  lub_call(V0,V1,V2,V3,V4):-V0>V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p64_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p64_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p64_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p64_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p64_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p64_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk388 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk388 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k389 v1) in let n1 = (BasicArithmetic.num ~me:k389 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k389 n1 (>) n2 then kk388 alt else plFail alt) in general ()))

(* clause 1:  lub_call(V0,V1,V2,V3,V4):-V0=<V1,!,arg(V0,V2,V6),arg(V0,V3,V7),arg(V0,V4,V8),lub(V6,V7,V8),V5isV0+1,lub_call(V5,V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p64_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p64_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p64_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p64_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p64_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p64_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in 
  (let kk396 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk395 = (fun alt ->
      (let kk394 = (fun alt ->
      (let kk393 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v6) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk390 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p64 (v5) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k392) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk390 alt | _ -> flush_wakeups kk390 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k391 in o202 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk390 alt | _ -> flush_wakeups kk390 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) in (if s206 [| v0; v4; v8 |] ctx alt then (match !pending_wakeups with [] -> kk393 alt | _ -> flush_wakeups kk393 alt) else plFail alt))) in (if s206 [| v0; v3; v7 |] ctx alt then (match !pending_wakeups with [] -> kk394 alt | _ -> flush_wakeups kk394 alt) else plFail alt))) in (if s206 [| v0; v2; v6 |] ctx alt then (match !pending_wakeups with [] -> kk395 alt | _ -> flush_wakeups kk395 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk395 = (fun alt ->
      (let kk394 = (fun alt ->
      (let kk393 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v6) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk390 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p64 (v5) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k392) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk390 alt | _ -> flush_wakeups kk390 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k391 in o202 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk390 alt | _ -> flush_wakeups kk390 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) in (if s206 [| v0; v4; v8 |] ctx alt then (match !pending_wakeups with [] -> kk393 alt | _ -> flush_wakeups kk393 alt) else plFail alt))) in (if s206 [| v0; v3; v7 |] ctx alt then (match !pending_wakeups with [] -> kk394 alt | _ -> flush_wakeups kk394 alt) else plFail alt))) in (if s206 [| v0; v2; v6 |] ctx alt then (match !pending_wakeups with [] -> kk395 alt | _ -> flush_wakeups kk395 alt) else plFail alt))), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk396 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k397 v1) in let n1 = (BasicArithmetic.num ~me:k397 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k397 n1 (<=) n2 then kk396 alt else plFail alt) in general ()))


(* ==========================================================================
   user:lub_call/3

   %% clause 0:  lub_call(V0,V1,V2):-functor(V0,V4,V3),functor(V1,V4,V3),functor(V2,V4,V3),lub_call(1,V3,V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p62 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p62_c0 a0 a1 a2 ctx cc alt

(* clause 0:  lub_call(V0,V1,V2):-functor(V0,V4,V3),functor(V1,V4,V3),functor(V2,V4,V3),lub_call(1,V3,V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p62_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p62_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p62_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p62_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p62_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p62_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (let kk387 = (fun alt ->
      (let kk386 = (fun alt ->
      (let kk385 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p64 (k384) (v3) (v0) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if s24 [| v2; v4; v3 |] ctx alt then (match !pending_wakeups with [] -> kk385 alt | _ -> flush_wakeups kk385 alt) else plFail alt))) in (if s24 [| v1; v4; v3 |] ctx alt then (match !pending_wakeups with [] -> kk386 alt | _ -> flush_wakeups kk386 alt) else plFail alt))) in (if s24 [| v0; v4; v3 |] ctx alt then (match !pending_wakeups with [] -> kk387 alt | _ -> flush_wakeups kk387 alt) else plFail alt))


(* ==========================================================================
   user:get/3

   %% clause 0:  get(node(V0,V1,V2,V3),V4,V5):-get(V0,V1,V2,V3,V4,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p31 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p31_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("node", 4) -> p31_c0 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  get(node(V0,V1,V2,V3),V4,V5):-get(V0,V1,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p31_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p31_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: node(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("node", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "node" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p31_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V4 *)
  let v4 = a1 in
  (* arg 3: V5 *)
  let v5 = a2 in
  p31_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p31_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 v4 (fun alt -> Jit.unify a2 v5 (fun alt -> flush_wakeups (fun alt -> p31_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p31_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p53 (v0) (v1) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:get/6

   %% clause 0:  get(V0,V1,V2,V3,V4,V1):-V4=V0,!.
   %% clause 1:  get(V0,V1,V2,V3,V4,V5):-compare(V6,V4,V0),get(V6,V4,V5,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p53 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p53_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p53_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  get(V0,V1,V2,V3,V4,V1):-V4=V0,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V1 *)
  match Jit.unify_sync v1 a5 with
  | Fail -> plFail alt | Slow -> p53_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p53_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v1 (fun alt -> flush_wakeups (fun alt -> p53_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk318 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (if pl_unify v4 v0 ctx alt then (match !pending_wakeups with [] -> kk318 alt | _ -> flush_wakeups kk318 alt) else plFail alt))

(* clause 1:  get(V0,V1,V2,V3,V4,V5):-compare(V6,V4,V0),get(V6,V4,V5,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  p53_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p53_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c1_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r145 [| v6; v4; v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v6) (v4) (v5) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:get/5

   %% clause 0:  get(<,V0,V1,V2,V3):-get(V2,V0,V1).
   %% clause 1:  get(>,V0,V1,V2,V3):-get(V3,V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p15 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p15_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p15_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Atom s -> (match s with "<" -> p15_c0 a0 a1 a2 a3 a4 ctx cc alt | ">" -> p15_c1 a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  get(<,V0,V1,V2,V3):-get(V2,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atomic a0 k141 with
  | Fail -> plFail alt | Slow -> p15_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  p15_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 k142 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> flush_wakeups (fun alt -> p15_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p31 (v2) (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  get(>,V0,V1,V2,V3):-get(V3,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 k143 with
  | Fail -> plFail alt | Slow -> p15_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  p15_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 k144 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> flush_wakeups (fun alt -> p15_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p31 (v3) (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:set/4

   %% clause 0:  set(leaf,V0,V1,node(V0,V1,leaf,leaf)).
   %% clause 1:  set(node(V0,V1,V2,V3),V4,V5,node(V0,V6,V7,V8)):-compare(V9,V4,V0),set_2(V9,V4,V5,V1,V2,V3,V6,V7,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p59 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p59_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p59_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Atom s -> (match s with "leaf" -> p59_c0 a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("node", 4) -> p59_c1 a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  set(leaf,V0,V1,node(V0,V1,leaf,leaf)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p59_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p59_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: leaf *)
  match Jit.match_atomic a0 k369 with
  | Fail -> plFail alt | Slow -> p59_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: node(V0,V1,leaf,leaf) *)
  let st = match pl_deref a3 with
    | `CompoundN ("node", xs) when Array.length xs = 4 ->
        (let x370 = xs.(0) in let x371 = xs.(1) in let x372 = xs.(2) in let x374 = xs.(3) in
        match Jit.unify_sync v0 x370 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x371 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x372 k373 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x374 k375 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "node" [| v0; v1; k376; k377 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "node" 4 in
  match st with
  | Fail -> plFail alt | Slow -> p59_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p59_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p59_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k378 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 ((pl_callable "node" [| v0; v1; k379; k380 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p59_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p59_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  set(node(V0,V1,V2,V3),V4,V5,node(V0,V6,V7,V8)):-compare(V9,V4,V0),set_2(V9,V4,V5,V1,V2,V3,V6,V7,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p59_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p59_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: node(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("node", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "node" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p59_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V4 *)
  let v4 = a1 in
  (* arg 3: V5 *)
  let v5 = a2 in
  (* arg 4: node(V0,V6,V7,V8) *)
  let st, v6, v7, v8 = match pl_deref a3 with
    | `CompoundN ("node", xs) when Array.length xs = 4 ->
        (let x381 = xs.(0) in let v6 = xs.(1) in let v7 = xs.(2) in let v8 = xs.(3) in
        match Jit.unify_sync v0 x381 with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v6, v7, v8))
    | `V _ as v ->
        let v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "node" [| v0; v6; v7; v8 |]) :> plTerm), v6, v7, v8)
    | t -> (Jit.compound_mismatch t "node" 4, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p59_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p59_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p59_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 v4 (fun alt -> Jit.unify a2 v5 (fun alt -> Jit.unify a3 ((pl_callable "node" [| v0; v6; v7; v8 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p59_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p59_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v9 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r145 [| v9; v4; v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v9) (v4) (v5) (v1) (v2) (v3) (v6) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:set_2/9

   %% clause 0:  set_2(<,V0,V1,V2,V3,V4,V2,V5,V4):-set(V3,V0,V1,V5).
   %% clause 1:  set_2(=,V0,V1,V2,V3,V4,V1,V3,V4).
   %% clause 2:  set_2(>,V0,V1,V2,V3,V4,V2,V3,V5):-set(V4,V0,V1,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p12 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p12_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p12_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p12_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p12_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | "=" -> p12_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | ">" -> p12_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  set_2(<,V0,V1,V2,V3,V4,V2,V5,V4):-set(V3,V0,V1,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atomic a0 k133 with
  | Fail -> plFail alt | Slow -> p12_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V2 *)
  match Jit.unify_sync v2 a6 with
  | Fail -> plFail alt | Slow -> p12_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: V4 *)
  match Jit.unify_sync v4 a8 with
  | Fail -> plFail alt | Slow -> p12_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p12_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 k134 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v2 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 v4 (fun alt -> flush_wakeups (fun alt -> p12_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p59 (v3) (v0) (v1) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  set_2(=,V0,V1,V2,V3,V4,V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atomic a0 k135 with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V1 *)
  match Jit.unify_sync v1 a6 with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 8: V3 *)
  match Jit.unify_sync v3 a7 with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 9: V4 *)
  match Jit.unify_sync v4 a8 with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p12_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k136 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v1 (fun alt -> Jit.unify a7 v3 (fun alt -> Jit.unify a8 v4 (fun alt -> flush_wakeups (fun alt -> p12_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  set_2(>,V0,V1,V2,V3,V4,V2,V3,V5):-set(V4,V0,V1,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 k137 with
  | Fail -> plFail alt | Slow -> p12_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V2 *)
  match Jit.unify_sync v2 a6 with
  | Fail -> plFail alt | Slow -> p12_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 8: V3 *)
  match Jit.unify_sync v3 a7 with
  | Fail -> plFail alt | Slow -> p12_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 9: V5 *)
  let v5 = a8 in
  p12_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 k138 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v2 (fun alt -> Jit.unify a7 v3 (fun alt -> Jit.unify a8 v5 (fun alt -> flush_wakeups (fun alt -> p12_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c2_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p59 (v4) (v0) (v1) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:table_command/3

   %% clause 0:  table_command(get(V1,V0),V2,V2):-get(V2,V1,V0).
   %% clause 1:  table_command(set(V1,V0),V2,V3):-set(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p63 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p63_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p63_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("get", 2) -> p63_c0 a0 a1 a2 ctx cc alt | ("set", 2) -> p63_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  table_command(get(V1,V0),V2,V2):-get(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p63_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p63_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: get(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("get", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "get" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "get" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p63_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V2 *)
  match Jit.unify_sync v2 a2 with
  | Fail -> plFail alt | Slow -> p63_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p63_c0_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p63_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "get" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p63_c0_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p63_c0_body v1 v0 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p31 (v2) (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  table_command(set(V1,V0),V2,V3):-set(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p63_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p63_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: set(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("set", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "set" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "set" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p63_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p63_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p63_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "set" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p63_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p63_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p59 (v2) (v1) (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:update_table/6

   %% clause 0:  update_table(V1/V0,V2,V3,V4,V5,V6):-table_command(get(V1/V0,V9),V3,V8),lub_call(V9,V2,V7),V9\==V7,!,table_command(set(V1/V0,V7),V8,V4),V6isV5+1,true.
   %% clause 1:  update_table(V1/V0,V2,V3,V3,V4,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p28 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p28_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("/", 2) -> p28_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  update_table(V1/V0,V2,V3,V4,V5,V6):-table_command(get(V1/V0,V9),V3,V8),lub_call(V9,V2,V7),V9\==V7,!,table_command(set(V1/V0,V7),V8,V4),V6isV5+1,true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V1/V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("/", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "/" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "/" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p28_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  (* arg 6: V6 *)
  let v6 = a5 in
  p28_c0_body v1 v0 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "/" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> flush_wakeups (fun alt -> p28_c0_body v1 v0 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p28_c0_body v1 v0 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "get" [| ((pl_callable "/" [| v1; v0 |]) :> plTerm); v9 |]) :> plTerm)) (v3) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p62 (v9) (v2) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk238 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "set" [| ((pl_callable "/" [| v1; v0 |]) :> plTerm); v7 |]) :> plTerm)) (v8) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (match (try Some (Z.add (Jit.int_of v5) k237) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = k236 in o202 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "set" [| ((pl_callable "/" [| v1; v0 |]) :> plTerm); v7 |]) :> plTerm)) (v8) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (match (try Some (Z.add (Jit.int_of v5) k237) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = k236 in o202 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) alt) alt else plFail alt)), cp)))) in (if s239 [| v9; v7 |] ctx alt then (match !pending_wakeups with [] -> kk238 alt | _ -> flush_wakeups kk238 alt) else plFail alt))) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  update_table(V1/V0,V2,V3,V3,V4,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V1/V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("/", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "/" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "/" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p28_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V3 *)
  match Jit.unify_sync v3 a3 with
  | Fail -> plFail alt | Slow -> p28_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V4 *)
  match Jit.unify_sync v4 a5 with
  | Fail -> plFail alt | Slow -> p28_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p28_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "/" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p28_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p28_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:filter_dups/3

   %% clause 0:  filter_dups([],V0,V1):-!,V0=V1.
   %% clause 1:  filter_dups([V6-V5,V4-V3,V2-V1|V0],V7,V8):-((V6==V4,V4==V2),V7=V12),(!,V12=V11),filter_dups([V4-V10,V2-V9|V0],V11,V8).
   %% clause 2:  filter_dups([V4-V3,V2-V1|V0],V5,V6):-(V4==V2,V5=V9),(!,V9=V8),V8=[V4|V7],filter_dups(V0,V7,V6).
   %% clause 3:  filter_dups([V2-V1|V0],V3,V4):-(!,V3=V5),filter_dups(V0,V5,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p55 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p55_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p55_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p55_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p55_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> p55_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p55_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p55_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p55_c3 a0 a1 a2 ctx cc alt) alt)) alt)
  | _ -> plFail alt

(* clause 0:  filter_dups([],V0,V1):-!,V0=V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p55_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p55_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p55_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p55_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p55_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p55_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p55_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if pl_unify v0 v1 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if pl_unify v0 v1 ctx alt then cc alt else plFail alt)), cp)))

(* clause 1:  filter_dups([V6-V5,V4-V3,V2-V1|V0],V7,V8):-((V6==V4,V4==V2),V7=V12),(!,V12=V11),filter_dups([V4-V10,V2-V9|V0],V11,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p55_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p55_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [V6-V5,V4-V3,V2-V1|V0] *)
  let st, v6, v5, v4, v3, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h332 = head_of_CONS c and t333 = tail_of_CONS c in
        let st, v6, v5 = match pl_deref h332 with
          | `Pair (v6, v5) ->
              (Ok, v6, v5)
          | `V _ as v ->
              let v6 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v6; v5 |]) :> plTerm); (Ok, v6, v5)
          | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v4, v3, v2, v1, v0 = match pl_deref t333 with
          | #is_CONS as c ->
              (let h334 = head_of_CONS c and t335 = tail_of_CONS c in
              let st, v4, v3 = match pl_deref h334 with
                | `Pair (v4, v3) ->
                    (Ok, v4, v3)
                | `V _ as v ->
                    let v4 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v4; v3 |]) :> plTerm); (Ok, v4, v3)
                | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v2, v1, v0 = match pl_deref t335 with
                | #is_CONS as c ->
                    (let h336 = head_of_CONS c and v0 = tail_of_CONS c in
                    let st, v2, v1 = match pl_deref h336 with
                      | `Pair (v2, v1) ->
                          (Ok, v2, v1)
                      | `V _ as v ->
                          let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
                      | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    (Ok, v2, v1, v0))
                | `V _ as v ->
                    let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v4, v3, v2, v1, v0))
          | `V _ as v ->
              let v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v4; v3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0)); (Ok, v4, v3, v2, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v6, v5, v4, v3, v2, v1, v0))
    | `V _ as v ->
        let v6 = plFreshVar () and v5 = plFreshVar () and v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v6; v5 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v4; v3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0))); (Ok, v6, v5, v4, v3, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p55_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V7 *)
  let v7 = a1 in
  (* arg 3: V8 *)
  let v8 = a2 in
  p55_c1_body v6 v5 v4 v3 v2 v1 v0 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p55_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 (Jit.cons ((pl_callable "-" [| v6; v5 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v4; v3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0))) (fun alt -> Jit.unify a1 v7 (fun alt -> Jit.unify a2 v8 (fun alt -> flush_wakeups (fun alt -> p55_c1_body v6 v5 v4 v3 v2 v1 v0 v7 v8 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p55_c1_body v6 v5 v4 v3 v2 v1 v0 v7 v8 (ctx:pl_context) cc alt =
  let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
  (let kk331 = (fun alt ->
      (let kk329 = (fun alt ->
      (let kk328 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk327 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 ((Jit.cons ((pl_callable "-" [| v4; v10 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v9 |]) :> plTerm) v0))) (v11) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v12 v11 ctx alt then (match !pending_wakeups with [] -> kk327 alt | _ -> flush_wakeups kk327 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk327 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 ((Jit.cons ((pl_callable "-" [| v4; v10 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v9 |]) :> plTerm) v0))) (v11) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v12 v11 ctx alt then (match !pending_wakeups with [] -> kk327 alt | _ -> flush_wakeups kk327 alt) else plFail alt))), cp)))) in (if pl_unify v7 v12 ctx alt then (match !pending_wakeups with [] -> kk328 alt | _ -> flush_wakeups kk328 alt) else plFail alt))) in (if s330 [| v4; v2 |] ctx alt then (match !pending_wakeups with [] -> kk329 alt | _ -> flush_wakeups kk329 alt) else plFail alt))) in (if s330 [| v6; v4 |] ctx alt then (match !pending_wakeups with [] -> kk331 alt | _ -> flush_wakeups kk331 alt) else plFail alt))

(* clause 2:  filter_dups([V4-V3,V2-V1|V0],V5,V6):-(V4==V2,V5=V9),(!,V9=V8),V8=[V4|V7],filter_dups(V0,V7,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p55_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p55_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [V4-V3,V2-V1|V0] *)
  let st, v4, v3, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h341 = head_of_CONS c and t342 = tail_of_CONS c in
        let st, v4, v3 = match pl_deref h341 with
          | `Pair (v4, v3) ->
              (Ok, v4, v3)
          | `V _ as v ->
              let v4 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v4; v3 |]) :> plTerm); (Ok, v4, v3)
          | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v2, v1, v0 = match pl_deref t342 with
          | #is_CONS as c ->
              (let h343 = head_of_CONS c and v0 = tail_of_CONS c in
              let st, v2, v1 = match pl_deref h343 with
                | `Pair (v2, v1) ->
                    (Ok, v2, v1)
                | `V _ as v ->
                    let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
                | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v2, v1, v0))
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v4, v3, v2, v1, v0))
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v4; v3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0)); (Ok, v4, v3, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p55_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V5 *)
  let v5 = a1 in
  (* arg 3: V6 *)
  let v6 = a2 in
  p55_c2_body v4 v3 v2 v1 v0 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p55_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 (Jit.cons ((pl_callable "-" [| v4; v3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0)) (fun alt -> Jit.unify a1 v5 (fun alt -> Jit.unify a2 v6 (fun alt -> flush_wakeups (fun alt -> p55_c2_body v4 v3 v2 v1 v0 v5 v6 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p55_c2_body v4 v3 v2 v1 v0 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  (let kk340 = (fun alt ->
      (let kk339 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk338 = (fun alt ->
      (let kk337 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 (v0) (v7) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v8 (Jit.cons v4 v7) ctx alt then (match !pending_wakeups with [] -> kk337 alt | _ -> flush_wakeups kk337 alt) else plFail alt))) in (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk338 alt | _ -> flush_wakeups kk338 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk338 = (fun alt ->
      (let kk337 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 (v0) (v7) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v8 (Jit.cons v4 v7) ctx alt then (match !pending_wakeups with [] -> kk337 alt | _ -> flush_wakeups kk337 alt) else plFail alt))) in (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk338 alt | _ -> flush_wakeups kk338 alt) else plFail alt))), cp)))) in (if pl_unify v5 v9 ctx alt then (match !pending_wakeups with [] -> kk339 alt | _ -> flush_wakeups kk339 alt) else plFail alt))) in (if s330 [| v4; v2 |] ctx alt then (match !pending_wakeups with [] -> kk340 alt | _ -> flush_wakeups kk340 alt) else plFail alt))

(* clause 3:  filter_dups([V2-V1|V0],V3,V4):-(!,V3=V5),filter_dups(V0,V5,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p55_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p55_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [V2-V1|V0] *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h345 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref h345 with
          | `Pair (v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v1, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p55_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V3 *)
  let v3 = a1 in
  (* arg 3: V4 *)
  let v4 = a2 in
  p55_c3_body v2 v1 v0 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p55_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0) (fun alt -> Jit.unify a1 v3 (fun alt -> Jit.unify a2 v4 (fun alt -> flush_wakeups (fun alt -> p55_c3_body v2 v1 v0 v3 v4 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p55_c3_body v2 v1 v0 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk344 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 (v0) (v5) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk344 alt | _ -> flush_wakeups kk344 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk344 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 (v0) (v5) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk344 alt | _ -> flush_wakeups kk344 alt) else plFail alt))), cp)))


(* ==========================================================================
   user:filter_dups/2

   %% clause 0:  filter_dups(V1,V0):-filter_dups(V1,V0,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p8_c0 a0 a1 ctx cc alt

(* clause 0:  filter_dups(V1,V0):-filter_dups(V1,V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p8_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p8_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p55 (v1) (v0) (Jit.nil) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:goal_dupset_varbag/3

   %% clause 0:  goal_dupset_varbag(V0,V1,V2):-varbag(V0,V2),make_key(V2,V4),keysort(V4,V3),filter_dups(V3,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p41 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p41_c0 a0 a1 a2 ctx cc alt

(* clause 0:  goal_dupset_varbag(V0,V1,V2):-varbag(V0,V2),make_key(V2,V4),keysort(V4,V3),filter_dups(V3,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p41_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p41_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p41_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p41_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p41_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p41_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r273 [| v4; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v3) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:goal_dupset/2

   %% clause 0:  goal_dupset(V1,V0):-goal_dupset_varbag(V1,V0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p3_c0 a0 a1 ctx cc alt

(* clause 0:  goal_dupset(V1,V0):-goal_dupset_varbag(V1,V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p3_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p3_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p41 (v1) (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:unify_p/1

   %% clause 0:  unify_p(V1=V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p35 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p35_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("=", 2) -> p35_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  unify_p(V1=V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p35_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p35_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V1=V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("=", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "=" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "=" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p35_c0_slow a0 ctx cc alt | Ok ->
  p35_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p35_c0_slow a0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "=" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p35_c0_body v1 v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p35_c0_body v1 v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:inv/2

   %% clause 0:  inv(V2,[V1|V0]):-compare(V3,V2,V1),inv_2(V3,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p66 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p66_c0 a0 a1 ctx cc alt

(* clause 0:  inv(V2,[V1|V0]):-compare(V3,V2,V1),inv_2(V3,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p66_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p66_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V2 *)
  let v2 = a0 in
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p66_c0_slow a0 a1 ctx cc alt | Ok ->
  p66_c0_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p66_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p66_c0_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p66_c0_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r145 [| v3; v2; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p43 (v3) (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:inv_2/3

   %% clause 0:  inv_2(=,V0,V1).
   %% clause 1:  inv_2(>,V0,V1):-inv(V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p43 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p43_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p43_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> (match s with "=" -> p43_c0 a0 a1 a2 ctx cc alt | ">" -> p43_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  inv_2(=,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p43_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p43_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atomic a0 k275 with
  | Fail -> plFail alt | Slow -> p43_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p43_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p43_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k276 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p43_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p43_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  inv_2(>,V0,V1):-inv(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p43_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p43_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 k277 with
  | Fail -> plFail alt | Slow -> p43_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p43_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p43_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k278 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p43_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p43_c1_body v0 v1 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p66 (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:membership_flag/3

   %% clause 0:  membership_flag(V0,V1,yes):-inv(V0,V1),!.
   %% clause 1:  membership_flag(V0,V1,no).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p20 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  membership_flag(V0,V1,yes):-inv(V0,V1),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: yes *)
  match Jit.match_atomic a2 k159 with
  | Fail -> plFail alt | Slow -> p20_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 k160 (fun alt -> flush_wakeups (fun alt -> p20_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c0_body v0 v1 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p66 (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)

(* clause 1:  membership_flag(V0,V1,no). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: no *)
  match Jit.match_atomic a2 k161 with
  | Fail -> plFail alt | Slow -> p20_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 k162 (fun alt -> flush_wakeups (fun alt -> p20_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c1_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:subsetv/2

   %% clause 0:  subsetv([],V0).
   %% clause 1:  subsetv([V3|V2],[V1|V0]):-compare(V4,V3,V1),subsetv_2(V4,V3,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p44 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p44_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p44_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p44_c0 a0 a1 ctx cc alt
  | #is_CONS -> p44_c1 a0 a1 ctx cc alt
  | _ -> plFail alt

(* clause 0:  subsetv([],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p44_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p44_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p44_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p44_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p44_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p44_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p44_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  subsetv([V3|V2],[V1|V0]):-compare(V4,V3,V1),subsetv_2(V4,V3,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p44_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p44_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V3|V2] *)
  let st, v3, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p44_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p44_c1_slow a0 a1 ctx cc alt | Ok ->
  p44_c1_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p44_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v3 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p44_c1_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p44_c1_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r145 [| v4; v3; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p65 (v4) (v3) (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:subsetv_2/4

   %% clause 0:  subsetv_2(=,V0,V1,V2):-subsetv(V1,V2).
   %% clause 1:  subsetv_2(>,V0,V1,V2):-subsetv([V0|V1],V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p65 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p65_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p65_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Atom s -> (match s with "=" -> p65_c0 a0 a1 a2 a3 ctx cc alt | ">" -> p65_c1 a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  subsetv_2(=,V0,V1,V2):-subsetv(V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p65_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p65_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atomic a0 k398 with
  | Fail -> plFail alt | Slow -> p65_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p65_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p65_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 k399 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p65_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p65_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p44 (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  subsetv_2(>,V0,V1,V2):-subsetv([V0|V1],V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p65_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p65_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 k400 with
  | Fail -> plFail alt | Slow -> p65_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p65_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p65_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 k401 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p65_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p65_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p44 ((Jit.cons v0 v1)) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:ground_flag/3

   %% clause 0:  ground_flag(V0,V1,yes):-varset(V0,V2),subsetv(V2,V1),!.
   %% clause 1:  ground_flag(V0,V1,no).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p67 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p67_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p67_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  ground_flag(V0,V1,yes):-varset(V0,V2),subsetv(V2,V1),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p67_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p67_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: yes *)
  match Jit.match_atomic a2 k402 with
  | Fail -> plFail alt | Slow -> p67_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p67_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p67_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 k403 (fun alt -> flush_wakeups (fun alt -> p67_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p67_c0_body v0 v1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p44 (v2) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  ground_flag(V0,V1,no). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p67_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p67_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: no *)
  match Jit.match_atomic a2 k404 with
  | Fail -> plFail alt | Slow -> p67_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p67_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p67_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 k405 (fun alt -> flush_wakeups (fun alt -> p67_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p67_c1_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:create_argument/6

   %% clause 0:  create_argument(yes,V0,V1,V2,V3,ground):-!.
   %% clause 1:  create_argument(no,yes,no,yes,V0,uninit):-!.
   %% clause 2:  create_argument(no,yes,no,V0,no,uninit):-!.
   %% clause 3:  create_argument(no,yes,V0,no,yes,any):-!.
   %% clause 4:  create_argument(no,yes,yes,V0,V1,any):-!.
   %% clause 5:  create_argument(no,no,V0,V1,V2,any):-!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p9_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c3 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c5 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "no" -> p9_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c3 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c5 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)) alt)) alt) | "yes" -> p9_c0 a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  create_argument(yes,V0,V1,V2,V3,ground):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: yes *)
  match Jit.match_atomic a0 k25 with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: ground *)
  match Jit.match_atomic a5 k26 with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p9_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 k27 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 k28 (fun alt -> flush_wakeups (fun alt -> p9_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  create_argument(no,yes,no,yes,V0,uninit):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: no *)
  match Jit.match_atomic a0 k29 with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: yes *)
  match Jit.match_atomic a1 k30 with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: no *)
  match Jit.match_atomic a2 k31 with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 4: yes *)
  match Jit.match_atomic a3 k32 with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 5: V0 *)
  let v0 = a4 in
  (* arg 6: uninit *)
  match Jit.match_atomic a5 k33 with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p9_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k34 (fun alt -> Jit.unify a1 k35 (fun alt -> Jit.unify a2 k36 (fun alt -> Jit.unify a3 k37 (fun alt -> Jit.unify a4 v0 (fun alt -> Jit.unify a5 k38 (fun alt -> flush_wakeups (fun alt -> p9_c1_body v0 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c1_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  create_argument(no,yes,no,V0,no,uninit):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: no *)
  match Jit.match_atomic a0 k39 with
  | Fail -> plFail alt | Slow -> p9_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: yes *)
  match Jit.match_atomic a1 k40 with
  | Fail -> plFail alt | Slow -> p9_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: no *)
  match Jit.match_atomic a2 k41 with
  | Fail -> plFail alt | Slow -> p9_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  let v0 = a3 in
  (* arg 5: no *)
  match Jit.match_atomic a4 k42 with
  | Fail -> plFail alt | Slow -> p9_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 6: uninit *)
  match Jit.match_atomic a5 k43 with
  | Fail -> plFail alt | Slow -> p9_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p9_c2_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k44 (fun alt -> Jit.unify a1 k45 (fun alt -> Jit.unify a2 k46 (fun alt -> Jit.unify a3 v0 (fun alt -> Jit.unify a4 k47 (fun alt -> Jit.unify a5 k48 (fun alt -> flush_wakeups (fun alt -> p9_c2_body v0 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c2_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  create_argument(no,yes,V0,no,yes,any):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c3 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: no *)
  match Jit.match_atomic a0 k49 with
  | Fail -> plFail alt | Slow -> p9_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: yes *)
  match Jit.match_atomic a1 k50 with
  | Fail -> plFail alt | Slow -> p9_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: no *)
  match Jit.match_atomic a3 k51 with
  | Fail -> plFail alt | Slow -> p9_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 5: yes *)
  match Jit.match_atomic a4 k52 with
  | Fail -> plFail alt | Slow -> p9_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 6: any *)
  match Jit.match_atomic a5 k53 with
  | Fail -> plFail alt | Slow -> p9_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p9_c3_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c3_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k54 (fun alt -> Jit.unify a1 k55 (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 k56 (fun alt -> Jit.unify a4 k57 (fun alt -> Jit.unify a5 k58 (fun alt -> flush_wakeups (fun alt -> p9_c3_body v0 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c3_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 4:  create_argument(no,yes,yes,V0,V1,any):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c4 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c4_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: no *)
  match Jit.match_atomic a0 k59 with
  | Fail -> plFail alt | Slow -> p9_c4_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: yes *)
  match Jit.match_atomic a1 k60 with
  | Fail -> plFail alt | Slow -> p9_c4_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: yes *)
  match Jit.match_atomic a2 k61 with
  | Fail -> plFail alt | Slow -> p9_c4_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  let v0 = a3 in
  (* arg 5: V1 *)
  let v1 = a4 in
  (* arg 6: any *)
  match Jit.match_atomic a5 k62 with
  | Fail -> plFail alt | Slow -> p9_c4_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p9_c4_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c4_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k63 (fun alt -> Jit.unify a1 k64 (fun alt -> Jit.unify a2 k65 (fun alt -> Jit.unify a3 v0 (fun alt -> Jit.unify a4 v1 (fun alt -> Jit.unify a5 k66 (fun alt -> flush_wakeups (fun alt -> p9_c4_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c4_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  create_argument(no,no,V0,V1,V2,any):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c5 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c5_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: no *)
  match Jit.match_atomic a0 k67 with
  | Fail -> plFail alt | Slow -> p9_c5_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: no *)
  match Jit.match_atomic a1 k68 with
  | Fail -> plFail alt | Slow -> p9_c5_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: any *)
  match Jit.match_atomic a5 k69 with
  | Fail -> plFail alt | Slow -> p9_c5_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p9_c5_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c5_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 k70 (fun alt -> Jit.unify a1 k71 (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 k72 (fun alt -> flush_wakeups (fun alt -> p9_c5_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c5_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))


(* ==========================================================================
   user:create_new_call/9

   %% clause 0:  create_new_call(V0,V1,V2,V3,V4,V5,V6,V7,V8):-V0>V1,!.
   %% clause 1:  create_new_call(V0,V1,V2,V3,V4,V5,V6,V7,V8):-V0=<V1,!,arg(V0,V7,V16),arg(V0,V8,V15),ground_flag(V16,V2,V10),membership_flag(V16,V3,V11),membership_flag(V16,V4,V12),membership_flag(V16,V5,V13),membership_flag(V16,V6,V14),create_argument(V10,V11,V12,V13,V14,V15),V9isV0+1,create_new_call(V9,V1,V2,V3,V4,V5,V6,V7,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p37 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> (match !pending_wakeups with _ :: _ -> p37_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p37_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in let v5 = a5 in let v6 = a6 in let v7 = a7 in let v8 = a8 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Not_int -> None) with
    | Some true -> cc alt
    | Some false -> p37_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt
    | None -> p37_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p37_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)))

(* clause 0:  create_new_call(V0,V1,V2,V3,V4,V5,V6,V7,V8):-V0>V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  p37_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> flush_wakeups (fun alt -> p37_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p37_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (let kk249 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk249 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k250 v1) in let n1 = (BasicArithmetic.num ~me:k250 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k250 n1 (>) n2 then kk249 alt else plFail alt) in general ()))

(* clause 1:  create_new_call(V0,V1,V2,V3,V4,V5,V6,V7,V8):-V0=<V1,!,arg(V0,V7,V16),arg(V0,V8,V15),ground_flag(V16,V2,V10),membership_flag(V16,V3,V11),membership_flag(V16,V4,V12),membership_flag(V16,V5,V13),membership_flag(V16,V6,V14),create_argument(V10,V11,V12,V13,V14,V15),V9isV0+1,create_new_call(V9,V1,V2,V3,V4,V5,V6,V7,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  p37_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> flush_wakeups (fun alt -> p37_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p37_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v9 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in let v15 = plFreshVar () in let v16 = plFreshVar () in 
  (let kk256 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk255 = (fun alt ->
      (let kk254 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p67 (v16) (v2) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v3) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v4) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v5) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v6) (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v10) (v11) (v12) (v13) (v14) (v15) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk251 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 (v9) (v1) (v2) (v3) (v4) (v5) (v6) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k253) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v9 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk251 alt | _ -> flush_wakeups kk251 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k252 in o202 ~me:Jit.me_is n1 n2) in if pl_unify v9 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk251 alt | _ -> flush_wakeups kk251 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if s206 [| v0; v8; v15 |] ctx alt then (match !pending_wakeups with [] -> kk254 alt | _ -> flush_wakeups kk254 alt) else plFail alt))) in (if s206 [| v0; v7; v16 |] ctx alt then (match !pending_wakeups with [] -> kk255 alt | _ -> flush_wakeups kk255 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk255 = (fun alt ->
      (let kk254 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p67 (v16) (v2) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v3) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v4) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v5) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v6) (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v10) (v11) (v12) (v13) (v14) (v15) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk251 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 (v9) (v1) (v2) (v3) (v4) (v5) (v6) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k253) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v9 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk251 alt | _ -> flush_wakeups kk251 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k252 in o202 ~me:Jit.me_is n1 n2) in if pl_unify v9 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk251 alt | _ -> flush_wakeups kk251 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if s206 [| v0; v8; v15 |] ctx alt then (match !pending_wakeups with [] -> kk254 alt | _ -> flush_wakeups kk254 alt) else plFail alt))) in (if s206 [| v0; v7; v16 |] ctx alt then (match !pending_wakeups with [] -> kk255 alt | _ -> flush_wakeups kk255 alt) else plFail alt))), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk256 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k257 v1) in let n1 = (BasicArithmetic.num ~me:k257 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k257 n1 (<=) n2 then kk256 alt else plFail alt) in general ()))


(* ==========================================================================
   user:intersectv/3

   %% clause 0:  intersectv([],V0,[]).
   %% clause 1:  intersectv([V1|V0],V2,V3):-intersectv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p40 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p40_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p40_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p40_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p40_c1 a0 a1 a2 ctx cc alt
  | _ -> plFail alt

(* clause 0:  intersectv([],V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p40_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p40_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p40_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p40_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p40_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p40_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 Jit.nil (fun alt -> flush_wakeups (fun alt -> p40_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p40_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  intersectv([V1|V0],V2,V3):-intersectv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p40_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p40_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p40_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p40_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p40_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p40_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p40_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v2) (v1) (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:intersectv_2/4

   %% clause 0:  intersectv_2([],V0,V1,[]).
   %% clause 1:  intersectv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),intersectv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p16 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p16_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p16_c0 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p16_c1 a0 a1 a2 a3 ctx cc alt
  | _ -> plFail alt

(* clause 0:  intersectv_2([],V0,V1,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [] *)
  match Jit.match_atomic a3 Jit.nil with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p16_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 Jit.nil (fun alt -> flush_wakeups (fun alt -> p16_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  intersectv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),intersectv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p16_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p16_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r145 [| v5; v2; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:intersectv_3/6

   %% clause 0:  intersectv_3(<,V0,V1,V2,V3,V4):-intersectv_2(V1,V2,V3,V4).
   %% clause 1:  intersectv_3(=,V0,V1,V2,V3,[V0|V4]):-intersectv(V1,V3,V4).
   %% clause 2:  intersectv_3(>,V0,V1,V2,V3,V4):-intersectv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p5_c0 a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p5_c1 a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p5_c2 a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  intersectv_3(<,V0,V1,V2,V3,V4):-intersectv_2(V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atomic a0 k13 with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  p5_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k14 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  intersectv_3(=,V0,V1,V2,V3,[V0|V4]):-intersectv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atomic a0 k15 with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h16 = head_of_CONS c and v4 = tail_of_CONS c in
        match Jit.unify_sync v0 h16 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p5_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k17 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p5_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  intersectv_3(>,V0,V1,V2,V3,V4):-intersectv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 k18 with
  | Fail -> plFail alt | Slow -> p5_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  p5_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k19 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p5_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v3) (v0) (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:filter_vars/4

   %% clause 0:  filter_vars(V0,V1,V2,V3):-(V0=<0,V2=V4),!,V4=V3.
   %% clause 1:  filter_vars(V0,V1,V2,V3):-(V0>0,V2=V7),(!,V7=V6),(arg(V0,V1,V4),V6=V5),filter_vars_arg(V0,V1,V4,V5,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p39 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p39_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  filter_vars(V0,V1,V2,V3):-(V0=<0,V2=V4),!,V4=V3. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p39_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p39_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p39_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p39_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p39_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p39_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (let kk261 = (fun alt ->
      (let kk260 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if pl_unify v4 v3 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if pl_unify v4 v3 ctx alt then cc alt else plFail alt)), cp)))) in (if pl_unify v2 v4 ctx alt then (match !pending_wakeups with [] -> kk260 alt | _ -> flush_wakeups kk260 alt) else plFail alt))) in (match (try Some (Z.compare (Jit.int_of v0) k264) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk261 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = k263 in let n1 = (BasicArithmetic.num ~me:k262 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k262 n1 (<=) n2 then kk261 alt else plFail alt) in general ()))

(* clause 1:  filter_vars(V0,V1,V2,V3):-(V0>0,V2=V7),(!,V7=V6),(arg(V0,V1,V4),V6=V5),filter_vars_arg(V0,V1,V4,V5,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p39_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p39_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p39_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p39_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p39_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p39_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  (let kk269 = (fun alt ->
      (let kk268 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk267 = (fun alt ->
      (let kk266 = (fun alt ->
      (let kk265 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 (v0) (v1) (v4) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v6 v5 ctx alt then (match !pending_wakeups with [] -> kk265 alt | _ -> flush_wakeups kk265 alt) else plFail alt))) in (if s206 [| v0; v1; v4 |] ctx alt then (match !pending_wakeups with [] -> kk266 alt | _ -> flush_wakeups kk266 alt) else plFail alt))) in (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk267 alt | _ -> flush_wakeups kk267 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk267 = (fun alt ->
      (let kk266 = (fun alt ->
      (let kk265 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 (v0) (v1) (v4) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v6 v5 ctx alt then (match !pending_wakeups with [] -> kk265 alt | _ -> flush_wakeups kk265 alt) else plFail alt))) in (if s206 [| v0; v1; v4 |] ctx alt then (match !pending_wakeups with [] -> kk266 alt | _ -> flush_wakeups kk266 alt) else plFail alt))) in (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk267 alt | _ -> flush_wakeups kk267 alt) else plFail alt))), cp)))) in (if pl_unify v2 v7 ctx alt then (match !pending_wakeups with [] -> kk268 alt | _ -> flush_wakeups kk268 alt) else plFail alt))) in (match (try Some (Z.compare (Jit.int_of v0) k272) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk269 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = k271 in let n1 = (BasicArithmetic.num ~me:k270 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k270 n1 (>) n2 then kk269 alt else plFail alt) in general ()))

(* ==========================================================================
   user:filter_vars_arg/5

   %% clause 0:  filter_vars_arg(V0,V1,V2,V3,V4):-(var(V2),V3=V9),(!,V9=V8),V8=[V2|V7],(V5isV0-1,V7=V6),filter_vars(V5,V1,V6,V4).
   %% clause 1:  filter_vars_arg(V0,V1,V2,V3,V4):-(nonvar(V2),V3=V8),(!,V8=V7),(V5isV0-1,V7=V6),filter_vars(V5,V1,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p68 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p68_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p68_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)

(* clause 0:  filter_vars_arg(V0,V1,V2,V3,V4):-(var(V2),V3=V9),(!,V9=V8),V8=[V2|V7],(V5isV0-1,V7=V6),filter_vars(V5,V1,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p68_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p68_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p68_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p68_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p68_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p68_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  (let kk414 = (fun alt ->
      (let kk413 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk412 = (fun alt ->
      (let kk411 = (fun alt ->
      (let kk407 = (fun alt ->
      (let kk406 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v5) (v1) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk406 alt | _ -> flush_wakeups kk406 alt) else plFail alt))) in (match (try Some (Z.sub (Jit.int_of v0) k410) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk407 alt | _ -> flush_wakeups kk407 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k409 in o408 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk407 alt | _ -> flush_wakeups kk407 alt) else plFail alt) in general ()))) in (if pl_unify v8 (Jit.cons v2 v7) ctx alt then (match !pending_wakeups with [] -> kk411 alt | _ -> flush_wakeups kk411 alt) else plFail alt))) in (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk412 alt | _ -> flush_wakeups kk412 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk412 = (fun alt ->
      (let kk411 = (fun alt ->
      (let kk407 = (fun alt ->
      (let kk406 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v5) (v1) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk406 alt | _ -> flush_wakeups kk406 alt) else plFail alt))) in (match (try Some (Z.sub (Jit.int_of v0) k410) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk407 alt | _ -> flush_wakeups kk407 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k409 in o408 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk407 alt | _ -> flush_wakeups kk407 alt) else plFail alt) in general ()))) in (if pl_unify v8 (Jit.cons v2 v7) ctx alt then (match !pending_wakeups with [] -> kk411 alt | _ -> flush_wakeups kk411 alt) else plFail alt))) in (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk412 alt | _ -> flush_wakeups kk412 alt) else plFail alt))), cp)))) in (if pl_unify v3 v9 ctx alt then (match !pending_wakeups with [] -> kk413 alt | _ -> flush_wakeups kk413 alt) else plFail alt))) in (if s228 [| v2 |] ctx alt then (match !pending_wakeups with [] -> kk414 alt | _ -> flush_wakeups kk414 alt) else plFail alt))

(* clause 1:  filter_vars_arg(V0,V1,V2,V3,V4):-(nonvar(V2),V3=V8),(!,V8=V7),(V5isV0-1,V7=V6),filter_vars(V5,V1,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p68_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p68_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  p68_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p68_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p68_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p68_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  (let kk421 = (fun alt ->
      (let kk420 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk419 = (fun alt ->
      (let kk416 = (fun alt ->
      (let kk415 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v5) (v1) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk415 alt | _ -> flush_wakeups kk415 alt) else plFail alt))) in (match (try Some (Z.sub (Jit.int_of v0) k418) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk416 alt | _ -> flush_wakeups kk416 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k417 in o408 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk416 alt | _ -> flush_wakeups kk416 alt) else plFail alt) in general ()))) in (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk419 alt | _ -> flush_wakeups kk419 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk419 = (fun alt ->
      (let kk416 = (fun alt ->
      (let kk415 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v5) (v1) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk415 alt | _ -> flush_wakeups kk415 alt) else plFail alt))) in (match (try Some (Z.sub (Jit.int_of v0) k418) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk416 alt | _ -> flush_wakeups kk416 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k417 in o408 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk416 alt | _ -> flush_wakeups kk416 alt) else plFail alt) in general ()))) in (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk419 alt | _ -> flush_wakeups kk419 alt) else plFail alt))), cp)))) in (if pl_unify v3 v8 ctx alt then (match !pending_wakeups with [] -> kk420 alt | _ -> flush_wakeups kk420 alt) else plFail alt))) in (if s226 [| v2 |] ctx alt then (match !pending_wakeups with [] -> kk421 alt | _ -> flush_wakeups kk421 alt) else plFail alt))


(* ==========================================================================
   user:filter_vars/3

   %% clause 0:  filter_vars(V0,V1,V2):-filter_vars(V0,V1,V2,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p10_c0 a0 a1 a2 ctx cc alt

(* clause 0:  filter_vars(V0,V1,V2):-filter_vars(V0,V1,V2,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p10_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p10_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v0) (v1) (v2) (Jit.nil) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:var_args/2

   %% clause 0:  var_args(V1,V0):-functor(V1,V4,V3),filter_vars(V3,V1,V2),sort(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p42 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p42_c0 a0 a1 ctx cc alt

(* clause 0:  var_args(V1,V0):-functor(V1,V4,V3),filter_vars(V3,V1,V2),sort(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p42_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p42_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p42_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p42_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p42_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p42_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (let kk274 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r20 [| v2; v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (if s24 [| v1; v4; v3 |] ctx alt then (match !pending_wakeups with [] -> kk274 alt | _ -> flush_wakeups kk274 alt) else plFail alt))


(* ==========================================================================
   user:call_p/1

   %% clause 0:  call_p(V0):- \+unify_p(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p49 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p49_c0 a0 ctx cc alt

(* clause 0:  call_p(V0):- \+unify_p(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p49_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p49_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p49_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p49_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p49_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p49_c0_body v0 (ctx:pl_context) cc alt =
  (let alt295 = alt in let alt = plPushAlt cc alt295 in let cut294 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt295; plFail alt295) alt) alt else plFail alt))


(* ==========================================================================
   user:split_unify/3

   %% clause 0:  split_unify(V1=V0,V1,V0).
   %% clause 1:  split_unify(V1=V0,V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p60 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p60_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p60_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("=", 2) -> p60_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p60_c1 a0 a1 a2 ctx cc alt) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  split_unify(V1=V0,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p60_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p60_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1=V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("=", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "=" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "=" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p60_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> p60_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p60_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p60_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p60_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "=" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p60_c0_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p60_c0_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  split_unify(V1=V0,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p60_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p60_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1=V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("=", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "=" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "=" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p60_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p60_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> p60_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p60_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p60_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "=" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p60_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p60_c1_body v1 v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:update_goal/12

   %% clause 0:  update_goal(V0,V1,V2,V2,V3,V3,V4,V5,V6,V7,V8,V8):-split_unify(V0,V9,V11),var(V9),nonvar(V11),varset(V11,V10),subsetv(V10,V4),!,set_command(add(V9),V4,V5),set_command(sub(V9),V6,V7),true.
   %% clause 1:  update_goal(V0,V1,V2,V2,V3,V3,V4,V4,V5,V6,V7,V7):-split_unify(V0,V10,V14),var(V10),nonvar(V14),inv(V10,V5),!,diffv(V1,V7,V13),diffv(V13,V4,V12),set_command(add_set(V12),V5,V11),set_command(sub(V10),V11,V9),intersectv(V1,V7,V8),set_command(sub_set(V8),V9,V6),true.
   %% clause 2:  update_goal(V0,V1,V2,V2,V3,V3,V4,V5,V6,V7,V8,V8):-split_unify(V0,V9,V10),var(V9),inv(V9,V4),!,set_command(add_set(V1),V4,V5),set_command(sub_set(V1),V6,V7),true.
   %% clause 3:  update_goal(V0,V1,V2,V2,V3,V3,V4,V4,V5,V6,V7,V7):-unify_p(V0),!,set_command(sub_set(V1),V5,V6),true.
   %% clause 4:  update_goal(V0,V1,V2,V3,V4,V5,V6,V6,V7,V8,V9,V9):-call_p(V0),!,goal_dupset(V0,V14),var_args(V0,V13),functor(V0,V11,V10),functor(V12,V11,V10),create_new_call(1,V10,V6,V13,V14,V7,V9,V0,V12),update_table(V11/V10,V12,V2,V3,V4,V5),set_command(sub_set(V1),V7,V8),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p27 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p27_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p27_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p27_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p27_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p27_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt) alt)) alt)) alt)) alt)

(* clause 0:  update_goal(V0,V1,V2,V2,V3,V3,V4,V5,V6,V7,V8,V8):-split_unify(V0,V9,V11),var(V9),nonvar(V11),varset(V11,V10),subsetv(V10,V4),!,set_command(add(V9),V4,V5),set_command(sub(V9),V6,V7),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> p27_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> p27_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: V6 *)
  let v6 = a8 in
  (* arg 10: V7 *)
  let v7 = a9 in
  (* arg 11: V8 *)
  let v8 = a10 in
  (* arg 12: V8 *)
  match Jit.unify_sync v8 a11 with
  | Fail -> plFail alt | Slow -> p27_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  p27_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 v6 (fun alt -> Jit.unify a9 v7 (fun alt -> Jit.unify a10 v8 (fun alt -> Jit.unify a11 v8 (fun alt -> flush_wakeups (fun alt -> p27_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v11 = plFreshVar () in let v9 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p60 (v0) (v9) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk227 = (fun alt ->
      (let kk225 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v11) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p44 (v10) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "add" [| v9 |]) :> plTerm)) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub" [| v9 |]) :> plTerm)) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "add" [| v9 |]) :> plTerm)) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub" [| v9 |]) :> plTerm)) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if s226 [| v11 |] ctx alt then (match !pending_wakeups with [] -> kk225 alt | _ -> flush_wakeups kk225 alt) else plFail alt))) in (if s228 [| v9 |] ctx alt then (match !pending_wakeups with [] -> kk227 alt | _ -> flush_wakeups kk227 alt) else plFail alt))) alt) alt else plFail alt)

(* clause 1:  update_goal(V0,V1,V2,V2,V3,V3,V4,V4,V5,V6,V7,V7):-split_unify(V0,V10,V14),var(V10),nonvar(V14),inv(V10,V5),!,diffv(V1,V7,V13),diffv(V13,V4,V12),set_command(add_set(V12),V5,V11),set_command(sub(V10),V11,V9),intersectv(V1,V7,V8),set_command(sub_set(V8),V9,V6),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> p27_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> p27_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V4 *)
  match Jit.unify_sync v4 a7 with
  | Fail -> plFail alt | Slow -> p27_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 9: V5 *)
  let v5 = a8 in
  (* arg 10: V6 *)
  let v6 = a9 in
  (* arg 11: V7 *)
  let v7 = a10 in
  (* arg 12: V7 *)
  match Jit.unify_sync v7 a11 with
  | Fail -> plFail alt | Slow -> p27_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  p27_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v4 (fun alt -> Jit.unify a8 v5 (fun alt -> Jit.unify a9 v6 (fun alt -> Jit.unify a10 v7 (fun alt -> Jit.unify a11 v7 (fun alt -> flush_wakeups (fun alt -> p27_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c1_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in let v9 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in let v10 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p60 (v0) (v10) (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk230 = (fun alt ->
      (let kk229 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p66 (v10) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v1) (v7) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v13) (v4) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "add_set" [| v12 |]) :> plTerm)) (v5) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub" [| v10 |]) :> plTerm)) (v11) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v1) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v8 |]) :> plTerm)) (v9) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v1) (v7) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v13) (v4) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "add_set" [| v12 |]) :> plTerm)) (v5) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub" [| v10 |]) :> plTerm)) (v11) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v1) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v8 |]) :> plTerm)) (v9) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) in (if s226 [| v14 |] ctx alt then (match !pending_wakeups with [] -> kk229 alt | _ -> flush_wakeups kk229 alt) else plFail alt))) in (if s228 [| v10 |] ctx alt then (match !pending_wakeups with [] -> kk230 alt | _ -> flush_wakeups kk230 alt) else plFail alt))) alt) alt else plFail alt)

(* clause 2:  update_goal(V0,V1,V2,V2,V3,V3,V4,V5,V6,V7,V8,V8):-split_unify(V0,V9,V10),var(V9),inv(V9,V4),!,set_command(add_set(V1),V4,V5),set_command(sub_set(V1),V6,V7),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> p27_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> p27_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: V6 *)
  let v6 = a8 in
  (* arg 10: V7 *)
  let v7 = a9 in
  (* arg 11: V8 *)
  let v8 = a10 in
  (* arg 12: V8 *)
  match Jit.unify_sync v8 a11 with
  | Fail -> plFail alt | Slow -> p27_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  p27_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 v6 (fun alt -> Jit.unify a9 v7 (fun alt -> Jit.unify a10 v8 (fun alt -> Jit.unify a11 v8 (fun alt -> flush_wakeups (fun alt -> p27_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v9 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p60 (v0) (v9) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk231 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p66 (v9) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "add_set" [| v1 |]) :> plTerm)) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "add_set" [| v1 |]) :> plTerm)) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) in (if s228 [| v9 |] ctx alt then (match !pending_wakeups with [] -> kk231 alt | _ -> flush_wakeups kk231 alt) else plFail alt))) alt) alt else plFail alt)

(* clause 3:  update_goal(V0,V1,V2,V2,V3,V3,V4,V4,V5,V6,V7,V7):-unify_p(V0),!,set_command(sub_set(V1),V5,V6),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> p27_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> p27_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V4 *)
  match Jit.unify_sync v4 a7 with
  | Fail -> plFail alt | Slow -> p27_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 9: V5 *)
  let v5 = a8 in
  (* arg 10: V6 *)
  let v6 = a9 in
  (* arg 11: V7 *)
  let v7 = a10 in
  (* arg 12: V7 *)
  match Jit.unify_sync v7 a11 with
  | Fail -> plFail alt | Slow -> p27_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  p27_c3_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v4 (fun alt -> Jit.unify a8 v5 (fun alt -> Jit.unify a9 v6 (fun alt -> Jit.unify a10 v7 (fun alt -> Jit.unify a11 v7 (fun alt -> flush_wakeups (fun alt -> p27_c3_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c3_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)

(* clause 4:  update_goal(V0,V1,V2,V3,V4,V5,V6,V6,V7,V8,V9,V9):-call_p(V0),!,goal_dupset(V0,V14),var_args(V0,V13),functor(V0,V11,V10),functor(V12,V11,V10),create_new_call(1,V10,V6,V13,V14,V7,V9,V0,V12),update_table(V11/V10,V12,V2,V3,V4,V5),set_command(sub_set(V1),V7,V8),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V6 *)
  match Jit.unify_sync v6 a7 with
  | Fail -> plFail alt | Slow -> p27_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 9: V7 *)
  let v7 = a8 in
  (* arg 10: V8 *)
  let v8 = a9 in
  (* arg 11: V9 *)
  let v9 = a10 in
  (* arg 12: V9 *)
  match Jit.unify_sync v9 a11 with
  | Fail -> plFail alt | Slow -> p27_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  p27_c4_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v6 (fun alt -> Jit.unify a8 v7 (fun alt -> Jit.unify a9 v8 (fun alt -> Jit.unify a10 v9 (fun alt -> Jit.unify a11 v9 (fun alt -> flush_wakeups (fun alt -> p27_c4_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c4_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 (ctx:pl_context) cc alt =
  let v12 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p49 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p42 (v0) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk235 = (fun alt ->
      (let kk234 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 (k233) (v10) (v6) (v13) (v14) (v7) (v9) (v0) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (((pl_callable "/" [| v11; v10 |]) :> plTerm)) (v12) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if s24 [| v12; v11; v10 |] ctx alt then (match !pending_wakeups with [] -> kk234 alt | _ -> flush_wakeups kk234 alt) else plFail alt))) in (if s24 [| v0; v11; v10 |] ctx alt then (match !pending_wakeups with [] -> kk235 alt | _ -> flush_wakeups kk235 alt) else plFail alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p42 (v0) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk235 = (fun alt ->
      (let kk234 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 (k233) (v10) (v6) (v13) (v14) (v7) (v9) (v0) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (((pl_callable "/" [| v11; v10 |]) :> plTerm)) (v12) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if s24 [| v12; v11; v10 |] ctx alt then (match !pending_wakeups with [] -> kk234 alt | _ -> flush_wakeups kk234 alt) else plFail alt))) in (if s24 [| v0; v11; v10 |] ctx alt then (match !pending_wakeups with [] -> kk235 alt | _ -> flush_wakeups kk235 alt) else plFail alt))) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)


(* ==========================================================================
   user:traverse_conj/11

   %% clause 0:  traverse_conj(true,V0,V0,V1,V1,V2,V2,V3,V3,V4,V4).
   %% clause 1:  traverse_conj((V1,V0),V2,V3,V4,V5,V6,V7,V8,V9,V10,V11):-varset(V1,V17),update_goal(V1,V17,V2,V12,V4,V13,V6,V14,V8,V15,V10,V18),unionv(V17,V18,V16),traverse_conj(V0,V12,V3,V13,V5,V14,V7,V15,V9,V16,V11),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p47 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p47_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p47_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)
  | `Atom s -> (match s with "true" -> p47_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (",", 2) -> p47_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  traverse_conj(true,V0,V0,V1,V1,V2,V2,V3,V3,V4,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p47_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  (* arg 1: true *)
  match Jit.match_atomic a0 k279 with
  | Fail -> plFail alt | Slow -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V1 *)
  match Jit.unify_sync v1 a4 with
  | Fail -> plFail alt | Slow -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 6: V2 *)
  let v2 = a5 in
  (* arg 7: V2 *)
  match Jit.unify_sync v2 a6 with
  | Fail -> plFail alt | Slow -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 8: V3 *)
  let v3 = a7 in
  (* arg 9: V3 *)
  match Jit.unify_sync v3 a8 with
  | Fail -> plFail alt | Slow -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 10: V4 *)
  let v4 = a9 in
  (* arg 11: V4 *)
  match Jit.unify_sync v4 a10 with
  | Fail -> plFail alt | Slow -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  p47_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k280 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v1 (fun alt -> Jit.unify a5 v2 (fun alt -> Jit.unify a6 v2 (fun alt -> Jit.unify a7 v3 (fun alt -> Jit.unify a8 v3 (fun alt -> Jit.unify a9 v4 (fun alt -> Jit.unify a10 v4 (fun alt -> flush_wakeups (fun alt -> p47_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p47_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  traverse_conj((V1,V0),V2,V3,V4,V5,V6,V7,V8,V9,V10,V11):-varset(V1,V17),update_goal(V1,V17,V2,V12,V4,V13,V6,V14,V8,V15,V10,V18),unionv(V17,V18,V16),traverse_conj(V0,V12,V3,V13,V5,V14,V7,V15,V9,V16,V11),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p47_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p47_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  (* arg 1: V1,V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 (",", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "," [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p47_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  (* arg 6: V6 *)
  let v6 = a5 in
  (* arg 7: V7 *)
  let v7 = a6 in
  (* arg 8: V8 *)
  let v8 = a7 in
  (* arg 9: V9 *)
  let v9 = a8 in
  (* arg 10: V10 *)
  let v10 = a9 in
  (* arg 11: V11 *)
  let v11 = a10 in
  p47_c1_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p47_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "," [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> Jit.unify a6 v7 (fun alt -> Jit.unify a7 v8 (fun alt -> Jit.unify a8 v9 (fun alt -> Jit.unify a9 v10 (fun alt -> Jit.unify a10 v11 (fun alt -> flush_wakeups (fun alt -> p47_c1_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p47_c1_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 (ctx:pl_context) cc alt =
  let v16 = plFreshVar () in let v18 = plFreshVar () in let v15 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v17 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v1) (v17) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p27 (v1) (v17) (v2) (v12) (v4) (v13) (v6) (v14) (v8) (v15) (v10) (v18) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p30 (v17) (v18) (v16) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p47 (v0) (v12) (v3) (v13) (v5) (v14) (v7) (v15) (v9) (v16) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:traverse_conj/6

   %% clause 0:  traverse_conj(V0,V1,V2,V3,V4,V5):-varset(V0,V11),functor(V0,V15,V14),table_command(get(V15/V14,V13),V2,V6),get_entry_modes(uninit,V0,V13,V9),get_entry_modes(ground,V0,V13,V7),traverse_conj(V1,V6,V3,V4,V5,V7,V8,V9,V10,V11,V12),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p26 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p26_c0 a0 a1 a2 a3 a4 a5 ctx cc alt

(* clause 0:  traverse_conj(V0,V1,V2,V3,V4,V5):-varset(V0,V11),functor(V0,V15,V14),table_command(get(V15/V14,V13),V2,V6),get_entry_modes(uninit,V0,V13,V9),get_entry_modes(ground,V0,V13,V7),traverse_conj(V1,V6,V3,V4,V5,V7,V8,V9,V10,V11,V12),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  p26_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p26_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p26_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v12 = plFreshVar () in let v10 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v6 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in let v15 = plFreshVar () in let v11 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v0) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk224 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "get" [| ((pl_callable "/" [| v15; v14 |]) :> plTerm); v13 |]) :> plTerm)) (v2) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (k223) (v0) (v13) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (k221) (v0) (v13) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p47 (v1) (v6) (v3) (v4) (v5) (v7) (v8) (v9) (v10) (v11) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if s24 [| v0; v15; v14 |] ctx alt then (match !pending_wakeups with [] -> kk224 alt | _ -> flush_wakeups kk224 alt) else plFail alt))) alt) alt else plFail alt)


(* ==========================================================================
   user:traverse_disj/6

   %% clause 0:  traverse_disj(V0,fail,V1,V1,V2,V2).
   %% clause 1:  traverse_disj(V0,(V2;V1),V3,V4,V5,V6):-traverse_conj(V0,V2,V3,V7,V5,V8),traverse_disj(V0,V1,V7,V4,V8,V6),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p17 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p17_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  traverse_disj(V0,fail,V1,V1,V2,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: fail *)
  match Jit.match_atomic a1 k146 with
  | Fail -> plFail alt | Slow -> p17_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p17_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V2 *)
  match Jit.unify_sync v2 a5 with
  | Fail -> plFail alt | Slow -> p17_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p17_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 k147 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v2 (fun alt -> flush_wakeups (fun alt -> p17_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  traverse_disj(V0,(V2;V1),V3,V4,V5,V6):-traverse_conj(V0,V2,V3,V7,V5,V8),traverse_disj(V0,V1,V7,V4,V8,V6),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V2;V1 *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 (";", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t ";" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p17_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  (* arg 6: V6 *)
  let v6 = a5 in
  p17_c1_body v0 v2 v1 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable ";" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> flush_wakeups (fun alt -> p17_c1_body v0 v2 v1 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c1_body v0 v2 v1 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in let v7 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v0) (v2) (v3) (v7) (v5) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v0) (v1) (v7) (v4) (v8) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:traverse_strees/5

   %% clause 0:  traverse_strees([],V0,V0,V1,V1).
   %% clause 1:  traverse_strees([V1|V0],V2,V3,V4,V5):-V1=stree(V13,(V11:-V12),V14,V8,V15),traverse_disj(V11,V12,V2,V9,V4,V10),traverse_strees(V8,V9,V6,V10,V7),traverse_strees(V0,V6,V3,V7,V5),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p24 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p24_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Nil _ -> p24_c0 a0 a1 a2 a3 a4 ctx cc alt
  | #is_CONS -> p24_c1 a0 a1 a2 a3 a4 ctx cc alt
  | _ -> plFail alt

(* clause 0:  traverse_strees([],V0,V0,V1,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V1 *)
  match Jit.unify_sync v1 a4 with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p24_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v1 (fun alt -> flush_wakeups (fun alt -> p24_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  traverse_strees([V1|V0],V2,V3,V4,V5):-V1=stree(V13,(V11:-V12),V14,V8,V15),traverse_disj(V11,V12,V2,V9,V4,V10),traverse_strees(V8,V9,V6,V10,V7),traverse_strees(V0,V6,V3,V7,V5),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p24_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  p24_c1_body v1 v0 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> flush_wakeups (fun alt -> p24_c1_body v1 v0 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c1_body v1 v0 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in let v6 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in let v15 = plFreshVar () in let v8 = plFreshVar () in let v14 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v13 = plFreshVar () in 
  (let kk217 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v11) (v12) (v2) (v9) (v4) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v8) (v9) (v6) (v10) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v6) (v3) (v7) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v1 ((pl_callable "stree" [| v13; ((pl_callable ":-" [| v11; v12 |]) :> plTerm); v14; v8; v15 |]) :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk217 alt | _ -> flush_wakeups kk217 alt) else plFail alt))


(* ==========================================================================
   user:analyze_closure/3

   %% clause 0:  analyze_closure(V0,V1,V2):-traverse_strees(V0,V1,V3,0,V4),analyze_closure(V0,V3,V2,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p2_c0 a0 a1 a2 ctx cc alt

(* clause 0:  analyze_closure(V0,V1,V2):-traverse_strees(V0,V1,V3,0,V4),analyze_closure(V0,V3,V2,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p2_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v3 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v1) (v3) (k10) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v0) (v3) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:analyze_closure/4

   %% clause 0:  analyze_closure(V0,V1,V1,V2):-V2=<0,!.
   %% clause 1:  analyze_closure(V0,V1,V2,V3):-V3>0,!,analyze_closure(V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p19 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p19_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  analyze_closure(V0,V1,V1,V2):-V2=<0,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> p19_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V2 *)
  let v2 = a3 in
  p19_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p19_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk151 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v2) k154) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk151 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = k153 in let n1 = (BasicArithmetic.num ~me:k152 v2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k152 n1 (<=) n2 then kk151 alt else plFail alt) in general ()))

(* clause 1:  analyze_closure(V0,V1,V2,V3):-V3>0,!,analyze_closure(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p19_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p19_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (let kk155 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v3) k158) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk155 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = k157 in let n1 = (BasicArithmetic.num ~me:k156 v3) in
  if BasicArithmetic.pl0_TEST_2 ~me:k156 n1 (>) n2 then kk155 alt else plFail alt) in general ()))


(* ==========================================================================
   user:bottom/1

   %% clause 0:  bottom(unknown).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p25 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p25_c0 a0 ctx cc alt
  | `Atom s -> (match s with "unknown" -> p25_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  bottom(unknown). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: unknown *)
  match Jit.match_atomic a0 k218 with
  | Fail -> plFail alt | Slow -> p25_c0_slow a0 ctx cc alt | Ok ->
  p25_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k219 (fun alt -> flush_wakeups (fun alt -> p25_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c0_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:bottom_call/3

   %% clause 0:  bottom_call(V0,V1,V2):-V0>V1,!.
   %% clause 1:  bottom_call(V0,V1,V2):-V0=<V1,!,bottom(V4),arg(V0,V2,V4),V3isV0+1,bottom_call(V3,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p54 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> (match !pending_wakeups with _ :: _ -> p54_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p54_c1 a0 a1 a2 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Not_int -> None) with
    | Some true -> cc alt
    | Some false -> p54_c1 a0 a1 a2 ctx cc alt
    | None -> p54_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p54_c1 a0 a1 a2 ctx cc alt) alt)))

(* clause 0:  bottom_call(V0,V1,V2):-V0>V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p54_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p54_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p54_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p54_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p54_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p54_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk319 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk319 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k320 v1) in let n1 = (BasicArithmetic.num ~me:k320 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k320 n1 (>) n2 then kk319 alt else plFail alt) in general ()))

(* clause 1:  bottom_call(V0,V1,V2):-V0=<V1,!,bottom(V4),arg(V0,V2,V4),V3isV0+1,bottom_call(V3,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p54_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p54_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p54_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p54_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p54_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p54_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (let kk325 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk324 = (fun alt ->
      (let kk321 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k323) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v3 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk321 alt | _ -> flush_wakeups kk321 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k322 in o202 ~me:Jit.me_is n1 n2) in if pl_unify v3 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk321 alt | _ -> flush_wakeups kk321 alt) else plFail alt) in general ()))) in (if s206 [| v0; v2; v4 |] ctx alt then (match !pending_wakeups with [] -> kk324 alt | _ -> flush_wakeups kk324 alt) else plFail alt))) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk324 = (fun alt ->
      (let kk321 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k323) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v3 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk321 alt | _ -> flush_wakeups kk321 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k322 in o202 ~me:Jit.me_is n1 n2) in if pl_unify v3 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk321 alt | _ -> flush_wakeups kk321 alt) else plFail alt) in general ()))) in (if s206 [| v0; v2; v4 |] ctx alt then (match !pending_wakeups with [] -> kk324 alt | _ -> flush_wakeups kk324 alt) else plFail alt))) alt) alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk325 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k326 v1) in let n1 = (BasicArithmetic.num ~me:k326 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k326 n1 (<=) n2 then kk325 alt else plFail alt) in general ()))


(* ==========================================================================
   user:bottom_call/2

   %% clause 0:  bottom_call(V2/V1,V0):-functor(V0,V2,V1),bottom_call(1,V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("/", 2) -> p7_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  bottom_call(V2/V1,V0):-functor(V0,V2,V1),bottom_call(1,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V2/V1 *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("/", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "/" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "/" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p7_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p7_c0_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "/" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v2 v1 v0 (ctx:pl_context) cc alt =
  (let kk23 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 (k22) (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if s24 [| v0; v2; v1 |] ctx alt then (match !pending_wakeups with [] -> kk23 alt | _ -> flush_wakeups kk23 alt) else plFail alt))


(* ==========================================================================
   user:init_goal/3

   %% clause 0:  init_goal(V0,V1,V2):-call_p(V0),!,functor(V0,V5,V4),bottom_call(V5/V4,V3),table_command(get(V5/V4,V3),V1,V2),true.
   %% clause 1:  init_goal(V0,V1,V1):-unify_p(V0),!,true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p61 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p61_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p61_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  init_goal(V0,V1,V2):-call_p(V0),!,functor(V0,V5,V4),bottom_call(V5/V4,V3),table_command(get(V5/V4,V3),V1,V2),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p61_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p61_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p61_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p61_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p61_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p61_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p49 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk382 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "/" [| v5; v4 |]) :> plTerm)) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "get" [| ((pl_callable "/" [| v5; v4 |]) :> plTerm); v3 |]) :> plTerm)) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (if s24 [| v0; v5; v4 |] ctx alt then (match !pending_wakeups with [] -> kk382 alt | _ -> flush_wakeups kk382 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk382 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "/" [| v5; v4 |]) :> plTerm)) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "get" [| ((pl_callable "/" [| v5; v4 |]) :> plTerm); v3 |]) :> plTerm)) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (if s24 [| v0; v5; v4 |] ctx alt then (match !pending_wakeups with [] -> kk382 alt | _ -> flush_wakeups kk382 alt) else plFail alt))), cp)))) alt) alt else plFail alt)

(* clause 1:  init_goal(V0,V1,V1):-unify_p(V0),!,true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p61_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p61_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> p61_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p61_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p61_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p61_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p61_c1_body v0 v1 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)


(* ==========================================================================
   user:init_conj/3

   %% clause 0:  init_conj(true,V0,V0).
   %% clause 1:  init_conj((V1,V0),V2,V3):-init_goal(V1,V2,V4),init_conj(V0,V4,V3),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> (match s with "true" -> p4_c0 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (",", 2) -> p4_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  init_conj(true,V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: true *)
  match Jit.match_atomic a0 k11 with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p4_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k12 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  init_conj((V1,V0),V2,V3):-init_goal(V1,V2,V4),init_conj(V0,V4,V3),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1,V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 (",", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "," [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p4_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "," [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p4_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p61 (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:goal_dupset_varset/3

   %% clause 0:  goal_dupset_varset(V0,V1,V2):-goal_dupset_varbag(V0,V1,V3),sort(V3,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p6_c0 a0 a1 a2 ctx cc alt

(* clause 0:  goal_dupset_varset(V0,V1,V2):-goal_dupset_varbag(V0,V1,V3),sort(V3,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p6_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p6_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p41 (v0) (v1) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r20 [| v3; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:seal/1

   %% clause 0:  seal(leaf).
   %% clause 1:  seal(node(V0,V1,V2,V3)):-seal(V2),seal(V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p38 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p38_c0 a0 ctx cc (plPushAlt (fun alt -> p38_c1 a0 ctx cc alt) alt)
  | `Atom s -> (match s with "leaf" -> p38_c0 a0 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("node", 4) -> p38_c1 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  seal(leaf). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p38_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p38_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: leaf *)
  match Jit.match_atomic a0 k258 with
  | Fail -> plFail alt | Slow -> p38_c0_slow a0 ctx cc alt | Ok ->
  p38_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k259 (fun alt -> flush_wakeups (fun alt -> p38_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p38_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  seal(node(V0,V1,V2,V3)):-seal(V2),seal(V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p38_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p38_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: node(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("node", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "node" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p38_c1_slow a0 ctx cc alt | Ok ->
  p38_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c1_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p38_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p38_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:init_disj/3

   %% clause 0:  init_disj(fail,V0,V0).
   %% clause 1:  init_disj((V1;V0),V2,V3):-init_conj(V1,V2,V4),init_disj(V0,V4,V3),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> (match s with "fail" -> p13_c0 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (";", 2) -> p13_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  init_disj(fail,V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: fail *)
  match Jit.match_atomic a0 k139 with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p13_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k140 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p13_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  init_disj((V1;V0),V2,V3):-init_conj(V1,V2,V4),init_disj(V0,V4,V3),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1;V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 (";", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t ";" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p13_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p13_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable ";" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p13_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v0) (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:init_strees/3

   %% clause 0:  init_strees([],V0,V0).
   %% clause 1:  init_strees([V1|V0],V2,V3):-V1=stree(V10,(V11:-V7),V12,V5,V13),bottom_call(V10,V9),table_command(get(V10,V9),V2,V8),init_disj(V7,V8,V6),init_strees(V5,V6,V4),init_strees(V0,V4,V3),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p56 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p56_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p56_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p56_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p56_c1 a0 a1 a2 ctx cc alt
  | _ -> plFail alt

(* clause 0:  init_strees([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p56_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p56_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p56_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p56_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p56_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p56_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p56_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p56_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  init_strees([V1|V0],V2,V3):-V1=stree(V10,(V11:-V7),V12,V5,V13),bottom_call(V10,V9),table_command(get(V10,V9),V2,V8),init_disj(V7,V8,V6),init_strees(V5,V6,V4),init_strees(V0,V4,V3),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p56_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p56_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p56_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p56_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p56_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p56_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p56_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v13 = plFreshVar () in let v5 = plFreshVar () in let v12 = plFreshVar () in let v7 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in 
  (let kk346 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v10) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "get" [| v10; v9 |]) :> plTerm)) (v2) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v7) (v8) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p56 (v5) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p56 (v0) (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v1 ((pl_callable "stree" [| v10; ((pl_callable ":-" [| v11; v7 |]) :> plTerm); v12; v5; v13 |]) :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk346 alt | _ -> flush_wakeups kk346 alt) else plFail alt))


(* ==========================================================================
   user:analyze_strees/2

   %% clause 0:  analyze_strees(V1,V0):-init_strees(V1,V3,V2),seal(V2),analyze_closure(V1,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p36 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p36_c0 a0 a1 ctx cc alt

(* clause 0:  analyze_strees(V1,V0):-init_strees(V1,V3,V2),seal(V2),analyze_closure(V1,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p36_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p36_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p36_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p36_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p36_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p36_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v3 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p56 (v1) (v3) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-analyze_strees([stree(main/0,(main:-qsort([1,2],V48,[]),true;fail),(main:-true),[],1),stree(qsort/3,(qsort(V4,V2,V3):-V4=[V7|V9],part(V9,V7,V5,V8),qsort(V8,V6,V3),qsort(V5,V2,[V7|V6]),true;V4=[],V3=V2,true;fail),(qsort(V10,V11,V12):-true),[],1),stree(part/4,(part(V13,V14,V15,V16):-'$cut_load'(V17),'$cut_part/4_1'(V13,V14,V15,V16,V17),true;fail),(part(V18,V19,V20,V21):-true),[ ...
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p11_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-analyze_strees([stree(main/0,(main:-qsort([1,2],V48,[]),true;fail),(main:-true),[],1),stree(qsort/3,(qsort(V4,V2,V3):-V4=[V7|V9],part(V9,V7,V5,V8),qsort(V8,V6,V3),qsort(V5,V2,[V7|V6]),true;V4=[],V3=V2,true;fail),(qsort(V10,V11,V12):-true),[],1),stree(part/4,(part(V13,V14,V15,V16):-'$cut_load'(V17),'$cut_part/4_1'(V13,V14,V15,V16,V17),true;fail),(part(V18,V19,V20,V21):-true),[ ... *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p11_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p11_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v47 = plFreshVar () in let v46 = plFreshVar () in let v45 = plFreshVar () in let v44 = plFreshVar () in let v43 = plFreshVar () in let v42 = plFreshVar () in let v37 = plFreshVar () in let v40 = plFreshVar () in let v38 = plFreshVar () in let v41 = plFreshVar () in let v39 = plFreshVar () in let v36 = plFreshVar () in let v35 = plFreshVar () in let v34 = plFreshVar () in let v33 = plFreshVar () in let v32 = plFreshVar () in let v31 = plFreshVar () in let v30 = plFreshVar () in let v29 = plFreshVar () in let v25 = plFreshVar () in let v28 = plFreshVar () in let v27 = plFreshVar () in let v22 = plFreshVar () in let v23 = plFreshVar () in let v26 = plFreshVar () in let v24 = plFreshVar () in let v21 = plFreshVar () in let v20 = plFreshVar () in let v19 = plFreshVar () in let v18 = plFreshVar () in let v17 = plFreshVar () in let v16 = plFreshVar () in let v15 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v5 = plFreshVar () in let v9 = plFreshVar () in let v7 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v48 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p36 ((Jit.cons ((pl_callable "stree" [| k126; ((pl_callable ":-" [| k127; ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "qsort" [| k128; v48; Jit.nil |]) :> plTerm); k129 |]) :> plTerm); k130 |]) :> plTerm) |]) :> plTerm); k131; Jit.nil; k132 |]) :> plTerm) (Jit.cons ((pl_callable "stree" [| k120; ((pl_callable ":-" [| ((pl_callable "qsort" [| v4; v2; v3 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v4; (Jit.cons v7 v9) |]) :> plTerm); ((pl_callable "," [| ((pl_callable "part" [| v9; v7; v5; v8 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "qsort" [| v8; v6; v3 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "qsort" [| v5; v2; (Jit.cons v7 v6) |]) :> plTerm); k121 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v4; Jit.nil |]) :> plTerm); ((pl_callable "," [| ((pl_callable "=" [| v3; v2 |]) :> plTerm); k122 |]) :> plTerm) |]) :> plTerm); k123 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ":-" [| ((pl_callable "qsort" [| v10; v11; v12 |]) :> plTerm); k124 |]) :> plTerm); Jit.nil; k125 |]) :> plTerm) (Jit.cons ((pl_callable "stree" [| k103; ((pl_callable ":-" [| ((pl_callable "part" [| v13; v14; v15; v16 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "$cut_load" [| v17 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "$cut_part/4_1" [| v13; v14; v15; v16; v17 |]) :> plTerm); k104 |]) :> plTerm) |]) :> plTerm); k105 |]) :> plTerm) |]) :> plTerm); ((pl_callable ":-" [| ((pl_callable "part" [| v18; v19; v20; v21 |]) :> plTerm); k106 |]) :> plTerm); (Jit.cons ((pl_callable "stree" [| k107; ((pl_callable ":-" [| ((pl_callable "$cut_part/4_1" [| v24; v26; v23; v22; v27 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v24; (Jit.cons v28 v25) |]) :> plTerm); ((pl_callable "," [| ((pl_callable "$fac_$cut_part/4_1/5_2" [| v25; v26; v23; v22; v27; v28 |]) :> plTerm); k108 |]) :> plTerm) |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v24; Jit.nil |]) :> plTerm); ((pl_callable "," [| ((pl_callable "=" [| v23; Jit.nil |]) :> plTerm); ((pl_callable "," [| ((pl_callable "=" [| v22; Jit.nil |]) :> plTerm); k109 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); k110 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ":-" [| ((pl_callable "$cut_part/4_1" [| v29; v30; v31; v32; v33 |]) :> plTerm); k111 |]) :> plTerm); (Jit.cons ((pl_callable "stree" [| k112; ((pl_callable ":-" [| ((pl_callable "$fac_$cut_part/4_1/5_2" [| v34; v35; v36; v39; v41; v38 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v36; (Jit.cons v38 v40) |]) :> plTerm); ((pl_callable "," [| ((pl_callable "=<" [| v38; v35 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "$cut_shallow" [| v41 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "part" [| v34; v35; v40; v39 |]) :> plTerm); k113 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v39; (Jit.cons v38 v37) |]) :> plTerm); ((pl_callable "," [| ((pl_callable "part" [| v34; v35; v36; v37 |]) :> plTerm); k114 |]) :> plTerm) |]) :> plTerm); k115 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ":-" [| ((pl_callable "$fac_$cut_part/4_1/5_2" [| v42; v43; v44; v45; v46; v47 |]) :> plTerm); k116 |]) :> plTerm); Jit.nil; k117 |]) :> plTerm) Jit.nil); k118 |]) :> plTerm) Jit.nil); k119 |]) :> plTerm) Jit.nil)))) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p34 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p34_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p34_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p34_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p34_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p34_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p34_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p34_c0_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:lattice_modes_arg/4

   %% clause 0:  lattice_modes_arg(uninit,V0,(uninit(V0),V1),V1):-!.
   %% clause 1:  lattice_modes_arg(ground,V0,(ground(V0),V1),V1):-!.
   %% clause 2:  lattice_modes_arg(V0,V1,V2,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p70 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p70_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p70_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p70_c2 a0 a1 a2 a3 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "ground" -> p70_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p70_c2 a0 a1 a2 a3 ctx cc alt) alt) | "uninit" -> p70_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p70_c2 a0 a1 a2 a3 ctx cc alt) alt) | _ -> p70_c2 a0 a1 a2 a3 ctx cc alt)
  | _ -> p70_c2 a0 a1 a2 a3 ctx cc alt

(* clause 0:  lattice_modes_arg(uninit,V0,(uninit(V0),V1),V1):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p70_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p70_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: uninit *)
  match Jit.match_atomic a0 k424 with
  | Fail -> plFail alt | Slow -> p70_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: uninit(V0),V1 *)
  let st, v1 = match pl_deref a2 with
    | `Compound2 (",", x425, v1) ->
        (let st = match pl_deref x425 with
          | `Compound1 ("uninit", x426) ->
              (match Jit.unify_sync v0 x426 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "uninit" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "uninit" 1 in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "uninit" [| v0 |]) :> plTerm); v1 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p70_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p70_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p70_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p70_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k427 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "," [| ((pl_callable "uninit" [| v0 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> Jit.unify a3 v1 (fun alt -> flush_wakeups (fun alt -> p70_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p70_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  lattice_modes_arg(ground,V0,(ground(V0),V1),V1):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p70_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p70_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: ground *)
  match Jit.match_atomic a0 k428 with
  | Fail -> plFail alt | Slow -> p70_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: ground(V0),V1 *)
  let st, v1 = match pl_deref a2 with
    | `Compound2 (",", x429, v1) ->
        (let st = match pl_deref x429 with
          | `Compound1 ("ground", x430) ->
              (match Jit.unify_sync v0 x430 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "ground" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "ground" 1 in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "ground" [| v0 |]) :> plTerm); v1 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p70_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p70_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p70_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p70_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k431 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "," [| ((pl_callable "ground" [| v0 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> Jit.unify a3 v1 (fun alt -> flush_wakeups (fun alt -> p70_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p70_c1_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  lattice_modes_arg(V0,V1,V2,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p70_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p70_c2_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> p70_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p70_c2_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p70_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p70_c2_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p70_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:lattice_modes_call/6

   %% clause 0:  lattice_modes_call(V0,V1,V2,V3,V4,V4):-V0>V1,!.
   %% clause 1:  lattice_modes_call(V0,V1,V2,V3,V4,V5):-V0=<V1,!,arg(V0,V2,V8),arg(V0,V3,V9),lattice_modes_arg(V8,V9,V4,V7),V6isV0+1,lattice_modes_call(V6,V1,V2,V3,V7,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p52 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p52_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p52_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  lattice_modes_call(V0,V1,V2,V3,V4,V4):-V0>V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p52_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p52_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V4 *)
  match Jit.unify_sync v4 a5 with
  | Fail -> plFail alt | Slow -> p52_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p52_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p52_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p52_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p52_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk309 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk309 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k310 v1) in let n1 = (BasicArithmetic.num ~me:k310 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k310 n1 (>) n2 then kk309 alt else plFail alt) in general ()))

(* clause 1:  lattice_modes_call(V0,V1,V2,V3,V4,V5):-V0=<V1,!,arg(V0,V2,V8),arg(V0,V3,V9),lattice_modes_arg(V8,V9,V4,V7),V6isV0+1,lattice_modes_call(V6,V1,V2,V3,V7,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p52_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p52_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  p52_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p52_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p52_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p52_c1_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in 
  (let kk316 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk315 = (fun alt ->
      (let kk314 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p70 (v8) (v9) (v4) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk311 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p52 (v6) (v1) (v2) (v3) (v7) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k313) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk311 alt | _ -> flush_wakeups kk311 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k312 in o202 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk311 alt | _ -> flush_wakeups kk311 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) in (if s206 [| v0; v3; v9 |] ctx alt then (match !pending_wakeups with [] -> kk314 alt | _ -> flush_wakeups kk314 alt) else plFail alt))) in (if s206 [| v0; v2; v8 |] ctx alt then (match !pending_wakeups with [] -> kk315 alt | _ -> flush_wakeups kk315 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk315 = (fun alt ->
      (let kk314 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p70 (v8) (v9) (v4) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk311 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p52 (v6) (v1) (v2) (v3) (v7) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k313) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk311 alt | _ -> flush_wakeups kk311 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k312 in o202 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk311 alt | _ -> flush_wakeups kk311 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) in (if s206 [| v0; v3; v9 |] ctx alt then (match !pending_wakeups with [] -> kk314 alt | _ -> flush_wakeups kk314 alt) else plFail alt))) in (if s206 [| v0; v2; v8 |] ctx alt then (match !pending_wakeups with [] -> kk315 alt | _ -> flush_wakeups kk315 alt) else plFail alt))), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk316 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k317 v1) in let n1 = (BasicArithmetic.num ~me:k317 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k317 n1 (<=) n2 then kk316 alt else plFail alt) in general ()))


(* ==========================================================================
   user:lattice_modes_call/3

   %% clause 0:  lattice_modes_call(V1/V0,V2,(V4:-V3)):-functor(V4,V1,V0),get(V2,V1/V0,V5),lattice_modes_call(1,V0,V5,V4,V3,true).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p50 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p50_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("/", 2) -> p50_c0 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  lattice_modes_call(V1/V0,V2,(V4:-V3)):-functor(V4,V1,V0),get(V2,V1/V0,V5),lattice_modes_call(1,V0,V5,V4,V3,true). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p50_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p50_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1/V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("/", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "/" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "/" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p50_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V4:-V3 *)
  let st, v4, v3 = match pl_deref a2 with
    | `Compound2 (":-", v4, v3) ->
        (Ok, v4, v3)
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable ":-" [| v4; v3 |]) :> plTerm); (Ok, v4, v3)
    | t -> (Jit.compound_mismatch t ":-" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p50_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p50_c0_body v1 v0 v2 v4 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p50_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "/" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable ":-" [| v4; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p50_c0_body v1 v0 v2 v4 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p50_c0_body v1 v0 v2 v4 v3 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (let kk300 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p31 (v2) (((pl_callable "/" [| v1; v0 |]) :> plTerm)) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p52 (k298) (v0) (v5) (v4) (v3) (k299) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (if s24 [| v4; v1; v0 |] ctx alt then (match !pending_wakeups with [] -> kk300 alt | _ -> flush_wakeups kk300 alt) else plFail alt))

let () = Jit.register "28e88735f277471bbb80129a8574196a" (fun () ->
  let batch = "28e88735f277471bbb80129a8574196a" in
  Jit.install batch "user" "make_key" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "varbag" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "analyze_closure" 3 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "goal_dupset" 2 (fun args ctx cc alt -> p3 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "init_conj" 3 (fun args ctx cc alt -> p4 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "intersectv_3" 6 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "goal_dupset_varset" 3 (fun args ctx cc alt -> p6 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "bottom_call" 2 (fun args ctx cc alt -> p7 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "filter_dups" 2 (fun args ctx cc alt -> p8 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "create_argument" 6 (fun args ctx cc alt -> p9 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "filter_vars" 3 (fun args ctx cc alt -> p10 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p11 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "set_2" 9 (fun args ctx cc alt -> p12 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install batch "user" "init_disj" 3 (fun args ctx cc alt -> p13 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "set_command" 3 (fun args ctx cc alt -> p14 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "get" 5 (fun args ctx cc alt -> p15 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "intersectv_2" 4 (fun args ctx cc alt -> p16 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "traverse_disj" 6 (fun args ctx cc alt -> p17 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "get_entry_modes" 4 (fun args ctx cc alt -> p18 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "analyze_closure" 4 (fun args ctx cc alt -> p19 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "membership_flag" 3 (fun args ctx cc alt -> p20 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "lub" 3 (fun args ctx cc alt -> p21 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "get_entry_modes" 6 (fun args ctx cc alt -> p22 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "includev_2" 3 (fun args ctx cc alt -> p23 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "traverse_strees" 5 (fun args ctx cc alt -> p24 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "bottom" 1 (fun args ctx cc alt -> p25 args.(0) ctx cc alt);
  Jit.install batch "user" "traverse_conj" 6 (fun args ctx cc alt -> p26 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "update_goal" 12 (fun args ctx cc alt -> p27 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) args.(10) args.(11) ctx cc alt);
  Jit.install batch "user" "update_table" 6 (fun args ctx cc alt -> p28 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "varset" 2 (fun args ctx cc alt -> p29 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "unionv" 3 (fun args ctx cc alt -> p30 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "get" 3 (fun args ctx cc alt -> p31 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "diffv_2" 4 (fun args ctx cc alt -> p32 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "diffv_3" 6 (fun args ctx cc alt -> p33 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p34 args.(0) ctx cc alt);
  Jit.install batch "user" "unify_p" 1 (fun args ctx cc alt -> p35 args.(0) ctx cc alt);
  Jit.install batch "user" "analyze_strees" 2 (fun args ctx cc alt -> p36 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "create_new_call" 9 (fun args ctx cc alt -> p37 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install batch "user" "seal" 1 (fun args ctx cc alt -> p38 args.(0) ctx cc alt);
  Jit.install batch "user" "filter_vars" 4 (fun args ctx cc alt -> p39 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "intersectv" 3 (fun args ctx cc alt -> p40 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "goal_dupset_varbag" 3 (fun args ctx cc alt -> p41 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "var_args" 2 (fun args ctx cc alt -> p42 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "inv_2" 3 (fun args ctx cc alt -> p43 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "subsetv" 2 (fun args ctx cc alt -> p44 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "diffv" 3 (fun args ctx cc alt -> p45 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "includev" 3 (fun args ctx cc alt -> p46 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "traverse_conj" 11 (fun args ctx cc alt -> p47 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) args.(10) ctx cc alt);
  Jit.install batch "user" "varbag" 5 (fun args ctx cc alt -> p48 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "call_p" 1 (fun args ctx cc alt -> p49 args.(0) ctx cc alt);
  Jit.install batch "user" "lattice_modes_call" 3 (fun args ctx cc alt -> p50 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "varbag" 3 (fun args ctx cc alt -> p51 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "lattice_modes_call" 6 (fun args ctx cc alt -> p52 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "get" 6 (fun args ctx cc alt -> p53 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "bottom_call" 3 (fun args ctx cc alt -> p54 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "filter_dups" 3 (fun args ctx cc alt -> p55 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "init_strees" 3 (fun args ctx cc alt -> p56 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "includev_3" 5 (fun args ctx cc alt -> p57 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "unionv_3" 6 (fun args ctx cc alt -> p58 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "set" 4 (fun args ctx cc alt -> p59 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "split_unify" 3 (fun args ctx cc alt -> p60 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "init_goal" 3 (fun args ctx cc alt -> p61 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "lub_call" 3 (fun args ctx cc alt -> p62 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "table_command" 3 (fun args ctx cc alt -> p63 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "lub_call" 5 (fun args ctx cc alt -> p64 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "subsetv_2" 4 (fun args ctx cc alt -> p65 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "inv" 2 (fun args ctx cc alt -> p66 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "ground_flag" 3 (fun args ctx cc alt -> p67 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "filter_vars_arg" 5 (fun args ctx cc alt -> p68 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "unionv_2" 4 (fun args ctx cc alt -> p69 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "lattice_modes_arg" 4 (fun args ctx cc alt -> p70 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  ())
