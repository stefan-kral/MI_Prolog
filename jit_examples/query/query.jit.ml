[@@@warning "-a"]
open MI_Pl
open Jit.Status
let o1 = Jit.op2 "//"
let o2 = Jit.op2 "*"
let k3 : is_number = (Jit.num_const (plIntTerm 100))
let m4 = Jit.module_ "user"
(* china *)
let k5 : plTerm = (`Atom "china" : plTerm)
(* 3380 *)
let k6 : plTerm = (plIntTerm 3380)
(* china *)
let k7 : plTerm = (`Atom "china" : plTerm)
(* 3380 *)
let k8 : plTerm = (plIntTerm 3380)
(* india *)
let k9 : plTerm = (`Atom "india" : plTerm)
(* 1139 *)
let k10 : plTerm = (plIntTerm 1139)
(* india *)
let k11 : plTerm = (`Atom "india" : plTerm)
(* 1139 *)
let k12 : plTerm = (plIntTerm 1139)
(* ussr *)
let k13 : plTerm = (`Atom "ussr" : plTerm)
(* 8708 *)
let k14 : plTerm = (plIntTerm 8708)
(* ussr *)
let k15 : plTerm = (`Atom "ussr" : plTerm)
(* 8708 *)
let k16 : plTerm = (plIntTerm 8708)
(* usa *)
let k17 : plTerm = (`Atom "usa" : plTerm)
(* 3609 *)
let k18 : plTerm = (plIntTerm 3609)
(* usa *)
let k19 : plTerm = (`Atom "usa" : plTerm)
(* 3609 *)
let k20 : plTerm = (plIntTerm 3609)
(* indonesia *)
let k21 : plTerm = (`Atom "indonesia" : plTerm)
(* 570 *)
let k22 : plTerm = (plIntTerm 570)
(* indonesia *)
let k23 : plTerm = (`Atom "indonesia" : plTerm)
(* 570 *)
let k24 : plTerm = (plIntTerm 570)
(* japan *)
let k25 : plTerm = (`Atom "japan" : plTerm)
(* 148 *)
let k26 : plTerm = (plIntTerm 148)
(* japan *)
let k27 : plTerm = (`Atom "japan" : plTerm)
(* 148 *)
let k28 : plTerm = (plIntTerm 148)
(* brazil *)
let k29 : plTerm = (`Atom "brazil" : plTerm)
(* 3288 *)
let k30 : plTerm = (plIntTerm 3288)
(* brazil *)
let k31 : plTerm = (`Atom "brazil" : plTerm)
(* 3288 *)
let k32 : plTerm = (plIntTerm 3288)
(* bangladesh *)
let k33 : plTerm = (`Atom "bangladesh" : plTerm)
(* 55 *)
let k34 : plTerm = (plIntTerm 55)
(* bangladesh *)
let k35 : plTerm = (`Atom "bangladesh" : plTerm)
(* 55 *)
let k36 : plTerm = (plIntTerm 55)
(* pakistan *)
let k37 : plTerm = (`Atom "pakistan" : plTerm)
(* 311 *)
let k38 : plTerm = (plIntTerm 311)
(* pakistan *)
let k39 : plTerm = (`Atom "pakistan" : plTerm)
(* 311 *)
let k40 : plTerm = (plIntTerm 311)
(* w_germany *)
let k41 : plTerm = (`Atom "w_germany" : plTerm)
(* 96 *)
let k42 : plTerm = (plIntTerm 96)
(* w_germany *)
let k43 : plTerm = (`Atom "w_germany" : plTerm)
(* 96 *)
let k44 : plTerm = (plIntTerm 96)
(* nigeria *)
let k45 : plTerm = (`Atom "nigeria" : plTerm)
(* 373 *)
let k46 : plTerm = (plIntTerm 373)
(* nigeria *)
let k47 : plTerm = (`Atom "nigeria" : plTerm)
(* 373 *)
let k48 : plTerm = (plIntTerm 373)
(* mexico *)
let k49 : plTerm = (`Atom "mexico" : plTerm)
(* 764 *)
let k50 : plTerm = (plIntTerm 764)
(* mexico *)
let k51 : plTerm = (`Atom "mexico" : plTerm)
(* 764 *)
let k52 : plTerm = (plIntTerm 764)
(* uk *)
let k53 : plTerm = (`Atom "uk" : plTerm)
(* 86 *)
let k54 : plTerm = (plIntTerm 86)
(* uk *)
let k55 : plTerm = (`Atom "uk" : plTerm)
(* 86 *)
let k56 : plTerm = (plIntTerm 86)
(* italy *)
let k57 : plTerm = (`Atom "italy" : plTerm)
(* 116 *)
let k58 : plTerm = (plIntTerm 116)
(* italy *)
let k59 : plTerm = (`Atom "italy" : plTerm)
(* 116 *)
let k60 : plTerm = (plIntTerm 116)
(* france *)
let k61 : plTerm = (`Atom "france" : plTerm)
(* 213 *)
let k62 : plTerm = (plIntTerm 213)
(* france *)
let k63 : plTerm = (`Atom "france" : plTerm)
(* 213 *)
let k64 : plTerm = (plIntTerm 213)
(* philippines *)
let k65 : plTerm = (`Atom "philippines" : plTerm)
(* 90 *)
let k66 : plTerm = (plIntTerm 90)
(* philippines *)
let k67 : plTerm = (`Atom "philippines" : plTerm)
(* 90 *)
let k68 : plTerm = (plIntTerm 90)
(* thailand *)
let k69 : plTerm = (`Atom "thailand" : plTerm)
(* 200 *)
let k70 : plTerm = (plIntTerm 200)
(* thailand *)
let k71 : plTerm = (`Atom "thailand" : plTerm)
(* 200 *)
let k72 : plTerm = (plIntTerm 200)
(* turkey *)
let k73 : plTerm = (`Atom "turkey" : plTerm)
(* 296 *)
let k74 : plTerm = (plIntTerm 296)
(* turkey *)
let k75 : plTerm = (`Atom "turkey" : plTerm)
(* 296 *)
let k76 : plTerm = (plIntTerm 296)
(* egypt *)
let k77 : plTerm = (`Atom "egypt" : plTerm)
(* 386 *)
let k78 : plTerm = (plIntTerm 386)
(* egypt *)
let k79 : plTerm = (`Atom "egypt" : plTerm)
(* 386 *)
let k80 : plTerm = (plIntTerm 386)
(* spain *)
let k81 : plTerm = (`Atom "spain" : plTerm)
(* 190 *)
let k82 : plTerm = (plIntTerm 190)
(* spain *)
let k83 : plTerm = (`Atom "spain" : plTerm)
(* 190 *)
let k84 : plTerm = (plIntTerm 190)
(* poland *)
let k85 : plTerm = (`Atom "poland" : plTerm)
(* 121 *)
let k86 : plTerm = (plIntTerm 121)
(* poland *)
let k87 : plTerm = (`Atom "poland" : plTerm)
(* 121 *)
let k88 : plTerm = (plIntTerm 121)
(* s_korea *)
let k89 : plTerm = (`Atom "s_korea" : plTerm)
(* 37 *)
let k90 : plTerm = (plIntTerm 37)
(* s_korea *)
let k91 : plTerm = (`Atom "s_korea" : plTerm)
(* 37 *)
let k92 : plTerm = (plIntTerm 37)
(* iran *)
let k93 : plTerm = (`Atom "iran" : plTerm)
(* 628 *)
let k94 : plTerm = (plIntTerm 628)
(* iran *)
let k95 : plTerm = (`Atom "iran" : plTerm)
(* 628 *)
let k96 : plTerm = (plIntTerm 628)
(* ethiopia *)
let k97 : plTerm = (`Atom "ethiopia" : plTerm)
(* 350 *)
let k98 : plTerm = (plIntTerm 350)
(* ethiopia *)
let k99 : plTerm = (`Atom "ethiopia" : plTerm)
(* 350 *)
let k100 : plTerm = (plIntTerm 350)
(* argentina *)
let k101 : plTerm = (`Atom "argentina" : plTerm)
(* 1080 *)
let k102 : plTerm = (plIntTerm 1080)
(* argentina *)
let k103 : plTerm = (`Atom "argentina" : plTerm)
(* 1080 *)
let k104 : plTerm = (plIntTerm 1080)
(* china *)
let k105 : plTerm = (`Atom "china" : plTerm)
(* 8250 *)
let k106 : plTerm = (plIntTerm 8250)
(* china *)
let k107 : plTerm = (`Atom "china" : plTerm)
(* 8250 *)
let k108 : plTerm = (plIntTerm 8250)
(* india *)
let k109 : plTerm = (`Atom "india" : plTerm)
(* 5863 *)
let k110 : plTerm = (plIntTerm 5863)
(* india *)
let k111 : plTerm = (`Atom "india" : plTerm)
(* 5863 *)
let k112 : plTerm = (plIntTerm 5863)
(* ussr *)
let k113 : plTerm = (`Atom "ussr" : plTerm)
(* 2521 *)
let k114 : plTerm = (plIntTerm 2521)
(* ussr *)
let k115 : plTerm = (`Atom "ussr" : plTerm)
(* 2521 *)
let k116 : plTerm = (plIntTerm 2521)
(* usa *)
let k117 : plTerm = (`Atom "usa" : plTerm)
(* 2119 *)
let k118 : plTerm = (plIntTerm 2119)
(* usa *)
let k119 : plTerm = (`Atom "usa" : plTerm)
(* 2119 *)
let k120 : plTerm = (plIntTerm 2119)
(* indonesia *)
let k121 : plTerm = (`Atom "indonesia" : plTerm)
(* 1276 *)
let k122 : plTerm = (plIntTerm 1276)
(* indonesia *)
let k123 : plTerm = (`Atom "indonesia" : plTerm)
(* 1276 *)
let k124 : plTerm = (plIntTerm 1276)
(* japan *)
let k125 : plTerm = (`Atom "japan" : plTerm)
(* 1097 *)
let k126 : plTerm = (plIntTerm 1097)
(* japan *)
let k127 : plTerm = (`Atom "japan" : plTerm)
(* 1097 *)
let k128 : plTerm = (plIntTerm 1097)
(* brazil *)
let k129 : plTerm = (`Atom "brazil" : plTerm)
(* 1042 *)
let k130 : plTerm = (plIntTerm 1042)
(* brazil *)
let k131 : plTerm = (`Atom "brazil" : plTerm)
(* 1042 *)
let k132 : plTerm = (plIntTerm 1042)
(* bangladesh *)
let k133 : plTerm = (`Atom "bangladesh" : plTerm)
(* 750 *)
let k134 : plTerm = (plIntTerm 750)
(* bangladesh *)
let k135 : plTerm = (`Atom "bangladesh" : plTerm)
(* 750 *)
let k136 : plTerm = (plIntTerm 750)
(* pakistan *)
let k137 : plTerm = (`Atom "pakistan" : plTerm)
(* 682 *)
let k138 : plTerm = (plIntTerm 682)
(* pakistan *)
let k139 : plTerm = (`Atom "pakistan" : plTerm)
(* 682 *)
let k140 : plTerm = (plIntTerm 682)
(* w_germany *)
let k141 : plTerm = (`Atom "w_germany" : plTerm)
(* 620 *)
let k142 : plTerm = (plIntTerm 620)
(* w_germany *)
let k143 : plTerm = (`Atom "w_germany" : plTerm)
(* 620 *)
let k144 : plTerm = (plIntTerm 620)
(* nigeria *)
let k145 : plTerm = (`Atom "nigeria" : plTerm)
(* 613 *)
let k146 : plTerm = (plIntTerm 613)
(* nigeria *)
let k147 : plTerm = (`Atom "nigeria" : plTerm)
(* 613 *)
let k148 : plTerm = (plIntTerm 613)
(* mexico *)
let k149 : plTerm = (`Atom "mexico" : plTerm)
(* 581 *)
let k150 : plTerm = (plIntTerm 581)
(* mexico *)
let k151 : plTerm = (`Atom "mexico" : plTerm)
(* 581 *)
let k152 : plTerm = (plIntTerm 581)
(* uk *)
let k153 : plTerm = (`Atom "uk" : plTerm)
(* 559 *)
let k154 : plTerm = (plIntTerm 559)
(* uk *)
let k155 : plTerm = (`Atom "uk" : plTerm)
(* 559 *)
let k156 : plTerm = (plIntTerm 559)
(* italy *)
let k157 : plTerm = (`Atom "italy" : plTerm)
(* 554 *)
let k158 : plTerm = (plIntTerm 554)
(* italy *)
let k159 : plTerm = (`Atom "italy" : plTerm)
(* 554 *)
let k160 : plTerm = (plIntTerm 554)
(* france *)
let k161 : plTerm = (`Atom "france" : plTerm)
(* 525 *)
let k162 : plTerm = (plIntTerm 525)
(* france *)
let k163 : plTerm = (`Atom "france" : plTerm)
(* 525 *)
let k164 : plTerm = (plIntTerm 525)
(* philippines *)
let k165 : plTerm = (`Atom "philippines" : plTerm)
(* 415 *)
let k166 : plTerm = (plIntTerm 415)
(* philippines *)
let k167 : plTerm = (`Atom "philippines" : plTerm)
(* 415 *)
let k168 : plTerm = (plIntTerm 415)
(* thailand *)
let k169 : plTerm = (`Atom "thailand" : plTerm)
(* 410 *)
let k170 : plTerm = (plIntTerm 410)
(* thailand *)
let k171 : plTerm = (`Atom "thailand" : plTerm)
(* 410 *)
let k172 : plTerm = (plIntTerm 410)
(* turkey *)
let k173 : plTerm = (`Atom "turkey" : plTerm)
(* 383 *)
let k174 : plTerm = (plIntTerm 383)
(* turkey *)
let k175 : plTerm = (`Atom "turkey" : plTerm)
(* 383 *)
let k176 : plTerm = (plIntTerm 383)
(* egypt *)
let k177 : plTerm = (`Atom "egypt" : plTerm)
(* 364 *)
let k178 : plTerm = (plIntTerm 364)
(* egypt *)
let k179 : plTerm = (`Atom "egypt" : plTerm)
(* 364 *)
let k180 : plTerm = (plIntTerm 364)
(* spain *)
let k181 : plTerm = (`Atom "spain" : plTerm)
(* 352 *)
let k182 : plTerm = (plIntTerm 352)
(* spain *)
let k183 : plTerm = (`Atom "spain" : plTerm)
(* 352 *)
let k184 : plTerm = (plIntTerm 352)
(* poland *)
let k185 : plTerm = (`Atom "poland" : plTerm)
(* 337 *)
let k186 : plTerm = (plIntTerm 337)
(* poland *)
let k187 : plTerm = (`Atom "poland" : plTerm)
(* 337 *)
let k188 : plTerm = (plIntTerm 337)
(* s_korea *)
let k189 : plTerm = (`Atom "s_korea" : plTerm)
(* 335 *)
let k190 : plTerm = (plIntTerm 335)
(* s_korea *)
let k191 : plTerm = (`Atom "s_korea" : plTerm)
(* 335 *)
let k192 : plTerm = (plIntTerm 335)
(* iran *)
let k193 : plTerm = (`Atom "iran" : plTerm)
(* 320 *)
let k194 : plTerm = (plIntTerm 320)
(* iran *)
let k195 : plTerm = (`Atom "iran" : plTerm)
(* 320 *)
let k196 : plTerm = (plIntTerm 320)
(* ethiopia *)
let k197 : plTerm = (`Atom "ethiopia" : plTerm)
(* 272 *)
let k198 : plTerm = (plIntTerm 272)
(* ethiopia *)
let k199 : plTerm = (`Atom "ethiopia" : plTerm)
(* 272 *)
let k200 : plTerm = (plIntTerm 272)
(* argentina *)
let k201 : plTerm = (`Atom "argentina" : plTerm)
(* 251 *)
let k202 : plTerm = (plIntTerm 251)
(* argentina *)
let k203 : plTerm = (`Atom "argentina" : plTerm)
(* 251 *)
let k204 : plTerm = (plIntTerm 251)
let k205 : plTerm = (Jit.me_cmp "<")
let k207 : is_number = (Jit.num_const (plIntTerm 21))
let k208 : Z.t = (Z.of_string "21")
let k210 : is_number = (Jit.num_const (plIntTerm 20))
let k211 : Z.t = (Z.of_string "20")
let k213 : plTerm = (Jit.me_cmp ">")



