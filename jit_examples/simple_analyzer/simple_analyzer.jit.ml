[@@@warning "-a"]
open MI_Pl
let m2 = Jit.module_ "user"
let r3 = Jit.find_ref "user" ">" 2
let k4 : Z.t = (Z.of_string "1")
let k6 : plTerm = (plIntTerm (1))
let r7 = Jit.find_ref "user" "is" 2
let r8 = Jit.find_ref "user" "arg" 3
let r10 = Jit.find_ref "user" "=<" 2
let k11 : plTerm = (`Atom "leaf" : plTerm)
let k12 : plTerm = (`Atom "leaf" : plTerm)
let k17 : Z.t = (Z.of_string "0")
let k19 : plTerm = (plIntTerm (0))
let k20 : Z.t = (Z.of_string "0")
let k22 : plTerm = (plIntTerm (0))
let k29 : plTerm = (`Atom "dummy" : plTerm)
let k30 : plTerm = (`Atom "dummy" : plTerm)
let k31 : plTerm = (`Atom "dummy" : plTerm)
let k32 : plTerm = (`Atom "dummy" : plTerm)
let k33 : plTerm = (plIntTerm (0))
let k34 : plTerm = (plIntTerm (0))
let k37 : plTerm = (`Atom "true" : plTerm)
let k38 : plTerm = (`Atom "true" : plTerm)
let r41 = Jit.find_ref "user" "keysort" 2
let k42 : plTerm = (`Atom "<" : plTerm)
let k43 : plTerm = (`Atom "<" : plTerm)
let k44 : plTerm = (`Atom "=" : plTerm)
let k47 : plTerm = (`Atom "=" : plTerm)
let k48 : plTerm = (`Atom ">" : plTerm)
let k49 : plTerm = (`Atom ">" : plTerm)
let r50 = Jit.find_ref "user" "sort" 2
let r51 = Jit.find_ref "user" "functor" 3
let k52 : plTerm = (`Atom "=" : plTerm)
let k53 : plTerm = (`Atom "=" : plTerm)
let k54 : plTerm = (`Atom ">" : plTerm)
let k55 : plTerm = (`Atom ">" : plTerm)
let r56 = Jit.find_ref "user" "compare" 3
let k61 : plTerm = (plIntTerm (1))
let k62 : plTerm = (plIntTerm (1))
let k67 : plTerm = (`Atom "true" : plTerm)
let k68 : plTerm = (`Atom "true" : plTerm)
let k71 : plTerm = (`Atom "yes" : plTerm)
let k72 : plTerm = (`Atom "ground" : plTerm)
let k73 : plTerm = (`Atom "yes" : plTerm)
let k74 : plTerm = (`Atom "ground" : plTerm)
let k75 : plTerm = (`Atom "no" : plTerm)
let k76 : plTerm = (`Atom "yes" : plTerm)
let k77 : plTerm = (`Atom "no" : plTerm)
let k78 : plTerm = (`Atom "yes" : plTerm)
let k79 : plTerm = (`Atom "uninit" : plTerm)
let k80 : plTerm = (`Atom "no" : plTerm)
let k81 : plTerm = (`Atom "yes" : plTerm)
let k82 : plTerm = (`Atom "no" : plTerm)
let k83 : plTerm = (`Atom "yes" : plTerm)
let k84 : plTerm = (`Atom "uninit" : plTerm)
let k85 : plTerm = (`Atom "no" : plTerm)
let k86 : plTerm = (`Atom "yes" : plTerm)
let k87 : plTerm = (`Atom "no" : plTerm)
let k88 : plTerm = (`Atom "no" : plTerm)
let k89 : plTerm = (`Atom "uninit" : plTerm)
let k90 : plTerm = (`Atom "no" : plTerm)
let k91 : plTerm = (`Atom "yes" : plTerm)
let k92 : plTerm = (`Atom "no" : plTerm)
let k93 : plTerm = (`Atom "no" : plTerm)
let k94 : plTerm = (`Atom "uninit" : plTerm)
let k95 : plTerm = (`Atom "no" : plTerm)
let k96 : plTerm = (`Atom "yes" : plTerm)
let k97 : plTerm = (`Atom "no" : plTerm)
let k98 : plTerm = (`Atom "yes" : plTerm)
let k99 : plTerm = (`Atom "any" : plTerm)
let k100 : plTerm = (`Atom "no" : plTerm)
let k101 : plTerm = (`Atom "yes" : plTerm)
let k102 : plTerm = (`Atom "no" : plTerm)
let k103 : plTerm = (`Atom "yes" : plTerm)
let k104 : plTerm = (`Atom "any" : plTerm)
let k105 : plTerm = (`Atom "no" : plTerm)
let k106 : plTerm = (`Atom "yes" : plTerm)
let k107 : plTerm = (`Atom "yes" : plTerm)
let k108 : plTerm = (`Atom "any" : plTerm)
let k109 : plTerm = (`Atom "no" : plTerm)
let k110 : plTerm = (`Atom "yes" : plTerm)
let k111 : plTerm = (`Atom "yes" : plTerm)
let k112 : plTerm = (`Atom "any" : plTerm)
let k113 : plTerm = (`Atom "no" : plTerm)
let k114 : plTerm = (`Atom "no" : plTerm)
let k115 : plTerm = (`Atom "any" : plTerm)
let k116 : plTerm = (`Atom "no" : plTerm)
let k117 : plTerm = (`Atom "no" : plTerm)
let k118 : plTerm = (`Atom "any" : plTerm)
let k120 : Z.t = (Z.of_string "1")
let k122 : plTerm = (plIntTerm (1))
let k124 : plTerm = ((pl_callable "/" [| (`Atom "part" : plTerm); (plIntTerm (4)) |]) :> plTerm)
let k125 : plTerm = (`Atom "true" : plTerm)
let k126 : plTerm = (`Atom "fail" : plTerm)
let k127 : plTerm = (`Atom "true" : plTerm)
let k128 : plTerm = ((pl_callable "/" [| (`Atom "$cut_part/4_1" : plTerm); (plIntTerm (5)) |]) :> plTerm)
let k129 : plTerm = (`Atom "true" : plTerm)
let k130 : plTerm = (`Atom "true" : plTerm)
let k131 : plTerm = (`Atom "fail" : plTerm)
let k132 : plTerm = (`Atom "true" : plTerm)
let k133 : plTerm = ((pl_callable "/" [| (`Atom "$fac_$cut_part/4_1/5_2" : plTerm); (plIntTerm (6)) |]) :> plTerm)
let k134 : plTerm = (`Atom "true" : plTerm)
let k135 : plTerm = (`Atom "true" : plTerm)
let k136 : plTerm = (`Atom "fail" : plTerm)
let k137 : plTerm = (`Atom "true" : plTerm)
let k138 : plTerm = (plIntTerm (1))
let k139 : plTerm = (plIntTerm (1))
let k140 : plTerm = (plIntTerm (1))
let k141 : plTerm = ((pl_callable "/" [| (`Atom "qsort" : plTerm); (plIntTerm (3)) |]) :> plTerm)
let k142 : plTerm = (`Atom "true" : plTerm)
let k143 : plTerm = (`Atom "true" : plTerm)
let k144 : plTerm = (`Atom "fail" : plTerm)
let k145 : plTerm = (`Atom "true" : plTerm)
let k146 : plTerm = (plIntTerm (1))
let k147 : plTerm = ((pl_callable "/" [| (`Atom "main" : plTerm); (plIntTerm (0)) |]) :> plTerm)
let k148 : plTerm = (`Atom "main" : plTerm)
let k149 : plTerm = (`Cons ((plIntTerm (1)), (`Cons ((plIntTerm (2)), (`Nil () : plTerm)) : plTerm)) : plTerm)
let k150 : plTerm = (`Atom "true" : plTerm)
let k151 : plTerm = (`Atom "fail" : plTerm)
let k152 : plTerm = ((pl_callable ":-" [| (`Atom "main" : plTerm); (`Atom "true" : plTerm) |]) :> plTerm)
let k153 : plTerm = (plIntTerm (1))
let k154 : plTerm = ((pl_callable "/" [| (`Atom "part" : plTerm); (plIntTerm (4)) |]) :> plTerm)
let k155 : plTerm = (`Atom "true" : plTerm)
let k156 : plTerm = (`Atom "fail" : plTerm)
let k157 : plTerm = (`Atom "true" : plTerm)
let k158 : plTerm = ((pl_callable "/" [| (`Atom "$cut_part/4_1" : plTerm); (plIntTerm (5)) |]) :> plTerm)
let k159 : plTerm = (`Atom "true" : plTerm)
let k160 : plTerm = (`Atom "true" : plTerm)
let k161 : plTerm = (`Atom "fail" : plTerm)
let k162 : plTerm = (`Atom "true" : plTerm)
let k163 : plTerm = ((pl_callable "/" [| (`Atom "$fac_$cut_part/4_1/5_2" : plTerm); (plIntTerm (6)) |]) :> plTerm)
let k164 : plTerm = (`Atom "true" : plTerm)
let k165 : plTerm = (`Atom "true" : plTerm)
let k166 : plTerm = (`Atom "fail" : plTerm)
let k167 : plTerm = (`Atom "true" : plTerm)
let k168 : plTerm = (plIntTerm (1))
let k169 : plTerm = (plIntTerm (1))
let k170 : plTerm = (plIntTerm (1))
let k171 : plTerm = ((pl_callable "/" [| (`Atom "qsort" : plTerm); (plIntTerm (3)) |]) :> plTerm)
let k172 : plTerm = (`Atom "true" : plTerm)
let k173 : plTerm = (`Atom "true" : plTerm)
let k174 : plTerm = (`Atom "fail" : plTerm)
let k175 : plTerm = (`Atom "true" : plTerm)
let k176 : plTerm = (plIntTerm (1))
let k177 : plTerm = ((pl_callable "/" [| (`Atom "main" : plTerm); (plIntTerm (0)) |]) :> plTerm)
let k178 : plTerm = (`Atom "main" : plTerm)
let k179 : plTerm = (`Cons ((plIntTerm (1)), (`Cons ((plIntTerm (2)), (`Nil () : plTerm)) : plTerm)) : plTerm)
let k180 : plTerm = (`Atom "true" : plTerm)
let k181 : plTerm = (`Atom "fail" : plTerm)
let k182 : plTerm = ((pl_callable ":-" [| (`Atom "main" : plTerm); (`Atom "true" : plTerm) |]) :> plTerm)
let k183 : plTerm = (plIntTerm (1))
let k184 : plTerm = (`Atom "<" : plTerm)
let k185 : plTerm = (`Atom "<" : plTerm)
let k186 : plTerm = (`Atom "=" : plTerm)
let k187 : plTerm = (`Atom "=" : plTerm)
let k188 : plTerm = (`Atom ">" : plTerm)
let k189 : plTerm = (`Atom ">" : plTerm)
let k190 : plTerm = (`Atom "fail" : plTerm)
let k191 : plTerm = (`Atom "fail" : plTerm)
let k198 : plTerm = (`Atom "<" : plTerm)
let k199 : plTerm = (`Atom "<" : plTerm)
let k200 : plTerm = (`Atom ">" : plTerm)
let k201 : plTerm = (`Atom ">" : plTerm)
let k206 : plTerm = (`Atom "fail" : plTerm)
let k207 : plTerm = (`Atom "fail" : plTerm)
let k210 : plTerm = (plIntTerm (1))
let k211 : plTerm = (`Atom "true" : plTerm)
let k212 : plTerm = (plIntTerm (1))
let k213 : plTerm = (`Atom "true" : plTerm)
let k218 : plTerm = (plIntTerm (1))
let k219 : plTerm = (plIntTerm (1))
let r220 = Jit.find_ref "user" "var" 1
let k221 : plTerm = (plIntTerm (1))
let k222 : plTerm = (plIntTerm (1))
let r223 = Jit.find_ref "user" "nonvar" 1
let k224 : Z.t = (Z.of_string "0")
let k226 : plTerm = (plIntTerm (0))
let k227 : Z.t = (Z.of_string "0")
let k229 : plTerm = (plIntTerm (0))
let k230 : plTerm = (`Atom "yes" : plTerm)
let k231 : plTerm = (`Atom "yes" : plTerm)
let k232 : plTerm = (`Atom "no" : plTerm)
let k233 : plTerm = (`Atom "no" : plTerm)
let k235 : Z.t = (Z.of_string "1")
let k237 : plTerm = (plIntTerm (1))
let k239 : plTerm = (`Atom "unknown" : plTerm)
let k240 : plTerm = (`Atom "unknown" : plTerm)
let k241 : plTerm = (`Atom "unknown" : plTerm)
let k242 : plTerm = (`Atom "unknown" : plTerm)
let k243 : plTerm = (`Atom "any" : plTerm)
let k244 : plTerm = (`Atom "any" : plTerm)
let k245 : plTerm = (`Atom "any" : plTerm)
let k246 : plTerm = (`Atom "any" : plTerm)
let k247 : plTerm = (`Atom "any" : plTerm)
let k248 : plTerm = (`Atom "any" : plTerm)
let k249 : plTerm = (`Atom "any" : plTerm)
let k250 : plTerm = (`Atom "any" : plTerm)
let k251 : plTerm = (`Atom "uninit" : plTerm)
let k252 : plTerm = (`Atom "uninit" : plTerm)
let k253 : plTerm = (`Atom "uninit" : plTerm)
let k254 : plTerm = (`Atom "uninit" : plTerm)
let k255 : plTerm = (`Atom "uninit" : plTerm)
let k256 : plTerm = (`Atom "uninit" : plTerm)
let k257 : plTerm = (`Atom "ground" : plTerm)
let k258 : plTerm = (`Atom "ground" : plTerm)
let k259 : plTerm = (`Atom "ground" : plTerm)
let k260 : plTerm = (`Atom "ground" : plTerm)
let k261 : plTerm = (`Atom "ground" : plTerm)
let k262 : plTerm = (`Atom "ground" : plTerm)
let k263 : plTerm = (`Atom "uninit" : plTerm)
let k264 : plTerm = (`Atom "ground" : plTerm)
let k265 : plTerm = (`Atom "any" : plTerm)
let k266 : plTerm = (`Atom "uninit" : plTerm)
let k267 : plTerm = (`Atom "ground" : plTerm)
let k268 : plTerm = (`Atom "any" : plTerm)
let k269 : plTerm = (`Atom "ground" : plTerm)
let k270 : plTerm = (`Atom "uninit" : plTerm)
let k271 : plTerm = (`Atom "any" : plTerm)
let k272 : plTerm = (`Atom "ground" : plTerm)
let k273 : plTerm = (`Atom "uninit" : plTerm)
let k274 : plTerm = (`Atom "any" : plTerm)
let k276 : Z.t = (Z.of_string "1")
let k278 : plTerm = (plIntTerm (1))
let k281 : Z.t = (Z.of_string "1")
let k283 : plTerm = (plIntTerm (1))
let k287 : Z.t = (Z.of_string "1")
let k289 : plTerm = (plIntTerm (1))
let r291 = Jit.find_ref "user" "==" 2
let k322 : plTerm = (`Atom "<" : plTerm)
let k327 : plTerm = (`Atom "<" : plTerm)
let k328 : plTerm = (`Atom "=" : plTerm)
let k331 : plTerm = (`Atom "=" : plTerm)
let k332 : plTerm = (`Atom ">" : plTerm)
let k335 : plTerm = (`Atom ">" : plTerm)
let k338 : plTerm = (`Atom "<" : plTerm)
let k341 : plTerm = (`Atom "<" : plTerm)
let k342 : plTerm = (`Atom "=" : plTerm)
let k345 : plTerm = (`Atom "=" : plTerm)
let k346 : plTerm = (`Atom ">" : plTerm)
let k349 : plTerm = (`Atom ">" : plTerm)
let k350 : plTerm = (`Atom "unknown" : plTerm)
let k351 : plTerm = (`Atom "unknown" : plTerm)
let k352 : plTerm = (`Atom "leaf" : plTerm)
let k357 : plTerm = (`Atom "leaf" : plTerm)
let k358 : plTerm = (`Atom "leaf" : plTerm)
let k359 : plTerm = (`Atom "leaf" : plTerm)
let k360 : plTerm = (`Atom "leaf" : plTerm)
let k361 : plTerm = (`Atom "leaf" : plTerm)
let k362 : plTerm = (`Atom "leaf" : plTerm)
let k363 : plTerm = (`Atom "leaf" : plTerm)
let k376 : plTerm = (`Atom "ground" : plTerm)
let k377 : plTerm = (`Atom "ground" : plTerm)
let k378 : plTerm = (`Atom "uninit" : plTerm)
let k379 : plTerm = (`Atom "uninit" : plTerm)
let k380 : plTerm = (plIntTerm (1))
let k381 : plTerm = (plIntTerm (1))
let k382 : plTerm = (plIntTerm (1))
let k383 : plTerm = (plIntTerm (1))
let k388 : Z.t = (Z.of_string "1")
let k389 : plTerm = (plIntTerm (1))
let r390 = Jit.find_ref "user" "\\==" 2
let k396 : Z.t = (Z.of_string "1")
let k398 : plTerm = (plIntTerm (1))
let k400 : plTerm = (`Atom "=" : plTerm)
let k401 : plTerm = (`Atom "=" : plTerm)
let k402 : plTerm = (`Atom ">" : plTerm)
let k403 : plTerm = (`Atom ">" : plTerm)
let k416 : plTerm = (`Atom "<" : plTerm)
let k419 : plTerm = (`Atom "<" : plTerm)
let k420 : plTerm = (`Atom "=" : plTerm)
let k421 : plTerm = (`Atom "=" : plTerm)
let k422 : plTerm = (`Atom ">" : plTerm)
let k423 : plTerm = (`Atom ">" : plTerm)
let k424 : plTerm = (`Atom "yes" : plTerm)
let k425 : plTerm = (`Atom "yes" : plTerm)
let k426 : plTerm = (`Atom "no" : plTerm)
let k427 : plTerm = (`Atom "no" : plTerm)
let k428 : Z.t = (Z.of_string "1")
let k430 : plTerm = (plIntTerm (1))
let k431 : Z.t = (Z.of_string "1")
let k433 : plTerm = (plIntTerm (1))
let k440 : plTerm = (`Atom "uninit" : plTerm)
let k444 : plTerm = (`Atom "uninit" : plTerm)
let k445 : plTerm = (`Atom "ground" : plTerm)
let k449 : plTerm = (`Atom "ground" : plTerm)

let rec jit_dummy () = ()

(* ==========================================================================
   user:create_new_call/9

   %% clause 0:  create_new_call(V0,V1,V2,V3,V4,V5,V6,V7,V8):-V0>V1,!.
   %% clause 1:  create_new_call(V0,V1,V2,V3,V4,V5,V6,V7,V8):-V0=<V1,!,arg(V0,V7,V16),arg(V0,V8,V15),ground_flag(V16,V2,V10),membership_flag(V16,V3,V11),membership_flag(V16,V4,V12),membership_flag(V16,V5,V13),membership_flag(V16,V6,V14),create_argument(V10,V11,V12,V13,V14,V15),V9isV0+1,create_new_call(V9,V1,V2,V3,V4,V5,V6,V7,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> (match !pending_wakeups with _ :: _ -> p0_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in let v5 = a5 in let v6 = a6 in let v7 = a7 in let v8 = a8 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt
    | None -> p0_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)))
  | `Nil _ -> (match !pending_wakeups with _ :: _ -> p0_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in let v5 = a5 in let v6 = a6 in let v7 = a7 in let v8 = a8 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt
    | None -> p0_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)))
  | #is_CONS -> (match !pending_wakeups with _ :: _ -> p0_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in let v5 = a5 in let v6 = a6 in let v7 = a7 in let v8 = a8 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt
    | None -> p0_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)))
  | `Atom s -> (match !pending_wakeups with _ :: _ -> p0_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in let v5 = a5 in let v6 = a6 in let v7 = a7 in let v8 = a8 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt
    | None -> p0_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)))
  | `Int z -> (match !pending_wakeups with _ :: _ -> p0_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in let v5 = a5 in let v6 = a6 in let v7 = a7 in let v8 = a8 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt
    | None -> p0_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)))
  | #is_compound as c -> (match !pending_wakeups with _ :: _ -> p0_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in let v5 = a5 in let v6 = a6 in let v7 = a7 in let v8 = a8 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt
    | None -> p0_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)))
  | _ -> (match !pending_wakeups with _ :: _ -> p0_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in let v5 = a5 in let v6 = a6 in let v7 = a7 in let v8 = a8 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt
    | None -> p0_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)))

(* clause 0:  create_new_call(V0,V1,V2,V3,V4,V5,V6,V7,V8):-V0>V1,!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv8 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    let s = (rv6 := a6; 1) in if s <> 1 then s else
    let s = (rv7 := a7; 1) in if s <> 1 then s else
    let s = (rv8 := a8; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v8 = !rv8 in 
    (let kk1 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk1 alt else plFail alt
 | None -> !r3 [| v0; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk1 alt) alt)) end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> plUnify a6 v6 (fun alt -> plUnify a7 v7 (fun alt -> plUnify a8 v8 (fun alt -> flush_wakeups (fun alt -> (let kk1 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk1 alt else plFail alt
 | None -> !r3 [| v0; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk1 alt) alt))) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  create_new_call(V0,V1,V2,V3,V4,V5,V6,V7,V8):-V0=<V1,!,arg(V0,V7,V16),arg(V0,V8,V15),ground_flag(V16,V2,V10),membership_flag(V16,V3,V11),membership_flag(V16,V4,V12),membership_flag(V16,V5,V13),membership_flag(V16,V6,V14),create_argument(V10,V11,V12,V13,V14,V15),V9isV0+1,create_new_call(V9,V1,V2,V3,V4,V5,V6,V7,V8). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv8 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    let s = (rv6 := a6; 1) in if s <> 1 then s else
    let s = (rv7 := a7; 1) in if s <> 1 then s else
    let s = (rv8 := a8; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v8 = !rv8 in let v9 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in let v15 = plFreshVar () in let v16 = plFreshVar () in 
    (let kk9 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v7; v16 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v8; v15 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p65 (v16) (v2) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v16) (v3) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v16) (v4) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v16) (v5) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v16) (v6) (v14) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v10) (v11) (v12) (v13) (v14) (v15) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk5 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v9) (v1) (v2) (v3) (v4) (v5) (v6) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k4) with Jit.Slow -> None) with
 | Some z -> plUnify v9 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk5 alt) alt
 | None -> !r7 [| v9; ((pl_callable "+" [| v0; k6 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk5 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v7; v16 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v8; v15 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p65 (v16) (v2) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v16) (v3) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v16) (v4) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v16) (v5) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v16) (v6) (v14) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v10) (v11) (v12) (v13) (v14) (v15) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk5 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v9) (v1) (v2) (v3) (v4) (v5) (v6) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k4) with Jit.Slow -> None) with
 | Some z -> plUnify v9 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk5 alt) alt
 | None -> !r7 [| v9; ((pl_callable "+" [| v0; k6 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk5 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk9 alt else plFail alt
 | None -> !r10 [| v0; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk9 alt) alt)) end
  else if st = 0 then plFail alt
  else p0_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in let v15 = plFreshVar () in let v16 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> plUnify a6 v6 (fun alt -> plUnify a7 v7 (fun alt -> plUnify a8 v8 (fun alt -> flush_wakeups (fun alt -> (let kk9 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v7; v16 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v8; v15 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p65 (v16) (v2) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v16) (v3) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v16) (v4) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v16) (v5) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v16) (v6) (v14) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v10) (v11) (v12) (v13) (v14) (v15) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk5 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v9) (v1) (v2) (v3) (v4) (v5) (v6) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k4) with Jit.Slow -> None) with
 | Some z -> plUnify v9 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk5 alt) alt
 | None -> !r7 [| v9; ((pl_callable "+" [| v0; k6 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk5 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v7; v16 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v8; v15 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p65 (v16) (v2) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v16) (v3) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v16) (v4) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v16) (v5) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v16) (v6) (v14) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v10) (v11) (v12) (v13) (v14) (v15) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk5 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v9) (v1) (v2) (v3) (v4) (v5) (v6) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k4) with Jit.Slow -> None) with
 | Some z -> plUnify v9 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk5 alt) alt
 | None -> !r7 [| v9; ((pl_callable "+" [| v0; k6 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk5 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk9 alt else plFail alt
 | None -> !r10 [| v0; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk9 alt) alt))) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:seal/1

   %% clause 0:  seal(leaf).
   %% clause 1:  seal(node(V0,V1,V2,V3)):-seal(V2),seal(V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p1 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 ctx cc (plPushAlt (fun alt -> p1_c1 a0 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "leaf" -> p1_c0 a0 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("node", 4) -> p1_c1 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  seal(leaf). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k11; 1 | t -> Jit.atomic_status t k11) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k12 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 1:  seal(node(V0,V1,V2,V3)):-seal(V2),seal(V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `CompoundN ("node", xs) when Array.length xs = 4 -> let x13 = xs.(0) in let x14 = xs.(1) in let x15 = xs.(2) in let x16 = xs.(3) in let s = (rv0 := x13; 1) in if s <> 1 then s else let s = (rv1 := x14; 1) in if s <> 1 then s else let s = (rv2 := x15; 1) in if s <> 1 then s else let s = (rv3 := x16; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv2 := plFreshVar (); rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "node" [| !rv0; !rv1; !rv2; !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "node" 4) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p1_c1_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt

(* ==========================================================================
   user:filter_vars/4

   %% clause 0:  filter_vars(V0,V1,V2,V3):-(V0=<0,V2=V4),!,V4=V3.
   %% clause 1:  filter_vars(V0,V1,V2,V3):-(V0>0,V2=V7),(!,V7=V6),(arg(V0,V1,V4),V6=V5),filter_vars_arg(V0,V1,V4,V5,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | #is_CONS -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Atom s -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Int z -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | #is_compound as c -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | _ -> p2_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  filter_vars(V0,V1,V2,V3):-(V0=<0,V2=V4),!,V4=V3. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = plFreshVar () in 
    (let kk18 = (fun alt ->
      plUnify v2 v4 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v4 v3 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v4 v3 cc alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) k17) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk18 alt else plFail alt
 | None -> !r10 [| v0; k19 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk18 alt) alt)) end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> flush_wakeups (fun alt -> (let kk18 = (fun alt ->
      plUnify v2 v4 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v4 v3 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v4 v3 cc alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) k17) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk18 alt else plFail alt
 | None -> !r10 [| v0; k19 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk18 alt) alt))) alt) alt) alt) alt) alt