(* ==========================================================================
   user:area/2

   %% clause 0:  area(china,3380).
   %% clause 1:  area(india,1139).
   %% clause 2:  area(ussr,8708).
   %% clause 3:  area(usa,3609).
   %% clause 4:  area(indonesia,570).
   %% clause 5:  area(japan,148).
   %% clause 6:  area(brazil,3288).
   %% clause 7:  area(bangladesh,55).
   %% clause 8:  area(pakistan,311).
   %% clause 9:  area(w_germany,96).
   %% clause 10:  area(nigeria,373).
   %% clause 11:  area(mexico,764).
   %% clause 12:  area(uk,86).
   %% clause 13:  area(italy,116).
   %% clause 14:  area(france,213).
   %% clause 15:  area(philippines,90).
   %% clause 16:  area(thailand,200).
   %% clause 17:  area(turkey,296).
   %% clause 18:  area(egypt,386).
   %% clause 19:  area(spain,190).
   %% clause 20:  area(poland,121).
   %% clause 21:  area(s_korea,37).
   %% clause 22:  area(iran,628).
   %% clause 23:  area(ethiopia,350).
   %% clause 24:  area(argentina,1080).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c8 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c9 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c10 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c11 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c12 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c13 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c14 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c15 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c16 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c17 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c18 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c19 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c20 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c21 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c22 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c23 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c24 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "argentina" -> p2_c24 a0 a1 ctx cc alt | "bangladesh" -> p2_c7 a0 a1 ctx cc alt | "brazil" -> p2_c6 a0 a1 ctx cc alt | "china" -> p2_c0 a0 a1 ctx cc alt | "egypt" -> p2_c18 a0 a1 ctx cc alt | "ethiopia" -> p2_c23 a0 a1 ctx cc alt | "france" -> p2_c14 a0 a1 ctx cc alt | "india" -> p2_c1 a0 a1 ctx cc alt | "indonesia" -> p2_c4 a0 a1 ctx cc alt | "iran" -> p2_c22 a0 a1 ctx cc alt | "italy" -> p2_c13 a0 a1 ctx cc alt | "japan" -> p2_c5 a0 a1 ctx cc alt | "mexico" -> p2_c11 a0 a1 ctx cc alt | "nigeria" -> p2_c10 a0 a1 ctx cc alt | "pakistan" -> p2_c8 a0 a1 ctx cc alt | "philippines" -> p2_c15 a0 a1 ctx cc alt | "poland" -> p2_c20 a0 a1 ctx cc alt | "s_korea" -> p2_c21 a0 a1 ctx cc alt | "spain" -> p2_c19 a0 a1 ctx cc alt | "thailand" -> p2_c16 a0 a1 ctx cc alt | "turkey" -> p2_c17 a0 a1 ctx cc alt | "uk" -> p2_c12 a0 a1 ctx cc alt | "usa" -> p2_c3 a0 a1 ctx cc alt | "ussr" -> p2_c2 a0 a1 ctx cc alt | "w_germany" -> p2_c9 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  area(china,3380). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: china *)
  match Jit.match_atomic a0 k5 with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 3380 *)
  match Jit.match_atomic a1 k6 with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 ctx cc alt | Ok ->
  p2_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k7 (fun alt -> Jit.unify a1 k8 (fun alt -> flush_wakeups (fun alt -> p2_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  area(india,1139). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: india *)
  match Jit.match_atomic a0 k9 with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 1139 *)
  match Jit.match_atomic a1 k10 with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 ctx cc alt | Ok ->
  p2_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k11 (fun alt -> Jit.unify a1 k12 (fun alt -> flush_wakeups (fun alt -> p2_c1_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  area(ussr,8708). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: ussr *)
  match Jit.match_atomic a0 k13 with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 8708 *)
  match Jit.match_atomic a1 k14 with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 ctx cc alt | Ok ->
  p2_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k15 (fun alt -> Jit.unify a1 k16 (fun alt -> flush_wakeups (fun alt -> p2_c2_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  area(usa,3609). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: usa *)
  match Jit.match_atomic a0 k17 with
  | Fail -> plFail alt | Slow -> p2_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 3609 *)
  match Jit.match_atomic a1 k18 with
  | Fail -> plFail alt | Slow -> p2_c3_slow a0 a1 ctx cc alt | Ok ->
  p2_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c3_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k19 (fun alt -> Jit.unify a1 k20 (fun alt -> flush_wakeups (fun alt -> p2_c3_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  area(indonesia,570). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: indonesia *)
  match Jit.match_atomic a0 k21 with
  | Fail -> plFail alt | Slow -> p2_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 570 *)
  match Jit.match_atomic a1 k22 with
  | Fail -> plFail alt | Slow -> p2_c4_slow a0 a1 ctx cc alt | Ok ->
  p2_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c4_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k23 (fun alt -> Jit.unify a1 k24 (fun alt -> flush_wakeups (fun alt -> p2_c4_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  area(japan,148). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: japan *)
  match Jit.match_atomic a0 k25 with
  | Fail -> plFail alt | Slow -> p2_c5_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 148 *)
  match Jit.match_atomic a1 k26 with
  | Fail -> plFail alt | Slow -> p2_c5_slow a0 a1 ctx cc alt | Ok ->
  p2_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c5_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k27 (fun alt -> Jit.unify a1 k28 (fun alt -> flush_wakeups (fun alt -> p2_c5_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c5_body (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  area(brazil,3288). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c6_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: brazil *)
  match Jit.match_atomic a0 k29 with
  | Fail -> plFail alt | Slow -> p2_c6_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 3288 *)
  match Jit.match_atomic a1 k30 with
  | Fail -> plFail alt | Slow -> p2_c6_slow a0 a1 ctx cc alt | Ok ->
  p2_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c6_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k31 (fun alt -> Jit.unify a1 k32 (fun alt -> flush_wakeups (fun alt -> p2_c6_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c6_body (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  area(bangladesh,55). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c7_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: bangladesh *)
  match Jit.match_atomic a0 k33 with
  | Fail -> plFail alt | Slow -> p2_c7_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 55 *)
  match Jit.match_atomic a1 k34 with
  | Fail -> plFail alt | Slow -> p2_c7_slow a0 a1 ctx cc alt | Ok ->
  p2_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c7_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k35 (fun alt -> Jit.unify a1 k36 (fun alt -> flush_wakeups (fun alt -> p2_c7_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c7_body (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  area(pakistan,311). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c8_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: pakistan *)
  match Jit.match_atomic a0 k37 with
  | Fail -> plFail alt | Slow -> p2_c8_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 311 *)
  match Jit.match_atomic a1 k38 with
  | Fail -> plFail alt | Slow -> p2_c8_slow a0 a1 ctx cc alt | Ok ->
  p2_c8_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c8_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k39 (fun alt -> Jit.unify a1 k40 (fun alt -> flush_wakeups (fun alt -> p2_c8_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c8_body (ctx:pl_context) cc alt =
  cc alt

(* clause 9:  area(w_germany,96). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c9 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c9_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: w_germany *)
  match Jit.match_atomic a0 k41 with
  | Fail -> plFail alt | Slow -> p2_c9_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 96 *)
  match Jit.match_atomic a1 k42 with
  | Fail -> plFail alt | Slow -> p2_c9_slow a0 a1 ctx cc alt | Ok ->
  p2_c9_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c9_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k43 (fun alt -> Jit.unify a1 k44 (fun alt -> flush_wakeups (fun alt -> p2_c9_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c9_body (ctx:pl_context) cc alt =
  cc alt

(* clause 10:  area(nigeria,373). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c10 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c10_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: nigeria *)
  match Jit.match_atomic a0 k45 with
  | Fail -> plFail alt | Slow -> p2_c10_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 373 *)
  match Jit.match_atomic a1 k46 with
  | Fail -> plFail alt | Slow -> p2_c10_slow a0 a1 ctx cc alt | Ok ->
  p2_c10_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c10_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k47 (fun alt -> Jit.unify a1 k48 (fun alt -> flush_wakeups (fun alt -> p2_c10_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c10_body (ctx:pl_context) cc alt =
  cc alt

(* clause 11:  area(mexico,764). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c11 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c11_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: mexico *)
  match Jit.match_atomic a0 k49 with
  | Fail -> plFail alt | Slow -> p2_c11_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 764 *)
  match Jit.match_atomic a1 k50 with
  | Fail -> plFail alt | Slow -> p2_c11_slow a0 a1 ctx cc alt | Ok ->
  p2_c11_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c11_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k51 (fun alt -> Jit.unify a1 k52 (fun alt -> flush_wakeups (fun alt -> p2_c11_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c11_body (ctx:pl_context) cc alt =
  cc alt

(* clause 12:  area(uk,86). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c12 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c12_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: uk *)
  match Jit.match_atomic a0 k53 with
  | Fail -> plFail alt | Slow -> p2_c12_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 86 *)
  match Jit.match_atomic a1 k54 with
  | Fail -> plFail alt | Slow -> p2_c12_slow a0 a1 ctx cc alt | Ok ->
  p2_c12_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c12_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k55 (fun alt -> Jit.unify a1 k56 (fun alt -> flush_wakeups (fun alt -> p2_c12_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c12_body (ctx:pl_context) cc alt =
  cc alt

(* clause 13:  area(italy,116). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c13 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c13_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: italy *)
  match Jit.match_atomic a0 k57 with
  | Fail -> plFail alt | Slow -> p2_c13_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 116 *)
  match Jit.match_atomic a1 k58 with
  | Fail -> plFail alt | Slow -> p2_c13_slow a0 a1 ctx cc alt | Ok ->
  p2_c13_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c13_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k59 (fun alt -> Jit.unify a1 k60 (fun alt -> flush_wakeups (fun alt -> p2_c13_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c13_body (ctx:pl_context) cc alt =
  cc alt

(* clause 14:  area(france,213). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c14 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c14_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: france *)
  match Jit.match_atomic a0 k61 with
  | Fail -> plFail alt | Slow -> p2_c14_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 213 *)
  match Jit.match_atomic a1 k62 with
  | Fail -> plFail alt | Slow -> p2_c14_slow a0 a1 ctx cc alt | Ok ->
  p2_c14_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c14_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k63 (fun alt -> Jit.unify a1 k64 (fun alt -> flush_wakeups (fun alt -> p2_c14_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c14_body (ctx:pl_context) cc alt =
  cc alt

(* clause 15:  area(philippines,90). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c15 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c15_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: philippines *)
  match Jit.match_atomic a0 k65 with
  | Fail -> plFail alt | Slow -> p2_c15_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 90 *)
  match Jit.match_atomic a1 k66 with
  | Fail -> plFail alt | Slow -> p2_c15_slow a0 a1 ctx cc alt | Ok ->
  p2_c15_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c15_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k67 (fun alt -> Jit.unify a1 k68 (fun alt -> flush_wakeups (fun alt -> p2_c15_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c15_body (ctx:pl_context) cc alt =
  cc alt

(* clause 16:  area(thailand,200). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c16 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c16_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: thailand *)
  match Jit.match_atomic a0 k69 with
  | Fail -> plFail alt | Slow -> p2_c16_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 200 *)
  match Jit.match_atomic a1 k70 with
  | Fail -> plFail alt | Slow -> p2_c16_slow a0 a1 ctx cc alt | Ok ->
  p2_c16_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c16_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k71 (fun alt -> Jit.unify a1 k72 (fun alt -> flush_wakeups (fun alt -> p2_c16_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c16_body (ctx:pl_context) cc alt =
  cc alt

(* clause 17:  area(turkey,296). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c17 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c17_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: turkey *)
  match Jit.match_atomic a0 k73 with
  | Fail -> plFail alt | Slow -> p2_c17_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 296 *)
  match Jit.match_atomic a1 k74 with
  | Fail -> plFail alt | Slow -> p2_c17_slow a0 a1 ctx cc alt | Ok ->
  p2_c17_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c17_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k75 (fun alt -> Jit.unify a1 k76 (fun alt -> flush_wakeups (fun alt -> p2_c17_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c17_body (ctx:pl_context) cc alt =
  cc alt

(* clause 18:  area(egypt,386). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c18 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c18_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: egypt *)
  match Jit.match_atomic a0 k77 with
  | Fail -> plFail alt | Slow -> p2_c18_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 386 *)
  match Jit.match_atomic a1 k78 with
  | Fail -> plFail alt | Slow -> p2_c18_slow a0 a1 ctx cc alt | Ok ->
  p2_c18_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c18_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k79 (fun alt -> Jit.unify a1 k80 (fun alt -> flush_wakeups (fun alt -> p2_c18_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c18_body (ctx:pl_context) cc alt =
  cc alt

(* clause 19:  area(spain,190). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c19 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c19_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: spain *)
  match Jit.match_atomic a0 k81 with
  | Fail -> plFail alt | Slow -> p2_c19_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 190 *)
  match Jit.match_atomic a1 k82 with
  | Fail -> plFail alt | Slow -> p2_c19_slow a0 a1 ctx cc alt | Ok ->
  p2_c19_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c19_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k83 (fun alt -> Jit.unify a1 k84 (fun alt -> flush_wakeups (fun alt -> p2_c19_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c19_body (ctx:pl_context) cc alt =
  cc alt

(* clause 20:  area(poland,121). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c20 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c20_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: poland *)
  match Jit.match_atomic a0 k85 with
  | Fail -> plFail alt | Slow -> p2_c20_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 121 *)
  match Jit.match_atomic a1 k86 with
  | Fail -> plFail alt | Slow -> p2_c20_slow a0 a1 ctx cc alt | Ok ->
  p2_c20_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c20_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k87 (fun alt -> Jit.unify a1 k88 (fun alt -> flush_wakeups (fun alt -> p2_c20_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c20_body (ctx:pl_context) cc alt =
  cc alt

(* clause 21:  area(s_korea,37). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c21 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c21_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: s_korea *)
  match Jit.match_atomic a0 k89 with
  | Fail -> plFail alt | Slow -> p2_c21_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 37 *)
  match Jit.match_atomic a1 k90 with
  | Fail -> plFail alt | Slow -> p2_c21_slow a0 a1 ctx cc alt | Ok ->
  p2_c21_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c21_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k91 (fun alt -> Jit.unify a1 k92 (fun alt -> flush_wakeups (fun alt -> p2_c21_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c21_body (ctx:pl_context) cc alt =
  cc alt

(* clause 22:  area(iran,628). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c22 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c22_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: iran *)
  match Jit.match_atomic a0 k93 with
  | Fail -> plFail alt | Slow -> p2_c22_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 628 *)
  match Jit.match_atomic a1 k94 with
  | Fail -> plFail alt | Slow -> p2_c22_slow a0 a1 ctx cc alt | Ok ->
  p2_c22_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c22_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k95 (fun alt -> Jit.unify a1 k96 (fun alt -> flush_wakeups (fun alt -> p2_c22_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c22_body (ctx:pl_context) cc alt =
  cc alt

(* clause 23:  area(ethiopia,350). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c23 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c23_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: ethiopia *)
  match Jit.match_atomic a0 k97 with
  | Fail -> plFail alt | Slow -> p2_c23_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 350 *)
  match Jit.match_atomic a1 k98 with
  | Fail -> plFail alt | Slow -> p2_c23_slow a0 a1 ctx cc alt | Ok ->
  p2_c23_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c23_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k99 (fun alt -> Jit.unify a1 k100 (fun alt -> flush_wakeups (fun alt -> p2_c23_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c23_body (ctx:pl_context) cc alt =
  cc alt

(* clause 24:  area(argentina,1080). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c24 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c24_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: argentina *)
  match Jit.match_atomic a0 k101 with
  | Fail -> plFail alt | Slow -> p2_c24_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 1080 *)
  match Jit.match_atomic a1 k102 with
  | Fail -> plFail alt | Slow -> p2_c24_slow a0 a1 ctx cc alt | Ok ->
  p2_c24_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c24_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k103 (fun alt -> Jit.unify a1 k104 (fun alt -> flush_wakeups (fun alt -> p2_c24_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c24_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:pop/2

   %% clause 0:  pop(china,8250).
   %% clause 1:  pop(india,5863).
   %% clause 2:  pop(ussr,2521).
   %% clause 3:  pop(usa,2119).
   %% clause 4:  pop(indonesia,1276).
   %% clause 5:  pop(japan,1097).
   %% clause 6:  pop(brazil,1042).
   %% clause 7:  pop(bangladesh,750).
   %% clause 8:  pop(pakistan,682).
   %% clause 9:  pop(w_germany,620).
   %% clause 10:  pop(nigeria,613).
   %% clause 11:  pop(mexico,581).
   %% clause 12:  pop(uk,559).
   %% clause 13:  pop(italy,554).
   %% clause 14:  pop(france,525).
   %% clause 15:  pop(philippines,415).
   %% clause 16:  pop(thailand,410).
   %% clause 17:  pop(turkey,383).
   %% clause 18:  pop(egypt,364).
   %% clause 19:  pop(spain,352).
   %% clause 20:  pop(poland,337).
   %% clause 21:  pop(s_korea,335).
   %% clause 22:  pop(iran,320).
   %% clause 23:  pop(ethiopia,272).
   %% clause 24:  pop(argentina,251).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c8 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c9 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c10 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c11 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c12 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c13 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c14 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c15 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c16 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c17 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c18 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c19 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c20 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c21 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c22 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c23 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c24 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "argentina" -> p3_c24 a0 a1 ctx cc alt | "bangladesh" -> p3_c7 a0 a1 ctx cc alt | "brazil" -> p3_c6 a0 a1 ctx cc alt | "china" -> p3_c0 a0 a1 ctx cc alt | "egypt" -> p3_c18 a0 a1 ctx cc alt | "ethiopia" -> p3_c23 a0 a1 ctx cc alt | "france" -> p3_c14 a0 a1 ctx cc alt | "india" -> p3_c1 a0 a1 ctx cc alt | "indonesia" -> p3_c4 a0 a1 ctx cc alt | "iran" -> p3_c22 a0 a1 ctx cc alt | "italy" -> p3_c13 a0 a1 ctx cc alt | "japan" -> p3_c5 a0 a1 ctx cc alt | "mexico" -> p3_c11 a0 a1 ctx cc alt | "nigeria" -> p3_c10 a0 a1 ctx cc alt | "pakistan" -> p3_c8 a0 a1 ctx cc alt | "philippines" -> p3_c15 a0 a1 ctx cc alt | "poland" -> p3_c20 a0 a1 ctx cc alt | "s_korea" -> p3_c21 a0 a1 ctx cc alt | "spain" -> p3_c19 a0 a1 ctx cc alt | "thailand" -> p3_c16 a0 a1 ctx cc alt | "turkey" -> p3_c17 a0 a1 ctx cc alt | "uk" -> p3_c12 a0 a1 ctx cc alt | "usa" -> p3_c3 a0 a1 ctx cc alt | "ussr" -> p3_c2 a0 a1 ctx cc alt | "w_germany" -> p3_c9 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  pop(china,8250). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: china *)
  match Jit.match_atomic a0 k105 with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 8250 *)
  match Jit.match_atomic a1 k106 with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 ctx cc alt | Ok ->
  p3_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k107 (fun alt -> Jit.unify a1 k108 (fun alt -> flush_wakeups (fun alt -> p3_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  pop(india,5863). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: india *)
  match Jit.match_atomic a0 k109 with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 5863 *)
  match Jit.match_atomic a1 k110 with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 ctx cc alt | Ok ->
  p3_c1_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k111 (fun alt -> Jit.unify a1 k112 (fun alt -> flush_wakeups (fun alt -> p3_c1_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  pop(ussr,2521). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: ussr *)
  match Jit.match_atomic a0 k113 with
  | Fail -> plFail alt | Slow -> p3_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 2521 *)
  match Jit.match_atomic a1 k114 with
  | Fail -> plFail alt | Slow -> p3_c2_slow a0 a1 ctx cc alt | Ok ->
  p3_c2_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c2_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k115 (fun alt -> Jit.unify a1 k116 (fun alt -> flush_wakeups (fun alt -> p3_c2_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c2_body (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  pop(usa,2119). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: usa *)
  match Jit.match_atomic a0 k117 with
  | Fail -> plFail alt | Slow -> p3_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 2119 *)
  match Jit.match_atomic a1 k118 with
  | Fail -> plFail alt | Slow -> p3_c3_slow a0 a1 ctx cc alt | Ok ->
  p3_c3_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c3_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k119 (fun alt -> Jit.unify a1 k120 (fun alt -> flush_wakeups (fun alt -> p3_c3_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c3_body (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  pop(indonesia,1276). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: indonesia *)
  match Jit.match_atomic a0 k121 with
  | Fail -> plFail alt | Slow -> p3_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 1276 *)
  match Jit.match_atomic a1 k122 with
  | Fail -> plFail alt | Slow -> p3_c4_slow a0 a1 ctx cc alt | Ok ->
  p3_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c4_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k123 (fun alt -> Jit.unify a1 k124 (fun alt -> flush_wakeups (fun alt -> p3_c4_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c4_body (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  pop(japan,1097). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: japan *)
  match Jit.match_atomic a0 k125 with
  | Fail -> plFail alt | Slow -> p3_c5_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 1097 *)
  match Jit.match_atomic a1 k126 with
  | Fail -> plFail alt | Slow -> p3_c5_slow a0 a1 ctx cc alt | Ok ->
  p3_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c5_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k127 (fun alt -> Jit.unify a1 k128 (fun alt -> flush_wakeups (fun alt -> p3_c5_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c5_body (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  pop(brazil,1042). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c6_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: brazil *)
  match Jit.match_atomic a0 k129 with
  | Fail -> plFail alt | Slow -> p3_c6_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 1042 *)
  match Jit.match_atomic a1 k130 with
  | Fail -> plFail alt | Slow -> p3_c6_slow a0 a1 ctx cc alt | Ok ->
  p3_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c6_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k131 (fun alt -> Jit.unify a1 k132 (fun alt -> flush_wakeups (fun alt -> p3_c6_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c6_body (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  pop(bangladesh,750). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c7_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: bangladesh *)
  match Jit.match_atomic a0 k133 with
  | Fail -> plFail alt | Slow -> p3_c7_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 750 *)
  match Jit.match_atomic a1 k134 with
  | Fail -> plFail alt | Slow -> p3_c7_slow a0 a1 ctx cc alt | Ok ->
  p3_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c7_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k135 (fun alt -> Jit.unify a1 k136 (fun alt -> flush_wakeups (fun alt -> p3_c7_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c7_body (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  pop(pakistan,682). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c8_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: pakistan *)
  match Jit.match_atomic a0 k137 with
  | Fail -> plFail alt | Slow -> p3_c8_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 682 *)
  match Jit.match_atomic a1 k138 with
  | Fail -> plFail alt | Slow -> p3_c8_slow a0 a1 ctx cc alt | Ok ->
  p3_c8_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c8_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k139 (fun alt -> Jit.unify a1 k140 (fun alt -> flush_wakeups (fun alt -> p3_c8_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c8_body (ctx:pl_context) cc alt =
  cc alt

(* clause 9:  pop(w_germany,620). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c9 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c9_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: w_germany *)
  match Jit.match_atomic a0 k141 with
  | Fail -> plFail alt | Slow -> p3_c9_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 620 *)
  match Jit.match_atomic a1 k142 with
  | Fail -> plFail alt | Slow -> p3_c9_slow a0 a1 ctx cc alt | Ok ->
  p3_c9_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c9_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k143 (fun alt -> Jit.unify a1 k144 (fun alt -> flush_wakeups (fun alt -> p3_c9_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c9_body (ctx:pl_context) cc alt =
  cc alt

(* clause 10:  pop(nigeria,613). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c10 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c10_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: nigeria *)
  match Jit.match_atomic a0 k145 with
  | Fail -> plFail alt | Slow -> p3_c10_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 613 *)
  match Jit.match_atomic a1 k146 with
  | Fail -> plFail alt | Slow -> p3_c10_slow a0 a1 ctx cc alt | Ok ->
  p3_c10_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c10_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k147 (fun alt -> Jit.unify a1 k148 (fun alt -> flush_wakeups (fun alt -> p3_c10_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c10_body (ctx:pl_context) cc alt =
  cc alt

(* clause 11:  pop(mexico,581). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c11 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c11_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: mexico *)
  match Jit.match_atomic a0 k149 with
  | Fail -> plFail alt | Slow -> p3_c11_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 581 *)
  match Jit.match_atomic a1 k150 with
  | Fail -> plFail alt | Slow -> p3_c11_slow a0 a1 ctx cc alt | Ok ->
  p3_c11_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c11_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k151 (fun alt -> Jit.unify a1 k152 (fun alt -> flush_wakeups (fun alt -> p3_c11_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c11_body (ctx:pl_context) cc alt =
  cc alt

(* clause 12:  pop(uk,559). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c12 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c12_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: uk *)
  match Jit.match_atomic a0 k153 with
  | Fail -> plFail alt | Slow -> p3_c12_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 559 *)
  match Jit.match_atomic a1 k154 with
  | Fail -> plFail alt | Slow -> p3_c12_slow a0 a1 ctx cc alt | Ok ->
  p3_c12_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c12_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k155 (fun alt -> Jit.unify a1 k156 (fun alt -> flush_wakeups (fun alt -> p3_c12_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c12_body (ctx:pl_context) cc alt =
  cc alt

(* clause 13:  pop(italy,554). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c13 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c13_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: italy *)
  match Jit.match_atomic a0 k157 with
  | Fail -> plFail alt | Slow -> p3_c13_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 554 *)
  match Jit.match_atomic a1 k158 with
  | Fail -> plFail alt | Slow -> p3_c13_slow a0 a1 ctx cc alt | Ok ->
  p3_c13_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c13_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k159 (fun alt -> Jit.unify a1 k160 (fun alt -> flush_wakeups (fun alt -> p3_c13_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c13_body (ctx:pl_context) cc alt =
  cc alt

(* clause 14:  pop(france,525). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c14 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c14_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: france *)
  match Jit.match_atomic a0 k161 with
  | Fail -> plFail alt | Slow -> p3_c14_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 525 *)
  match Jit.match_atomic a1 k162 with
  | Fail -> plFail alt | Slow -> p3_c14_slow a0 a1 ctx cc alt | Ok ->
  p3_c14_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c14_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k163 (fun alt -> Jit.unify a1 k164 (fun alt -> flush_wakeups (fun alt -> p3_c14_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c14_body (ctx:pl_context) cc alt =
  cc alt

(* clause 15:  pop(philippines,415). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c15 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c15_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: philippines *)
  match Jit.match_atomic a0 k165 with
  | Fail -> plFail alt | Slow -> p3_c15_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 415 *)
  match Jit.match_atomic a1 k166 with
  | Fail -> plFail alt | Slow -> p3_c15_slow a0 a1 ctx cc alt | Ok ->
  p3_c15_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c15_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k167 (fun alt -> Jit.unify a1 k168 (fun alt -> flush_wakeups (fun alt -> p3_c15_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c15_body (ctx:pl_context) cc alt =
  cc alt

(* clause 16:  pop(thailand,410). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c16 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c16_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: thailand *)
  match Jit.match_atomic a0 k169 with
  | Fail -> plFail alt | Slow -> p3_c16_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 410 *)
  match Jit.match_atomic a1 k170 with
  | Fail -> plFail alt | Slow -> p3_c16_slow a0 a1 ctx cc alt | Ok ->
  p3_c16_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c16_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k171 (fun alt -> Jit.unify a1 k172 (fun alt -> flush_wakeups (fun alt -> p3_c16_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c16_body (ctx:pl_context) cc alt =
  cc alt

(* clause 17:  pop(turkey,383). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c17 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c17_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: turkey *)
  match Jit.match_atomic a0 k173 with
  | Fail -> plFail alt | Slow -> p3_c17_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 383 *)
  match Jit.match_atomic a1 k174 with
  | Fail -> plFail alt | Slow -> p3_c17_slow a0 a1 ctx cc alt | Ok ->
  p3_c17_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c17_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k175 (fun alt -> Jit.unify a1 k176 (fun alt -> flush_wakeups (fun alt -> p3_c17_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c17_body (ctx:pl_context) cc alt =
  cc alt

(* clause 18:  pop(egypt,364). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c18 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c18_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: egypt *)
  match Jit.match_atomic a0 k177 with
  | Fail -> plFail alt | Slow -> p3_c18_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 364 *)
  match Jit.match_atomic a1 k178 with
  | Fail -> plFail alt | Slow -> p3_c18_slow a0 a1 ctx cc alt | Ok ->
  p3_c18_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c18_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k179 (fun alt -> Jit.unify a1 k180 (fun alt -> flush_wakeups (fun alt -> p3_c18_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c18_body (ctx:pl_context) cc alt =
  cc alt

(* clause 19:  pop(spain,352). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c19 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c19_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: spain *)
  match Jit.match_atomic a0 k181 with
  | Fail -> plFail alt | Slow -> p3_c19_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 352 *)
  match Jit.match_atomic a1 k182 with
  | Fail -> plFail alt | Slow -> p3_c19_slow a0 a1 ctx cc alt | Ok ->
  p3_c19_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c19_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k183 (fun alt -> Jit.unify a1 k184 (fun alt -> flush_wakeups (fun alt -> p3_c19_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c19_body (ctx:pl_context) cc alt =
  cc alt

(* clause 20:  pop(poland,337). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c20 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c20_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: poland *)
  match Jit.match_atomic a0 k185 with
  | Fail -> plFail alt | Slow -> p3_c20_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 337 *)
  match Jit.match_atomic a1 k186 with
  | Fail -> plFail alt | Slow -> p3_c20_slow a0 a1 ctx cc alt | Ok ->
  p3_c20_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c20_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k187 (fun alt -> Jit.unify a1 k188 (fun alt -> flush_wakeups (fun alt -> p3_c20_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c20_body (ctx:pl_context) cc alt =
  cc alt

(* clause 21:  pop(s_korea,335). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c21 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c21_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: s_korea *)
  match Jit.match_atomic a0 k189 with
  | Fail -> plFail alt | Slow -> p3_c21_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 335 *)
  match Jit.match_atomic a1 k190 with
  | Fail -> plFail alt | Slow -> p3_c21_slow a0 a1 ctx cc alt | Ok ->
  p3_c21_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c21_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k191 (fun alt -> Jit.unify a1 k192 (fun alt -> flush_wakeups (fun alt -> p3_c21_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c21_body (ctx:pl_context) cc alt =
  cc alt

(* clause 22:  pop(iran,320). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c22 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c22_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: iran *)
  match Jit.match_atomic a0 k193 with
  | Fail -> plFail alt | Slow -> p3_c22_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 320 *)
  match Jit.match_atomic a1 k194 with
  | Fail -> plFail alt | Slow -> p3_c22_slow a0 a1 ctx cc alt | Ok ->
  p3_c22_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c22_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k195 (fun alt -> Jit.unify a1 k196 (fun alt -> flush_wakeups (fun alt -> p3_c22_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c22_body (ctx:pl_context) cc alt =
  cc alt

(* clause 23:  pop(ethiopia,272). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c23 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c23_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: ethiopia *)
  match Jit.match_atomic a0 k197 with
  | Fail -> plFail alt | Slow -> p3_c23_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 272 *)
  match Jit.match_atomic a1 k198 with
  | Fail -> plFail alt | Slow -> p3_c23_slow a0 a1 ctx cc alt | Ok ->
  p3_c23_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c23_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k199 (fun alt -> Jit.unify a1 k200 (fun alt -> flush_wakeups (fun alt -> p3_c23_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c23_body (ctx:pl_context) cc alt =
  cc alt

(* clause 24:  pop(argentina,251). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c24 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c24_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: argentina *)
  match Jit.match_atomic a0 k201 with
  | Fail -> plFail alt | Slow -> p3_c24_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 251 *)
  match Jit.match_atomic a1 k202 with
  | Fail -> plFail alt | Slow -> p3_c24_slow a0 a1 ctx cc alt | Ok ->
  p3_c24_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c24_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 k203 (fun alt -> Jit.unify a1 k204 (fun alt -> flush_wakeups (fun alt -> p3_c24_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c24_body (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:density/2

   %% clause 0:  density(V1,V0):-pop(V1,V3),area(V1,V2),V0isV3*100//V2.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p0_c0 a0 a1 ctx cc alt

(* clause 0:  density(V1,V0):-pop(V1,V3),area(V1,V2),V0isV3*100//V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p0_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v3 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v3) { source_module = m4; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m4; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = k3 in o2 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o1 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:query/1

   %% clause 0:  query(quad(V0,V1,V2,V3)):-density(V0,V1),density(V2,V3),V1>V3,V5is 20*V1,V4is 21*V3,V5<V4.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("quad", 4) -> p4_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  query(quad(V0,V1,V2,V3)):-density(V0,V1),density(V2,V3),V1>V3,V5is 20*V1,V4is 21*V3,V5<V4. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: quad(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("quad", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "quad" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "quad" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 ctx cc alt | Ok ->
  p4_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "quad" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v5 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v1) { source_module = m4; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v2) (v3) { source_module = m4; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk212 = (fun alt ->
      (let kk209 = (fun alt ->
      (let kk206 = (fun alt ->
      (match (try Some (Z.compare (Jit.int_of v5) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k205 v4) in let n1 = (BasicArithmetic.num ~me:k205 v5) in
  if BasicArithmetic.pl0_TEST_2 ~me:k205 n1 (<) n2 then cc alt else plFail alt) in general ())) in (match (try Some (Z.mul k208 (Jit.int_of v3)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v4 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk206 alt | _ -> flush_wakeups kk206 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = k207 in let n2 = (BasicArithmetic.num ~me:Jit.me_is v3) in o2 ~me:Jit.me_is n1 n2) in if pl_unify v4 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk206 alt | _ -> flush_wakeups kk206 alt) else plFail alt) in general ()))) in (match (try Some (Z.mul k211 (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk209 alt | _ -> flush_wakeups kk209 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = k210 in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o2 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk209 alt | _ -> flush_wakeups kk209 alt) else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v3)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk212 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k213 v3) in let n1 = (BasicArithmetic.num ~me:k213 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k213 n1 (>) n2 then kk212 alt else plFail alt) in general ()))) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-query(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p1_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-query(V0). *)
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
  (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) { source_module = m4; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p5_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p5_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

let () = Jit.register "1b05d04cb8ff6e6e5c50c3ae44a1e359" (fun () ->
  let batch = "1b05d04cb8ff6e6e5c50c3ae44a1e359" in
  Jit.install batch "user" "density" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "area" 2 (fun args ctx cc alt -> p2 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "pop" 2 (fun args ctx cc alt -> p3 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "query" 1 (fun args ctx cc alt -> p4 args.(0) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p5 args.(0) ctx cc alt);
  ())