(* clause 1:  filter_vars(V0,V1,V2,V3):-(V0>0,V2=V7),(!,V7=V6),(arg(V0,V1,V4),V6=V5),filter_vars_arg(V0,V1,V4,V5,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v5 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
    (let kk21 = (fun alt ->
      plUnify v2 v7 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v1; v4 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p66 (v0) (v1) (v4) (v5) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v1; v4 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p66 (v0) (v1) (v4) (v5) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) k20) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk21 alt else plFail alt
 | None -> !r3 [| v0; k22 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk21 alt) alt)) end
  else if st = 0 then plFail alt
  else p2_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> flush_wakeups (fun alt -> (let kk21 = (fun alt ->
      plUnify v2 v7 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v1; v4 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p66 (v0) (v1) (v4) (v5) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v1; v4 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p66 (v0) (v1) (v4) (v5) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) k20) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk21 alt else plFail alt
 | None -> !r3 [| v0; k22 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk21 alt) alt))) alt) alt) alt) alt) alt

(* ==========================================================================
   user:make_key/2

   %% clause 0:  make_key([],[]).
   %% clause 1:  make_key([V1|V2],[V1-dummy|V0]):-make_key(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p3 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p3_c0 a0 a1 ctx cc alt
  | #is_CONS -> p3_c1 a0 a1 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  make_key([],[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p3_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 (ctx:pl_context) cc alt =
  
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 Jit.dummy (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 1:  make_key([V1|V2],[V1-dummy|V0]):-make_key(V2,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h23 = head_of_CONS c and t24 = tail_of_CONS c in
                     let s = (rv1 := h23; 1) in if s <> 1 then s else (rv2 := t24; 1)
  | `V _ as v -> (rv2 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv2); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h25 = head_of_CONS c and t26 = tail_of_CONS c in
                     let s = (match pl_deref h25 with
  | `Pair (x27, x28) -> let s = (Jit.unify_sync !rv1 x27) in if s <> 1 then s else let s = (match pl_deref x28 with `V _ as v -> Jit.bind_plain (v :> plTerm) k29; 1 | t -> Jit.atomic_status t k29) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "-" [| !rv1; k30 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "-" 2) in if s <> 1 then s else (rv0 := t26; 1)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "-" [| !rv1; k31 |]) :> plTerm) !rv0))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v2 = !rv2 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p3_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v2) (fun alt -> plUnify a1 (Jit.cons ((pl_callable "-" [| v1; k32 |]) :> plTerm) v0) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:varbag/2

   %% clause 0:  varbag(V1,V0):-varbag(V1,V0,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p4 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 ctx cc alt
  | `Nil _ -> p4_c0 a0 a1 ctx cc alt
  | #is_CONS -> p4_c0 a0 a1 ctx cc alt
  | `Atom s -> p4_c0 a0 a1 ctx cc alt
  | `Int z -> p4_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p4_c0 a0 a1 ctx cc alt
  | _ -> p4_c0 a0 a1 ctx cc alt

(* clause 0:  varbag(V1,V0):-varbag(V1,V0,[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v1) (v0) (Jit.dummy) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p4_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v1) (v0) (Jit.dummy) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:analyze_closure/3

   %% clause 0:  analyze_closure(V0,V1,V2):-traverse_strees(V0,V1,V3,0,V4),analyze_closure(V0,V3,V2,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 a2 ctx cc alt
  | `Nil _ -> p5_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p5_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> p5_c0 a0 a1 a2 ctx cc alt
  | `Int z -> p5_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p5_c0 a0 a1 a2 ctx cc alt
  | _ -> p5_c0 a0 a1 a2 ctx cc alt

(* clause 0:  analyze_closure(V0,V1,V2):-traverse_strees(V0,V1,V3,0,V4),analyze_closure(V0,V3,V2,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v4 = plFreshVar () in let v3 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v0) (v1) (v3) (k34) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p34 (v0) (v3) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p5_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v0) (v1) (v3) (k34) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p34 (v0) (v3) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:goal_dupset/2

   %% clause 0:  goal_dupset(V1,V0):-goal_dupset_varbag(V1,V0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p6 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 ctx cc alt
  | `Nil _ -> p6_c0 a0 a1 ctx cc alt
  | #is_CONS -> p6_c0 a0 a1 ctx cc alt
  | `Atom s -> p6_c0 a0 a1 ctx cc alt
  | `Int z -> p6_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p6_c0 a0 a1 ctx cc alt
  | _ -> p6_c0 a0 a1 ctx cc alt

(* clause 0:  goal_dupset(V1,V0):-goal_dupset_varbag(V1,V0,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p6_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:intersectv/3

   %% clause 0:  intersectv([],V0,[]).
   %% clause 1:  intersectv([V1|V0],V2,V3):-intersectv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p7 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p7_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p7_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  intersectv([],V0,[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p7_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 Jit.dummy (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  intersectv([V1|V0],V2,V3):-intersectv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h35 = head_of_CONS c and t36 = tail_of_CONS c in
                     let s = (rv1 := h35; 1) in if s <> 1 then s else (rv0 := t36; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v2) (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p7_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v2) (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:init_conj/3

   %% clause 0:  init_conj(true,V0,V0).
   %% clause 1:  init_conj((V1,V0),V2,V3):-init_goal(V1,V2,V4),init_conj(V0,V4,V3),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p8 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p8_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "true" -> p8_c0 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (",", 2) -> p8_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  init_conj(true,V0,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k37; 1 | t -> Jit.atomic_status t k37) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p8_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 k38 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  init_conj((V1,V0),V2,V3):-init_goal(V1,V2,V4),init_conj(V0,V4,V3),true. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 (",", x39, x40) -> let s = (rv1 := x39; 1) in if s <> 1 then s else let s = (rv0 := x40; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "," [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "," 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p50 (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v0) (v4) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p8_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 ((pl_callable "," [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p50 (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v0) (v4) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:goal_dupset_varbag/3

   %% clause 0:  goal_dupset_varbag(V0,V1,V2):-varbag(V0,V2),make_key(V2,V4),keysort(V4,V3),filter_dups(V3,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p9 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p9_c0 a0 a1 a2 ctx cc alt
  | `Nil _ -> p9_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p9_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> p9_c0 a0 a1 a2 ctx cc alt
  | `Int z -> p9_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p9_c0 a0 a1 a2 ctx cc alt
  | _ -> p9_c0 a0 a1 a2 ctx cc alt

(* clause 0:  goal_dupset_varbag(V0,V1,V2):-varbag(V0,V2),make_key(V2,V4),keysort(V4,V3),filter_dups(V3,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p9_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = plFreshVar () in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r41 [| v4; v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p9_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r41 [| v4; v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:intersectv_3/6

   %% clause 0:  intersectv_3(<,V0,V1,V2,V3,V4):-intersectv_2(V1,V2,V3,V4).
   %% clause 1:  intersectv_3(=,V0,V1,V2,V3,[V0|V4]):-intersectv(V1,V3,V4).
   %% clause 2:  intersectv_3(>,V0,V1,V2,V3,V4):-intersectv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p10 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p10_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "<" -> p10_c0 a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p10_c1 a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p10_c2 a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  intersectv_3(<,V0,V1,V2,V3,V4):-intersectv_2(V1,V2,V3,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k42; 1 | t -> Jit.atomic_status t k42) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (rv4 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v1) (v2) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p10_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 k43 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v1) (v2) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  intersectv_3(=,V0,V1,V2,V3,[V0|V4]):-intersectv(V1,V3,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k44; 1 | t -> Jit.atomic_status t k44) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (match pl_deref a5 with
  | #is_CONS as c -> let h45 = head_of_CONS c and t46 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv0 h45) in if s <> 1 then s else (rv4 := t46; 1)
  | `V _ as v -> (rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv0 !rv4))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v1) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p10_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 k47 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v1) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* clause 2:  intersectv_3(>,V0,V1,V2,V3,V4):-intersectv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k48; 1 | t -> Jit.atomic_status t k48) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (rv4 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v3) (v0) (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p10_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 k49 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v3) (v0) (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:goal_dupset_varset/3

   %% clause 0:  goal_dupset_varset(V0,V1,V2):-goal_dupset_varbag(V0,V1,V3),sort(V3,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p11 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p11_c0 a0 a1 a2 ctx cc alt
  | `Nil _ -> p11_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p11_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> p11_c0 a0 a1 a2 ctx cc alt
  | `Int z -> p11_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p11_c0 a0 a1 a2 ctx cc alt
  | _ -> p11_c0 a0 a1 a2 ctx cc alt

(* clause 0:  goal_dupset_varset(V0,V1,V2):-goal_dupset_varbag(V0,V1,V3),sort(V3,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p11_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v1) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r50 [| v3; v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p11_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v1) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r50 [| v3; v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:var_args/2

   %% clause 0:  var_args(V1,V0):-functor(V1,V4,V3),filter_vars(V3,V1,V2),sort(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p12 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p12_c0 a0 a1 ctx cc alt
  | `Nil _ -> p12_c0 a0 a1 ctx cc alt
  | #is_CONS -> p12_c0 a0 a1 ctx cc alt
  | `Atom s -> p12_c0 a0 a1 ctx cc alt
  | `Int z -> p12_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p12_c0 a0 a1 ctx cc alt
  | _ -> p12_c0 a0 a1 ctx cc alt

(* clause 0:  var_args(V1,V0):-functor(V1,V4,V3),filter_vars(V3,V1,V2),sort(V2,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p12_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v1; v4; v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v3) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r50 [| v2; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p12_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v1; v4; v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v3) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r50 [| v2; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:inv_2/3

   %% clause 0:  inv_2(=,V0,V1).
   %% clause 1:  inv_2(>,V0,V1):-inv(V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p13 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "=" -> p13_c0 a0 a1 a2 ctx cc alt | ">" -> p13_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  inv_2(=,V0,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p13_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k52; 1 | t -> Jit.atomic_status t k52) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    cc alt end
  else if st = 0 then plFail alt
  else p13_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 k53 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  inv_2(>,V0,V1):-inv(V0,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p13_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k54; 1 | t -> Jit.atomic_status t k54) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p59 (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p13_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 k55 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p59 (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:subsetv/2

   %% clause 0:  subsetv([],V0).
   %% clause 1:  subsetv([V3|V2],[V1|V0]):-compare(V4,V3,V1),subsetv_2(V4,V3,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p14 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p14_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p14_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p14_c0 a0 a1 ctx cc alt
  | #is_CONS -> p14_c1 a0 a1 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  subsetv([],V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p14_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p14_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 1:  subsetv([V3|V2],[V1|V0]):-compare(V4,V3,V1),subsetv_2(V4,V3,V2,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p14_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c1_slow a0 a1 ctx cc alt | [] ->
  let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h57 = head_of_CONS c and t58 = tail_of_CONS c in
                     let s = (rv3 := h57; 1) in if s <> 1 then s else (rv2 := t58; 1)
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv3 !rv2); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h59 = head_of_CONS c and t60 = tail_of_CONS c in
                     let s = (rv1 := h59; 1) in if s <> 1 then s else (rv0 := t60; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v3 = !rv3 in let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v4; v3; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p58 (v4) (v3) (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p14_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 (Jit.cons v3 v2) (fun alt -> plUnify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v4; v3; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p58 (v4) (v3) (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:bottom_call/2

   %% clause 0:  bottom_call(V2/V1,V0):-functor(V0,V2,V1),bottom_call(1,V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p15 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p15_c0 a0 a1 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("/", 2) -> p15_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  bottom_call(V2/V1,V0):-functor(V0,V2,V1),bottom_call(1,V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p15_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("/", x63, x64) -> let s = (rv2 := x63; 1) in if s <> 1 then s else let s = (rv1 := x64; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "/" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "/" 2) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0; v2; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (k62) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p15_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "/" [| v2; v1 |]) :> plTerm) (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0; v2; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (k62) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:filter_dups/2

   %% clause 0:  filter_dups(V1,V0):-filter_dups(V1,V0,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p16 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p16_c0 a0 a1 ctx cc alt
  | `Nil _ -> p16_c0 a0 a1 ctx cc alt
  | #is_CONS -> p16_c0 a0 a1 ctx cc alt
  | `Atom s -> p16_c0 a0 a1 ctx cc alt
  | `Int z -> p16_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p16_c0 a0 a1 ctx cc alt
  | _ -> p16_c0 a0 a1 ctx cc alt

(* clause 0:  filter_dups(V1,V0):-filter_dups(V1,V0,[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p41 (v1) (v0) (Jit.dummy) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p16_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p41 (v1) (v0) (Jit.dummy) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:diffv/3

   %% clause 0:  diffv([],V0,[]).
   %% clause 1:  diffv([V1|V0],V2,V3):-diffv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p17 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p17_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p17_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p17_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  diffv([],V0,[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p17_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p17_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 Jit.dummy (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  diffv([V1|V0],V2,V3):-diffv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p17_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h65 = head_of_CONS c and t66 = tail_of_CONS c in
                     let s = (rv1 := h65; 1) in if s <> 1 then s else (rv0 := t66; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p62 (v2) (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p17_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p62 (v2) (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:includev/3

   %% clause 0:  includev(V0,V1,V2):-includev_2(V1,V0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p18 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p18_c0 a0 a1 a2 ctx cc alt
  | `Nil _ -> p18_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p18_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> p18_c0 a0 a1 a2 ctx cc alt
  | `Int z -> p18_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p18_c0 a0 a1 a2 ctx cc alt
  | _ -> p18_c0 a0 a1 a2 ctx cc alt

(* clause 0:  includev(V0,V1,V2):-includev_2(V1,V0,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p18_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p43 (v1) (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p18_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p43 (v1) (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:traverse_conj/11

   %% clause 0:  traverse_conj(true,V0,V0,V1,V1,V2,V2,V3,V3,V4,V4).
   %% clause 1:  traverse_conj((V1,V0),V2,V3,V4,V5,V6,V7,V8,V9,V10,V11):-varset(V1,V17),update_goal(V1,V17,V2,V12,V4,V13,V6,V14,V8,V15,V10,V18),unionv(V17,V18,V16),traverse_conj(V0,V12,V3,V13,V5,V14,V7,V15,V9,V16,V11),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p19 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p19_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "true" -> p19_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (",", 2) -> p19_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  traverse_conj(true,V0,V0,V1,V1,V2,V2,V3,V3,V4,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k67; 1 | t -> Jit.atomic_status t k67) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a2) in if s <> 1 then s else
    let s = (rv1 := a3; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a4) in if s <> 1 then s else
    let s = (rv2 := a5; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv2 a6) in if s <> 1 then s else
    let s = (rv3 := a7; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv3 a8) in if s <> 1 then s else
    let s = (rv4 := a9; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv4 a10) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    cc alt end
  else if st = 0 then plFail alt
  else p19_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 k68 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v0 (fun alt -> plUnify a3 v1 (fun alt -> plUnify a4 v1 (fun alt -> plUnify a5 v2 (fun alt -> plUnify a6 v2 (fun alt -> plUnify a7 v3 (fun alt -> plUnify a8 v3 (fun alt -> plUnify a9 v4 (fun alt -> plUnify a10 v4 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  traverse_conj((V1,V0),V2,V3,V4,V5,V6,V7,V8,V9,V10,V11):-varset(V1,V17),update_goal(V1,V17,V2,V12,V4,V13,V6,V14,V8,V15,V10,V18),unionv(V17,V18,V16),traverse_conj(V0,V12,V3,V13,V5,V14,V7,V15,V9,V16,V11),true. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv8 = ref Jit.dummy in let rv9 = ref Jit.dummy in let rv10 = ref Jit.dummy in let rv11 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 (",", x69, x70) -> let s = (rv1 := x69; 1) in if s <> 1 then s else let s = (rv0 := x70; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "," [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "," 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    let s = (rv4 := a3; 1) in if s <> 1 then s else
    let s = (rv5 := a4; 1) in if s <> 1 then s else
    let s = (rv6 := a5; 1) in if s <> 1 then s else
    let s = (rv7 := a6; 1) in if s <> 1 then s else
    let s = (rv8 := a7; 1) in if s <> 1 then s else
    let s = (rv9 := a8; 1) in if s <> 1 then s else
    let s = (rv10 := a9; 1) in if s <> 1 then s else
    let s = (rv11 := a10; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v8 = !rv8 in let v9 = !rv9 in let v10 = !rv10 in let v11 = !rv11 in let v16 = plFreshVar () in let v18 = plFreshVar () in let v15 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v17 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p56 (v1) (v17) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p53 (v1) (v17) (v2) (v12) (v4) (v13) (v6) (v14) (v8) (v15) (v10) (v18) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p60 (v17) (v18) (v16) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v0) (v12) (v3) (v13) (v5) (v14) (v7) (v15) (v9) (v16) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p19_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v16 = plFreshVar () in let v18 = plFreshVar () in let v15 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v17 = plFreshVar () in 
  plUnify a0 ((pl_callable "," [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> plUnify a3 v4 (fun alt -> plUnify a4 v5 (fun alt -> plUnify a5 v6 (fun alt -> plUnify a6 v7 (fun alt -> plUnify a7 v8 (fun alt -> plUnify a8 v9 (fun alt -> plUnify a9 v10 (fun alt -> plUnify a10 v11 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p56 (v1) (v17) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p53 (v1) (v17) (v2) (v12) (v4) (v13) (v6) (v14) (v8) (v15) (v10) (v18) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p60 (v17) (v18) (v16) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v0) (v12) (v3) (v13) (v5) (v14) (v7) (v15) (v9) (v16) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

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
and p20 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p20_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p20_c2 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p20_c3 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p20_c4 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p20_c5 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "no" -> p20_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p20_c2 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p20_c3 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p20_c4 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p20_c5 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)) alt)) alt) | "yes" -> p20_c0 a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  create_argument(yes,V0,V1,V2,V3,ground):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p20_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k71; 1 | t -> Jit.atomic_status t k71) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (match pl_deref a5 with `V _ as v -> Jit.bind_plain (v :> plTerm) k72; 1 | t -> Jit.atomic_status t k72) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p20_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 k73 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 k74 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  create_argument(no,yes,no,yes,V0,uninit):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p20_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k75; 1 | t -> Jit.atomic_status t k75) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k76; 1 | t -> Jit.atomic_status t k76) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k77; 1 | t -> Jit.atomic_status t k77) in if s <> 1 then s else
    let s = (match pl_deref a3 with `V _ as v -> Jit.bind_plain (v :> plTerm) k78; 1 | t -> Jit.atomic_status t k78) in if s <> 1 then s else
    let s = (rv0 := a4; 1) in if s <> 1 then s else
    let s = (match pl_deref a5 with `V _ as v -> Jit.bind_plain (v :> plTerm) k79; 1 | t -> Jit.atomic_status t k79) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p20_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 k80 (fun alt -> plUnify a1 k81 (fun alt -> plUnify a2 k82 (fun alt -> plUnify a3 k83 (fun alt -> plUnify a4 v0 (fun alt -> plUnify a5 k84 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt) alt) alt) alt

(* clause 2:  create_argument(no,yes,no,V0,no,uninit):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p20_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k85; 1 | t -> Jit.atomic_status t k85) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k86; 1 | t -> Jit.atomic_status t k86) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k87; 1 | t -> Jit.atomic_status t k87) in if s <> 1 then s else
    let s = (rv0 := a3; 1) in if s <> 1 then s else
    let s = (match pl_deref a4 with `V _ as v -> Jit.bind_plain (v :> plTerm) k88; 1 | t -> Jit.atomic_status t k88) in if s <> 1 then s else
    let s = (match pl_deref a5 with `V _ as v -> Jit.bind_plain (v :> plTerm) k89; 1 | t -> Jit.atomic_status t k89) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p20_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 k90 (fun alt -> plUnify a1 k91 (fun alt -> plUnify a2 k92 (fun alt -> plUnify a3 v0 (fun alt -> plUnify a4 k93 (fun alt -> plUnify a5 k94 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt) alt) alt) alt

(* clause 3:  create_argument(no,yes,V0,no,yes,any):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p20_c3 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k95; 1 | t -> Jit.atomic_status t k95) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k96; 1 | t -> Jit.atomic_status t k96) in if s <> 1 then s else
    let s = (rv0 := a2; 1) in if s <> 1 then s else
    let s = (match pl_deref a3 with `V _ as v -> Jit.bind_plain (v :> plTerm) k97; 1 | t -> Jit.atomic_status t k97) in if s <> 1 then s else
    let s = (match pl_deref a4 with `V _ as v -> Jit.bind_plain (v :> plTerm) k98; 1 | t -> Jit.atomic_status t k98) in if s <> 1 then s else
    let s = (match pl_deref a5 with `V _ as v -> Jit.bind_plain (v :> plTerm) k99; 1 | t -> Jit.atomic_status t k99) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p20_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c3_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 k100 (fun alt -> plUnify a1 k101 (fun alt -> plUnify a2 v0 (fun alt -> plUnify a3 k102 (fun alt -> plUnify a4 k103 (fun alt -> plUnify a5 k104 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt) alt) alt) alt

(* clause 4:  create_argument(no,yes,yes,V0,V1,any):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p20_c4 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c4_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k105; 1 | t -> Jit.atomic_status t k105) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k106; 1 | t -> Jit.atomic_status t k106) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k107; 1 | t -> Jit.atomic_status t k107) in if s <> 1 then s else
    let s = (rv0 := a3; 1) in if s <> 1 then s else
    let s = (rv1 := a4; 1) in if s <> 1 then s else
    let s = (match pl_deref a5 with `V _ as v -> Jit.bind_plain (v :> plTerm) k108; 1 | t -> Jit.atomic_status t k108) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p20_c4_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c4_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 k109 (fun alt -> plUnify a1 k110 (fun alt -> plUnify a2 k111 (fun alt -> plUnify a3 v0 (fun alt -> plUnify a4 v1 (fun alt -> plUnify a5 k112 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt) alt) alt) alt

(* clause 5:  create_argument(no,no,V0,V1,V2,any):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p20_c5 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c5_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k113; 1 | t -> Jit.atomic_status t k113) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k114; 1 | t -> Jit.atomic_status t k114) in if s <> 1 then s else
    let s = (rv0 := a2; 1) in if s <> 1 then s else
    let s = (rv1 := a3; 1) in if s <> 1 then s else
    let s = (rv2 := a4; 1) in if s <> 1 then s else
    let s = (match pl_deref a5 with `V _ as v -> Jit.bind_plain (v :> plTerm) k115; 1 | t -> Jit.atomic_status t k115) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p20_c5_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c5_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 k116 (fun alt -> plUnify a1 k117 (fun alt -> plUnify a2 v0 (fun alt -> plUnify a3 v1 (fun alt -> plUnify a4 v2 (fun alt -> plUnify a5 k118 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:varbag/5

   %% clause 0:  varbag(V0,V1,V2,V3,V4):-(V1>V2,V3=V5),!,V5=V4.
   %% clause 1:  varbag(V0,V1,V2,V3,V4):-(V1=<V2,V3=V11),(!,V11=V10),(arg(V1,V0,V8),V10=V9),varbag(V8,V9,V7),(V5isV1+1,V7=V6),varbag(V0,V5,V2,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p21 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p21_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Nil _ -> p21_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | #is_CONS -> p21_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Atom s -> p21_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Int z -> p21_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | #is_compound as c -> p21_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | _ -> p21_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)

(* clause 0:  varbag(V0,V1,V2,V3,V4):-(V1>V2,V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p21_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = plFreshVar () in 
    (let kk119 = (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 cc alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk119 alt else plFail alt
 | None -> !r3 [| v1; v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk119 alt) alt)) end
  else if st = 0 then plFail alt
  else p21_c0_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> flush_wakeups (fun alt -> (let kk119 = (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 cc alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk119 alt else plFail alt
 | None -> !r3 [| v1; v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk119 alt) alt))) alt) alt) alt) alt) alt) alt

(* clause 1:  varbag(V0,V1,V2,V3,V4):-(V1=<V2,V3=V11),(!,V11=V10),(arg(V1,V0,V8),V10=V9),varbag(V8,V9,V7),(V5isV1+1,V7=V6),varbag(V0,V5,V2,V6,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p21_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
    (let kk123 = (fun alt ->
      plUnify v3 v11 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v1; v0; v8 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v8) (v9) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk121 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v5) (v2) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k120) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk121 alt) alt
 | None -> !r7 [| v5; ((pl_callable "+" [| v1; k122 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk121 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v1; v0; v8 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v8) (v9) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk121 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v5) (v2) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k120) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk121 alt) alt
 | None -> !r7 [| v5; ((pl_callable "+" [| v1; k122 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk121 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk123 alt else plFail alt
 | None -> !r10 [| v1; v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk123 alt) alt)) end
  else if st = 0 then plFail alt
  else p21_c1_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> flush_wakeups (fun alt -> (let kk123 = (fun alt ->
      plUnify v3 v11 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v1; v0; v8 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v8) (v9) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk121 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v5) (v2) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k120) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk121 alt) alt
 | None -> !r7 [| v5; ((pl_callable "+" [| v1; k122 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk121 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v1; v0; v8 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v8) (v9) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk121 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v5) (v2) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k120) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk121 alt) alt
 | None -> !r7 [| v5; ((pl_callable "+" [| v1; k122 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk121 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk123 alt else plFail alt
 | None -> !r10 [| v1; v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk123 alt) alt))) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:filter_vars/3

   %% clause 0:  filter_vars(V0,V1,V2):-filter_vars(V0,V1,V2,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p22 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p22_c0 a0 a1 a2 ctx cc alt
  | `Nil _ -> p22_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p22_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> p22_c0 a0 a1 a2 ctx cc alt
  | `Int z -> p22_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p22_c0 a0 a1 a2 ctx cc alt
  | _ -> p22_c0 a0 a1 a2 ctx cc alt

(* clause 0:  filter_vars(V0,V1,V2):-filter_vars(V0,V1,V2,[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p22_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) (Jit.dummy) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p22_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) (Jit.dummy) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-analyze_strees([stree(main/0,(main:-qsort([1,2],V48,[]),true;fail),(main:-true),[],1),stree(qsort/3,(qsort(V4,V2,V3):-V4=[V7|V9],part(V9,V7,V5,V8),qsort(V8,V6,V3),qsort(V5,V2,[V7|V6]),true;V4=[],V3=V2,true;fail),(qsort(V10,V11,V12):-true),[],1),stree(part/4,(part(V13,V14,V15,V16):-'$cut_load'(V17),'$cut_part/4_1'(V13,V14,V15,V16,V17),true;fail),(part(V18,V19,V20,V21):-true),[stree('$cut_part/4_1'/5,('$cut_part/4_1'(V24,V26,V23,V22,V27):-V24=[V28|V25],'$fac_$cut_part/4_1/5_2'(V25,V26,V23,V22,V27,V28),true;V24=[],V23=[],V22=[],true;fail),('$cut_part/4_1'(V29,V30,V31,V32,V33):-true),[stree('$fac_$cut_part/4_1/5_2'/6,('$fac_$cut_part/4_1/5_2'(V34,V35,V36,V39,V41,V38):-V36=[V38|V40],V38=<V35,'$cut_shallow'(V41),part(V34,V35,V40,V39),true;V39=[V38|V37],part(V34,V35,V36,V37),true;fail),('$fac_$cut_part/4_1/5_2'(V42,V43,V44,V45,V46,V47):-true),[],1)],1)],1)],V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p23 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p23_c0 a0 a1 ctx cc alt
  | `Nil _ -> p23_c0 a0 a1 ctx cc alt
  | #is_CONS -> p23_c0 a0 a1 ctx cc alt
  | `Atom s -> p23_c0 a0 a1 ctx cc alt
  | `Int z -> p23_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p23_c0 a0 a1 ctx cc alt
  | _ -> p23_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-analyze_strees([stree(main/0,(main:-qsort([1,2],V48,[]),true;fail),(main:-true),[],1),stree(qsort/3,(qsort(V4,V2,V3):-V4=[V7|V9],part(V9,V7,V5,V8),qsort(V8,V6,V3),qsort(V5,V2,[V7|V6]),true;V4=[],V3=V2,true;fail),(qsort(V10,V11,V12):-true),[],1),stree(part/4,(part(V13,V14,V15,V16):-'$cut_load'(V17),'$cut_part/4_1'(V13,V14,V15,V16,V17),true;fail),(part(V18,V19,V20,V21):-true),[stree('$cut_part/4_1'/5,('$cut_part/4_1'(V24,V26,V23,V22,V27):-V24=[V28|V25],'$fac_$cut_part/4_1/5_2'(V25,V26,V23,V22,V27,V28),true;V24=[],V23=[],V22=[],true;fail),('$cut_part/4_1'(V29,V30,V31,V32,V33):-true),[stree('$fac_$cut_part/4_1/5_2'/6,('$fac_$cut_part/4_1/5_2'(V34,V35,V36,V39,V41,V38):-V36=[V38|V40],V38=<V35,'$cut_shallow'(V41),part(V34,V35,V40,V39),true;V39=[V38|V37],part(V34,V35,V36,V37),true;fail),('$fac_$cut_part/4_1/5_2'(V42,V43,V44,V45,V46,V47):-true),[],1)],1)],1)],V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p23_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v47 = plFreshVar () in let v46 = plFreshVar () in let v45 = plFreshVar () in let v44 = plFreshVar () in let v43 = plFreshVar () in let v42 = plFreshVar () in let v37 = plFreshVar () in let v40 = plFreshVar () in let v38 = plFreshVar () in let v41 = plFreshVar () in let v39 = plFreshVar () in let v36 = plFreshVar () in let v35 = plFreshVar () in let v34 = plFreshVar () in let v33 = plFreshVar () in let v32 = plFreshVar () in let v31 = plFreshVar () in let v30 = plFreshVar () in let v29 = plFreshVar () in let v25 = plFreshVar () in let v28 = plFreshVar () in let v27 = plFreshVar () in let v22 = plFreshVar () in let v23 = plFreshVar () in let v26 = plFreshVar () in let v24 = plFreshVar () in let v21 = plFreshVar () in let v20 = plFreshVar () in let v19 = plFreshVar () in let v18 = plFreshVar () in let v17 = plFreshVar () in let v16 = plFreshVar () in let v15 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v5 = plFreshVar () in let v9 = plFreshVar () in let v7 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v48 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p70 ((Jit.cons ((pl_callable "stree" [| k177; ((pl_callable ":-" [| k178; ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "qsort" [| k179; v48; Jit.dummy |]) :> plTerm); k180 |]) :> plTerm); k181 |]) :> plTerm) |]) :> plTerm); k182; Jit.dummy; k183 |]) :> plTerm) (Jit.cons ((pl_callable "stree" [| k171; ((pl_callable ":-" [| ((pl_callable "qsort" [| v4; v2; v3 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v4; (Jit.cons v7 v9) |]) :> plTerm); ((pl_callable "," [| ((pl_callable "part" [| v9; v7; v5; v8 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "qsort" [| v8; v6; v3 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "qsort" [| v5; v2; (Jit.cons v7 v6) |]) :> plTerm); k172 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v4; Jit.dummy |]) :> plTerm); ((pl_callable "," [| ((pl_callable "=" [| v3; v2 |]) :> plTerm); k173 |]) :> plTerm) |]) :> plTerm); k174 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ":-" [| ((pl_callable "qsort" [| v10; v11; v12 |]) :> plTerm); k175 |]) :> plTerm); Jit.dummy; k176 |]) :> plTerm) (Jit.cons ((pl_callable "stree" [| k154; ((pl_callable ":-" [| ((pl_callable "part" [| v13; v14; v15; v16 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "$cut_load" [| v17 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "$cut_part/4_1" [| v13; v14; v15; v16; v17 |]) :> plTerm); k155 |]) :> plTerm) |]) :> plTerm); k156 |]) :> plTerm) |]) :> plTerm); ((pl_callable ":-" [| ((pl_callable "part" [| v18; v19; v20; v21 |]) :> plTerm); k157 |]) :> plTerm); (Jit.cons ((pl_callable "stree" [| k158; ((pl_callable ":-" [| ((pl_callable "$cut_part/4_1" [| v24; v26; v23; v22; v27 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v24; (Jit.cons v28 v25) |]) :> plTerm); ((pl_callable "," [| ((pl_callable "$fac_$cut_part/4_1/5_2" [| v25; v26; v23; v22; v27; v28 |]) :> plTerm); k159 |]) :> plTerm) |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v24; Jit.dummy |]) :> plTerm); ((pl_callable "," [| ((pl_callable "=" [| v23; Jit.dummy |]) :> plTerm); ((pl_callable "," [| ((pl_callable "=" [| v22; Jit.dummy |]) :> plTerm); k160 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); k161 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ":-" [| ((pl_callable "$cut_part/4_1" [| v29; v30; v31; v32; v33 |]) :> plTerm); k162 |]) :> plTerm); (Jit.cons ((pl_callable "stree" [| k163; ((pl_callable ":-" [| ((pl_callable "$fac_$cut_part/4_1/5_2" [| v34; v35; v36; v39; v41; v38 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v36; (Jit.cons v38 v40) |]) :> plTerm); ((pl_callable "," [| ((pl_callable "=<" [| v38; v35 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "$cut_shallow" [| v41 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "part" [| v34; v35; v40; v39 |]) :> plTerm); k164 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v39; (Jit.cons v38 v37) |]) :> plTerm); ((pl_callable "," [| ((pl_callable "part" [| v34; v35; v36; v37 |]) :> plTerm); k165 |]) :> plTerm) |]) :> plTerm); k166 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ":-" [| ((pl_callable "$fac_$cut_part/4_1/5_2" [| v42; v43; v44; v45; v46; v47 |]) :> plTerm); k167 |]) :> plTerm); Jit.dummy; k168 |]) :> plTerm) Jit.dummy); k169 |]) :> plTerm) Jit.dummy); k170 |]) :> plTerm) Jit.dummy)))) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p23_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v47 = plFreshVar () in let v46 = plFreshVar () in let v45 = plFreshVar () in let v44 = plFreshVar () in let v43 = plFreshVar () in let v42 = plFreshVar () in let v37 = plFreshVar () in let v40 = plFreshVar () in let v38 = plFreshVar () in let v41 = plFreshVar () in let v39 = plFreshVar () in let v36 = plFreshVar () in let v35 = plFreshVar () in let v34 = plFreshVar () in let v33 = plFreshVar () in let v32 = plFreshVar () in let v31 = plFreshVar () in let v30 = plFreshVar () in let v29 = plFreshVar () in let v25 = plFreshVar () in let v28 = plFreshVar () in let v27 = plFreshVar () in let v22 = plFreshVar () in let v23 = plFreshVar () in let v26 = plFreshVar () in let v24 = plFreshVar () in let v21 = plFreshVar () in let v20 = plFreshVar () in let v19 = plFreshVar () in let v18 = plFreshVar () in let v17 = plFreshVar () in let v16 = plFreshVar () in let v15 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v5 = plFreshVar () in let v9 = plFreshVar () in let v7 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v48 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p70 ((Jit.cons ((pl_callable "stree" [| k177; ((pl_callable ":-" [| k178; ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "qsort" [| k179; v48; Jit.dummy |]) :> plTerm); k180 |]) :> plTerm); k181 |]) :> plTerm) |]) :> plTerm); k182; Jit.dummy; k183 |]) :> plTerm) (Jit.cons ((pl_callable "stree" [| k171; ((pl_callable ":-" [| ((pl_callable "qsort" [| v4; v2; v3 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v4; (Jit.cons v7 v9) |]) :> plTerm); ((pl_callable "," [| ((pl_callable "part" [| v9; v7; v5; v8 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "qsort" [| v8; v6; v3 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "qsort" [| v5; v2; (Jit.cons v7 v6) |]) :> plTerm); k172 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v4; Jit.dummy |]) :> plTerm); ((pl_callable "," [| ((pl_callable "=" [| v3; v2 |]) :> plTerm); k173 |]) :> plTerm) |]) :> plTerm); k174 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ":-" [| ((pl_callable "qsort" [| v10; v11; v12 |]) :> plTerm); k175 |]) :> plTerm); Jit.dummy; k176 |]) :> plTerm) (Jit.cons ((pl_callable "stree" [| k154; ((pl_callable ":-" [| ((pl_callable "part" [| v13; v14; v15; v16 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "$cut_load" [| v17 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "$cut_part/4_1" [| v13; v14; v15; v16; v17 |]) :> plTerm); k155 |]) :> plTerm) |]) :> plTerm); k156 |]) :> plTerm) |]) :> plTerm); ((pl_callable ":-" [| ((pl_callable "part" [| v18; v19; v20; v21 |]) :> plTerm); k157 |]) :> plTerm); (Jit.cons ((pl_callable "stree" [| k158; ((pl_callable ":-" [| ((pl_callable "$cut_part/4_1" [| v24; v26; v23; v22; v27 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v24; (Jit.cons v28 v25) |]) :> plTerm); ((pl_callable "," [| ((pl_callable "$fac_$cut_part/4_1/5_2" [| v25; v26; v23; v22; v27; v28 |]) :> plTerm); k159 |]) :> plTerm) |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v24; Jit.dummy |]) :> plTerm); ((pl_callable "," [| ((pl_callable "=" [| v23; Jit.dummy |]) :> plTerm); ((pl_callable "," [| ((pl_callable "=" [| v22; Jit.dummy |]) :> plTerm); k160 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); k161 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ":-" [| ((pl_callable "$cut_part/4_1" [| v29; v30; v31; v32; v33 |]) :> plTerm); k162 |]) :> plTerm); (Jit.cons ((pl_callable "stree" [| k163; ((pl_callable ":-" [| ((pl_callable "$fac_$cut_part/4_1/5_2" [| v34; v35; v36; v39; v41; v38 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v36; (Jit.cons v38 v40) |]) :> plTerm); ((pl_callable "," [| ((pl_callable "=<" [| v38; v35 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "$cut_shallow" [| v41 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "part" [| v34; v35; v40; v39 |]) :> plTerm); k164 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v39; (Jit.cons v38 v37) |]) :> plTerm); ((pl_callable "," [| ((pl_callable "part" [| v34; v35; v36; v37 |]) :> plTerm); k165 |]) :> plTerm) |]) :> plTerm); k166 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ":-" [| ((pl_callable "$fac_$cut_part/4_1/5_2" [| v42; v43; v44; v45; v46; v47 |]) :> plTerm); k167 |]) :> plTerm); Jit.dummy; k168 |]) :> plTerm) Jit.dummy); k169 |]) :> plTerm) Jit.dummy); k170 |]) :> plTerm) Jit.dummy)))) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:set_2/9

   %% clause 0:  set_2(<,V0,V1,V2,V3,V4,V2,V5,V4):-set(V3,V0,V1,V5).
   %% clause 1:  set_2(=,V0,V1,V2,V3,V4,V1,V3,V4).
   %% clause 2:  set_2(>,V0,V1,V2,V3,V4,V2,V3,V5):-set(V4,V0,V1,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p24 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "<" -> p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | "=" -> p24_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | ">" -> p24_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  set_2(<,V0,V1,V2,V3,V4,V2,V5,V4):-set(V3,V0,V1,V5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k184; 1 | t -> Jit.atomic_status t k184) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (rv4 := a5; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv2 a6) in if s <> 1 then s else
    let s = (rv5 := a7; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv4 a8) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p48 (v3) (v0) (v1) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 k185 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 v4 (fun alt -> plUnify a6 v2 (fun alt -> plUnify a7 v5 (fun alt -> plUnify a8 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p48 (v3) (v0) (v1) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  set_2(=,V0,V1,V2,V3,V4,V1,V3,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p24_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k186; 1 | t -> Jit.atomic_status t k186) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (rv4 := a5; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a6) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv3 a7) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv4 a8) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    cc alt end
  else if st = 0 then plFail alt
  else p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 k187 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 v4 (fun alt -> plUnify a6 v1 (fun alt -> plUnify a7 v3 (fun alt -> plUnify a8 v4 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 2:  set_2(>,V0,V1,V2,V3,V4,V2,V3,V5):-set(V4,V0,V1,V5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p24_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k188; 1 | t -> Jit.atomic_status t k188) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (rv4 := a5; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv2 a6) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv3 a7) in if s <> 1 then s else
    let s = (rv5 := a8; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p48 (v4) (v0) (v1) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p24_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 k189 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 v4 (fun alt -> plUnify a6 v2 (fun alt -> plUnify a7 v3 (fun alt -> plUnify a8 v5 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p48 (v4) (v0) (v1) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:init_disj/3

   %% clause 0:  init_disj(fail,V0,V0).
   %% clause 1:  init_disj((V1;V0),V2,V3):-init_conj(V1,V2,V4),init_disj(V0,V4,V3),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p25 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p25_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "fail" -> p25_c0 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (";", 2) -> p25_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  init_disj(fail,V0,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p25_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k190; 1 | t -> Jit.atomic_status t k190) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p25_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 k191 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  init_disj((V1;V0),V2,V3):-init_conj(V1,V2,V4),init_disj(V0,V4,V3),true. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p25_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 (";", x192, x193) -> let s = (rv1 := x192; 1) in if s <> 1 then s else let s = (rv0 := x193; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t ";" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v4) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p25_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 ((pl_callable ";" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v4) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:set_command/3

   %% clause 0:  set_command(sub(V0),V1,V2):-diffv(V1,[V0],V2).
   %% clause 1:  set_command(add(V0),V1,V2):-includev(V0,V1,V2).
   %% clause 2:  set_command(sub_set(V0),V1,V2):-diffv(V1,V0,V2).
   %% clause 3:  set_command(add_set(V0),V1,V2):-unionv(V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p26 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p26_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p26_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p26_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p26_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("add", 1) -> p26_c1 a0 a1 a2 ctx cc alt | ("add_set", 1) -> p26_c3 a0 a1 a2 ctx cc alt | ("sub", 1) -> p26_c0 a0 a1 a2 ctx cc alt | ("sub_set", 1) -> p26_c2 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  set_command(sub(V0),V1,V2):-diffv(V1,[V0],V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p26_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("sub", x194) -> let s = (rv0 := x194; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "sub" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "sub" 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v1) ((Jit.cons v0 Jit.dummy)) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p26_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 ((pl_callable "sub" [| v0 |]) :> plTerm) (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v1) ((Jit.cons v0 Jit.dummy)) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* clause 1:  set_command(add(V0),V1,V2):-includev(V0,V1,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p26_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("add", x195) -> let s = (rv0 := x195; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "add" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "add" 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p26_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 ((pl_callable "add" [| v0 |]) :> plTerm) (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* clause 2:  set_command(sub_set(V0),V1,V2):-diffv(V1,V0,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p26_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("sub_set", x196) -> let s = (rv0 := x196; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "sub_set" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "sub_set" 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v1) (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p26_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 ((pl_callable "sub_set" [| v0 |]) :> plTerm) (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v1) (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* clause 3:  set_command(add_set(V0),V1,V2):-unionv(V0,V1,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p26_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c3_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("add_set", x197) -> let s = (rv0 := x197; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "add_set" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "add_set" 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p60 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p26_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 ((pl_callable "add_set" [| v0 |]) :> plTerm) (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p60 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:get/5

   %% clause 0:  get(<,V0,V1,V2,V3):-get(V2,V0,V1).
   %% clause 1:  get(>,V0,V1,V2,V3):-get(V3,V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p27 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p27_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p27_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "<" -> p27_c0 a0 a1 a2 a3 a4 ctx cc alt | ">" -> p27_c1 a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  get(<,V0,V1,V2,V3):-get(V2,V0,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p27_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k198; 1 | t -> Jit.atomic_status t k198) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p61 (v2) (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p27_c0_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 k199 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p61 (v2) (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt) alt

(* clause 1:  get(>,V0,V1,V2,V3):-get(V3,V0,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p27_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k200; 1 | t -> Jit.atomic_status t k200) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p61 (v3) (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p27_c1_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 k201 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p61 (v3) (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:intersectv_2/4

   %% clause 0:  intersectv_2([],V0,V1,[]).
   %% clause 1:  intersectv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),intersectv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p28 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p28_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p28_c0 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p28_c1 a0 a1 a2 a3 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  intersectv_2([],V0,V1,[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p28_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (match pl_deref a3 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    cc alt end
  else if st = 0 then plFail alt
  else p28_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 Jit.dummy (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt

(* clause 1:  intersectv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),intersectv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p28_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h202 = head_of_CONS c and t203 = tail_of_CONS c in
                     let s = (rv1 := h202; 1) in if s <> 1 then s else (rv0 := t203; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    let s = (rv4 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v5; v2; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p28_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> plUnify a3 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v5; v2; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt

(* ==========================================================================
   user:call_p/1

   %% clause 0:  call_p(V0):- \+unify_p(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p29 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p29_c0 a0 ctx cc alt
  | `Nil _ -> p29_c0 a0 ctx cc alt
  | #is_CONS -> p29_c0 a0 ctx cc alt
  | `Atom s -> p29_c0 a0 ctx cc alt
  | `Int z -> p29_c0 a0 ctx cc alt
  | #is_compound as c -> p29_c0 a0 ctx cc alt
  | _ -> p29_c0 a0 ctx cc alt

(* clause 0:  call_p(V0):- \+unify_p(V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p29_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p29_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let alt205 = alt in let alt = plPushAlt cc alt205 in let cut204 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p68 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt205; plFail alt205) alt) alt else plFail alt)) end
  else if st = 0 then plFail alt
  else p29_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p29_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> (let alt205 = alt in let alt = plPushAlt cc alt205 in let cut204 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p68 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt205; plFail alt205) alt) alt else plFail alt))) alt) alt

(* ==========================================================================
   user:traverse_disj/6

   %% clause 0:  traverse_disj(V0,fail,V1,V1,V2,V2).
   %% clause 1:  traverse_disj(V0,(V2;V1),V3,V4,V5,V6):-traverse_conj(V0,V2,V3,V7,V5,V8),traverse_disj(V0,V1,V7,V4,V8,V6),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p30 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p30_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p30_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | `Nil _ -> p30_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p30_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | #is_CONS -> p30_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p30_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | `Atom s -> p30_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p30_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | `Int z -> p30_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p30_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | #is_compound as c -> p30_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p30_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | _ -> p30_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p30_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  traverse_disj(V0,fail,V1,V1,V2,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p30_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p30_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k206; 1 | t -> Jit.atomic_status t k206) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a3) in if s <> 1 then s else
    let s = (rv2 := a4; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv2 a5) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    cc alt end
  else if st = 0 then plFail alt
  else p30_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p30_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 k207 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v1 (fun alt -> plUnify a4 v2 (fun alt -> plUnify a5 v2 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  traverse_disj(V0,(V2;V1),V3,V4,V5,V6):-traverse_conj(V0,V2,V3,V7,V5,V8),traverse_disj(V0,V1,V7,V4,V8,V6),true. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p30_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p30_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 (";", x208, x209) -> let s = (rv2 := x208; 1) in if s <> 1 then s else let s = (rv1 := x209; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t ";" 2) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    let s = (rv4 := a3; 1) in if s <> 1 then s else
    let s = (rv5 := a4; 1) in if s <> 1 then s else
    let s = (rv6 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v2 = !rv2 in let v1 = !rv1 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v8 = plFreshVar () in let v7 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p51 (v0) (v2) (v3) (v7) (v5) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p30 (v0) (v1) (v7) (v4) (v8) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p30_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p30_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 ((pl_callable ";" [| v2; v1 |]) :> plTerm) (fun alt -> plUnify a2 v3 (fun alt -> plUnify a3 v4 (fun alt -> plUnify a4 v5 (fun alt -> plUnify a5 v6 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p51 (v0) (v2) (v3) (v7) (v5) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p30 (v0) (v1) (v7) (v4) (v8) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:lattice_modes_call/3

   %% clause 0:  lattice_modes_call(V1/V0,V2,(V4:-V3)):-functor(V4,V1,V0),get(V2,V1/V0,V5),lattice_modes_call(1,V0,V5,V4,V3,true).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p31 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p31_c0 a0 a1 a2 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("/", 2) -> p31_c0 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  lattice_modes_call(V1/V0,V2,(V4:-V3)):-functor(V4,V1,V0),get(V2,V1/V0,V5),lattice_modes_call(1,V0,V5,V4,V3,true). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p31_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p31_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("/", x214, x215) -> let s = (rv1 := x214; 1) in if s <> 1 then s else let s = (rv0 := x215; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "/" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "/" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 (":-", x216, x217) -> let s = (rv4 := x216; 1) in if s <> 1 then s else let s = (rv3 := x217; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable ":-" [| !rv4; !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t ":-" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v4 = !rv4 in let v3 = !rv3 in let v5 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v4; v1; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p61 (v2) (((pl_callable "/" [| v1; v0 |]) :> plTerm)) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p36 (k212) (v0) (v5) (v4) (v3) (k213) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p31_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p31_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 ((pl_callable "/" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 ((pl_callable ":-" [| v4; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v4; v1; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p61 (v2) (((pl_callable "/" [| v1; v0 |]) :> plTerm)) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p36 (k212) (v0) (v5) (v4) (v3) (k213) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:get_entry_modes/4

   %% clause 0:  get_entry_modes(V0,V1,V2,V3):-functor(V1,V6,V5),get_entry_modes(V0,1,V5,V1,V2,V4),sort(V4,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p32 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p32_c0 a0 a1 a2 a3 ctx cc alt
  | `Nil _ -> p32_c0 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p32_c0 a0 a1 a2 a3 ctx cc alt
  | `Atom s -> p32_c0 a0 a1 a2 a3 ctx cc alt
  | `Int z -> p32_c0 a0 a1 a2 a3 ctx cc alt
  | #is_compound as c -> p32_c0 a0 a1 a2 a3 ctx cc alt
  | _ -> p32_c0 a0 a1 a2 a3 ctx cc alt

(* clause 0:  get_entry_modes(V0,V1,V2,V3):-functor(V1,V6,V5),get_entry_modes(V0,1,V5,V1,V2,V4),sort(V4,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p32_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p32_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v1; v6; v5 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v0) (k219) (v5) (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r50 [| v4; v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p32_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p32_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v1; v6; v5 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v0) (k219) (v5) (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r50 [| v4; v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt

(* ==========================================================================
   user:varbag/3

   %% clause 0:  varbag(V0,V1,V2):-(var(V0),V1=V4),(!,V4=V3),V3=[V0|V2].
   %% clause 1:  varbag(V0,V1,V2):-((nonvar(V0),!,functor(V0,V5,V3)),V1=V4),varbag(V0,1,V3,V4,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p33 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p33_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p33_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p33_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p33_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p33_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p33_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p33_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p33_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> p33_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p33_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> p33_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p33_c1 a0 a1 a2 ctx cc alt) alt)
  | _ -> p33_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p33_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  varbag(V0,V1,V2):-(var(V0),V1=V4),(!,V4=V3),V3=[V0|V2]. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p33_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p33_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = plFreshVar () in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r220 [| v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v4 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v4 v3 (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 (Jit.cons v0 v2) cc alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v4 v3 (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 (Jit.cons v0 v2) cc alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p33_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p33_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r220 [| v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v4 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v4 v3 (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 (Jit.cons v0 v2) cc alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v4 v3 (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 (Jit.cons v0 v2) cc alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 1:  varbag(V0,V1,V2):-((nonvar(V0),!,functor(V0,V5,V3)),V1=V4),varbag(V0,1,V3,V4,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p33_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p33_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v4 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r223 [| v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0; v5; v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v4 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (k222) (v3) (v4) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0; v5; v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v4 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (k222) (v3) (v4) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p33_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p33_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r223 [| v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0; v5; v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v4 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (k222) (v3) (v4) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0; v5; v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v4 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (k222) (v3) (v4) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:analyze_closure/4

   %% clause 0:  analyze_closure(V0,V1,V1,V2):-V2=<0,!.
   %% clause 1:  analyze_closure(V0,V1,V2,V3):-V3>0,!,analyze_closure(V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p34 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p34_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p34_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p34_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p34_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | #is_CONS -> p34_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p34_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Atom s -> p34_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p34_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Int z -> p34_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p34_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | #is_compound as c -> p34_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p34_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | _ -> p34_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p34_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  analyze_closure(V0,V1,V1,V2):-V2=<0,!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p34_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p34_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a2) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (let kk225 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v2) k224) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk225 alt else plFail alt
 | None -> !r10 [| v2; k226 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk225 alt) alt)) end
  else if st = 0 then plFail alt
  else p34_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p34_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> flush_wakeups (fun alt -> (let kk225 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v2) k224) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk225 alt else plFail alt
 | None -> !r10 [| v2; k226 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk225 alt) alt))) alt) alt) alt) alt) alt

(* clause 1:  analyze_closure(V0,V1,V2,V3):-V3>0,!,analyze_closure(V0,V1,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p34_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p34_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in 
    (let kk228 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v3) k227) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk228 alt else plFail alt
 | None -> !r3 [| v3; k229 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk228 alt) alt)) end
  else if st = 0 then plFail alt
  else p34_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p34_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> flush_wakeups (fun alt -> (let kk228 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v3) k227) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk228 alt else plFail alt
 | None -> !r3 [| v3; k229 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk228 alt) alt))) alt) alt) alt) alt) alt

(* ==========================================================================
   user:membership_flag/3

   %% clause 0:  membership_flag(V0,V1,yes):-inv(V0,V1),!.
   %% clause 1:  membership_flag(V0,V1,no).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p35 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p35_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p35_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p35_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p35_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p35_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p35_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p35_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p35_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> p35_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p35_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> p35_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p35_c1 a0 a1 a2 ctx cc alt) alt)
  | _ -> p35_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p35_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  membership_flag(V0,V1,yes):-inv(V0,V1),!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p35_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p35_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k230; 1 | t -> Jit.atomic_status t k230) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p59 (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p35_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p35_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 k231 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p59 (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 1:  membership_flag(V0,V1,no). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p35_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p35_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k232; 1 | t -> Jit.atomic_status t k232) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    cc alt end
  else if st = 0 then plFail alt
  else p35_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p35_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 k233 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* ==========================================================================
   user:lattice_modes_call/6

   %% clause 0:  lattice_modes_call(V0,V1,V2,V3,V4,V4):-V0>V1,!.
   %% clause 1:  lattice_modes_call(V0,V1,V2,V3,V4,V5):-V0=<V1,!,arg(V0,V2,V8),arg(V0,V3,V9),lattice_modes_arg(V8,V9,V4,V7),V6isV0+1,lattice_modes_call(V6,V1,V2,V3,V7,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p36 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p36_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p36_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | `Nil _ -> p36_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p36_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | #is_CONS -> p36_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p36_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | `Atom s -> p36_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p36_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | `Int z -> p36_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p36_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | #is_compound as c -> p36_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p36_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | _ -> p36_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p36_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  lattice_modes_call(V0,V1,V2,V3,V4,V4):-V0>V1,!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p36_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p36_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv4 a5) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (let kk234 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk234 alt else plFail alt
 | None -> !r3 [| v0; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk234 alt) alt)) end
  else if st = 0 then plFail alt
  else p36_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p36_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v4 (fun alt -> flush_wakeups (fun alt -> (let kk234 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk234 alt else plFail alt
 | None -> !r3 [| v0; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk234 alt) alt))) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  lattice_modes_call(V0,V1,V2,V3,V4,V5):-V0=<V1,!,arg(V0,V2,V8),arg(V0,V3,V9),lattice_modes_arg(V8,V9,V4,V7),V6isV0+1,lattice_modes_call(V6,V1,V2,V3,V7,V5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p36_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p36_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in 
    (let kk238 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v2; v8 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v3; v9 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p69 (v8) (v9) (v4) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk236 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p36 (v6) (v1) (v2) (v3) (v7) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k235) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk236 alt) alt
 | None -> !r7 [| v6; ((pl_callable "+" [| v0; k237 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk236 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v2; v8 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v3; v9 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p69 (v8) (v9) (v4) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk236 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p36 (v6) (v1) (v2) (v3) (v7) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k235) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk236 alt) alt
 | None -> !r7 [| v6; ((pl_callable "+" [| v0; k237 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk236 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk238 alt else plFail alt
 | None -> !r10 [| v0; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk238 alt) alt)) end
  else if st = 0 then plFail alt
  else p36_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p36_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> flush_wakeups (fun alt -> (let kk238 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v2; v8 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v3; v9 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p69 (v8) (v9) (v4) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk236 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p36 (v6) (v1) (v2) (v3) (v7) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k235) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk236 alt) alt
 | None -> !r7 [| v6; ((pl_callable "+" [| v0; k237 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk236 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v2; v8 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v3; v9 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p69 (v8) (v9) (v4) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk236 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p36 (v6) (v1) (v2) (v3) (v7) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k235) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk236 alt) alt
 | None -> !r7 [| v6; ((pl_callable "+" [| v0; k237 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk236 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk238 alt else plFail alt
 | None -> !r10 [| v0; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk238 alt) alt))) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:get/6

   %% clause 0:  get(V0,V1,V2,V3,V4,V1):-V4=V0,!.
   %% clause 1:  get(V0,V1,V2,V3,V4,V5):-compare(V6,V4,V0),get(V6,V4,V5,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p37 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p37_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p37_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | `Nil _ -> p37_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p37_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | #is_CONS -> p37_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p37_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | `Atom s -> p37_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p37_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | `Int z -> p37_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p37_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | #is_compound as c -> p37_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p37_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | _ -> p37_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p37_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  get(V0,V1,V2,V3,V4,V1):-V4=V0,!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p37_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a5) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    plUnify v4 v0 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt end
  else if st = 0 then plFail alt
  else p37_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v1 (fun alt -> flush_wakeups (fun alt -> plUnify v4 v0 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  get(V0,V1,V2,V3,V4,V5):-compare(V6,V4,V0),get(V6,V4,V5,V2,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p37_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v6; v4; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p27 (v6) (v4) (v5) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p37_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v6; v4; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p27 (v6) (v4) (v5) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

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
and p38 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p38_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c7 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> p38_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c3 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p38_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c3 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> (match s with "any" -> p38_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c3 a0 a1 a2 ctx cc alt) alt)) alt) | "ground" -> p38_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c7 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | "uninit" -> p38_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c6 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | "unknown" -> p38_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c3 a0 a1 a2 ctx cc alt) alt)) alt) | _ -> p38_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c3 a0 a1 a2 ctx cc alt) alt))
  | `Int z -> p38_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c3 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> p38_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c3 a0 a1 a2 ctx cc alt) alt)
  | _ -> p38_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p38_c3 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  lub(unknown,V0,V0):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p38_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p38_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k239; 1 | t -> Jit.atomic_status t k239) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p38_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 k240 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v0 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt

(* clause 1:  lub(V0,unknown,V0):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p38_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p38_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k241; 1 | t -> Jit.atomic_status t k241) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p38_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 k242 (fun alt -> plUnify a2 v0 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt

(* clause 2:  lub(any,V0,any):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p38_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p38_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k243; 1 | t -> Jit.atomic_status t k243) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k244; 1 | t -> Jit.atomic_status t k244) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p38_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 k245 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 k246 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt

(* clause 3:  lub(V0,any,any):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p38_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p38_c3_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k247; 1 | t -> Jit.atomic_status t k247) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k248; 1 | t -> Jit.atomic_status t k248) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p38_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 k249 (fun alt -> plUnify a2 k250 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt

(* clause 4:  lub(uninit,uninit,uninit):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p38_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p38_c4_slow a0 a1 a2 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k251; 1 | t -> Jit.atomic_status t k251) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k252; 1 | t -> Jit.atomic_status t k252) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k253; 1 | t -> Jit.atomic_status t k253) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p38_c4_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  
  plUnify a0 k254 (fun alt -> plUnify a1 k255 (fun alt -> plUnify a2 k256 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt

(* clause 5:  lub(ground,ground,ground):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p38_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p38_c5_slow a0 a1 a2 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k257; 1 | t -> Jit.atomic_status t k257) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k258; 1 | t -> Jit.atomic_status t k258) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k259; 1 | t -> Jit.atomic_status t k259) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p38_c5_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  
  plUnify a0 k260 (fun alt -> plUnify a1 k261 (fun alt -> plUnify a2 k262 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt

(* clause 6:  lub(uninit,ground,any):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p38_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p38_c6_slow a0 a1 a2 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k263; 1 | t -> Jit.atomic_status t k263) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k264; 1 | t -> Jit.atomic_status t k264) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k265; 1 | t -> Jit.atomic_status t k265) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p38_c6_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  
  plUnify a0 k266 (fun alt -> plUnify a1 k267 (fun alt -> plUnify a2 k268 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt

(* clause 7:  lub(ground,uninit,any):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p38_c7 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p38_c7_slow a0 a1 a2 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k269; 1 | t -> Jit.atomic_status t k269) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k270; 1 | t -> Jit.atomic_status t k270) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k271; 1 | t -> Jit.atomic_status t k271) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p38_c7_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c7_slow a0 a1 a2 (ctx:pl_context) cc alt =
  
  plUnify a0 k272 (fun alt -> plUnify a1 k273 (fun alt -> plUnify a2 k274 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt

(* ==========================================================================
   user:bottom_call/3

   %% clause 0:  bottom_call(V0,V1,V2):-V0>V1,!.
   %% clause 1:  bottom_call(V0,V1,V2):-V0=<V1,!,bottom(V4),arg(V0,V2,V4),V3isV0+1,bottom_call(V3,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p39 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> (match !pending_wakeups with _ :: _ -> p39_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p39_c1 a0 a1 a2 ctx cc alt
    | None -> p39_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 ctx cc alt) alt)))
  | `Nil _ -> (match !pending_wakeups with _ :: _ -> p39_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p39_c1 a0 a1 a2 ctx cc alt
    | None -> p39_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 ctx cc alt) alt)))
  | #is_CONS -> (match !pending_wakeups with _ :: _ -> p39_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p39_c1 a0 a1 a2 ctx cc alt
    | None -> p39_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 ctx cc alt) alt)))
  | `Atom s -> (match !pending_wakeups with _ :: _ -> p39_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p39_c1 a0 a1 a2 ctx cc alt
    | None -> p39_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 ctx cc alt) alt)))
  | `Int z -> (match !pending_wakeups with _ :: _ -> p39_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p39_c1 a0 a1 a2 ctx cc alt
    | None -> p39_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 ctx cc alt) alt)))
  | #is_compound as c -> (match !pending_wakeups with _ :: _ -> p39_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p39_c1 a0 a1 a2 ctx cc alt
    | None -> p39_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 ctx cc alt) alt)))
  | _ -> (match !pending_wakeups with _ :: _ -> p39_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p39_c1 a0 a1 a2 ctx cc alt
    | None -> p39_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 ctx cc alt) alt)))

(* clause 0:  bottom_call(V0,V1,V2):-V0>V1,!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p39_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p39_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (let kk275 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk275 alt else plFail alt
 | None -> !r3 [| v0; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk275 alt) alt)) end
  else if st = 0 then plFail alt
  else p39_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p39_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (let kk275 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk275 alt else plFail alt
 | None -> !r3 [| v0; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk275 alt) alt))) alt) alt) alt) alt

(* clause 1:  bottom_call(V0,V1,V2):-V0=<V1,!,bottom(V4),arg(V0,V2,V4),V3isV0+1,bottom_call(V3,V1,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p39_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p39_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = plFreshVar () in let v4 = plFreshVar () in 
    (let kk279 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p47 (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v2; v4 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk277 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v3) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k276) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk277 alt) alt
 | None -> !r7 [| v3; ((pl_callable "+" [| v0; k278 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk277 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p47 (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v2; v4 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk277 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v3) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k276) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk277 alt) alt
 | None -> !r7 [| v3; ((pl_callable "+" [| v0; k278 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk277 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk279 alt else plFail alt
 | None -> !r10 [| v0; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk279 alt) alt)) end
  else if st = 0 then plFail alt
  else p39_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p39_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (let kk279 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p47 (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v2; v4 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk277 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v3) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k276) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk277 alt) alt
 | None -> !r7 [| v3; ((pl_callable "+" [| v0; k278 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk277 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p47 (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v2; v4 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk277 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v3) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k276) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk277 alt) alt
 | None -> !r7 [| v3; ((pl_callable "+" [| v0; k278 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk277 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk279 alt else plFail alt
 | None -> !r10 [| v0; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk279 alt) alt))) alt) alt) alt) alt

(* ==========================================================================
   user:get_entry_modes/6

   %% clause 0:  get_entry_modes(V0,V1,V2,V3,V4,[]):-V1>V2,!.
   %% clause 1:  get_entry_modes(V0,V1,V2,V3,V4,[V6|V5]):-V1=<V2,arg(V1,V4,V0),!,arg(V1,V3,V6),V7isV1+1,get_entry_modes(V0,V7,V2,V3,V4,V5).
   %% clause 2:  get_entry_modes(V0,V1,V2,V3,V4,V5):-V1=<V2,!,V6isV1+1,get_entry_modes(V0,V6,V2,V3,V4,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p40 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p40_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p40_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p40_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Nil _ -> p40_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p40_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p40_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | #is_CONS -> p40_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p40_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p40_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> p40_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p40_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p40_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Int z -> p40_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p40_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p40_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | #is_compound as c -> p40_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p40_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p40_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | _ -> p40_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p40_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p40_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)

(* clause 0:  get_entry_modes(V0,V1,V2,V3,V4,[]):-V1>V2,!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p40_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p40_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (match pl_deref a5 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (let kk280 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk280 alt else plFail alt
 | None -> !r3 [| v1; v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk280 alt) alt)) end
  else if st = 0 then plFail alt
  else p40_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p40_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 Jit.dummy (fun alt -> flush_wakeups (fun alt -> (let kk280 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk280 alt else plFail alt
 | None -> !r3 [| v1; v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk280 alt) alt))) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  get_entry_modes(V0,V1,V2,V3,V4,[V6|V5]):-V1=<V2,arg(V1,V4,V0),!,arg(V1,V3,V6),V7isV1+1,get_entry_modes(V0,V7,V2,V3,V4,V5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p40_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p40_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (match pl_deref a5 with
  | #is_CONS as c -> let h285 = head_of_CONS c and t286 = tail_of_CONS c in
                     let s = (rv6 := h285; 1) in if s <> 1 then s else (rv5 := t286; 1)
  | `V _ as v -> (rv5 := plFreshVar (); rv6 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv6 !rv5); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v6 = !rv6 in let v5 = !rv5 in let v7 = plFreshVar () in 
    (let kk284 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v1; v4; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v1; v3; v6 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk282 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v0) (v7) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v1) k281) with Jit.Slow -> None) with
 | Some z -> plUnify v7 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk282 alt) alt
 | None -> !r7 [| v7; ((pl_callable "+" [| v1; k283 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk282 alt) alt))) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v1; v3; v6 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk282 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v0) (v7) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v1) k281) with Jit.Slow -> None) with
 | Some z -> plUnify v7 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk282 alt) alt
 | None -> !r7 [| v7; ((pl_callable "+" [| v1; k283 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk282 alt) alt))) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk284 alt else plFail alt
 | None -> !r10 [| v1; v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk284 alt) alt)) end
  else if st = 0 then plFail alt
  else p40_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p40_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 (Jit.cons v6 v5) (fun alt -> flush_wakeups (fun alt -> (let kk284 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v1; v4; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v1; v3; v6 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk282 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v0) (v7) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v1) k281) with Jit.Slow -> None) with
 | Some z -> plUnify v7 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk282 alt) alt
 | None -> !r7 [| v7; ((pl_callable "+" [| v1; k283 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk282 alt) alt))) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v1; v3; v6 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk282 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v0) (v7) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v1) k281) with Jit.Slow -> None) with
 | Some z -> plUnify v7 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk282 alt) alt
 | None -> !r7 [| v7; ((pl_callable "+" [| v1; k283 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk282 alt) alt))) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk284 alt else plFail alt
 | None -> !r10 [| v1; v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk284 alt) alt))) alt) alt) alt) alt) alt) alt) alt

(* clause 2:  get_entry_modes(V0,V1,V2,V3,V4,V5):-V1=<V2,!,V6isV1+1,get_entry_modes(V0,V6,V2,V3,V4,V5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p40_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p40_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = plFreshVar () in 
    (let kk290 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk288 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v0) (v6) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v1) k287) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk288 alt) alt
 | None -> !r7 [| v6; ((pl_callable "+" [| v1; k289 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk288 alt) alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk288 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v0) (v6) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v1) k287) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk288 alt) alt
 | None -> !r7 [| v6; ((pl_callable "+" [| v1; k289 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk288 alt) alt))), cp)))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk290 alt else plFail alt
 | None -> !r10 [| v1; v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk290 alt) alt)) end
  else if st = 0 then plFail alt
  else p40_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p40_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> flush_wakeups (fun alt -> (let kk290 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk288 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v0) (v6) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v1) k287) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk288 alt) alt
 | None -> !r7 [| v6; ((pl_callable "+" [| v1; k289 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk288 alt) alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk288 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v0) (v6) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v1) k287) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk288 alt) alt
 | None -> !r7 [| v6; ((pl_callable "+" [| v1; k289 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk288 alt) alt))), cp)))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk290 alt else plFail alt
 | None -> !r10 [| v1; v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk290 alt) alt))) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:filter_dups/3

   %% clause 0:  filter_dups([],V0,V1):-!,V0=V1.
   %% clause 1:  filter_dups([V6-V5,V4-V3,V2-V1|V0],V7,V8):-((V6==V4,V4==V2),V7=V12),(!,V12=V11),filter_dups([V4-V10,V2-V9|V0],V11,V8).
   %% clause 2:  filter_dups([V4-V3,V2-V1|V0],V5,V6):-(V4==V2,V5=V9),(!,V9=V8),V8=[V4|V7],filter_dups(V0,V7,V6).
   %% clause 3:  filter_dups([V2-V1|V0],V3,V4):-(!,V3=V5),filter_dups(V0,V5,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p41 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p41_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p41_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p41_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p41_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> p41_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p41_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p41_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p41_c3 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  filter_dups([],V0,V1):-!,V0=V1. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p41_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p41_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v0 v1 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v0 v1 cc alt), cp))) end
  else if st = 0 then plFail alt
  else p41_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p41_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v0 v1 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v0 v1 cc alt), cp)))) alt) alt) alt) alt

(* clause 1:  filter_dups([V6-V5,V4-V3,V2-V1|V0],V7,V8):-((V6==V4,V4==V2),V7=V12),(!,V12=V11),filter_dups([V4-V10,V2-V9|V0],V11,V8). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p41_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p41_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv6 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv8 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h292 = head_of_CONS c and t293 = tail_of_CONS c in
                     let s = (match pl_deref h292 with
  | `Pair (x294, x295) -> let s = (rv6 := x294; 1) in if s <> 1 then s else let s = (rv5 := x295; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv5 := plFreshVar (); rv6 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| !rv6; !rv5 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "-" 2) in if s <> 1 then s else (match pl_deref t293 with
  | #is_CONS as c -> let h296 = head_of_CONS c and t297 = tail_of_CONS c in
                     let s = (match pl_deref h296 with
  | `Pair (x298, x299) -> let s = (rv4 := x298; 1) in if s <> 1 then s else let s = (rv3 := x299; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| !rv4; !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "-" 2) in if s <> 1 then s else (match pl_deref t297 with
  | #is_CONS as c -> let h300 = head_of_CONS c and t301 = tail_of_CONS c in
                     let s = (match pl_deref h300 with
  | `Pair (x302, x303) -> let s = (rv2 := x302; 1) in if s <> 1 then s else let s = (rv1 := x303; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "-" 2) in if s <> 1 then s else (rv0 := t301; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| !rv2; !rv1 |]) :> plTerm) !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| !rv4; !rv3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| !rv2; !rv1 |]) :> plTerm) !rv0)); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); rv3 := plFreshVar (); rv4 := plFreshVar (); rv5 := plFreshVar (); rv6 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| !rv6; !rv5 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| !rv4; !rv3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| !rv2; !rv1 |]) :> plTerm) !rv0))); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv7 := a1; 1) in if s <> 1 then s else
    let s = (rv8 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v6 = !rv6 in let v5 = !rv5 in let v4 = !rv4 in let v3 = !rv3 in let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in let v7 = !rv7 in let v8 = !rv8 in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r291 [| v6; v4 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r291 [| v4; v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 v12 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v12 v11 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p41 ((Jit.cons ((pl_callable "-" [| v4; v10 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v9 |]) :> plTerm) v0))) (v11) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v12 v11 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p41 ((Jit.cons ((pl_callable "-" [| v4; v10 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v9 |]) :> plTerm) v0))) (v11) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p41_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p41_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
  plUnify a0 (Jit.cons ((pl_callable "-" [| v6; v5 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v4; v3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0))) (fun alt -> plUnify a1 v7 (fun alt -> plUnify a2 v8 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r291 [| v6; v4 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r291 [| v4; v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 v12 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v12 v11 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p41 ((Jit.cons ((pl_callable "-" [| v4; v10 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v9 |]) :> plTerm) v0))) (v11) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v12 v11 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p41 ((Jit.cons ((pl_callable "-" [| v4; v10 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v9 |]) :> plTerm) v0))) (v11) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 2:  filter_dups([V4-V3,V2-V1|V0],V5,V6):-(V4==V2,V5=V9),(!,V9=V8),V8=[V4|V7],filter_dups(V0,V7,V6). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p41_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p41_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h304 = head_of_CONS c and t305 = tail_of_CONS c in
                     let s = (match pl_deref h304 with
  | `Pair (x306, x307) -> let s = (rv4 := x306; 1) in if s <> 1 then s else let s = (rv3 := x307; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| !rv4; !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "-" 2) in if s <> 1 then s else (match pl_deref t305 with
  | #is_CONS as c -> let h308 = head_of_CONS c and t309 = tail_of_CONS c in
                     let s = (match pl_deref h308 with
  | `Pair (x310, x311) -> let s = (rv2 := x310; 1) in if s <> 1 then s else let s = (rv1 := x311; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "-" 2) in if s <> 1 then s else (rv0 := t309; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| !rv2; !rv1 |]) :> plTerm) !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| !rv4; !rv3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| !rv2; !rv1 |]) :> plTerm) !rv0)); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv5 := a1; 1) in if s <> 1 then s else
    let s = (rv6 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v4 = !rv4 in let v3 = !rv3 in let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in let v5 = !rv5 in let v6 = !rv6 in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r291 [| v4; v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 v9 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 (Jit.cons v4 v7) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p41 (v0) (v7) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 (Jit.cons v4 v7) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p41 (v0) (v7) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p41_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p41_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  plUnify a0 (Jit.cons ((pl_callable "-" [| v4; v3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0)) (fun alt -> plUnify a1 v5 (fun alt -> plUnify a2 v6 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r291 [| v4; v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 v9 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 (Jit.cons v4 v7) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p41 (v0) (v7) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 (Jit.cons v4 v7) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p41 (v0) (v7) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 3:  filter_dups([V2-V1|V0],V3,V4):-(!,V3=V5),filter_dups(V0,V5,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p41_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p41_c3_slow a0 a1 a2 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h312 = head_of_CONS c and t313 = tail_of_CONS c in
                     let s = (match pl_deref h312 with
  | `Pair (x314, x315) -> let s = (rv2 := x314; 1) in if s <> 1 then s else let s = (rv1 := x315; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "-" 2) in if s <> 1 then s else (rv0 := t313; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| !rv2; !rv1 |]) :> plTerm) !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv3 := a1; 1) in if s <> 1 then s else
    let s = (rv4 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in let v3 = !rv3 in let v4 = !rv4 in let v5 = plFreshVar () in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p41 (v0) (v5) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p41 (v0) (v5) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp))) end
  else if st = 0 then plFail alt
  else p41_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p41_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0) (fun alt -> plUnify a1 v3 (fun alt -> plUnify a2 v4 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p41 (v0) (v5) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p41 (v0) (v5) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt

(* ==========================================================================
   user:init_strees/3

   %% clause 0:  init_strees([],V0,V0).
   %% clause 1:  init_strees([V1|V0],V2,V3):-V1=stree(V10,(V11:-V7),V12,V5,V13),bottom_call(V10,V9),table_command(get(V10,V9),V2,V8),init_disj(V7,V8,V6),init_strees(V5,V6,V4),init_strees(V0,V4,V3),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p42 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p42_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p42_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p42_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p42_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  init_strees([],V0,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p42_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p42_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p42_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p42_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  init_strees([V1|V0],V2,V3):-V1=stree(V10,(V11:-V7),V12,V5,V13),bottom_call(V10,V9),table_command(get(V10,V9),V2,V8),init_disj(V7,V8,V6),init_strees(V5,V6,V4),init_strees(V0,V4,V3),true. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p42_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p42_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h316 = head_of_CONS c and t317 = tail_of_CONS c in
                     let s = (rv1 := h316; 1) in if s <> 1 then s else (rv0 := t317; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v13 = plFreshVar () in let v5 = plFreshVar () in let v12 = plFreshVar () in let v7 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in 
    plUnify v1 ((pl_callable "stree" [| v10; ((pl_callable ":-" [| v11; v7 |]) :> plTerm); v12; v5; v13 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v10) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 (((pl_callable "get" [| v10; v9 |]) :> plTerm)) (v2) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v7) (v8) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p42 (v5) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p42 (v0) (v4) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt end
  else if st = 0 then plFail alt
  else p42_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p42_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v13 = plFreshVar () in let v5 = plFreshVar () in let v12 = plFreshVar () in let v7 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> plUnify v1 ((pl_callable "stree" [| v10; ((pl_callable ":-" [| v11; v7 |]) :> plTerm); v12; v5; v13 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v10) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 (((pl_callable "get" [| v10; v9 |]) :> plTerm)) (v2) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v7) (v8) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p42 (v5) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p42 (v0) (v4) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:includev_2/3

   %% clause 0:  includev_2([],V0,[V0]).
   %% clause 1:  includev_2([V1|V0],V2,V3):-compare(V4,V2,V1),includev_3(V4,V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p43 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p43_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p43_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p43_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p43_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  includev_2([],V0,[V0]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p43_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p43_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h318 = head_of_CONS c and t319 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv0 h318) in if s <> 1 then s else (match pl_deref t319 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy)
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) (Jit.cons !rv0 Jit.dummy))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p43_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p43_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 (Jit.cons v0 Jit.dummy) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  includev_2([V1|V0],V2,V3):-compare(V4,V2,V1),includev_3(V4,V2,V1,V0,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p43_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p43_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h320 = head_of_CONS c and t321 = tail_of_CONS c in
                     let s = (rv1 := h320; 1) in if s <> 1 then s else (rv0 := t321; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v4; v2; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p44 (v4) (v2) (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p43_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p43_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v4; v2; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p44 (v4) (v2) (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:includev_3/5

   %% clause 0:  includev_3(<,V0,V1,V2,[V0,V1|V2]).
   %% clause 1:  includev_3(=,V0,V1,V2,[V1|V2]).
   %% clause 2:  includev_3(>,V0,V1,V2,[V1|V3]):-includev_2(V2,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p44 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p44_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p44_c1 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p44_c2 a0 a1 a2 a3 a4 ctx cc alt) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "<" -> p44_c0 a0 a1 a2 a3 a4 ctx cc alt | "=" -> p44_c1 a0 a1 a2 a3 a4 ctx cc alt | ">" -> p44_c2 a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  includev_3(<,V0,V1,V2,[V0,V1|V2]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p44_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p44_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k322; 1 | t -> Jit.atomic_status t k322) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (match pl_deref a4 with
  | #is_CONS as c -> let h323 = head_of_CONS c and t324 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv0 h323) in if s <> 1 then s else (match pl_deref t324 with
  | #is_CONS as c -> let h325 = head_of_CONS c and t326 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h325) in if s <> 1 then s else (Jit.unify_sync !rv2 t326)
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv2))
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) (Jit.cons !rv0 (Jit.cons !rv1 !rv2)))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    cc alt end
  else if st = 0 then plFail alt
  else p44_c0_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p44_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 k327 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 (Jit.cons v0 (Jit.cons v1 v2)) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt) alt

(* clause 1:  includev_3(=,V0,V1,V2,[V1|V2]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p44_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p44_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k328; 1 | t -> Jit.atomic_status t k328) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (match pl_deref a4 with
  | #is_CONS as c -> let h329 = head_of_CONS c and t330 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h329) in if s <> 1 then s else (Jit.unify_sync !rv2 t330)
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv2))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    cc alt end
  else if st = 0 then plFail alt
  else p44_c1_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p44_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 k331 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 (Jit.cons v1 v2) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt) alt

(* clause 2:  includev_3(>,V0,V1,V2,[V1|V3]):-includev_2(V2,V0,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p44_c2 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p44_c2_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k332; 1 | t -> Jit.atomic_status t k332) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (match pl_deref a4 with
  | #is_CONS as c -> let h333 = head_of_CONS c and t334 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h333) in if s <> 1 then s else (rv3 := t334; 1)
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv3))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p43 (v2) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p44_c2_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p44_c2_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 k335 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 (Jit.cons v1 v3) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p43 (v2) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:traverse_strees/5

   %% clause 0:  traverse_strees([],V0,V0,V1,V1).
   %% clause 1:  traverse_strees([V1|V0],V2,V3,V4,V5):-V1=stree(V13,(V11:-V12),V14,V8,V15),traverse_disj(V11,V12,V2,V9,V4,V10),traverse_strees(V8,V9,V6,V10,V7),traverse_strees(V0,V6,V3,V7,V5),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p45 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p45_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p45_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Nil _ -> p45_c0 a0 a1 a2 a3 a4 ctx cc alt
  | #is_CONS -> p45_c1 a0 a1 a2 a3 a4 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  traverse_strees([],V0,V0,V1,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p45_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p45_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a2) in if s <> 1 then s else
    let s = (rv1 := a3; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a4) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    cc alt end
  else if st = 0 then plFail alt
  else p45_c0_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p45_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v0 (fun alt -> plUnify a3 v1 (fun alt -> plUnify a4 v1 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt) alt

(* clause 1:  traverse_strees([V1|V0],V2,V3,V4,V5):-V1=stree(V13,(V11:-V12),V14,V8,V15),traverse_disj(V11,V12,V2,V9,V4,V10),traverse_strees(V8,V9,V6,V10,V7),traverse_strees(V0,V6,V3,V7,V5),true. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p45_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p45_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h336 = head_of_CONS c and t337 = tail_of_CONS c in
                     let s = (rv1 := h336; 1) in if s <> 1 then s else (rv0 := t337; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    let s = (rv4 := a3; 1) in if s <> 1 then s else
    let s = (rv5 := a4; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v7 = plFreshVar () in let v6 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in let v15 = plFreshVar () in let v8 = plFreshVar () in let v14 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v13 = plFreshVar () in 
    plUnify v1 ((pl_callable "stree" [| v13; ((pl_callable ":-" [| v11; v12 |]) :> plTerm); v14; v8; v15 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p30 (v11) (v12) (v2) (v9) (v4) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v8) (v9) (v6) (v10) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v0) (v6) (v3) (v7) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt end
  else if st = 0 then plFail alt
  else p45_c1_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p45_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in let v15 = plFreshVar () in let v8 = plFreshVar () in let v14 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v13 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> plUnify a3 v4 (fun alt -> plUnify a4 v5 (fun alt -> flush_wakeups (fun alt -> plUnify v1 ((pl_callable "stree" [| v13; ((pl_callable ":-" [| v11; v12 |]) :> plTerm); v14; v8; v15 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p30 (v11) (v12) (v2) (v9) (v4) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v8) (v9) (v6) (v10) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v0) (v6) (v3) (v7) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:unionv_3/6

   %% clause 0:  unionv_3(<,V0,V1,V2,V3,[V0|V4]):-unionv_2(V1,V2,V3,V4).
   %% clause 1:  unionv_3(=,V0,V1,V2,V3,[V0|V4]):-unionv(V1,V3,V4).
   %% clause 2:  unionv_3(>,V0,V1,V2,V3,[V2|V4]):-unionv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p46 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p46_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p46_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p46_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "<" -> p46_c0 a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p46_c1 a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p46_c2 a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  unionv_3(<,V0,V1,V2,V3,[V0|V4]):-unionv_2(V1,V2,V3,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p46_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p46_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k338; 1 | t -> Jit.atomic_status t k338) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (match pl_deref a5 with
  | #is_CONS as c -> let h339 = head_of_CONS c and t340 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv0 h339) in if s <> 1 then s else (rv4 := t340; 1)
  | `V _ as v -> (rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv0 !rv4))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p67 (v1) (v2) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p46_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p46_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 k341 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p67 (v1) (v2) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  unionv_3(=,V0,V1,V2,V3,[V0|V4]):-unionv(V1,V3,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p46_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p46_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k342; 1 | t -> Jit.atomic_status t k342) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (match pl_deref a5 with
  | #is_CONS as c -> let h343 = head_of_CONS c and t344 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv0 h343) in if s <> 1 then s else (rv4 := t344; 1)
  | `V _ as v -> (rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv0 !rv4))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p60 (v1) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p46_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p46_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 k345 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p60 (v1) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* clause 2:  unionv_3(>,V0,V1,V2,V3,[V2|V4]):-unionv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p46_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p46_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k346; 1 | t -> Jit.atomic_status t k346) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (match pl_deref a5 with
  | #is_CONS as c -> let h347 = head_of_CONS c and t348 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv2 h347) in if s <> 1 then s else (rv4 := t348; 1)
  | `V _ as v -> (rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv2 !rv4))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p67 (v3) (v0) (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p46_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p46_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 k349 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 (Jit.cons v2 v4) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p67 (v3) (v0) (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:bottom/1

   %% clause 0:  bottom(unknown).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p47 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p47_c0 a0 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "unknown" -> p47_c0 a0 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  bottom(unknown). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p47_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p47_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k350; 1 | t -> Jit.atomic_status t k350) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p47_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p47_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k351 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:set/4

   %% clause 0:  set(leaf,V0,V1,node(V0,V1,leaf,leaf)).
   %% clause 1:  set(node(V0,V1,V2,V3),V4,V5,node(V0,V6,V7,V8)):-compare(V9,V4,V0),set_2(V9,V4,V5,V1,V2,V3,V6,V7,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p48 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p48_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p48_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "leaf" -> p48_c0 a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("node", 4) -> p48_c1 a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  set(leaf,V0,V1,node(V0,V1,leaf,leaf)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p48_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p48_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k352; 1 | t -> Jit.atomic_status t k352) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (match pl_deref a3 with
  | `CompoundN ("node", xs) when Array.length xs = 4 -> let x353 = xs.(0) in let x354 = xs.(1) in let x355 = xs.(2) in let x356 = xs.(3) in let s = (Jit.unify_sync !rv0 x353) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x354) in if s <> 1 then s else let s = (match pl_deref x355 with `V _ as v -> Jit.bind_plain (v :> plTerm) k357; 1 | t -> Jit.atomic_status t k357) in if s <> 1 then s else let s = (match pl_deref x356 with `V _ as v -> Jit.bind_plain (v :> plTerm) k358; 1 | t -> Jit.atomic_status t k358) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "node" [| !rv0; !rv1; k359; k360 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "node" 4) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    cc alt end
  else if st = 0 then plFail alt
  else p48_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p48_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 k361 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 ((pl_callable "node" [| v0; v1; k362; k363 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt

(* clause 1:  set(node(V0,V1,V2,V3),V4,V5,node(V0,V6,V7,V8)):-compare(V9,V4,V0),set_2(V9,V4,V5,V1,V2,V3,V6,V7,V8). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p48_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p48_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv8 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `CompoundN ("node", xs) when Array.length xs = 4 -> let x364 = xs.(0) in let x365 = xs.(1) in let x366 = xs.(2) in let x367 = xs.(3) in let s = (rv0 := x364; 1) in if s <> 1 then s else let s = (rv1 := x365; 1) in if s <> 1 then s else let s = (rv2 := x366; 1) in if s <> 1 then s else let s = (rv3 := x367; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv2 := plFreshVar (); rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "node" [| !rv0; !rv1; !rv2; !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "node" 4) in if s <> 1 then s else
    let s = (rv4 := a1; 1) in if s <> 1 then s else
    let s = (rv5 := a2; 1) in if s <> 1 then s else
    let s = (match pl_deref a3 with
  | `CompoundN ("node", xs) when Array.length xs = 4 -> let x368 = xs.(0) in let x369 = xs.(1) in let x370 = xs.(2) in let x371 = xs.(3) in let s = (Jit.unify_sync !rv0 x368) in if s <> 1 then s else let s = (rv6 := x369; 1) in if s <> 1 then s else let s = (rv7 := x370; 1) in if s <> 1 then s else let s = (rv8 := x371; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv8 := plFreshVar (); rv7 := plFreshVar (); rv6 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "node" [| !rv0; !rv6; !rv7; !rv8 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "node" 4) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v8 = !rv8 in let v9 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v9; v4; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v9) (v4) (v5) (v1) (v2) (v3) (v6) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p48_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p48_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  plUnify a0 ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> plUnify a1 v4 (fun alt -> plUnify a2 v5 (fun alt -> plUnify a3 ((pl_callable "node" [| v0; v6; v7; v8 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v9; v4; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v9) (v4) (v5) (v1) (v2) (v3) (v6) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt

(* ==========================================================================
   user:split_unify/3

   %% clause 0:  split_unify(V1=V0,V1,V0).
   %% clause 1:  split_unify(V1=V0,V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p49 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p49_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p49_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("=", 2) -> p49_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p49_c1 a0 a1 a2 ctx cc alt) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  split_unify(V1=V0,V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p49_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p49_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("=", x372, x373) -> let s = (rv1 := x372; 1) in if s <> 1 then s else let s = (rv0 := x373; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "=" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "=" 2) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p49_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p49_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "=" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  split_unify(V1=V0,V0,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p49_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p49_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("=", x374, x375) -> let s = (rv1 := x374; 1) in if s <> 1 then s else let s = (rv0 := x375; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "=" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "=" 2) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p49_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p49_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "=" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* ==========================================================================
   user:init_goal/3

   %% clause 0:  init_goal(V0,V1,V2):-call_p(V0),!,functor(V0,V5,V4),bottom_call(V5/V4,V3),table_command(get(V5/V4,V3),V1,V2),true.
   %% clause 1:  init_goal(V0,V1,V1):-unify_p(V0),!,true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p50 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p50_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p50_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p50_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p50_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p50_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p50_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p50_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p50_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> p50_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p50_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> p50_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p50_c1 a0 a1 a2 ctx cc alt) alt)
  | _ -> p50_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p50_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  init_goal(V0,V1,V2):-call_p(V0),!,functor(V0,V5,V4),bottom_call(V5/V4,V3),table_command(get(V5/V4,V3),V1,V2),true. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p50_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p50_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0; v5; v4 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (((pl_callable "/" [| v5; v4 |]) :> plTerm)) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 (((pl_callable "get" [| ((pl_callable "/" [| v5; v4 |]) :> plTerm); v3 |]) :> plTerm)) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0; v5; v4 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (((pl_callable "/" [| v5; v4 |]) :> plTerm)) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 (((pl_callable "get" [| ((pl_callable "/" [| v5; v4 |]) :> plTerm); v3 |]) :> plTerm)) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p50_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p50_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0; v5; v4 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (((pl_callable "/" [| v5; v4 |]) :> plTerm)) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 (((pl_callable "get" [| ((pl_callable "/" [| v5; v4 |]) :> plTerm); v3 |]) :> plTerm)) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0; v5; v4 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (((pl_callable "/" [| v5; v4 |]) :> plTerm)) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 (((pl_callable "get" [| ((pl_callable "/" [| v5; v4 |]) :> plTerm); v3 |]) :> plTerm)) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 1:  init_goal(V0,V1,V1):-unify_p(V0),!,true. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p50_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p50_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p68 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p50_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p50_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v1 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p68 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:traverse_conj/6

   %% clause 0:  traverse_conj(V0,V1,V2,V3,V4,V5):-varset(V0,V11),functor(V0,V15,V14),table_command(get(V15/V14,V13),V2,V6),get_entry_modes(uninit,V0,V13,V9),get_entry_modes(ground,V0,V13,V7),traverse_conj(V1,V6,V3,V4,V5,V7,V8,V9,V10,V11,V12),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p51 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p51_c0 a0 a1 a2 a3 a4 a5 ctx cc alt
  | `Nil _ -> p51_c0 a0 a1 a2 a3 a4 a5 ctx cc alt
  | #is_CONS -> p51_c0 a0 a1 a2 a3 a4 a5 ctx cc alt
  | `Atom s -> p51_c0 a0 a1 a2 a3 a4 a5 ctx cc alt
  | `Int z -> p51_c0 a0 a1 a2 a3 a4 a5 ctx cc alt
  | #is_compound as c -> p51_c0 a0 a1 a2 a3 a4 a5 ctx cc alt
  | _ -> p51_c0 a0 a1 a2 a3 a4 a5 ctx cc alt

(* clause 0:  traverse_conj(V0,V1,V2,V3,V4,V5):-varset(V0,V11),functor(V0,V15,V14),table_command(get(V15/V14,V13),V2,V6),get_entry_modes(uninit,V0,V13,V9),get_entry_modes(ground,V0,V13,V7),traverse_conj(V1,V6,V3,V4,V5,V7,V8,V9,V10,V11,V12),true. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p51_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p51_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v12 = plFreshVar () in let v10 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v6 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in let v15 = plFreshVar () in let v11 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p56 (v0) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0; v15; v14 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 (((pl_callable "get" [| ((pl_callable "/" [| v15; v14 |]) :> plTerm); v13 |]) :> plTerm)) (v2) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p32 (k379) (v0) (v13) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p32 (k377) (v0) (v13) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v1) (v6) (v3) (v4) (v5) (v7) (v8) (v9) (v10) (v11) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p51_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p51_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v12 = plFreshVar () in let v10 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v6 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in let v15 = plFreshVar () in let v11 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p56 (v0) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0; v15; v14 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 (((pl_callable "get" [| ((pl_callable "/" [| v15; v14 |]) :> plTerm); v13 |]) :> plTerm)) (v2) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p32 (k379) (v0) (v13) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p32 (k377) (v0) (v13) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v1) (v6) (v3) (v4) (v5) (v7) (v8) (v9) (v10) (v11) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:lub_call/3

   %% clause 0:  lub_call(V0,V1,V2):-functor(V0,V4,V3),functor(V1,V4,V3),functor(V2,V4,V3),lub_call(1,V3,V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p52 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p52_c0 a0 a1 a2 ctx cc alt
  | `Nil _ -> p52_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p52_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> p52_c0 a0 a1 a2 ctx cc alt
  | `Int z -> p52_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p52_c0 a0 a1 a2 ctx cc alt
  | _ -> p52_c0 a0 a1 a2 ctx cc alt

(* clause 0:  lub_call(V0,V1,V2):-functor(V0,V4,V3),functor(V1,V4,V3),functor(V2,V4,V3),lub_call(1,V3,V0,V1,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p52_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p52_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = plFreshVar () in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0; v4; v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v1; v4; v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v2; v4; v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p57 (k381) (v3) (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p52_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p52_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0; v4; v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v1; v4; v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v2; v4; v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p57 (k381) (v3) (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:update_goal/12

   %% clause 0:  update_goal(V0,V1,V2,V2,V3,V3,V4,V5,V6,V7,V8,V8):-split_unify(V0,V9,V11),var(V9),nonvar(V11),varset(V11,V10),subsetv(V10,V4),!,set_command(add(V9),V4,V5),set_command(sub(V9),V6,V7),true.
   %% clause 1:  update_goal(V0,V1,V2,V2,V3,V3,V4,V4,V5,V6,V7,V7):-split_unify(V0,V10,V14),var(V10),nonvar(V14),inv(V10,V5),!,diffv(V1,V7,V13),diffv(V13,V4,V12),set_command(add_set(V12),V5,V11),set_command(sub(V10),V11,V9),intersectv(V1,V7,V8),set_command(sub_set(V8),V9,V6),true.
   %% clause 2:  update_goal(V0,V1,V2,V2,V3,V3,V4,V5,V6,V7,V8,V8):-split_unify(V0,V9,V10),var(V9),inv(V9,V4),!,set_command(add_set(V1),V4,V5),set_command(sub_set(V1),V6,V7),true.
   %% clause 3:  update_goal(V0,V1,V2,V2,V3,V3,V4,V4,V5,V6,V7,V7):-unify_p(V0),!,set_command(sub_set(V1),V5,V6),true.
   %% clause 4:  update_goal(V0,V1,V2,V3,V4,V5,V6,V6,V7,V8,V9,V9):-call_p(V0),!,goal_dupset(V0,V14),var_args(V0,V13),functor(V0,V11,V10),functor(V12,V11,V10),create_new_call(1,V10,V6,V13,V14,V7,V9,V0,V12),update_table(V11/V10,V12,V2,V3,V4,V5),set_command(sub_set(V1),V7,V8),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p53 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p53_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt) alt)) alt)) alt)) alt)
  | `Nil _ -> p53_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt) alt)) alt)) alt)) alt)
  | #is_CONS -> p53_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt) alt)) alt)) alt)) alt)
  | `Atom s -> p53_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt) alt)) alt)) alt)) alt)
  | `Int z -> p53_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt) alt)) alt)) alt)) alt)
  | #is_compound as c -> p53_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt) alt)) alt)) alt)) alt)
  | _ -> p53_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p53_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt) alt)) alt)) alt)) alt)

(* clause 0:  update_goal(V0,V1,V2,V2,V3,V3,V4,V5,V6,V7,V8,V8):-split_unify(V0,V9,V11),var(V9),nonvar(V11),varset(V11,V10),subsetv(V10,V4),!,set_command(add(V9),V4,V5),set_command(sub(V9),V6,V7),true. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p53_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv8 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv2 a3) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv3 a5) in if s <> 1 then s else
    let s = (rv4 := a6; 1) in if s <> 1 then s else
    let s = (rv5 := a7; 1) in if s <> 1 then s else
    let s = (rv6 := a8; 1) in if s <> 1 then s else
    let s = (rv7 := a9; 1) in if s <> 1 then s else
    let s = (rv8 := a10; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv8 a11) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v8 = !rv8 in let v10 = plFreshVar () in let v11 = plFreshVar () in let v9 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p49 (v0) (v9) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r220 [| v9 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r223 [| v11 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p56 (v11) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v10) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "add" [| v9 |]) :> plTerm)) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub" [| v9 |]) :> plTerm)) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "add" [| v9 |]) :> plTerm)) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub" [| v9 |]) :> plTerm)) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p53_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v9 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 v3 (fun alt -> plUnify a6 v4 (fun alt -> plUnify a7 v5 (fun alt -> plUnify a8 v6 (fun alt -> plUnify a9 v7 (fun alt -> plUnify a10 v8 (fun alt -> plUnify a11 v8 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p49 (v0) (v9) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r220 [| v9 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r223 [| v11 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p56 (v11) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v10) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "add" [| v9 |]) :> plTerm)) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub" [| v9 |]) :> plTerm)) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "add" [| v9 |]) :> plTerm)) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub" [| v9 |]) :> plTerm)) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  update_goal(V0,V1,V2,V2,V3,V3,V4,V4,V5,V6,V7,V7):-split_unify(V0,V10,V14),var(V10),nonvar(V14),inv(V10,V5),!,diffv(V1,V7,V13),diffv(V13,V4,V12),set_command(add_set(V12),V5,V11),set_command(sub(V10),V11,V9),intersectv(V1,V7,V8),set_command(sub_set(V8),V9,V6),true. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p53_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv2 a3) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv3 a5) in if s <> 1 then s else
    let s = (rv4 := a6; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv4 a7) in if s <> 1 then s else
    let s = (rv5 := a8; 1) in if s <> 1 then s else
    let s = (rv6 := a9; 1) in if s <> 1 then s else
    let s = (rv7 := a10; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv7 a11) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v8 = plFreshVar () in let v9 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in let v10 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p49 (v0) (v10) (v14) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r220 [| v10 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r223 [| v14 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p59 (v10) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v1) (v7) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v13) (v4) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "add_set" [| v12 |]) :> plTerm)) (v5) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub" [| v10 |]) :> plTerm)) (v11) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v1) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub_set" [| v8 |]) :> plTerm)) (v9) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v1) (v7) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v13) (v4) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "add_set" [| v12 |]) :> plTerm)) (v5) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub" [| v10 |]) :> plTerm)) (v11) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v1) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub_set" [| v8 |]) :> plTerm)) (v9) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p53_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in let v10 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 v3 (fun alt -> plUnify a6 v4 (fun alt -> plUnify a7 v4 (fun alt -> plUnify a8 v5 (fun alt -> plUnify a9 v6 (fun alt -> plUnify a10 v7 (fun alt -> plUnify a11 v7 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p49 (v0) (v10) (v14) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r220 [| v10 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r223 [| v14 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p59 (v10) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v1) (v7) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v13) (v4) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "add_set" [| v12 |]) :> plTerm)) (v5) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub" [| v10 |]) :> plTerm)) (v11) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v1) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub_set" [| v8 |]) :> plTerm)) (v9) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v1) (v7) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v13) (v4) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "add_set" [| v12 |]) :> plTerm)) (v5) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub" [| v10 |]) :> plTerm)) (v11) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v1) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub_set" [| v8 |]) :> plTerm)) (v9) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 2:  update_goal(V0,V1,V2,V2,V3,V3,V4,V5,V6,V7,V8,V8):-split_unify(V0,V9,V10),var(V9),inv(V9,V4),!,set_command(add_set(V1),V4,V5),set_command(sub_set(V1),V6,V7),true. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p53_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv8 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv2 a3) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv3 a5) in if s <> 1 then s else
    let s = (rv4 := a6; 1) in if s <> 1 then s else
    let s = (rv5 := a7; 1) in if s <> 1 then s else
    let s = (rv6 := a8; 1) in if s <> 1 then s else
    let s = (rv7 := a9; 1) in if s <> 1 then s else
    let s = (rv8 := a10; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv8 a11) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v8 = !rv8 in let v10 = plFreshVar () in let v9 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p49 (v0) (v9) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r220 [| v9 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p59 (v9) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "add_set" [| v1 |]) :> plTerm)) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "add_set" [| v1 |]) :> plTerm)) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p53_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 v3 (fun alt -> plUnify a6 v4 (fun alt -> plUnify a7 v5 (fun alt -> plUnify a8 v6 (fun alt -> plUnify a9 v7 (fun alt -> plUnify a10 v8 (fun alt -> plUnify a11 v8 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p49 (v0) (v9) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r220 [| v9 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p59 (v9) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "add_set" [| v1 |]) :> plTerm)) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "add_set" [| v1 |]) :> plTerm)) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 3:  update_goal(V0,V1,V2,V2,V3,V3,V4,V4,V5,V6,V7,V7):-unify_p(V0),!,set_command(sub_set(V1),V5,V6),true. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p53_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv2 a3) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv3 a5) in if s <> 1 then s else
    let s = (rv4 := a6; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv4 a7) in if s <> 1 then s else
    let s = (rv5 := a8; 1) in if s <> 1 then s else
    let s = (rv6 := a9; 1) in if s <> 1 then s else
    let s = (rv7 := a10; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv7 a11) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p68 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v5) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v5) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p53_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 v3 (fun alt -> plUnify a6 v4 (fun alt -> plUnify a7 v4 (fun alt -> plUnify a8 v5 (fun alt -> plUnify a9 v6 (fun alt -> plUnify a10 v7 (fun alt -> plUnify a11 v7 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p68 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v5) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v5) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 4:  update_goal(V0,V1,V2,V3,V4,V5,V6,V6,V7,V8,V9,V9):-call_p(V0),!,goal_dupset(V0,V14),var_args(V0,V13),functor(V0,V11,V10),functor(V12,V11,V10),create_new_call(1,V10,V6,V13,V14,V7,V9,V0,V12),update_table(V11/V10,V12,V2,V3,V4,V5),set_command(sub_set(V1),V7,V8),true. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p53_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv8 = ref Jit.dummy in let rv9 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    let s = (rv6 := a6; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv6 a7) in if s <> 1 then s else
    let s = (rv7 := a8; 1) in if s <> 1 then s else
    let s = (rv8 := a9; 1) in if s <> 1 then s else
    let s = (rv9 := a10; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv9 a11) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v8 = !rv8 in let v9 = !rv9 in let v12 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v14) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0; v11; v10 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v12; v11; v10 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (k383) (v10) (v6) (v13) (v14) (v7) (v9) (v0) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 (((pl_callable "/" [| v11; v10 |]) :> plTerm)) (v12) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v14) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0; v11; v10 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v12; v11; v10 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (k383) (v10) (v6) (v13) (v14) (v7) (v9) (v0) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 (((pl_callable "/" [| v11; v10 |]) :> plTerm)) (v12) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p53_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v12 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> plUnify a6 v6 (fun alt -> plUnify a7 v6 (fun alt -> plUnify a8 v7 (fun alt -> plUnify a9 v8 (fun alt -> plUnify a10 v9 (fun alt -> plUnify a11 v9 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v14) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0; v11; v10 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v12; v11; v10 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (k383) (v10) (v6) (v13) (v14) (v7) (v9) (v0) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 (((pl_callable "/" [| v11; v10 |]) :> plTerm)) (v12) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v14) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0; v11; v10 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v12; v11; v10 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (k383) (v10) (v6) (v13) (v14) (v7) (v9) (v0) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 (((pl_callable "/" [| v11; v10 |]) :> plTerm)) (v12) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:table_command/3

   %% clause 0:  table_command(get(V1,V0),V2,V2):-get(V2,V1,V0).
   %% clause 1:  table_command(set(V1,V0),V2,V3):-set(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p54 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p54_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p54_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("get", 2) -> p54_c0 a0 a1 a2 ctx cc alt | ("set", 2) -> p54_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  table_command(get(V1,V0),V2,V2):-get(V2,V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p54_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p54_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("get", x384, x385) -> let s = (rv1 := x384; 1) in if s <> 1 then s else let s = (rv0 := x385; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "get" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "get" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv2 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p61 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p54_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p54_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 ((pl_callable "get" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p61 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* clause 1:  table_command(set(V1,V0),V2,V3):-set(V2,V1,V0,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p54_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p54_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("set", x386, x387) -> let s = (rv1 := x386; 1) in if s <> 1 then s else let s = (rv0 := x387; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "set" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "set" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p48 (v2) (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p54_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p54_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 ((pl_callable "set" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p48 (v2) (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:update_table/6

   %% clause 0:  update_table(V1/V0,V2,V3,V4,V5,V6):-table_command(get(V1/V0,V9),V3,V8),lub_call(V9,V2,V7),V9\==V7,!,table_command(set(V1/V0,V7),V8,V4),V6isV5+1,true.
   %% clause 1:  update_table(V1/V0,V2,V3,V3,V4,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p55 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p55_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p55_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("/", 2) -> p55_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p55_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  update_table(V1/V0,V2,V3,V4,V5,V6):-table_command(get(V1/V0,V9),V3,V8),lub_call(V9,V2,V7),V9\==V7,!,table_command(set(V1/V0,V7),V8,V4),V6isV5+1,true. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p55_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p55_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("/", x391, x392) -> let s = (rv1 := x391; 1) in if s <> 1 then s else let s = (rv0 := x392; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "/" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "/" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    let s = (rv4 := a3; 1) in if s <> 1 then s else
    let s = (rv5 := a4; 1) in if s <> 1 then s else
    let s = (rv6 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p54 (((pl_callable "get" [| ((pl_callable "/" [| v1; v0 |]) :> plTerm); v9 |]) :> plTerm)) (v3) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p52 (v9) (v2) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r390 [| v9; v7 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 (((pl_callable "set" [| ((pl_callable "/" [| v1; v0 |]) :> plTerm); v7 |]) :> plTerm)) (v8) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (match (try Some (Z.add (Jit.int_of v5) k388) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) cc alt
 | None -> !r7 [| v6; ((pl_callable "+" [| v5; k389 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 (((pl_callable "set" [| ((pl_callable "/" [| v1; v0 |]) :> plTerm); v7 |]) :> plTerm)) (v8) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (match (try Some (Z.add (Jit.int_of v5) k388) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) cc alt
 | None -> !r7 [| v6; ((pl_callable "+" [| v5; k389 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p55_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p55_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  plUnify a0 ((pl_callable "/" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> plUnify a3 v4 (fun alt -> plUnify a4 v5 (fun alt -> plUnify a5 v6 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p54 (((pl_callable "get" [| ((pl_callable "/" [| v1; v0 |]) :> plTerm); v9 |]) :> plTerm)) (v3) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p52 (v9) (v2) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r390 [| v9; v7 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 (((pl_callable "set" [| ((pl_callable "/" [| v1; v0 |]) :> plTerm); v7 |]) :> plTerm)) (v8) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (match (try Some (Z.add (Jit.int_of v5) k388) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) cc alt
 | None -> !r7 [| v6; ((pl_callable "+" [| v5; k389 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 (((pl_callable "set" [| ((pl_callable "/" [| v1; v0 |]) :> plTerm); v7 |]) :> plTerm)) (v8) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (match (try Some (Z.add (Jit.int_of v5) k388) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) cc alt
 | None -> !r7 [| v6; ((pl_callable "+" [| v5; k389 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  update_table(V1/V0,V2,V3,V3,V4,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p55_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p55_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("/", x393, x394) -> let s = (rv1 := x393; 1) in if s <> 1 then s else let s = (rv0 := x394; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "/" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "/" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv3 a3) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv4 a5) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    cc alt end
  else if st = 0 then plFail alt
  else p55_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p55_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 ((pl_callable "/" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v4 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:varset/2

   %% clause 0:  varset(V1,V0):-varbag(V1,V2),sort(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p56 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p56_c0 a0 a1 ctx cc alt
  | `Nil _ -> p56_c0 a0 a1 ctx cc alt
  | #is_CONS -> p56_c0 a0 a1 ctx cc alt
  | `Atom s -> p56_c0 a0 a1 ctx cc alt
  | `Int z -> p56_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p56_c0 a0 a1 ctx cc alt
  | _ -> p56_c0 a0 a1 ctx cc alt

(* clause 0:  varset(V1,V0):-varbag(V1,V2),sort(V2,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p56_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p56_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r50 [| v2; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p56_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p56_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r50 [| v2; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:lub_call/5

   %% clause 0:  lub_call(V0,V1,V2,V3,V4):-V0>V1,!.
   %% clause 1:  lub_call(V0,V1,V2,V3,V4):-V0=<V1,!,arg(V0,V2,V6),arg(V0,V3,V7),arg(V0,V4,V8),lub(V6,V7,V8),V5isV0+1,lub_call(V5,V1,V2,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p57 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> (match !pending_wakeups with _ :: _ -> p57_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt
    | None -> p57_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)))
  | `Nil _ -> (match !pending_wakeups with _ :: _ -> p57_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt
    | None -> p57_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)))
  | #is_CONS -> (match !pending_wakeups with _ :: _ -> p57_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt
    | None -> p57_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)))
  | `Atom s -> (match !pending_wakeups with _ :: _ -> p57_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt
    | None -> p57_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)))
  | `Int z -> (match !pending_wakeups with _ :: _ -> p57_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt
    | None -> p57_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)))
  | #is_compound as c -> (match !pending_wakeups with _ :: _ -> p57_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt
    | None -> p57_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)))
  | _ -> (match !pending_wakeups with _ :: _ -> p57_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt
    | None -> p57_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)))

(* clause 0:  lub_call(V0,V1,V2,V3,V4):-V0>V1,!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p57_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p57_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (let kk395 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk395 alt else plFail alt
 | None -> !r3 [| v0; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk395 alt) alt)) end
  else if st = 0 then plFail alt
  else p57_c0_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p57_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> flush_wakeups (fun alt -> (let kk395 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk395 alt else plFail alt
 | None -> !r3 [| v0; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk395 alt) alt))) alt) alt) alt) alt) alt) alt

(* clause 1:  lub_call(V0,V1,V2,V3,V4):-V0=<V1,!,arg(V0,V2,V6),arg(V0,V3,V7),arg(V0,V4,V8),lub(V6,V7,V8),V5isV0+1,lub_call(V5,V1,V2,V3,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p57_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p57_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in 
    (let kk399 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v2; v6 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v3; v7 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v4; v8 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v6) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk397 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p57 (v5) (v1) (v2) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k396) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk397 alt) alt
 | None -> !r7 [| v5; ((pl_callable "+" [| v0; k398 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk397 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v2; v6 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v3; v7 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v4; v8 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v6) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk397 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p57 (v5) (v1) (v2) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k396) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk397 alt) alt
 | None -> !r7 [| v5; ((pl_callable "+" [| v0; k398 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk397 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk399 alt else plFail alt
 | None -> !r10 [| v0; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk399 alt) alt)) end
  else if st = 0 then plFail alt
  else p57_c1_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p57_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> flush_wakeups (fun alt -> (let kk399 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v2; v6 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v3; v7 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v4; v8 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v6) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk397 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p57 (v5) (v1) (v2) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k396) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk397 alt) alt
 | None -> !r7 [| v5; ((pl_callable "+" [| v0; k398 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk397 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v2; v6 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v3; v7 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v4; v8 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v6) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk397 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p57 (v5) (v1) (v2) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k396) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk397 alt) alt
 | None -> !r7 [| v5; ((pl_callable "+" [| v0; k398 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk397 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk399 alt else plFail alt
 | None -> !r10 [| v0; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk399 alt) alt))) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:subsetv_2/4

   %% clause 0:  subsetv_2(=,V0,V1,V2):-subsetv(V1,V2).
   %% clause 1:  subsetv_2(>,V0,V1,V2):-subsetv([V0|V1],V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p58 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p58_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p58_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "=" -> p58_c0 a0 a1 a2 a3 ctx cc alt | ">" -> p58_c1 a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  subsetv_2(=,V0,V1,V2):-subsetv(V1,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p58_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p58_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k400; 1 | t -> Jit.atomic_status t k400) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p58_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p58_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 k401 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt

(* clause 1:  subsetv_2(>,V0,V1,V2):-subsetv([V0|V1],V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p58_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p58_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k402; 1 | t -> Jit.atomic_status t k402) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p14 ((Jit.cons v0 v1)) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p58_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p58_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 k403 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p14 ((Jit.cons v0 v1)) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt

(* ==========================================================================
   user:inv/2

   %% clause 0:  inv(V2,[V1|V0]):-compare(V3,V2,V1),inv_2(V3,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p59 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p59_c0 a0 a1 ctx cc alt
  | `Nil _ -> p59_c0 a0 a1 ctx cc alt
  | #is_CONS -> p59_c0 a0 a1 ctx cc alt
  | `Atom s -> p59_c0 a0 a1 ctx cc alt
  | `Int z -> p59_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p59_c0 a0 a1 ctx cc alt
  | _ -> p59_c0 a0 a1 ctx cc alt

(* clause 0:  inv(V2,[V1|V0]):-compare(V3,V2,V1),inv_2(V3,V2,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p59_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p59_c0_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv2 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h404 = head_of_CONS c and t405 = tail_of_CONS c in
                     let s = (rv1 := h404; 1) in if s <> 1 then s else (rv0 := t405; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in let v3 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v3; v2; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v3) (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p59_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p59_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v2 (fun alt -> plUnify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v3; v2; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v3) (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:unionv/3

   %% clause 0:  unionv([],V0,V0).
   %% clause 1:  unionv([V1|V0],V2,V3):-unionv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p60 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p60_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p60_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p60_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p60_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  unionv([],V0,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p60_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p60_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p60_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p60_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  unionv([V1|V0],V2,V3):-unionv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p60_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p60_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h406 = head_of_CONS c and t407 = tail_of_CONS c in
                     let s = (rv1 := h406; 1) in if s <> 1 then s else (rv0 := t407; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p67 (v2) (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p60_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p60_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p67 (v2) (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:get/3

   %% clause 0:  get(node(V0,V1,V2,V3),V4,V5):-get(V0,V1,V2,V3,V4,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p61 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p61_c0 a0 a1 a2 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("node", 4) -> p61_c0 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  get(node(V0,V1,V2,V3),V4,V5):-get(V0,V1,V2,V3,V4,V5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p61_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p61_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `CompoundN ("node", xs) when Array.length xs = 4 -> let x408 = xs.(0) in let x409 = xs.(1) in let x410 = xs.(2) in let x411 = xs.(3) in let s = (rv0 := x408; 1) in if s <> 1 then s else let s = (rv1 := x409; 1) in if s <> 1 then s else let s = (rv2 := x410; 1) in if s <> 1 then s else let s = (rv3 := x411; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv2 := plFreshVar (); rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "node" [| !rv0; !rv1; !rv2; !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "node" 4) in if s <> 1 then s else
    let s = (rv4 := a1; 1) in if s <> 1 then s else
    let s = (rv5 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p37 (v0) (v1) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p61_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p61_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> plUnify a1 v4 (fun alt -> plUnify a2 v5 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p37 (v0) (v1) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:diffv_2/4

   %% clause 0:  diffv_2([],V0,V1,[V0]).
   %% clause 1:  diffv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),diffv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p62 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p62_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p62_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p62_c0 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p62_c1 a0 a1 a2 a3 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  diffv_2([],V0,V1,[V0]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p62_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p62_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (match pl_deref a3 with
  | #is_CONS as c -> let h412 = head_of_CONS c and t413 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv0 h412) in if s <> 1 then s else (match pl_deref t413 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy)
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) (Jit.cons !rv0 Jit.dummy))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    cc alt end
  else if st = 0 then plFail alt
  else p62_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p62_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 (Jit.cons v0 Jit.dummy) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt

(* clause 1:  diffv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),diffv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p62_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p62_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h414 = head_of_CONS c and t415 = tail_of_CONS c in
                     let s = (rv1 := h414; 1) in if s <> 1 then s else (rv0 := t415; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    let s = (rv4 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v5; v2; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p62_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p62_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> plUnify a3 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v5; v2; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt

(* ==========================================================================
   user:diffv_3/6

   %% clause 0:  diffv_3(<,V0,V1,V2,V3,[V0|V4]):-diffv(V1,[V2|V3],V4).
   %% clause 1:  diffv_3(=,V0,V1,V2,V3,V4):-diffv(V1,V3,V4).
   %% clause 2:  diffv_3(>,V0,V1,V2,V3,V4):-diffv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p63 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p63_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p63_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p63_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "<" -> p63_c0 a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p63_c1 a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p63_c2 a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  diffv_3(<,V0,V1,V2,V3,[V0|V4]):-diffv(V1,[V2|V3],V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p63_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p63_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k416; 1 | t -> Jit.atomic_status t k416) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (match pl_deref a5 with
  | #is_CONS as c -> let h417 = head_of_CONS c and t418 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv0 h417) in if s <> 1 then s else (rv4 := t418; 1)
  | `V _ as v -> (rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv0 !rv4))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v1) ((Jit.cons v2 v3)) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p63_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p63_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 k419 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v1) ((Jit.cons v2 v3)) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  diffv_3(=,V0,V1,V2,V3,V4):-diffv(V1,V3,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p63_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p63_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k420; 1 | t -> Jit.atomic_status t k420) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (rv4 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v1) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p63_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p63_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 k421 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v1) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* clause 2:  diffv_3(>,V0,V1,V2,V3,V4):-diffv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p63_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p63_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k422; 1 | t -> Jit.atomic_status t k422) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (rv4 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p62 (v3) (v0) (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p63_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p63_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 k423 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p62 (v3) (v0) (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p64 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p64_c0 a0 ctx cc alt
  | `Nil _ -> p64_c0 a0 ctx cc alt
  | #is_CONS -> p64_c0 a0 ctx cc alt
  | `Atom s -> p64_c0 a0 ctx cc alt
  | `Int z -> p64_c0 a0 ctx cc alt
  | #is_compound as c -> p64_c0 a0 ctx cc alt
  | _ -> p64_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p64_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p64_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p64_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p64_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:ground_flag/3

   %% clause 0:  ground_flag(V0,V1,yes):-varset(V0,V2),subsetv(V2,V1),!.
   %% clause 1:  ground_flag(V0,V1,no).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p65 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p65_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p65_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p65_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p65_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p65_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p65_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p65_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p65_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> p65_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p65_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> p65_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p65_c1 a0 a1 a2 ctx cc alt) alt)
  | _ -> p65_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p65_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  ground_flag(V0,V1,yes):-varset(V0,V2),subsetv(V2,V1),!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p65_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p65_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k424; 1 | t -> Jit.atomic_status t k424) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p56 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v2) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p65_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p65_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 k425 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p56 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v2) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 1:  ground_flag(V0,V1,no). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p65_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p65_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k426; 1 | t -> Jit.atomic_status t k426) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    cc alt end
  else if st = 0 then plFail alt
  else p65_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p65_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 k427 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* ==========================================================================
   user:filter_vars_arg/5

   %% clause 0:  filter_vars_arg(V0,V1,V2,V3,V4):-(var(V2),V3=V9),(!,V9=V8),V8=[V2|V7],(V5isV0-1,V7=V6),filter_vars(V5,V1,V6,V4).
   %% clause 1:  filter_vars_arg(V0,V1,V2,V3,V4):-(nonvar(V2),V3=V8),(!,V8=V7),(V5isV0-1,V7=V6),filter_vars(V5,V1,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p66 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p66_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p66_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Nil _ -> p66_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p66_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | #is_CONS -> p66_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p66_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Atom s -> p66_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p66_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Int z -> p66_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p66_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | #is_compound as c -> p66_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p66_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | _ -> p66_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p66_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)

(* clause 0:  filter_vars_arg(V0,V1,V2,V3,V4):-(var(V2),V3=V9),(!,V9=V8),V8=[V2|V7],(V5isV0-1,V7=V6),filter_vars(V5,V1,V6,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p66_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p66_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r220 [| v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 v9 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 (Jit.cons v2 v7) (fun alt -> flush_wakeups (fun alt ->
      (let kk429 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v5) (v1) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.sub (Jit.int_of v0) k428) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk429 alt) alt
 | None -> !r7 [| v5; ((pl_callable "-" [| v0; k430 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk429 alt) alt))) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 (Jit.cons v2 v7) (fun alt -> flush_wakeups (fun alt ->
      (let kk429 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v5) (v1) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.sub (Jit.int_of v0) k428) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk429 alt) alt
 | None -> !r7 [| v5; ((pl_callable "-" [| v0; k430 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk429 alt) alt))) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p66_c0_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p66_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r220 [| v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 v9 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 (Jit.cons v2 v7) (fun alt -> flush_wakeups (fun alt ->
      (let kk429 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v5) (v1) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.sub (Jit.int_of v0) k428) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk429 alt) alt
 | None -> !r7 [| v5; ((pl_callable "-" [| v0; k430 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk429 alt) alt))) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 (Jit.cons v2 v7) (fun alt -> flush_wakeups (fun alt ->
      (let kk429 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v5) (v1) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.sub (Jit.int_of v0) k428) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk429 alt) alt
 | None -> !r7 [| v5; ((pl_callable "-" [| v0; k430 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk429 alt) alt))) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt

(* clause 1:  filter_vars_arg(V0,V1,V2,V3,V4):-(nonvar(V2),V3=V8),(!,V8=V7),(V5isV0-1,V7=V6),filter_vars(V5,V1,V6,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p66_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p66_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r223 [| v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 v8 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      (let kk432 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v5) (v1) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.sub (Jit.int_of v0) k431) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk432 alt) alt
 | None -> !r7 [| v5; ((pl_callable "-" [| v0; k433 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk432 alt) alt))) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      (let kk432 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v5) (v1) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.sub (Jit.int_of v0) k431) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk432 alt) alt
 | None -> !r7 [| v5; ((pl_callable "-" [| v0; k433 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk432 alt) alt))) alt) alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p66_c1_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p66_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r223 [| v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 v8 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      (let kk432 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v5) (v1) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.sub (Jit.int_of v0) k431) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk432 alt) alt
 | None -> !r7 [| v5; ((pl_callable "-" [| v0; k433 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk432 alt) alt))) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      (let kk432 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v5) (v1) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.sub (Jit.int_of v0) k431) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk432 alt) alt
 | None -> !r7 [| v5; ((pl_callable "-" [| v0; k433 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk432 alt) alt))) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:unionv_2/4

   %% clause 0:  unionv_2([],V0,V1,[V0|V1]).
   %% clause 1:  unionv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),unionv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p67 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p67_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p67_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p67_c0 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p67_c1 a0 a1 a2 a3 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  unionv_2([],V0,V1,[V0|V1]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p67_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p67_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (match pl_deref a3 with
  | #is_CONS as c -> let h434 = head_of_CONS c and t435 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv0 h434) in if s <> 1 then s else (Jit.unify_sync !rv1 t435)
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) (Jit.cons !rv0 !rv1))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    cc alt end
  else if st = 0 then plFail alt
  else p67_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p67_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 (Jit.cons v0 v1) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt

(* clause 1:  unionv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),unionv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p67_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p67_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h436 = head_of_CONS c and t437 = tail_of_CONS c in
                     let s = (rv1 := h436; 1) in if s <> 1 then s else (rv0 := t437; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    let s = (rv4 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v5; v2; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p46 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p67_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p67_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> plUnify a3 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r56 [| v5; v2; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p46 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt

(* ==========================================================================
   user:unify_p/1

   %% clause 0:  unify_p(V1=V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p68 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p68_c0 a0 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("=", 2) -> p68_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  unify_p(V1=V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p68_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p68_c0_slow a0 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("=", x438, x439) -> let s = (rv1 := x438; 1) in if s <> 1 then s else let s = (rv0 := x439; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "=" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "=" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p68_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p68_c0_slow a0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "=" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:lattice_modes_arg/4

   %% clause 0:  lattice_modes_arg(uninit,V0,(uninit(V0),V1),V1):-!.
   %% clause 1:  lattice_modes_arg(ground,V0,(ground(V0),V1),V1):-!.
   %% clause 2:  lattice_modes_arg(V0,V1,V2,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p69 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p69_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p69_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p69_c2 a0 a1 a2 a3 ctx cc alt) alt)) alt)
  | `Nil _ -> p69_c2 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p69_c2 a0 a1 a2 a3 ctx cc alt
  | `Atom s -> (match s with "ground" -> p69_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p69_c2 a0 a1 a2 a3 ctx cc alt) alt) | "uninit" -> p69_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p69_c2 a0 a1 a2 a3 ctx cc alt) alt) | _ -> p69_c2 a0 a1 a2 a3 ctx cc alt)
  | `Int z -> p69_c2 a0 a1 a2 a3 ctx cc alt
  | #is_compound as c -> p69_c2 a0 a1 a2 a3 ctx cc alt
  | _ -> p69_c2 a0 a1 a2 a3 ctx cc alt

(* clause 0:  lattice_modes_arg(uninit,V0,(uninit(V0),V1),V1):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p69_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p69_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k440; 1 | t -> Jit.atomic_status t k440) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 (",", x441, x442) -> let s = (match pl_deref x441 with
  | `Compound1 ("uninit", x443) -> let s = (Jit.unify_sync !rv0 x443) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "uninit" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "uninit" 1) in if s <> 1 then s else let s = (rv1 := x442; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "uninit" [| !rv0 |]) :> plTerm); !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "," 2) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p69_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p69_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 k444 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 ((pl_callable "," [| ((pl_callable "uninit" [| v0 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> plUnify a3 v1 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt) alt

(* clause 1:  lattice_modes_arg(ground,V0,(ground(V0),V1),V1):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p69_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p69_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k445; 1 | t -> Jit.atomic_status t k445) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 (",", x446, x447) -> let s = (match pl_deref x446 with
  | `Compound1 ("ground", x448) -> let s = (Jit.unify_sync !rv0 x448) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "ground" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "ground" 1) in if s <> 1 then s else let s = (rv1 := x447; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "ground" [| !rv0 |]) :> plTerm); !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "," 2) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p69_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p69_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 k449 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 ((pl_callable "," [| ((pl_callable "ground" [| v0 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> plUnify a3 v1 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt) alt

(* clause 2:  lattice_modes_arg(V0,V1,V2,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p69_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p69_c2_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv2 a3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    cc alt end
  else if st = 0 then plFail alt
  else p69_c2_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p69_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v2 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:analyze_strees/2

   %% clause 0:  analyze_strees(V1,V0):-init_strees(V1,V3,V2),seal(V2),analyze_closure(V1,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p70 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p70_c0 a0 a1 ctx cc alt
  | `Nil _ -> p70_c0 a0 a1 ctx cc alt
  | #is_CONS -> p70_c0 a0 a1 ctx cc alt
  | `Atom s -> p70_c0 a0 a1 ctx cc alt
  | `Int z -> p70_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p70_c0 a0 a1 ctx cc alt
  | _ -> p70_c0 a0 a1 ctx cc alt

(* clause 0:  analyze_strees(V1,V0):-init_strees(V1,V3,V2),seal(V2),analyze_closure(V1,V2,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p70_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p70_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = plFreshVar () in let v3 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p42 (v1) (v3) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v1) (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p70_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p70_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p42 (v1) (v3) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v1) (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

let () = Jit.register "fa82599379b4447b5e5550f543fbd50e" (fun () ->
  Jit.install "user" "create_new_call" 9 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install "user" "seal" 1 (fun args ctx cc alt -> p1 args.(0) ctx cc alt);
  Jit.install "user" "filter_vars" 4 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "make_key" 2 (fun args ctx cc alt -> p3 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "varbag" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "analyze_closure" 3 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "goal_dupset" 2 (fun args ctx cc alt -> p6 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "intersectv" 3 (fun args ctx cc alt -> p7 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "init_conj" 3 (fun args ctx cc alt -> p8 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "goal_dupset_varbag" 3 (fun args ctx cc alt -> p9 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "intersectv_3" 6 (fun args ctx cc alt -> p10 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install "user" "goal_dupset_varset" 3 (fun args ctx cc alt -> p11 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "var_args" 2 (fun args ctx cc alt -> p12 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "inv_2" 3 (fun args ctx cc alt -> p13 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "subsetv" 2 (fun args ctx cc alt -> p14 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "bottom_call" 2 (fun args ctx cc alt -> p15 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "filter_dups" 2 (fun args ctx cc alt -> p16 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "diffv" 3 (fun args ctx cc alt -> p17 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "includev" 3 (fun args ctx cc alt -> p18 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "traverse_conj" 11 (fun args ctx cc alt -> p19 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) args.(10) ctx cc alt);
  Jit.install "user" "create_argument" 6 (fun args ctx cc alt -> p20 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install "user" "varbag" 5 (fun args ctx cc alt -> p21 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install "user" "filter_vars" 3 (fun args ctx cc alt -> p22 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "benchmark" 2 (fun args ctx cc alt -> p23 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "set_2" 9 (fun args ctx cc alt -> p24 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install "user" "init_disj" 3 (fun args ctx cc alt -> p25 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "set_command" 3 (fun args ctx cc alt -> p26 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "get" 5 (fun args ctx cc alt -> p27 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install "user" "intersectv_2" 4 (fun args ctx cc alt -> p28 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "call_p" 1 (fun args ctx cc alt -> p29 args.(0) ctx cc alt);
  Jit.install "user" "traverse_disj" 6 (fun args ctx cc alt -> p30 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install "user" "lattice_modes_call" 3 (fun args ctx cc alt -> p31 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "get_entry_modes" 4 (fun args ctx cc alt -> p32 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "varbag" 3 (fun args ctx cc alt -> p33 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "analyze_closure" 4 (fun args ctx cc alt -> p34 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "membership_flag" 3 (fun args ctx cc alt -> p35 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "lattice_modes_call" 6 (fun args ctx cc alt -> p36 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install "user" "get" 6 (fun args ctx cc alt -> p37 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install "user" "lub" 3 (fun args ctx cc alt -> p38 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "bottom_call" 3 (fun args ctx cc alt -> p39 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "get_entry_modes" 6 (fun args ctx cc alt -> p40 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install "user" "filter_dups" 3 (fun args ctx cc alt -> p41 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "init_strees" 3 (fun args ctx cc alt -> p42 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "includev_2" 3 (fun args ctx cc alt -> p43 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "includev_3" 5 (fun args ctx cc alt -> p44 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install "user" "traverse_strees" 5 (fun args ctx cc alt -> p45 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install "user" "unionv_3" 6 (fun args ctx cc alt -> p46 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install "user" "bottom" 1 (fun args ctx cc alt -> p47 args.(0) ctx cc alt);
  Jit.install "user" "set" 4 (fun args ctx cc alt -> p48 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "split_unify" 3 (fun args ctx cc alt -> p49 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "init_goal" 3 (fun args ctx cc alt -> p50 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "traverse_conj" 6 (fun args ctx cc alt -> p51 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install "user" "lub_call" 3 (fun args ctx cc alt -> p52 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "update_goal" 12 (fun args ctx cc alt -> p53 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) args.(10) args.(11) ctx cc alt);
  Jit.install "user" "table_command" 3 (fun args ctx cc alt -> p54 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "update_table" 6 (fun args ctx cc alt -> p55 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install "user" "varset" 2 (fun args ctx cc alt -> p56 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "lub_call" 5 (fun args ctx cc alt -> p57 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install "user" "subsetv_2" 4 (fun args ctx cc alt -> p58 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "inv" 2 (fun args ctx cc alt -> p59 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "unionv" 3 (fun args ctx cc alt -> p60 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "get" 3 (fun args ctx cc alt -> p61 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "diffv_2" 4 (fun args ctx cc alt -> p62 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "diffv_3" 6 (fun args ctx cc alt -> p63 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install "user" "data" 1 (fun args ctx cc alt -> p64 args.(0) ctx cc alt);
  Jit.install "user" "ground_flag" 3 (fun args ctx cc alt -> p65 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "filter_vars_arg" 5 (fun args ctx cc alt -> p66 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install "user" "unionv_2" 4 (fun args ctx cc alt -> p67 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "unify_p" 1 (fun args ctx cc alt -> p68 args.(0) ctx cc alt);
  Jit.install "user" "lattice_modes_arg" 4 (fun args ctx cc alt -> p69 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "analyze_strees" 2 (fun args ctx cc alt -> p70 args.(0) args.(1) ctx cc alt);
  ())
