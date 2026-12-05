[@@@warning "-a"]
open MI_Pl
open Jit.Status
(* 0 *)
let k1 : plTerm = (plIntTerm 0)
(* 0 *)
let k2 : plTerm = (plIntTerm 0)
let m3 = Jit.module_ "user"
let k4 : Z.t = (Z.of_string "1")
(* 1 *)
let k6 : plTerm = (plIntTerm 1)
let r7 = Jit.find_ref "user" "is" 2
let r8 = Jit.find_ref "user" "arg" 3
let k9 : Z.t = (Z.of_string "0")
(* 1 *)
let k22 : plTerm = (plIntTerm 1)
(* 1 *)
let k23 : plTerm = (plIntTerm 1)
(* 1 *)
let k24 : plTerm = (plIntTerm 1)
(* 1 *)
let k25 : plTerm = (plIntTerm 1)
(* 1 *)
let k26 : plTerm = (plIntTerm 1)
(* 1 *)
let k27 : plTerm = (plIntTerm 1)
(* 2 *)
let k99 : plTerm = (plIntTerm 2)
(* 2 *)
let k104 : plTerm = (plIntTerm 2)
(* 2 *)
let k105 : plTerm = (plIntTerm 2)
(* 2 *)
let k106 : plTerm = (plIntTerm 2)
(* 2 *)
let k107 : plTerm = (plIntTerm 2)
(* 2 *)
let k108 : plTerm = (plIntTerm 2)
(* zero *)
let k112 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k115 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k116 : plTerm = (`Atom "zero" : plTerm)
(* f *)
let k117 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k118 : plTerm = (`Atom "f" : plTerm)
(* zero *)
let k136 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k138 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k141 : plTerm = (`Atom "zero" : plTerm)
let s143 = Jit.find_semidet "user" "atomic" 1
let r145 = Jit.find_ref "user" "functor" 3
(* 6 *)
let k153 : plTerm = (plIntTerm 6)
(* 6 *)
let k156 : plTerm = (plIntTerm 6)
(* 6 *)
let k157 : plTerm = (plIntTerm 6)
(* zero *)
let k158 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k159 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k160 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k161 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k166 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k167 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k168 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k178 : plTerm = (plIntTerm 1)
(* zero *)
let k179 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k180 : plTerm = (plIntTerm 1)
(* zero *)
let k181 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k182 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k183 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k184 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k185 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k186 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k187 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k195 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k200 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k206 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k210 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k219 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k220 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k223 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k224 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k225 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k226 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k227 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k232 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k242 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k249 : plTerm = (plIntTerm 1)
(* 1 *)
let k250 : plTerm = (plIntTerm 1)
(* 1 *)
let k251 : plTerm = (plIntTerm 1)
(* zero *)
let k255 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k256 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k257 : plTerm = (plIntTerm 1)
(* zero *)
let k258 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k259 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k260 : plTerm = (plIntTerm 1)
(* zero *)
let k261 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k262 : plTerm = (plIntTerm 1)
(* 1 *)
let k265 : plTerm = (plIntTerm 1)
(* 1 *)
let k266 : plTerm = (plIntTerm 1)
(* 1 *)
let k267 : plTerm = (plIntTerm 1)
(* 1 *)
let k268 : plTerm = (plIntTerm 1)
(* zero *)
let k276 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k277 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k281 : plTerm = (plIntTerm 1)
(* 1 *)
let k282 : plTerm = (plIntTerm 1)
(* zero *)
let k283 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k284 : plTerm = (plIntTerm 1)
(* zero *)
let k285 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k286 : plTerm = (plIntTerm 1)
(* zero *)
let k287 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k288 : plTerm = (plIntTerm 1)
(* zero *)
let k293 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k294 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k301 : plTerm = (plIntTerm 1)
(* 1 *)
let k302 : plTerm = (plIntTerm 1)
(* 1 *)
let k303 : plTerm = (plIntTerm 1)
(* zero *)
let k304 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k305 : plTerm = (plIntTerm 1)
(* zero *)
let k306 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k307 : plTerm = (plIntTerm 1)
(* 1 *)
let k308 : plTerm = (plIntTerm 1)
(* zero *)
let k313 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k314 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k315 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k321 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k322 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k323 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k335 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k336 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k341 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k342 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k343 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k344 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k345 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k346 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k347 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k348 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k349 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k350 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k351 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k352 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k353 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k354 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k355 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k356 : plTerm = (plIntTerm 1)
(* zero *)
let k357 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k358 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k359 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k360 : plTerm = (`Atom "zero" : plTerm)
(* t *)
let k387 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k389 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k392 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k394 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k395 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k396 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k397 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k398 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k439 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k441 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k442 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k443 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k445 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k446 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k447 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k448 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k449 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k450 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k451 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k470 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k471 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k473 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k474 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k478 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k479 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k481 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k482 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k486 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k487 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k491 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k492 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k493 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k494 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k495 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k496 : plTerm = (`Atom "f" : plTerm)
(* zero *)
let k504 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k505 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k506 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k521 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k522 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k523 : plTerm = (`Atom "zero" : plTerm)
(* t *)
let k535 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k539 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k540 : plTerm = (`Atom "t" : plTerm)
(* 1 *)
let k550 : plTerm = (plIntTerm 1)
(* 1 *)
let k551 : plTerm = (plIntTerm 1)
(* 1 *)
let k552 : plTerm = (plIntTerm 1)
(* zero *)
let k560 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k561 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k562 : plTerm = (`Atom "zero" : plTerm)
(* cons(zero,[]) *)
let k571 : plTerm = ((pl_callable "cons" [| (`Atom "zero" : plTerm); (`Nil () : plTerm) |]) :> plTerm)
(* cons(zero,[]) *)
let k572 : plTerm = ((pl_callable "cons" [| (`Atom "zero" : plTerm); (`Nil () : plTerm) |]) :> plTerm)
(* cons(zero,[]) *)
let k573 : plTerm = ((pl_callable "cons" [| (`Atom "zero" : plTerm); (`Nil () : plTerm) |]) :> plTerm)
(* t *)
let k610 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k612 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k613 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k614 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k616 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k617 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k618 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k619 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k620 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k621 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k622 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k646 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k648 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k649 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k650 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k651 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k652 : plTerm = (`Atom "t" : plTerm)
(* 1 *)
let k661 : plTerm = (plIntTerm 1)
(* 1 *)
let k662 : plTerm = (plIntTerm 1)
(* 1 *)
let k663 : plTerm = (plIntTerm 1)
(* 1 *)
let k667 : plTerm = (plIntTerm 1)
(* 1 *)
let k668 : plTerm = (plIntTerm 1)
(* 1 *)
let k669 : plTerm = (plIntTerm 1)
(* t *)
let k672 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k676 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k678 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k679 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k680 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k682 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k683 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k684 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k685 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k686 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k687 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k688 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k689 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k690 : plTerm = (`Atom "f" : plTerm)
(* add1(zero) *)
let k699 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
(* add1(zero) *)
let k700 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
(* add1(zero) *)
let k701 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
(* add1(zero) *)
let k706 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
(* add1(zero) *)
let k707 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
(* add1(zero) *)
let k708 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
(* zero *)
let k726 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k727 : plTerm = (`Atom "zero" : plTerm)
(* 2 *)
let k733 : plTerm = (plIntTerm 2)
(* 2 *)
let k734 : plTerm = (plIntTerm 2)
(* zero *)
let k735 : plTerm = (`Atom "zero" : plTerm)
(* 2 *)
let k736 : plTerm = (plIntTerm 2)
(* zero *)
let k755 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k756 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k760 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k761 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k762 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k763 : plTerm = (`Atom "zero" : plTerm)
(* 2 *)
let k775 : plTerm = (plIntTerm 2)
(* 2 *)
let k777 : plTerm = (plIntTerm 2)
(* lessp(remainder(a,b),boyer_member(a,length(b))) *)
let k778 : plTerm = ((pl_callable "lessp" [| ((pl_callable "remainder" [| (`Atom "a" : plTerm); (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "boyer_member" [| (`Atom "a" : plTerm); ((pl_callable "length" [| (`Atom "b" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* equal(plus(a,b),boyer_difference(x,y)) *)
let k779 : plTerm = ((pl_callable "equal" [| ((pl_callable "plus" [| (`Atom "a" : plTerm); (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "boyer_difference" [| (`Atom "x" : plTerm); (`Atom "y" : plTerm) |]) :> plTerm) |]) :> plTerm)
(* f(reverse(append(append(a,b),[]))) *)
let k780 : plTerm = ((pl_callable "f" [| ((pl_callable "reverse" [| ((pl_callable "append" [| ((pl_callable "append" [| (`Atom "a" : plTerm); (`Atom "b" : plTerm) |]) :> plTerm); (`Nil () : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* f(times(times(a,b),plus(c,d))) *)
let k781 : plTerm = ((pl_callable "f" [| ((pl_callable "times" [| ((pl_callable "times" [| (`Atom "a" : plTerm); (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "plus" [| (`Atom "c" : plTerm); (`Atom "d" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* f(plus(plus(a,b),plus(c,zero))) *)
let k782 : plTerm = ((pl_callable "f" [| ((pl_callable "plus" [| ((pl_callable "plus" [| (`Atom "a" : plTerm); (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "plus" [| (`Atom "c" : plTerm); (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* t *)
let k821 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k822 : plTerm = (`Atom "t" : plTerm)



(* ==========================================================================
   user:lessp/3

   %% clause 0:  lessp(remainder(V1,V0),V0,not(zerop(V0))):-!.
   %% clause 1:  lessp(quotient(V1,V0),V1,and(not(zerop(V1)),or(zerop(V0),not(equal(V0,1))))):-!.
   %% clause 2:  lessp(remainder(V1,V0),V1,and(not(zerop(V0)),and(not(zerop(V1)),not(lessp(V1,V0))))):-!.
   %% clause 3:  lessp(plus(V1,V0),plus(V1,V2),lessp(V0,V2)):-!.
   %% clause 4:  lessp(times(V1,V0),times(V2,V0),and(not(zerop(V0)),lessp(V1,V2))):-!.
   %% clause 5:  lessp(V0,plus(V1,V0),not(zerop(V1))):-!.
   %% clause 6:  lessp(length(delete(V1,V0)),length(V0),boyer_member(V1,V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("length", 1) -> p1_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 a2 ctx cc alt) alt) | ("plus", 2) -> p1_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc alt) alt) | ("quotient", 2) -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc alt) alt) | ("remainder", 2) -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc alt) alt)) alt) | ("times", 2) -> p1_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc alt) alt) | _ -> p1_c5 a0 a1 a2 ctx cc alt)
  | _ -> p1_c5 a0 a1 a2 ctx cc alt

(* clause 0:  lessp(remainder(V1,V0),V0,not(zerop(V0))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: remainder(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("remainder", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "remainder" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "remainder" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: not(zerop(V0)) *)
  let st = match pl_deref a2 with
    | `Compound1 ("not", x10) ->
        (let st = match pl_deref x10 with
          | `Compound1 ("zerop", x11) ->
              (match Jit.unify_sync v0 x11 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c0_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  lessp(quotient(V1,V0),V1,and(not(zerop(V1)),or(zerop(V0),not(equal(V0,1))))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: quotient(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("quotient", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "quotient" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "quotient" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(not(zerop(V1)),or(zerop(V0),not(equal(V0,1)))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x12, x15) ->
        (let st = match pl_deref x12 with
          | `Compound1 ("not", x13) ->
              (let st = match pl_deref x13 with
                | `Compound1 ("zerop", x14) ->
                    (match Jit.unify_sync v1 x14 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x15 with
          | `Compound2 ("or", x16, x18) ->
              (let st = match pl_deref x16 with
                | `Compound1 ("zerop", x17) ->
                    (match Jit.unify_sync v0 x17 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x18 with
                | `Compound1 ("not", x19) ->
                    (let st = match pl_deref x19 with
                      | `Compound2 ("equal", x20, x21) ->
                          (match Jit.unify_sync v0 x20 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.match_atomic x21 k22 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k23 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "equal" [| v0; k24 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "equal" [| v0; k25 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "or" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "equal" [| v0; k26 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "quotient" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "equal" [| v0; k27 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c1_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  lessp(remainder(V1,V0),V1,and(not(zerop(V0)),and(not(zerop(V1)),not(lessp(V1,V0))))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: remainder(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("remainder", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "remainder" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "remainder" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> p1_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(not(zerop(V0)),and(not(zerop(V1)),not(lessp(V1,V0)))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x28, x31) ->
        (let st = match pl_deref x28 with
          | `Compound1 ("not", x29) ->
              (let st = match pl_deref x29 with
                | `Compound1 ("zerop", x30) ->
                    (match Jit.unify_sync v0 x30 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x31 with
          | `Compound2 ("and", x32, x35) ->
              (let st = match pl_deref x32 with
                | `Compound1 ("not", x33) ->
                    (let st = match pl_deref x33 with
                      | `Compound1 ("zerop", x34) ->
                          (match Jit.unify_sync v1 x34 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "zerop" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x35 with
                | `Compound1 ("not", x36) ->
                    (let st = match pl_deref x36 with
                      | `Compound2 ("lessp", x37, x38) ->
                          (match Jit.unify_sync v1 x37 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.unify_sync v0 x38 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "lessp" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c2_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c2_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  lessp(plus(V1,V0),plus(V1,V2),lessp(V0,V2)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: plus(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("plus", x39, v2) ->
        (match Jit.unify_sync v1 x39 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: lessp(V0,V2) *)
  let st = match pl_deref a2 with
    | `Compound2 ("lessp", x40, x41) ->
        (match Jit.unify_sync v0 x40 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 x41 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v0; v2 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "lessp" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c3_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c3_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c3_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 4:  lessp(times(V1,V0),times(V2,V0),and(not(zerop(V0)),lessp(V1,V2))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: times(V2,V0) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("times", v2, x42) ->
        (match Jit.unify_sync v0 x42 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v2; v0 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(not(zerop(V0)),lessp(V1,V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x43, x46) ->
        (let st = match pl_deref x43 with
          | `Compound1 ("not", x44) ->
              (let st = match pl_deref x44 with
                | `Compound1 ("zerop", x45) ->
                    (match Jit.unify_sync v0 x45 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x46 with
          | `Compound2 ("lessp", x47, x48) ->
              (match Jit.unify_sync v1 x47 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x48 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "lessp" [| v1; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c4_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "times" [| v2; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "lessp" [| v1; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c4_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c4_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  lessp(V0,plus(V1,V0),not(zerop(V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: plus(V1,V0) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("plus", v1, x49) ->
        (match Jit.unify_sync v0 x49 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: not(zerop(V1)) *)
  let st = match pl_deref a2 with
    | `Compound1 ("not", x50) ->
        (let st = match pl_deref x50 with
          | `Compound1 ("zerop", x51) ->
              (match Jit.unify_sync v1 x51 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c5_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c5_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c5_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  lessp(length(delete(V1,V0)),length(V0),boyer_member(V1,V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c6_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: length(delete(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("length", x52) ->
        (let st, v1, v0 = match pl_deref x52 with
          | `Compound2 ("delete", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "delete" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "delete" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "length" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "length" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: length(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("length", x53) ->
        (match Jit.unify_sync v0 x53 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "length" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "length" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: boyer_member(V1,V0) *)
  let st = match pl_deref a2 with
    | `Compound2 ("boyer_member", x54, x55) ->
        (match Jit.unify_sync v1 x54 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x55 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "boyer_member" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c6_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "length" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "length" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c6_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c6_body v1 v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:mylength/2

   %% clause 0:  mylength(reverse(V0),length(V0)).
   %% clause 1:  mylength(cons(V6,cons(V5,cons(V4,cons(V3,cons(V2,cons(V1,V0)))))),plus(6,length(V0))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p10_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("cons", 2) -> p10_c1 a0 a1 ctx cc alt | ("reverse", 1) -> p10_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  mylength(reverse(V0),length(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: reverse(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("reverse", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "reverse" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "reverse" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: length(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("length", x146) ->
        (match Jit.unify_sync v0 x146 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "length" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "length" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 ctx cc alt | Ok ->
  p10_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "reverse" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "length" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p10_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  mylength(cons(V6,cons(V5,cons(V4,cons(V3,cons(V2,cons(V1,V0)))))),plus(6,length(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: cons(V6,cons(V5,cons(V4,cons(V3,cons(V2,cons(V1,V0)))))) *)
  let st, v6, v5, v4, v3, v2, v1, v0 = match pl_deref a0 with
    | `Compound2 ("cons", v6, x147) ->
        (let st, v5, v4, v3, v2, v1, v0 = match pl_deref x147 with
          | `Compound2 ("cons", v5, x148) ->
              (let st, v4, v3, v2, v1, v0 = match pl_deref x148 with
                | `Compound2 ("cons", v4, x149) ->
                    (let st, v3, v2, v1, v0 = match pl_deref x149 with
                      | `Compound2 ("cons", v3, x150) ->
                          (let st, v2, v1, v0 = match pl_deref x150 with
                            | `Compound2 ("cons", v2, x151) ->
                                (let st, v1, v0 = match pl_deref x151 with
                                  | `Compound2 ("cons", v1, v0) ->
                                      (Ok, v1, v0)
                                  | `V _ as v ->
                                      let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
                                  | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil) in
                                match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                                (Ok, v2, v1, v0))
                            | `V _ as v ->
                                let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v2, v1, v0)
                            | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil) in
                          match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                          (Ok, v3, v2, v1, v0))
                      | `V _ as v ->
                          let v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v3, v2, v1, v0)
                      | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    (Ok, v4, v3, v2, v1, v0))
                | `V _ as v ->
                    let v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v4, v3, v2, v1, v0)
                | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v5, v4, v3, v2, v1, v0))
          | `V _ as v ->
              let v5 = plFreshVar () and v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v5; ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v5, v4, v3, v2, v1, v0)
          | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v6, v5, v4, v3, v2, v1, v0))
    | `V _ as v ->
        let v6 = plFreshVar () and v5 = plFreshVar () and v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v6; ((pl_callable "cons" [| v5; ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v6, v5, v4, v3, v2, v1, v0)
    | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p10_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: plus(6,length(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("plus", x152, x154) ->
        (match Jit.match_atomic x152 k153 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x154 with
          | `Compound1 ("length", x155) ->
              (match Jit.unify_sync v0 x155 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "length" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "length" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| k156; ((pl_callable "length" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p10_c1_slow a0 a1 ctx cc alt | Ok ->
  p10_c1_body v6 v5 v4 v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "cons" [| v6; ((pl_callable "cons" [| v5; ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| k157; ((pl_callable "length" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p10_c1_body v6 v5 v4 v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c1_body v6 v5 v4 v3 v2 v1 v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:nth/3

   %% clause 0:  nth(zero,V0,zero).
   %% clause 1:  nth([],V0,if(zerop(V0),[],zero)).
   %% clause 2:  nth(append(V1,V0),V2,append(nth(V1,V2),nth(V0,boyer_difference(V2,length(V1))))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p12 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p12_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p12_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p12_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Nil _ -> p12_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> (match s with "zero" -> p12_c0 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("append", 2) -> p12_c2 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  nth(zero,V0,zero). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: zero *)
  match Jit.match_atomic a0 k158 with
  | Fail -> plFail alt | Slow -> p12_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: zero *)
  match Jit.match_atomic a2 k159 with
  | Fail -> plFail alt | Slow -> p12_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p12_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k160 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k161 (fun alt -> flush_wakeups (fun alt -> p12_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  nth([],V0,if(zerop(V0),[],zero)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: if(zerop(V0),[],zero) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x162 = xs.(0) in let x164 = xs.(1) in let x165 = xs.(2) in
        let st = match pl_deref x162 with
          | `Compound1 ("zerop", x163) ->
              (match Jit.unify_sync v0 x163 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x164 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x165 k166 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); Jit.nil; k167 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p12_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); Jit.nil; k168 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p12_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c1_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  nth(append(V1,V0),V2,append(nth(V1,V2),nth(V0,boyer_difference(V2,length(V1))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: append(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("append", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p12_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: append(nth(V1,V2),nth(V0,boyer_difference(V2,length(V1)))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("append", x169, x172) ->
        (let st = match pl_deref x169 with
          | `Compound2 ("nth", x170, x171) ->
              (match Jit.unify_sync v1 x170 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x171 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "nth" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "nth" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x172 with
          | `Compound2 ("nth", x173, x174) ->
              (match Jit.unify_sync v0 x173 with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x174 with
                | `Compound2 ("boyer_difference", x175, x176) ->
                    (match Jit.unify_sync v2 x175 with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x176 with
                      | `Compound1 ("length", x177) ->
                          (match Jit.unify_sync v1 x177 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "length" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "length" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "boyer_difference" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "nth" [| v0; ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "nth" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "nth" [| v1; v2 |]) :> plTerm); ((pl_callable "nth" [| v0; ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p12_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p12_c2_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "append" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "append" [| ((pl_callable "nth" [| v1; v2 |]) :> plTerm); ((pl_callable "nth" [| v0; ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p12_c2_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c2_body v1 v0 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:remainder/3

   %% clause 0:  remainder(V0,1,zero):-!.
   %% clause 1:  remainder(V0,V0,zero):-!.
   %% clause 2:  remainder(times(V1,V0),V0,zero):-!.
   %% clause 3:  remainder(times(V1,V0),V1,zero).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("times", 2) -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | _ -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc alt) alt))
  | _ -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  remainder(V0,1,zero):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: 1 *)
  match Jit.match_atomic a1 k178 with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: zero *)
  match Jit.match_atomic a2 k179 with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p13_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 k180 (fun alt -> Jit.unify a2 k181 (fun alt -> flush_wakeups (fun alt -> p13_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  remainder(V0,V0,zero):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p13_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: zero *)
  match Jit.match_atomic a2 k182 with
  | Fail -> plFail alt | Slow -> p13_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p13_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k183 (fun alt -> flush_wakeups (fun alt -> p13_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c1_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  remainder(times(V1,V0),V0,zero):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p13_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p13_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: zero *)
  match Jit.match_atomic a2 k184 with
  | Fail -> plFail alt | Slow -> p13_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p13_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k185 (fun alt -> flush_wakeups (fun alt -> p13_c2_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c2_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  remainder(times(V1,V0),V1,zero). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p13_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> p13_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: zero *)
  match Jit.match_atomic a2 k186 with
  | Fail -> plFail alt | Slow -> p13_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p13_c3_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 k187 (fun alt -> flush_wakeups (fun alt -> p13_c3_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c3_body v1 v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:eq/3

   %% clause 0:  eq(plus(V1,V0),zero,and(zerop(V1),zerop(V0))):-!.
   %% clause 1:  eq(plus(V1,V0),plus(V1,V2),equal(fix(V0),fix(V2))):-!.
   %% clause 2:  eq(zero,boyer_difference(V1,V0),not(lessp(V0,V1))):-!.
   %% clause 3:  eq(V0,boyer_difference(V0,V1),and(numberp(V0),and(or(equal(V0,zero),zerop(V1))))):-!.
   %% clause 4:  eq(times(V1,V0),zero,or(zerop(V1),zerop(V0))):-!.
   %% clause 5:  eq(append(V1,V0),append(V1,V2),equal(V0,V2)):-!.
   %% clause 6:  eq(flatten(V0),cons(V1,[]),and(nlistp(V0),equal(V0,V1))):-!.
   %% clause 7:  eq(greatest_factor(V1,V0),zero,and(or(zerop(V0),equal(V0,1)),equal(V1,zero))):-!.
   %% clause 8:  eq(greatest_factor(V1,V0),1,equal(V1,1)):-!.
   %% clause 9:  eq(V0,times(V1,V0),and(numberp(V0),or(equal(V0,zero),equal(V1,1)))):-!.
   %% clause 10:  eq(V0,times(V0,V1),or(equal(V0,zero),and(numberp(V0),equal(V1,1)))):-!.
   %% clause 11:  eq(times(V1,V0),1,and(not(equal(V1,zero)),and(not(equal(V0,zero)),and(numberp(V1),and(numberp(V0),and(equal(decr(V1),zero),equal(decr(V0),zero))))))):-!.
   %% clause 12:  eq(boyer_difference(V1,V0),boyer_difference(V2,V0),if(lessp(V1,V0),not(lessp(V0,V2)),if(lessp(V2,V0),not(lessp(V0,V1)),equal(fix(V1),fix(V2))))):-!.
   %% clause 13:  eq(lessp(V1,V0),V2,if(lessp(V1,V0),equal(t,V2),equal(f,V2))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p16 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p16_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c11 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c12 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "zero" -> p16_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | _ -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt))
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("append", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("boyer_difference", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c12 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("flatten", 1) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("greatest_factor", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | ("lessp", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("plus", 2) -> p16_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | ("times", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c11 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt))
  | _ -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  eq(plus(V1,V0),zero,and(zerop(V1),zerop(V0))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: zero *)
  match Jit.match_atomic a1 k195 with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(zerop(V1),zerop(V0)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x196, x198) ->
        (let st = match pl_deref x196 with
          | `Compound1 ("zerop", x197) ->
              (match Jit.unify_sync v1 x197 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x198 with
          | `Compound1 ("zerop", x199) ->
              (match Jit.unify_sync v0 x199 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k200 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c0_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  eq(plus(V1,V0),plus(V1,V2),equal(fix(V0),fix(V2))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: plus(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("plus", x201, v2) ->
        (match Jit.unify_sync v1 x201 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: equal(fix(V0),fix(V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("equal", x202, x204) ->
        (let st = match pl_deref x202 with
          | `Compound1 ("fix", x203) ->
              (match Jit.unify_sync v0 x203 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x204 with
          | `Compound1 ("fix", x205) ->
              (match Jit.unify_sync v2 x205 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "fix" [| v0 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c1_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "equal" [| ((pl_callable "fix" [| v0 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c1_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c1_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  eq(zero,boyer_difference(V1,V0),not(lessp(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: zero *)
  match Jit.match_atomic a0 k206 with
  | Fail -> plFail alt | Slow -> p16_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: boyer_difference(V1,V0) *)
  let st, v1, v0 = match pl_deref a1 with
    | `Compound2 ("boyer_difference", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: not(lessp(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound1 ("not", x207) ->
        (let st = match pl_deref x207 with
          | `Compound2 ("lessp", x208, x209) ->
              (match Jit.unify_sync v0 x208 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x209 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 k210 (fun alt -> Jit.unify a1 ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c2_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c2_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  eq(V0,boyer_difference(V0,V1),and(numberp(V0),and(or(equal(V0,zero),zerop(V1))))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: boyer_difference(V0,V1) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("boyer_difference", x211, v1) ->
        (match Jit.unify_sync v0 x211 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| v0; v1 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(numberp(V0),and(or(equal(V0,zero),zerop(V1)))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x212, x214) ->
        (let st = match pl_deref x212 with
          | `Compound1 ("numberp", x213) ->
              (match Jit.unify_sync v0 x213 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x214 with
          | `Compound1 ("and", x215) ->
              (let st = match pl_deref x215 with
                | `Compound2 ("or", x216, x221) ->
                    (let st = match pl_deref x216 with
                      | `Compound2 ("equal", x217, x218) ->
                          (match Jit.unify_sync v0 x217 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.match_atomic x218 k219 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k220 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x221 with
                      | `Compound1 ("zerop", x222) ->
                          (match Jit.unify_sync v1 x222 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "zerop" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| v0; k223 |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "or" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "equal" [| v0; k224 |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "equal" [| v0; k225 |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c3_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "boyer_difference" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "equal" [| v0; k226 |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c3_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c3_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 4:  eq(times(V1,V0),zero,or(zerop(V1),zerop(V0))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: zero *)
  match Jit.match_atomic a1 k227 with
  | Fail -> plFail alt | Slow -> p16_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: or(zerop(V1),zerop(V0)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("or", x228, x230) ->
        (let st = match pl_deref x228 with
          | `Compound1 ("zerop", x229) ->
              (match Jit.unify_sync v1 x229 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x230 with
          | `Compound1 ("zerop", x231) ->
              (match Jit.unify_sync v0 x231 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c4_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k232 (fun alt -> Jit.unify a2 ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c4_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c4_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  eq(append(V1,V0),append(V1,V2),equal(V0,V2)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: append(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("append", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: append(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("append", x233, v2) ->
        (match Jit.unify_sync v1 x233 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: equal(V0,V2) *)
  let st = match pl_deref a2 with
    | `Compound2 ("equal", x234, x235) ->
        (match Jit.unify_sync v0 x234 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 x235 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; v2 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c5_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "append" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "append" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "equal" [| v0; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c5_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c5_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  eq(flatten(V0),cons(V1,[]),and(nlistp(V0),equal(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c6_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: flatten(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("flatten", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "flatten" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "flatten" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: cons(V1,[]) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("cons", v1, x236) ->
        (match Jit.match_atomic x236 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v1; Jit.nil |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(nlistp(V0),equal(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x237, x239) ->
        (let st = match pl_deref x237 with
          | `Compound1 ("nlistp", x238) ->
              (match Jit.unify_sync v0 x238 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "nlistp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "nlistp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x239 with
          | `Compound2 ("equal", x240, x241) ->
              (match Jit.unify_sync v0 x240 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x241 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "nlistp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c6_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "flatten" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "cons" [| v1; Jit.nil |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "nlistp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c6_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c6_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 7:  eq(greatest_factor(V1,V0),zero,and(or(zerop(V0),equal(V0,1)),equal(V1,zero))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c7 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c7_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: greatest_factor(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("greatest_factor", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "greatest_factor" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: zero *)
  match Jit.match_atomic a1 k242 with
  | Fail -> plFail alt | Slow -> p16_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(or(zerop(V0),equal(V0,1)),equal(V1,zero)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x243, x252) ->
        (let st = match pl_deref x243 with
          | `Compound2 ("or", x244, x246) ->
              (let st = match pl_deref x244 with
                | `Compound1 ("zerop", x245) ->
                    (match Jit.unify_sync v0 x245 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x246 with
                | `Compound2 ("equal", x247, x248) ->
                    (match Jit.unify_sync v0 x247 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic x248 k249 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k250 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; k251 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "or" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x252 with
          | `Compound2 ("equal", x253, x254) ->
              (match Jit.unify_sync v1 x253 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x254 k255 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; k256 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; k257 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| v1; k258 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c7_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c7_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k259 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; k260 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| v1; k261 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c7_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c7_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 8:  eq(greatest_factor(V1,V0),1,equal(V1,1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c8 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c8_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: greatest_factor(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("greatest_factor", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "greatest_factor" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c8_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: 1 *)
  match Jit.match_atomic a1 k262 with
  | Fail -> plFail alt | Slow -> p16_c8_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: equal(V1,1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("equal", x263, x264) ->
        (match Jit.unify_sync v1 x263 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x264 k265 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; k266 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c8_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c8_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c8_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k267 (fun alt -> Jit.unify a2 ((pl_callable "equal" [| v1; k268 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c8_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c8_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 9:  eq(V0,times(V1,V0),and(numberp(V0),or(equal(V0,zero),equal(V1,1)))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c9 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c9_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: times(V1,V0) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("times", v1, x269) ->
        (match Jit.unify_sync v0 x269 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c9_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(numberp(V0),or(equal(V0,zero),equal(V1,1))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x270, x272) ->
        (let st = match pl_deref x270 with
          | `Compound1 ("numberp", x271) ->
              (match Jit.unify_sync v0 x271 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x272 with
          | `Compound2 ("or", x273, x278) ->
              (let st = match pl_deref x273 with
                | `Compound2 ("equal", x274, x275) ->
                    (match Jit.unify_sync v0 x274 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic x275 k276 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k277 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x278 with
                | `Compound2 ("equal", x279, x280) ->
                    (match Jit.unify_sync v1 x279 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic x280 k281 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; k282 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| v0; k283 |]) :> plTerm); ((pl_callable "equal" [| v1; k284 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "or" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "equal" [| v0; k285 |]) :> plTerm); ((pl_callable "equal" [| v1; k286 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c9_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c9_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c9_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "equal" [| v0; k287 |]) :> plTerm); ((pl_callable "equal" [| v1; k288 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c9_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c9_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 10:  eq(V0,times(V0,V1),or(equal(V0,zero),and(numberp(V0),equal(V1,1)))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c10 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c10_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: times(V0,V1) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("times", x289, v1) ->
        (match Jit.unify_sync v0 x289 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; v1 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c10_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: or(equal(V0,zero),and(numberp(V0),equal(V1,1))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("or", x290, x295) ->
        (let st = match pl_deref x290 with
          | `Compound2 ("equal", x291, x292) ->
              (match Jit.unify_sync v0 x291 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x292 k293 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k294 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x295 with
          | `Compound2 ("and", x296, x298) ->
              (let st = match pl_deref x296 with
                | `Compound1 ("numberp", x297) ->
                    (match Jit.unify_sync v0 x297 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "numberp" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x298 with
                | `Compound2 ("equal", x299, x300) ->
                    (match Jit.unify_sync v1 x299 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic x300 k301 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; k302 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v1; k303 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| v0; k304 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v1; k305 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c10_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c10_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c10_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "times" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "or" [| ((pl_callable "equal" [| v0; k306 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v1; k307 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c10_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c10_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 11:  eq(times(V1,V0),1,and(not(equal(V1,zero)),and(not(equal(V0,zero)),and(numberp(V1),and(numberp(V0),and(equal(decr(V1),zero),equal(decr(V0),zero))))))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c11 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c11_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c11_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: 1 *)
  match Jit.match_atomic a1 k308 with
  | Fail -> plFail alt | Slow -> p16_c11_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(not(equal(V1,zero)),and(not(equal(V0,zero)),and(numberp(V1),and(numberp(V0),and(equal(decr(V1),zero),equal(decr(V0),zero)))))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x309, x316) ->
        (let st = match pl_deref x309 with
          | `Compound1 ("not", x310) ->
              (let st = match pl_deref x310 with
                | `Compound2 ("equal", x311, x312) ->
                    (match Jit.unify_sync v1 x311 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic x312 k313 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; k314 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "equal" [| v1; k315 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x316 with
          | `Compound2 ("and", x317, x324) ->
              (let st = match pl_deref x317 with
                | `Compound1 ("not", x318) ->
                    (let st = match pl_deref x318 with
                      | `Compound2 ("equal", x319, x320) ->
                          (match Jit.unify_sync v0 x319 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.match_atomic x320 k321 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k322 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "equal" [| v0; k323 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x324 with
                | `Compound2 ("and", x325, x327) ->
                    (let st = match pl_deref x325 with
                      | `Compound1 ("numberp", x326) ->
                          (match Jit.unify_sync v1 x326 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "numberp" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x327 with
                      | `Compound2 ("and", x328, x330) ->
                          (let st = match pl_deref x328 with
                            | `Compound1 ("numberp", x329) ->
                                (match Jit.unify_sync v0 x329 with (Fail | Slow) as st -> st | Ok ->
                                Ok)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "numberp" 1 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          let st = match pl_deref x330 with
                            | `Compound2 ("and", x331, x337) ->
                                (let st = match pl_deref x331 with
                                  | `Compound2 ("equal", x332, x334) ->
                                      (let st = match pl_deref x332 with
                                        | `Compound1 ("decr", x333) ->
                                            (match Jit.unify_sync v1 x333 with (Fail | Slow) as st -> st | Ok ->
                                            Ok)
                                        | `V _ as v ->
                                            Jit.bind_checked (v :> plTerm) ((pl_callable "decr" [| v1 |]) :> plTerm)
                                        | t -> Jit.compound_mismatch t "decr" 1 in
                                      match st with (Fail | Slow) as st -> st | Ok ->
                                      match Jit.match_atomic x334 k335 with (Fail | Slow) as st -> st | Ok ->
                                      Ok)
                                  | `V _ as v ->
                                      Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k336 |]) :> plTerm)
                                  | t -> Jit.compound_mismatch t "equal" 2 in
                                match st with (Fail | Slow) as st -> st | Ok ->
                                let st = match pl_deref x337 with
                                  | `Compound2 ("equal", x338, x340) ->
                                      (let st = match pl_deref x338 with
                                        | `Compound1 ("decr", x339) ->
                                            (match Jit.unify_sync v0 x339 with (Fail | Slow) as st -> st | Ok ->
                                            Ok)
                                        | `V _ as v ->
                                            Jit.bind_checked (v :> plTerm) ((pl_callable "decr" [| v0 |]) :> plTerm)
                                        | t -> Jit.compound_mismatch t "decr" 1 in
                                      match st with (Fail | Slow) as st -> st | Ok ->
                                      match Jit.match_atomic x340 k341 with (Fail | Slow) as st -> st | Ok ->
                                      Ok)
                                  | `V _ as v ->
                                      Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k342 |]) :> plTerm)
                                  | t -> Jit.compound_mismatch t "equal" 2 in
                                match st with (Fail | Slow) as st -> st | Ok ->
                                Ok)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k343 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k344 |]) :> plTerm) |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "and" 2 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k345 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k346 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "and" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k347 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k348 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "and" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k349 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k350 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k351 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v1; k352 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k353 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k354 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k355 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c11_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c11_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c11_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k356 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v1; k357 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k358 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k359 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k360 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c11_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c11_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 12:  eq(boyer_difference(V1,V0),boyer_difference(V2,V0),if(lessp(V1,V0),not(lessp(V0,V2)),if(lessp(V2,V0),not(lessp(V0,V1)),equal(fix(V1),fix(V2))))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c12 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c12_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: boyer_difference(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("boyer_difference", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c12_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: boyer_difference(V2,V0) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("boyer_difference", v2, x361) ->
        (match Jit.unify_sync v0 x361 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| v2; v0 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c12_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: if(lessp(V1,V0),not(lessp(V0,V2)),if(lessp(V2,V0),not(lessp(V0,V1)),equal(fix(V1),fix(V2)))) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x362 = xs.(0) in let x365 = xs.(1) in let x369 = xs.(2) in
        let st = match pl_deref x362 with
          | `Compound2 ("lessp", x363, x364) ->
              (match Jit.unify_sync v1 x363 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x364 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x365 with
          | `Compound1 ("not", x366) ->
              (let st = match pl_deref x366 with
                | `Compound2 ("lessp", x367, x368) ->
                    (match Jit.unify_sync v0 x367 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v2 x368 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v0; v2 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "lessp" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x369 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x370 = xs.(0) in let x373 = xs.(1) in let x377 = xs.(2) in
              let st = match pl_deref x370 with
                | `Compound2 ("lessp", x371, x372) ->
                    (match Jit.unify_sync v2 x371 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v0 x372 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v2; v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "lessp" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x373 with
                | `Compound1 ("not", x374) ->
                    (let st = match pl_deref x374 with
                      | `Compound2 ("lessp", x375, x376) ->
                          (match Jit.unify_sync v0 x375 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.unify_sync v1 x376 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v0; v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "lessp" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x377 with
                | `Compound2 ("equal", x378, x380) ->
                    (let st = match pl_deref x378 with
                      | `Compound1 ("fix", x379) ->
                          (match Jit.unify_sync v1 x379 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "fix" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x380 with
                      | `Compound1 ("fix", x381) ->
                          (match Jit.unify_sync v2 x381 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v2 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "fix" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "lessp" [| v2; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "lessp" [| v2; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c12_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c12_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c12_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "boyer_difference" [| v2; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "lessp" [| v2; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c12_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c12_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 13:  eq(lessp(V1,V0),V2,if(lessp(V1,V0),equal(t,V2),equal(f,V2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c13 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c13_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: lessp(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("lessp", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "lessp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c13_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: if(lessp(V1,V0),equal(t,V2),equal(f,V2)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x382 = xs.(0) in let x385 = xs.(1) in let x390 = xs.(2) in
        let st = match pl_deref x382 with
          | `Compound2 ("lessp", x383, x384) ->
              (match Jit.unify_sync v1 x383 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x384 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x385 with
          | `Compound2 ("equal", x386, x388) ->
              (match Jit.match_atomic x386 k387 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x388 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| k389; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x390 with
          | `Compound2 ("equal", x391, x393) ->
              (match Jit.match_atomic x391 k392 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x393 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| k394; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "equal" [| k395; v2 |]) :> plTerm); ((pl_callable "equal" [| k396; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c13_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c13_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c13_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "equal" [| k397; v2 |]) :> plTerm); ((pl_callable "equal" [| k398; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c13_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c13_body v1 v0 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:gcd/3

   %% clause 0:  gcd(V0,V1,gcd(V1,V0)):-!.
   %% clause 1:  gcd(times(V1,V0),times(V2,V0),times(V0,gcd(V1,V2))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p17 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p17_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("times", 2) -> p17_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 ctx cc alt) alt) | _ -> p17_c0 a0 a1 a2 ctx cc alt)
  | _ -> p17_c0 a0 a1 a2 ctx cc alt

(* clause 0:  gcd(V0,V1,gcd(V1,V0)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: gcd(V1,V0) *)
  let st = match pl_deref a2 with
    | `Compound2 ("gcd", x399, x400) ->
        (match Jit.unify_sync v1 x399 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x400 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "gcd" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "gcd" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p17_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p17_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "gcd" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p17_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  gcd(times(V1,V0),times(V2,V0),times(V0,gcd(V1,V2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p17_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: times(V2,V0) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("times", v2, x401) ->
        (match Jit.unify_sync v0 x401 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v2; v0 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p17_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: times(V0,gcd(V1,V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("times", x402, x403) ->
        (match Jit.unify_sync v0 x402 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x403 with
          | `Compound2 ("gcd", x404, x405) ->
              (match Jit.unify_sync v1 x404 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x405 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "gcd" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "gcd" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; ((pl_callable "gcd" [| v1; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p17_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p17_c1_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "times" [| v2; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "times" [| v0; ((pl_callable "gcd" [| v1; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p17_c1_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c1_body v1 v0 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:meaning/3

   %% clause 0:  meaning(plus_tree(append(V1,V0)),V2,plus(meaning(plus_tree(V1),V2),meaning(plus_tree(V0),V2))):-!.
   %% clause 1:  meaning(plus_tree(plus_fringe(V0)),V1,fix(meaning(V0,V1))):-!.
   %% clause 2:  meaning(plus_tree(delete(V1,V0)),V2,if(boyer_member(V1,V0),boyer_difference(meaning(plus_tree(V0),V2),meaning(V1,V2)),meaning(plus_tree(V0),V2))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p18 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p18_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("plus_tree", 1) -> p18_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c2 a0 a1 a2 ctx cc alt) alt)) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  meaning(plus_tree(append(V1,V0)),V2,plus(meaning(plus_tree(V1),V2),meaning(plus_tree(V0),V2))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus_tree(append(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("plus_tree", x406) ->
        (let st, v1, v0 = match pl_deref x406 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus_tree" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus_tree" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p18_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: plus(meaning(plus_tree(V1),V2),meaning(plus_tree(V0),V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x407, x411) ->
        (let st = match pl_deref x407 with
          | `Compound2 ("meaning", x408, x410) ->
              (let st = match pl_deref x408 with
                | `Compound1 ("plus_tree", x409) ->
                    (match Jit.unify_sync v1 x409 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "plus_tree" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "plus_tree" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x410 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v1 |]) :> plTerm); v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "meaning" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x411 with
          | `Compound2 ("meaning", x412, x414) ->
              (let st = match pl_deref x412 with
                | `Compound1 ("plus_tree", x413) ->
                    (match Jit.unify_sync v0 x413 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "plus_tree" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "plus_tree" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x414 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "meaning" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v1 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p18_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p18_c0_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus_tree" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v1 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p18_c0_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c0_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  meaning(plus_tree(plus_fringe(V0)),V1,fix(meaning(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus_tree(plus_fringe(V0)) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("plus_tree", x415) ->
        (let st, v0 = match pl_deref x415 with
          | `Compound1 ("plus_fringe", v0) ->
              (Ok, v0)
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus_fringe" [| v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "plus_fringe" 1, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus_tree" [| ((pl_callable "plus_fringe" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "plus_tree" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p18_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: fix(meaning(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x416) ->
        (let st = match pl_deref x416 with
          | `Compound2 ("meaning", x417, x418) ->
              (match Jit.unify_sync v0 x417 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x418 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "meaning" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| ((pl_callable "meaning" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p18_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p18_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus_tree" [| ((pl_callable "plus_fringe" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| ((pl_callable "meaning" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p18_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c1_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  meaning(plus_tree(delete(V1,V0)),V2,if(boyer_member(V1,V0),boyer_difference(meaning(plus_tree(V0),V2),meaning(V1,V2)),meaning(plus_tree(V0),V2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus_tree(delete(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("plus_tree", x419) ->
        (let st, v1, v0 = match pl_deref x419 with
          | `Compound2 ("delete", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "delete" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "delete" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus_tree" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus_tree" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p18_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: if(boyer_member(V1,V0),boyer_difference(meaning(plus_tree(V0),V2),meaning(V1,V2)),meaning(plus_tree(V0),V2)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x420 = xs.(0) in let x423 = xs.(1) in let x431 = xs.(2) in
        let st = match pl_deref x420 with
          | `Compound2 ("boyer_member", x421, x422) ->
              (match Jit.unify_sync v1 x421 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x422 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x423 with
          | `Compound2 ("boyer_difference", x424, x428) ->
              (let st = match pl_deref x424 with
                | `Compound2 ("meaning", x425, x427) ->
                    (let st = match pl_deref x425 with
                      | `Compound1 ("plus_tree", x426) ->
                          (match Jit.unify_sync v0 x426 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "plus_tree" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "plus_tree" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v2 x427 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "meaning" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x428 with
                | `Compound2 ("meaning", x429, x430) ->
                    (match Jit.unify_sync v1 x429 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v2 x430 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| v1; v2 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "meaning" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| v1; v2 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_difference" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x431 with
          | `Compound2 ("meaning", x432, x434) ->
              (let st = match pl_deref x432 with
                | `Compound1 ("plus_tree", x433) ->
                    (match Jit.unify_sync v0 x433 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "plus_tree" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "plus_tree" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x434 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "meaning" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm); ((pl_callable "boyer_difference" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| v1; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p18_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p18_c2_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus_tree" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm); ((pl_callable "boyer_difference" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| v1; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p18_c2_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c2_body v1 v0 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:exp/3

   %% clause 0:  exp(V0,plus(V2,V1),times(exp(V0,V2),exp(V0,V1))):-!.
   %% clause 1:  exp(V0,times(V2,V1),exp(exp(V0,V2),V1)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  exp(V0,plus(V2,V1),times(exp(V0,V2),exp(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: plus(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("plus", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: times(exp(V0,V2),exp(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("times", x56, x59) ->
        (let st = match pl_deref x56 with
          | `Compound2 ("exp", x57, x58) ->
              (match Jit.unify_sync v0 x57 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x58 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x59 with
          | `Compound2 ("exp", x60, x61) ->
              (match Jit.unify_sync v0 x60 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x61 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); ((pl_callable "exp" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p2_c0_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "times" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); ((pl_callable "exp" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 v2 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  exp(V0,times(V2,V1),exp(exp(V0,V2),V1)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: times(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("times", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: exp(exp(V0,V2),V1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("exp", x62, x65) ->
        (let st = match pl_deref x62 with
          | `Compound2 ("exp", x63, x64) ->
              (match Jit.unify_sync v0 x63 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x64 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x65 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "exp" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p2_c1_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "times" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "exp" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p2_c1_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v0 v2 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:boyer_difference/3

   %% clause 0:  boyer_difference(V0,V0,zero):-!.
   %% clause 1:  boyer_difference(plus(V1,V0),V1,fix(V0)):-!.
   %% clause 2:  boyer_difference(plus(V1,V0),V0,fix(V1)):-!.
   %% clause 3:  boyer_difference(plus(V1,V0),plus(V1,V2),boyer_difference(V0,V2)):-!.
   %% clause 4:  boyer_difference(plus(V2,plus(V1,V0)),V1,plus(V2,V0)):-!.
   %% clause 5:  boyer_difference(add1(plus(V1,V0)),V0,add1(V1)):-!.
   %% clause 6:  boyer_difference(add1(add1(V0)),2,fix(V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p20 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c6 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("add1", 1) -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c6 a0 a1 a2 ctx cc alt) alt)) alt) | ("plus", 2) -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p20_c0 a0 a1 a2 ctx cc alt)
  | _ -> p20_c0 a0 a1 a2 ctx cc alt

(* clause 0:  boyer_difference(V0,V0,zero):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p20_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: zero *)
  match Jit.match_atomic a2 k762 with
  | Fail -> plFail alt | Slow -> p20_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k763 (fun alt -> flush_wakeups (fun alt -> p20_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  boyer_difference(plus(V1,V0),V1,fix(V0)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> p20_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: fix(V0) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x764) ->
        (match Jit.unify_sync v0 x764 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p20_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c1_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  boyer_difference(plus(V1,V0),V0,fix(V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p20_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: fix(V1) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x765) ->
        (match Jit.unify_sync v1 x765 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p20_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c2_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c2_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  boyer_difference(plus(V1,V0),plus(V1,V2),boyer_difference(V0,V2)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: plus(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("plus", x766, v2) ->
        (match Jit.unify_sync v1 x766 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: boyer_difference(V0,V2) *)
  let st = match pl_deref a2 with
    | `Compound2 ("boyer_difference", x767, x768) ->
        (match Jit.unify_sync v0 x767 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 x768 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| v0; v2 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "boyer_difference" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p20_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c3_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "boyer_difference" [| v0; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c3_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c3_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 4:  boyer_difference(plus(V2,plus(V1,V0)),V1,plus(V2,V0)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V2,plus(V1,V0)) *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v2, x769) ->
        (let st, v1, v0 = match pl_deref x769 with
          | `Compound2 ("plus", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v1, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v2; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v2, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> p20_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: plus(V2,V0) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x770, x771) ->
        (match Jit.unify_sync v2 x770 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x771 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v2; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p20_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c4_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v2; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v2; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c4_body v2 v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c4_body v2 v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  boyer_difference(add1(plus(V1,V0)),V0,add1(V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: add1(plus(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("add1", x772) ->
        (let st, v1, v0 = match pl_deref x772 with
          | `Compound2 ("plus", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p20_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: add1(V1) *)
  let st = match pl_deref a2 with
    | `Compound1 ("add1", x773) ->
        (match Jit.unify_sync v1 x773 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "add1" [| v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "add1" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p20_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c5_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "add1" [| ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "add1" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c5_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c5_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  boyer_difference(add1(add1(V0)),2,fix(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c6_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: add1(add1(V0)) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("add1", x774) ->
        (let st, v0 = match pl_deref x774 with
          | `Compound1 ("add1", v0) ->
              (Ok, v0)
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: 2 *)
  match Jit.match_atomic a1 k775 with
  | Fail -> plFail alt | Slow -> p20_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: fix(V0) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x776) ->
        (match Jit.unify_sync v0 x776 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p20_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c6_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "add1" [| ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 k777 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c6_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c6_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:times/3

   %% clause 0:  times(V0,plus(V2,V1),plus(times(V0,V2),times(V0,V1))):-!.
   %% clause 1:  times(times(V1,V0),V2,times(V1,times(V0,V2))):-!.
   %% clause 2:  times(V0,boyer_difference(V2,V1),boyer_difference(times(V2,V0),times(V1,V0))):-!.
   %% clause 3:  times(V0,add1(V1),if(numberp(V1),plus(V0,times(V0,V1)),fix(V0))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p22 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("times", 2) -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | _ -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt))
  | _ -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  times(V0,plus(V2,V1),plus(times(V0,V2),times(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: plus(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("plus", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: plus(times(V0,V2),times(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x796, x799) ->
        (let st = match pl_deref x796 with
          | `Compound2 ("times", x797, x798) ->
              (match Jit.unify_sync v0 x797 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x798 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x799 with
          | `Compound2 ("times", x800, x801) ->
              (match Jit.unify_sync v0 x800 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x801 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "times" [| v0; v2 |]) :> plTerm); ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p22_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p22_c0_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "plus" [| ((pl_callable "times" [| v0; v2 |]) :> plTerm); ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p22_c0_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c0_body v0 v2 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  times(times(V1,V0),V2,times(V1,times(V0,V2))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: times(V1,times(V0,V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("times", x802, x803) ->
        (match Jit.unify_sync v1 x802 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x803 with
          | `Compound2 ("times", x804, x805) ->
              (match Jit.unify_sync v0 x804 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x805 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v1; ((pl_callable "times" [| v0; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p22_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p22_c1_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "times" [| v1; ((pl_callable "times" [| v0; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p22_c1_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c1_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  times(V0,boyer_difference(V2,V1),boyer_difference(times(V2,V0),times(V1,V0))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: boyer_difference(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("boyer_difference", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: boyer_difference(times(V2,V0),times(V1,V0)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("boyer_difference", x806, x809) ->
        (let st = match pl_deref x806 with
          | `Compound2 ("times", x807, x808) ->
              (match Jit.unify_sync v2 x807 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x808 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v2; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x809 with
          | `Compound2 ("times", x810, x811) ->
              (match Jit.unify_sync v1 x810 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x811 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| ((pl_callable "times" [| v2; v0 |]) :> plTerm); ((pl_callable "times" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "boyer_difference" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p22_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p22_c2_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "boyer_difference" [| ((pl_callable "times" [| v2; v0 |]) :> plTerm); ((pl_callable "times" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p22_c2_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c2_body v0 v2 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  times(V0,add1(V1),if(numberp(V1),plus(V0,times(V0,V1)),fix(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: add1(V1) *)
  let st, v1 = match pl_deref a1 with
    | `Compound1 ("add1", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: if(numberp(V1),plus(V0,times(V0,V1)),fix(V0)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x812 = xs.(0) in let x814 = xs.(1) in let x819 = xs.(2) in
        let st = match pl_deref x812 with
          | `Compound1 ("numberp", x813) ->
              (match Jit.unify_sync v1 x813 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x814 with
          | `Compound2 ("plus", x815, x816) ->
              (match Jit.unify_sync v0 x815 with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x816 with
                | `Compound2 ("times", x817, x818) ->
                    (match Jit.unify_sync v0 x817 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v1 x818 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "times" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v0; ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "plus" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x819 with
          | `Compound1 ("fix", x820) ->
              (match Jit.unify_sync v0 x820 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "plus" [| v0; ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p22_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p22_c3_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "add1" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "plus" [| v0; ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p22_c3_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c3_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:reverse_loop/3

   %% clause 0:  reverse_loop(V0,V1,append(reverse(V0),V1)):-!.
   %% clause 1:  reverse_loop(V0,[],reverse(V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p24 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p24_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  reverse_loop(V0,V1,append(reverse(V0),V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: append(reverse(V0),V1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("append", x823, x825) ->
        (let st = match pl_deref x823 with
          | `Compound1 ("reverse", x824) ->
              (match Jit.unify_sync v0 x824 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "reverse" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x825 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "reverse" [| v0 |]) :> plTerm); v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p24_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "append" [| ((pl_callable "reverse" [| v0 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p24_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  reverse_loop(V0,[],reverse(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p24_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: reverse(V0) *)
  let st = match pl_deref a2 with
    | `Compound1 ("reverse", x826) ->
        (match Jit.unify_sync v0 x826 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "reverse" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p24_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p24_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 Jit.nil (fun alt -> Jit.unify a2 ((pl_callable "reverse" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p24_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c1_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:plus/3

   %% clause 0:  plus(plus(V1,V0),V2,plus(V1,plus(V0,V2))):-!.
   %% clause 1:  plus(remainder(V1,V0),times(V0,quotient(V1,V0)),fix(V1)):-!.
   %% clause 2:  plus(V0,add1(V1),if(numberp(V1),add1(plus(V0,V1)),add1(V0))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("plus", 2) -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 a2 ctx cc alt) alt) | ("remainder", 2) -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 a2 ctx cc alt) alt) | _ -> p3_c2 a0 a1 a2 ctx cc alt)
  | _ -> p3_c2 a0 a1 a2 ctx cc alt

(* clause 0:  plus(plus(V1,V0),V2,plus(V1,plus(V0,V2))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: plus(V1,plus(V0,V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x66, x67) ->
        (match Jit.unify_sync v1 x66 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x67 with
          | `Compound2 ("plus", x68, x69) ->
              (match Jit.unify_sync v0 x68 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x69 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "plus" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v0; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p3_c0_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v0; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p3_c0_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  plus(remainder(V1,V0),times(V0,quotient(V1,V0)),fix(V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: remainder(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("remainder", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "remainder" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "remainder" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: times(V0,quotient(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("times", x70, x71) ->
        (match Jit.unify_sync v0 x70 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x71 with
          | `Compound2 ("quotient", x72, x73) ->
              (match Jit.unify_sync v1 x72 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x73 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "quotient" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quotient" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; ((pl_callable "quotient" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: fix(V1) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x74) ->
        (match Jit.unify_sync v1 x74 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p3_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "times" [| v0; ((pl_callable "quotient" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p3_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  plus(V0,add1(V1),if(numberp(V1),add1(plus(V0,V1)),add1(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: add1(V1) *)
  let st, v1 = match pl_deref a1 with
    | `Compound1 ("add1", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: if(numberp(V1),add1(plus(V0,V1)),add1(V0)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x75 = xs.(0) in let x77 = xs.(1) in let x81 = xs.(2) in
        let st = match pl_deref x75 with
          | `Compound1 ("numberp", x76) ->
              (match Jit.unify_sync v1 x76 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x77 with
          | `Compound1 ("add1", x78) ->
              (let st = match pl_deref x78 with
                | `Compound2 ("plus", x79, x80) ->
                    (match Jit.unify_sync v0 x79 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v1 x80 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v0; v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "plus" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "add1" [| ((pl_callable "plus" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "add1" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x81 with
          | `Compound1 ("add1", x82) ->
              (match Jit.unify_sync v0 x82 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "add1" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "add1" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "add1" [| ((pl_callable "plus" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p3_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p3_c2_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "add1" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "add1" [| ((pl_callable "plus" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p3_c2_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c2_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:myboyer_member/3

   %% clause 0:  myboyer_member(V0,append(V2,V1),or(boyer_member(V0,V2),boyer_member(V0,V1))):-!.
   %% clause 1:  myboyer_member(V0,reverse(V1),boyer_member(V0,V1)):-!.
   %% clause 2:  myboyer_member(V0,intersect(V2,V1),and(boyer_member(V0,V2),boyer_member(V0,V1))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  myboyer_member(V0,append(V2,V1),or(boyer_member(V0,V2),boyer_member(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: append(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("append", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: or(boyer_member(V0,V2),boyer_member(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("or", x83, x86) ->
        (let st = match pl_deref x83 with
          | `Compound2 ("boyer_member", x84, x85) ->
              (match Jit.unify_sync v0 x84 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x85 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x86 with
          | `Compound2 ("boyer_member", x87, x88) ->
              (match Jit.unify_sync v0 x87 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x88 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p5_c0_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "append" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "or" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 v2 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  myboyer_member(V0,reverse(V1),boyer_member(V0,V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: reverse(V1) *)
  let st, v1 = match pl_deref a1 with
    | `Compound1 ("reverse", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "reverse" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "reverse" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: boyer_member(V0,V1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("boyer_member", x89, x90) ->
        (match Jit.unify_sync v0 x89 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x90 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "boyer_member" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p5_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "reverse" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p5_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  myboyer_member(V0,intersect(V2,V1),and(boyer_member(V0,V2),boyer_member(V0,V1))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: intersect(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("intersect", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "intersect" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "intersect" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(boyer_member(V0,V2),boyer_member(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x91, x94) ->
        (let st = match pl_deref x91 with
          | `Compound2 ("boyer_member", x92, x93) ->
              (match Jit.unify_sync v0 x92 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x93 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x94 with
          | `Compound2 ("boyer_member", x95, x96) ->
              (match Jit.unify_sync v0 x95 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x96 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p5_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p5_c2_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "intersect" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p5_c2_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c2_body v0 v2 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:quotient/3

   %% clause 0:  quotient(plus(V1,plus(V1,V0)),2,plus(V1,quotient(V0,2))).
   %% clause 1:  quotient(times(V1,V0),V1,if(zerop(V1),zero,fix(V0))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("plus", 2) -> p6_c0 a0 a1 a2 ctx cc alt | ("times", 2) -> p6_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  quotient(plus(V1,plus(V1,V0)),2,plus(V1,quotient(V0,2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,plus(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, x97) ->
        (let st, v0 = match pl_deref x97 with
          | `Compound2 ("plus", x98, v0) ->
              (match Jit.unify_sync v1 x98 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm), v0)
          | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: 2 *)
  match Jit.match_atomic a1 k99 with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: plus(V1,quotient(V0,2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x100, x101) ->
        (match Jit.unify_sync v1 x100 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x101 with
          | `Compound2 ("quotient", x102, x103) ->
              (match Jit.unify_sync v0 x102 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x103 k104 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "quotient" [| v0; k105 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quotient" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; ((pl_callable "quotient" [| v0; k106 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p6_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 k107 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v1; ((pl_callable "quotient" [| v0; k108 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p6_c0_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  quotient(times(V1,V0),V1,if(zerop(V1),zero,fix(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: if(zerop(V1),zero,fix(V0)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x109 = xs.(0) in let x111 = xs.(1) in let x113 = xs.(2) in
        let st = match pl_deref x109 with
          | `Compound1 ("zerop", x110) ->
              (match Jit.unify_sync v1 x110 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x111 k112 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x113 with
          | `Compound1 ("fix", x114) ->
              (match Jit.unify_sync v0 x114 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); k115; ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p6_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); k116; ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p6_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v1 v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:power_eval/3

   %% clause 0:  power_eval(big_plus1(V0,V1,V2),V2,plus(power_eval(V0,V2),V1)):-!.
   %% clause 1:  power_eval(power_rep(V1,V0),V0,fix(V1)):-!.
   %% clause 2:  power_eval(big_plus(V0,V1,V2,V3),V3,plus(V2,plus(power_eval(V0,V3),power_eval(V1,V3)))):-!.
   %% clause 3:  power_eval(big_plus(power_rep(V1,V0),power_rep(V2,V0),zero,V0),V0,plus(V1,V2)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p8_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("big_plus", 4) -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 a2 ctx cc alt) alt) | ("big_plus1", 3) -> p8_c0 a0 a1 a2 ctx cc alt | ("power_rep", 2) -> p8_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  power_eval(big_plus1(V0,V1,V2),V2,plus(power_eval(V0,V2),V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: big_plus1(V0,V1,V2) *)
  let st, v0, v1, v2 = match pl_deref a0 with
    | `CompoundN ("big_plus1", xs) when Array.length xs = 3 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in
        (Ok, v0, v1, v2)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "big_plus1" [| v0; v1; v2 |]) :> plTerm); (Ok, v0, v1, v2)
    | t -> (Jit.compound_mismatch t "big_plus1" 3, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  match Jit.unify_sync v2 a1 with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: plus(power_eval(V0,V2),V1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x119, x122) ->
        (let st = match pl_deref x119 with
          | `Compound2 ("power_eval", x120, x121) ->
              (match Jit.unify_sync v0 x120 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x121 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "power_eval" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "power_eval" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x122 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p8_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "big_plus1" [| v0; v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  power_eval(power_rep(V1,V0),V0,fix(V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: power_rep(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("power_rep", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "power_rep" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: fix(V1) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x123) ->
        (match Jit.unify_sync v1 x123 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p8_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c1_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  power_eval(big_plus(V0,V1,V2,V3),V3,plus(V2,plus(power_eval(V0,V3),power_eval(V1,V3)))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: big_plus(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("big_plus", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "big_plus" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "big_plus" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V3 *)
  match Jit.unify_sync v3 a1 with
  | Fail -> plFail alt | Slow -> p8_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: plus(V2,plus(power_eval(V0,V3),power_eval(V1,V3))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x124, x125) ->
        (match Jit.unify_sync v2 x124 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x125 with
          | `Compound2 ("plus", x126, x129) ->
              (let st = match pl_deref x126 with
                | `Compound2 ("power_eval", x127, x128) ->
                    (match Jit.unify_sync v0 x127 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v3 x128 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "power_eval" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x129 with
                | `Compound2 ("power_eval", x130, x131) ->
                    (match Jit.unify_sync v1 x130 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v3 x131 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "power_eval" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm); ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "plus" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v2; ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm); ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p8_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p8_c2_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "big_plus" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 v3 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v2; ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm); ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c2_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c2_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  power_eval(big_plus(power_rep(V1,V0),power_rep(V2,V0),zero,V0),V0,plus(V1,V2)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: big_plus(power_rep(V1,V0),power_rep(V2,V0),zero,V0) *)
  let st, v1, v0, v2 = match pl_deref a0 with
    | `CompoundN ("big_plus", xs) when Array.length xs = 4 ->
        (let x132 = xs.(0) in let x133 = xs.(1) in let x135 = xs.(2) in let x137 = xs.(3) in
        let st, v1, v0 = match pl_deref x132 with
          | `Compound2 ("power_rep", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "power_rep" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v2 = match pl_deref x133 with
          | `Compound2 ("power_rep", v2, x134) ->
              (match Jit.unify_sync v0 x134 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v2))
          | `V _ as v ->
              let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "power_rep" [| v2; v0 |]) :> plTerm), v2)
          | t -> (Jit.compound_mismatch t "power_rep" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        match Jit.match_atomic x135 k136 with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        match Jit.unify_sync v0 x137 with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0, v2))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "big_plus" [| ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); ((pl_callable "power_rep" [| v2; v0 |]) :> plTerm); k138; v0 |]) :> plTerm); (Ok, v1, v0, v2)
    | t -> (Jit.compound_mismatch t "big_plus" 4, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p8_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: plus(V1,V2) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x139, x140) ->
        (match Jit.unify_sync v1 x139 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 x140 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v2 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p8_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p8_c3_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "big_plus" [| ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); ((pl_callable "power_rep" [| v2; v0 |]) :> plTerm); k141; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c3_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c3_body v1 v0 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:equal/2

   %% clause 0:  equal(and(V0,V1),if(V0,if(V1,t,f),f)).
   %% clause 1:  equal(append(append(V2,V1),V0),append(V2,append(V1,V0))).
   %% clause 2:  equal(assignment(V1,append(V0,V2)),if(assignedp(V1,V0),assignment(V1,V0),assignment(V1,V2))).
   %% clause 3:  equal(assume_false(V1,V0),cons(cons(V1,f),V0)).
   %% clause 4:  equal(assume_true(V1,V0),cons(cons(V1,t),V0)).
   %% clause 5:  equal(boolean(V0),or(equal(V0,t),equal(V0,f))).
   %% clause 6:  equal(car(gopher(V0)),if(listp(V0),car(flatten(V0)),zero)).
   %% clause 7:  equal(compile(V0),reverse(codegen(optimize(V0),[]))).
   %% clause 8:  equal(count_list(V1,sort_lp(V2,V0)),plus(count_list(V1,V2),count_list(V1,V0))).
   %% clause 9:  equal(countps_(V0,V1),countps_loop(V0,V1,zero)).
   %% clause 10:  equal(boyer_difference(V2,V1),V0):-boyer_difference(V2,V1,V0).
   %% clause 11:  equal(divides(V0,V1),zerop(remainder(V1,V0))).
   %% clause 12:  equal(dsort(V0),sort2(V0)).
   %% clause 13:  equal(eqp(V1,V0),equal(fix(V1),fix(V0))).
   %% clause 14:  equal(equal(V2,V1),V0):-eq(V2,V1,V0).
   %% clause 15:  equal(even1(V0),if(zerop(V0),t,odd(decr(V0)))).
   %% clause 16:  equal(exec(append(V1,V0),V2,V3),exec(V0,exec(V1,V2,V3),V3)).
   %% clause 17:  equal(exp(V2,V1),V0):-exp(V2,V1,V0).
   %% clause 18:  equal(fact_(V0),fact_loop(V0,1)).
   %% clause 19:  equal(falsify(V0),falsify1(normalize(V0),[])).
   %% clause 20:  equal(fix(V0),if(numberp(V0),V0,zero)).
   %% clause 21:  equal(flatten(cdr(gopher(V0))),if(listp(V0),cdr(flatten(V0)),cons(zero,[]))).
   %% clause 22:  equal(gcd(V2,V1),V0):-gcd(V2,V1,V0).
   %% clause 23:  equal(get(V1,set(V0,V2,V3)),if(eqp(V1,V0),V2,get(V1,V3))).
   %% clause 24:  equal(greatereqp(V1,V0),not(lessp(V1,V0))).
   %% clause 25:  equal(greatereqpr(V1,V0),not(lessp(V1,V0))).
   %% clause 26:  equal(greaterp(V0,V1),lessp(V1,V0)).
   %% clause 27:  equal(if(if(V0,V1,V4),V2,V3),if(V0,if(V1,V2,V3),if(V4,V2,V3))).
   %% clause 28:  equal(iff(V0,V1),and(implies(V0,V1),implies(V1,V0))).
   %% clause 29:  equal(implies(V0,V1),if(V0,if(V1,t,f),t)).
   %% clause 30:  equal(last(append(V1,V0)),if(listp(V0),last(V0),if(listp(V1),cons(car(last(V1))),V0))).
   %% clause 31:  equal(length(V1),V0):-mylength(V1,V0).
   %% clause 32:  equal(lesseqp(V0,V1),not(lessp(V1,V0))).
   %% clause 33:  equal(lessp(V2,V1),V0):-lessp(V2,V1,V0).
   %% clause 34:  equal(listp(gopher(V0)),listp(V0)).
   %% clause 35:  equal(mc_flatten(V1,V0),append(flatten(V1),V0)).
   %% clause 36:  equal(meaning(V2,V1),V0):-meaning(V2,V1,V0).
   %% clause 37:  equal(boyer_member(V2,V1),V0):-myboyer_member(V2,V1,V0).
   %% clause 38:  equal(not(V0),if(V0,f,t)).
   %% clause 39:  equal(nth(V2,V1),V0):-nth(V2,V1,V0).
   %% clause 40:  equal(numberp(greatest_factor(V0,V1)),not(and(or(zerop(V1),equal(V1,1)),not(numberp(V0))))).
   %% clause 41:  equal(or(V0,V1),if(V0,t,if(V1,t,f),f)).
   %% clause 42:  equal(plus(V2,V1),V0):-plus(V2,V1,V0).
   %% clause 43:  equal(power_eval(V2,V1),V0):-power_eval(V2,V1,V0).
   %% clause 44:  equal(prime(V0),and(not(zerop(V0)),and(not(equal(V0,add1(zero))),prime1(V0,decr(V0))))).
   %% clause 45:  equal(prime_list(append(V1,V0)),and(prime_list(V1),prime_list(V0))).
   %% clause 46:  equal(quotient(V2,V1),V0):-quotient(V2,V1,V0).
   %% clause 47:  equal(remainder(V2,V1),V0):-remainder(V2,V1,V0).
   %% clause 48:  equal(reverse_(V0),reverse_loop(V0,[])).
   %% clause 49:  equal(reverse(append(V0,V1)),append(reverse(V1),reverse(V0))).
   %% clause 50:  equal(reverse_loop(V2,V1),V0):-reverse_loop(V2,V1,V0).
   %% clause 51:  equal(samefringe(V1,V0),equal(flatten(V1),flatten(V0))).
   %% clause 52:  equal(sigma(zero,V0),quotient(times(V0,add1(V0)),2)).
   %% clause 53:  equal(sort2(delete(V1,V0)),delete(V1,sort2(V0))).
   %% clause 54:  equal(tautology_checker(V0),tautologyp(normalize(V0),[])).
   %% clause 55:  equal(times(V2,V1),V0):-times(V2,V1,V0).
   %% clause 56:  equal(times_list(append(V1,V0)),times(times_list(V1),times_list(V0))).
   %% clause 57:  equal(value(normalize(V1),V0),value(V1,V0)).
   %% clause 58:  equal(zerop(V0),or(equal(V0,zero),not(numberp(V0)))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p19 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p19_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c8 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c9 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c10 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c11 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c12 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c13 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c14 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c15 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c16 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c17 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c18 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c19 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c20 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c21 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c22 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c23 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c24 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c25 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c26 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c27 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c28 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c29 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c30 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c31 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c32 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c33 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c34 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c35 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c36 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c37 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c38 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c39 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c40 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c41 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c42 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c43 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c44 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c45 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c46 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c47 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c48 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c49 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c50 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c51 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c52 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c53 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c54 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c55 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c56 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c57 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c58 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("and", 2) -> p19_c0 a0 a1 ctx cc alt | ("append", 2) -> p19_c1 a0 a1 ctx cc alt | ("assignment", 2) -> p19_c2 a0 a1 ctx cc alt | ("assume_false", 2) -> p19_c3 a0 a1 ctx cc alt | ("assume_true", 2) -> p19_c4 a0 a1 ctx cc alt | ("boolean", 1) -> p19_c5 a0 a1 ctx cc alt | ("boyer_difference", 2) -> p19_c10 a0 a1 ctx cc alt | ("boyer_member", 2) -> p19_c37 a0 a1 ctx cc alt | ("car", 1) -> p19_c6 a0 a1 ctx cc alt | ("compile", 1) -> p19_c7 a0 a1 ctx cc alt | ("count_list", 2) -> p19_c8 a0 a1 ctx cc alt | ("countps_", 2) -> p19_c9 a0 a1 ctx cc alt | ("divides", 2) -> p19_c11 a0 a1 ctx cc alt | ("dsort", 1) -> p19_c12 a0 a1 ctx cc alt | ("eqp", 2) -> p19_c13 a0 a1 ctx cc alt | ("equal", 2) -> p19_c14 a0 a1 ctx cc alt | ("even1", 1) -> p19_c15 a0 a1 ctx cc alt | ("exec", 3) -> p19_c16 a0 a1 ctx cc alt | ("exp", 2) -> p19_c17 a0 a1 ctx cc alt | ("fact_", 1) -> p19_c18 a0 a1 ctx cc alt | ("falsify", 1) -> p19_c19 a0 a1 ctx cc alt | ("fix", 1) -> p19_c20 a0 a1 ctx cc alt | ("flatten", 1) -> p19_c21 a0 a1 ctx cc alt | ("gcd", 2) -> p19_c22 a0 a1 ctx cc alt | ("get", 2) -> p19_c23 a0 a1 ctx cc alt | ("greatereqp", 2) -> p19_c24 a0 a1 ctx cc alt | ("greatereqpr", 2) -> p19_c25 a0 a1 ctx cc alt | ("greaterp", 2) -> p19_c26 a0 a1 ctx cc alt | ("if", 3) -> p19_c27 a0 a1 ctx cc alt | ("iff", 2) -> p19_c28 a0 a1 ctx cc alt | ("implies", 2) -> p19_c29 a0 a1 ctx cc alt | ("last", 1) -> p19_c30 a0 a1 ctx cc alt | ("length", 1) -> p19_c31 a0 a1 ctx cc alt | ("lesseqp", 2) -> p19_c32 a0 a1 ctx cc alt | ("lessp", 2) -> p19_c33 a0 a1 ctx cc alt | ("listp", 1) -> p19_c34 a0 a1 ctx cc alt | ("mc_flatten", 2) -> p19_c35 a0 a1 ctx cc alt | ("meaning", 2) -> p19_c36 a0 a1 ctx cc alt | ("not", 1) -> p19_c38 a0 a1 ctx cc alt | ("nth", 2) -> p19_c39 a0 a1 ctx cc alt | ("numberp", 1) -> p19_c40 a0 a1 ctx cc alt | ("or", 2) -> p19_c41 a0 a1 ctx cc alt | ("plus", 2) -> p19_c42 a0 a1 ctx cc alt | ("power_eval", 2) -> p19_c43 a0 a1 ctx cc alt | ("prime", 1) -> p19_c44 a0 a1 ctx cc alt | ("prime_list", 1) -> p19_c45 a0 a1 ctx cc alt | ("quotient", 2) -> p19_c46 a0 a1 ctx cc alt | ("remainder", 2) -> p19_c47 a0 a1 ctx cc alt | ("reverse", 1) -> p19_c49 a0 a1 ctx cc alt | ("reverse_", 1) -> p19_c48 a0 a1 ctx cc alt | ("reverse_loop", 2) -> p19_c50 a0 a1 ctx cc alt | ("samefringe", 2) -> p19_c51 a0 a1 ctx cc alt | ("sigma", 2) -> p19_c52 a0 a1 ctx cc alt | ("sort2", 1) -> p19_c53 a0 a1 ctx cc alt | ("tautology_checker", 1) -> p19_c54 a0 a1 ctx cc alt | ("times", 2) -> p19_c55 a0 a1 ctx cc alt | ("times_list", 1) -> p19_c56 a0 a1 ctx cc alt | ("value", 2) -> p19_c57 a0 a1 ctx cc alt | ("zerop", 1) -> p19_c58 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  equal(and(V0,V1),if(V0,if(V1,t,f),f)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: and(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("and", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "and" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "and" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(V0,if(V1,t,f),f) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x435 = xs.(0) in let x436 = xs.(1) in let x444 = xs.(2) in
        match Jit.unify_sync v0 x435 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x436 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x437 = xs.(0) in let x438 = xs.(1) in let x440 = xs.(2) in
              match Jit.unify_sync v1 x437 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x438 k439 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x440 k441 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v1; k442; k443 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x444 k445 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; k446; k447 |]) :> plTerm); k448 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c0_slow a0 a1 ctx cc alt | Ok ->
  p19_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "and" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; k449; k450 |]) :> plTerm); k451 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c0_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  equal(append(append(V2,V1),V0),append(V2,append(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: append(append(V2,V1),V0) *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | `Compound2 ("append", x452, v0) ->
        (let st, v2, v1 = match pl_deref x452 with
          | `Compound2 ("append", v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v1, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| ((pl_callable "append" [| v2; v1 |]) :> plTerm); v0 |]) :> plTerm); (Ok, v2, v1, v0)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: append(V2,append(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("append", x453, x454) ->
        (match Jit.unify_sync v2 x453 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x454 with
          | `Compound2 ("append", x455, x456) ->
              (match Jit.unify_sync v1 x455 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x456 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "append" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| v2; ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c1_slow a0 a1 ctx cc alt | Ok ->
  p19_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "append" [| ((pl_callable "append" [| v2; v1 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "append" [| v2; ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  equal(assignment(V1,append(V0,V2)),if(assignedp(V1,V0),assignment(V1,V0),assignment(V1,V2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: assignment(V1,append(V0,V2)) *)
  let st, v1, v0, v2 = match pl_deref a0 with
    | `Compound2 ("assignment", v1, x457) ->
        (let st, v0, v2 = match pl_deref x457 with
          | `Compound2 ("append", v0, v2) ->
              (Ok, v0, v2)
          | `V _ as v ->
              let v0 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v0; v2 |]) :> plTerm); (Ok, v0, v2)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0, v2))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "assignment" [| v1; ((pl_callable "append" [| v0; v2 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0, v2)
    | t -> (Jit.compound_mismatch t "assignment" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(assignedp(V1,V0),assignment(V1,V0),assignment(V1,V2)) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x458 = xs.(0) in let x461 = xs.(1) in let x464 = xs.(2) in
        let st = match pl_deref x458 with
          | `Compound2 ("assignedp", x459, x460) ->
              (match Jit.unify_sync v1 x459 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x460 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "assignedp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "assignedp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x461 with
          | `Compound2 ("assignment", x462, x463) ->
              (match Jit.unify_sync v1 x462 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x463 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "assignment" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "assignment" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x464 with
          | `Compound2 ("assignment", x465, x466) ->
              (match Jit.unify_sync v1 x465 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x466 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "assignment" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "assignment" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "assignedp" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c2_slow a0 a1 ctx cc alt | Ok ->
  p19_c2_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "assignment" [| v1; ((pl_callable "append" [| v0; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "assignedp" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c2_body v1 v0 v2 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c2_body v1 v0 v2 (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  equal(assume_false(V1,V0),cons(cons(V1,f),V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: assume_false(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("assume_false", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "assume_false" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "assume_false" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: cons(cons(V1,f),V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("cons", x467, x472) ->
        (let st = match pl_deref x467 with
          | `Compound2 ("cons", x468, x469) ->
              (match Jit.unify_sync v1 x468 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x469 k470 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| v1; k471 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cons" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x472 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| ((pl_callable "cons" [| v1; k473 |]) :> plTerm); v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cons" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c3_slow a0 a1 ctx cc alt | Ok ->
  p19_c3_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "assume_false" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "cons" [| ((pl_callable "cons" [| v1; k474 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c3_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c3_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  equal(assume_true(V1,V0),cons(cons(V1,t),V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: assume_true(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("assume_true", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "assume_true" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "assume_true" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: cons(cons(V1,t),V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("cons", x475, x480) ->
        (let st = match pl_deref x475 with
          | `Compound2 ("cons", x476, x477) ->
              (match Jit.unify_sync v1 x476 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x477 k478 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| v1; k479 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cons" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x480 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| ((pl_callable "cons" [| v1; k481 |]) :> plTerm); v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cons" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c4_slow a0 a1 ctx cc alt | Ok ->
  p19_c4_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "assume_true" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "cons" [| ((pl_callable "cons" [| v1; k482 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c4_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c4_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  equal(boolean(V0),or(equal(V0,t),equal(V0,f))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: boolean(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("boolean", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "boolean" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "boolean" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c5_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: or(equal(V0,t),equal(V0,f)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("or", x483, x488) ->
        (let st = match pl_deref x483 with
          | `Compound2 ("equal", x484, x485) ->
              (match Jit.unify_sync v0 x484 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x485 k486 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k487 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x488 with
          | `Compound2 ("equal", x489, x490) ->
              (match Jit.unify_sync v0 x489 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x490 k491 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k492 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| v0; k493 |]) :> plTerm); ((pl_callable "equal" [| v0; k494 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c5_slow a0 a1 ctx cc alt | Ok ->
  p19_c5_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "boolean" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "or" [| ((pl_callable "equal" [| v0; k495 |]) :> plTerm); ((pl_callable "equal" [| v0; k496 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c5_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c5_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  equal(car(gopher(V0)),if(listp(V0),car(flatten(V0)),zero)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c6_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: car(gopher(V0)) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("car", x497) ->
        (let st, v0 = match pl_deref x497 with
          | `Compound1 ("gopher", v0) ->
              (Ok, v0)
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "gopher" [| v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "gopher" 1, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "car" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "car" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c6_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(listp(V0),car(flatten(V0)),zero) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x498 = xs.(0) in let x500 = xs.(1) in let x503 = xs.(2) in
        let st = match pl_deref x498 with
          | `Compound1 ("listp", x499) ->
              (match Jit.unify_sync v0 x499 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "listp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x500 with
          | `Compound1 ("car", x501) ->
              (let st = match pl_deref x501 with
                | `Compound1 ("flatten", x502) ->
                    (match Jit.unify_sync v0 x502 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "flatten" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "car" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "car" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x503 k504 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "car" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); k505 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c6_slow a0 a1 ctx cc alt | Ok ->
  p19_c6_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c6_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "car" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "car" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); k506 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c6_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c6_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  equal(compile(V0),reverse(codegen(optimize(V0),[]))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c7_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: compile(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("compile", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "compile" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "compile" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c7_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: reverse(codegen(optimize(V0),[])) *)
  let st = match pl_deref a1 with
    | `Compound1 ("reverse", x507) ->
        (let st = match pl_deref x507 with
          | `Compound2 ("codegen", x508, x510) ->
              (let st = match pl_deref x508 with
                | `Compound1 ("optimize", x509) ->
                    (match Jit.unify_sync v0 x509 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "optimize" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "optimize" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x510 Jit.nil with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "codegen" [| ((pl_callable "optimize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "codegen" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| ((pl_callable "codegen" [| ((pl_callable "optimize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "reverse" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c7_slow a0 a1 ctx cc alt | Ok ->
  p19_c7_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c7_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "compile" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "reverse" [| ((pl_callable "codegen" [| ((pl_callable "optimize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c7_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c7_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  equal(count_list(V1,sort_lp(V2,V0)),plus(count_list(V1,V2),count_list(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c8_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: count_list(V1,sort_lp(V2,V0)) *)
  let st, v1, v2, v0 = match pl_deref a0 with
    | `Compound2 ("count_list", v1, x511) ->
        (let st, v2, v0 = match pl_deref x511 with
          | `Compound2 ("sort_lp", v2, v0) ->
              (Ok, v2, v0)
          | `V _ as v ->
              let v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "sort_lp" [| v2; v0 |]) :> plTerm); (Ok, v2, v0)
          | t -> (Jit.compound_mismatch t "sort_lp" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v2, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "count_list" [| v1; ((pl_callable "sort_lp" [| v2; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v2, v0)
    | t -> (Jit.compound_mismatch t "count_list" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c8_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: plus(count_list(V1,V2),count_list(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("plus", x512, x515) ->
        (let st = match pl_deref x512 with
          | `Compound2 ("count_list", x513, x514) ->
              (match Jit.unify_sync v1 x513 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x514 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "count_list" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "count_list" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x515 with
          | `Compound2 ("count_list", x516, x517) ->
              (match Jit.unify_sync v1 x516 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x517 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "count_list" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "count_list" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "count_list" [| v1; v2 |]) :> plTerm); ((pl_callable "count_list" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c8_slow a0 a1 ctx cc alt | Ok ->
  p19_c8_body v1 v2 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c8_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "count_list" [| v1; ((pl_callable "sort_lp" [| v2; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| ((pl_callable "count_list" [| v1; v2 |]) :> plTerm); ((pl_callable "count_list" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c8_body v1 v2 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c8_body v1 v2 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 9:  equal(countps_(V0,V1),countps_loop(V0,V1,zero)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c9 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c9_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: countps_(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("countps_", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "countps_" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "countps_" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c9_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: countps_loop(V0,V1,zero) *)
  let st = match pl_deref a1 with
    | `CompoundN ("countps_loop", xs) when Array.length xs = 3 ->
        (let x518 = xs.(0) in let x519 = xs.(1) in let x520 = xs.(2) in
        match Jit.unify_sync v0 x518 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x519 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x520 k521 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "countps_loop" [| v0; v1; k522 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "countps_loop" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c9_slow a0 a1 ctx cc alt | Ok ->
  p19_c9_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c9_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "countps_" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "countps_loop" [| v0; v1; k523 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c9_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c9_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 10:  equal(boyer_difference(V2,V1),V0):-boyer_difference(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c10 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c10_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: boyer_difference(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("boyer_difference", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c10_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c10_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c10_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c10_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c10_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 11:  equal(divides(V0,V1),zerop(remainder(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c11 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c11_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: divides(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("divides", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "divides" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "divides" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c11_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: zerop(remainder(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound1 ("zerop", x524) ->
        (let st = match pl_deref x524 with
          | `Compound2 ("remainder", x525, x526) ->
              (match Jit.unify_sync v1 x525 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x526 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "remainder" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "remainder" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "zerop" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c11_slow a0 a1 ctx cc alt | Ok ->
  p19_c11_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c11_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "divides" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "zerop" [| ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c11_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c11_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 12:  equal(dsort(V0),sort2(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c12 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c12_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: dsort(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("dsort", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "dsort" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "dsort" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c12_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: sort2(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("sort2", x527) ->
        (match Jit.unify_sync v0 x527 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "sort2" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "sort2" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c12_slow a0 a1 ctx cc alt | Ok ->
  p19_c12_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c12_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "dsort" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "sort2" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c12_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c12_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 13:  equal(eqp(V1,V0),equal(fix(V1),fix(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c13 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c13_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: eqp(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("eqp", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "eqp" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "eqp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c13_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: equal(fix(V1),fix(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("equal", x528, x530) ->
        (let st = match pl_deref x528 with
          | `Compound1 ("fix", x529) ->
              (match Jit.unify_sync v1 x529 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x530 with
          | `Compound1 ("fix", x531) ->
              (match Jit.unify_sync v0 x531 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c13_slow a0 a1 ctx cc alt | Ok ->
  p19_c13_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c13_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "eqp" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c13_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c13_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 14:  equal(equal(V2,V1),V0):-eq(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c14 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c14_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: equal(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("equal", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "equal" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "equal" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c14_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c14_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c14_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "equal" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c14_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c14_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 15:  equal(even1(V0),if(zerop(V0),t,odd(decr(V0)))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c15 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c15_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: even1(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("even1", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "even1" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "even1" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c15_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(zerop(V0),t,odd(decr(V0))) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x532 = xs.(0) in let x534 = xs.(1) in let x536 = xs.(2) in
        let st = match pl_deref x532 with
          | `Compound1 ("zerop", x533) ->
              (match Jit.unify_sync v0 x533 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x534 k535 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x536 with
          | `Compound1 ("odd", x537) ->
              (let st = match pl_deref x537 with
                | `Compound1 ("decr", x538) ->
                    (match Jit.unify_sync v0 x538 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "decr" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "decr" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "odd" [| ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "odd" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); k539; ((pl_callable "odd" [| ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c15_slow a0 a1 ctx cc alt | Ok ->
  p19_c15_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c15_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "even1" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); k540; ((pl_callable "odd" [| ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c15_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c15_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 16:  equal(exec(append(V1,V0),V2,V3),exec(V0,exec(V1,V2,V3),V3)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c16 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c16_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: exec(append(V1,V0),V2,V3) *)
  let st, v1, v0, v2, v3 = match pl_deref a0 with
    | `CompoundN ("exec", xs) when Array.length xs = 3 ->
        (let x541 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in
        let st, v1, v0 = match pl_deref x541 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0, v2, v3))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "exec" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm); v2; v3 |]) :> plTerm); (Ok, v1, v0, v2, v3)
    | t -> (Jit.compound_mismatch t "exec" 3, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c16_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: exec(V0,exec(V1,V2,V3),V3) *)
  let st = match pl_deref a1 with
    | `CompoundN ("exec", xs) when Array.length xs = 3 ->
        (let x542 = xs.(0) in let x543 = xs.(1) in let x547 = xs.(2) in
        match Jit.unify_sync v0 x542 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x543 with
          | `CompoundN ("exec", xs) when Array.length xs = 3 ->
              (let x544 = xs.(0) in let x545 = xs.(1) in let x546 = xs.(2) in
              match Jit.unify_sync v1 x544 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x545 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v3 x546 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "exec" [| v1; v2; v3 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exec" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v3 x547 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "exec" [| v0; ((pl_callable "exec" [| v1; v2; v3 |]) :> plTerm); v3 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "exec" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c16_slow a0 a1 ctx cc alt | Ok ->
  p19_c16_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c16_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "exec" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm); v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "exec" [| v0; ((pl_callable "exec" [| v1; v2; v3 |]) :> plTerm); v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c16_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c16_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  cc alt

(* clause 17:  equal(exp(V2,V1),V0):-exp(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c17 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c17_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: exp(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("exp", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "exp" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "exp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c17_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c17_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c17_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "exp" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c17_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c17_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 18:  equal(fact_(V0),fact_loop(V0,1)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c18 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c18_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: fact_(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("fact_", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "fact_" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "fact_" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c18_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: fact_loop(V0,1) *)
  let st = match pl_deref a1 with
    | `Compound2 ("fact_loop", x548, x549) ->
        (match Jit.unify_sync v0 x548 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x549 k550 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fact_loop" [| v0; k551 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fact_loop" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c18_slow a0 a1 ctx cc alt | Ok ->
  p19_c18_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c18_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "fact_" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "fact_loop" [| v0; k552 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c18_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c18_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 19:  equal(falsify(V0),falsify1(normalize(V0),[])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c19 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c19_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: falsify(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("falsify", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "falsify" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "falsify" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c19_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: falsify1(normalize(V0),[]) *)
  let st = match pl_deref a1 with
    | `Compound2 ("falsify1", x553, x555) ->
        (let st = match pl_deref x553 with
          | `Compound1 ("normalize", x554) ->
              (match Jit.unify_sync v0 x554 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "normalize" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "normalize" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x555 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "falsify1" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
    | t -> Jit.compound_mismatch t "falsify1" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c19_slow a0 a1 ctx cc alt | Ok ->
  p19_c19_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c19_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "falsify" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "falsify1" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c19_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c19_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 20:  equal(fix(V0),if(numberp(V0),V0,zero)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c20 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c20_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: fix(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("fix", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "fix" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c20_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(numberp(V0),V0,zero) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x556 = xs.(0) in let x558 = xs.(1) in let x559 = xs.(2) in
        let st = match pl_deref x556 with
          | `Compound1 ("numberp", x557) ->
              (match Jit.unify_sync v0 x557 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x558 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x559 k560 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); v0; k561 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c20_slow a0 a1 ctx cc alt | Ok ->
  p19_c20_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c20_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "fix" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); v0; k562 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c20_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c20_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 21:  equal(flatten(cdr(gopher(V0))),if(listp(V0),cdr(flatten(V0)),cons(zero,[]))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c21 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c21_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: flatten(cdr(gopher(V0))) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("flatten", x563) ->
        (let st, v0 = match pl_deref x563 with
          | `Compound1 ("cdr", x564) ->
              (let st, v0 = match pl_deref x564 with
                | `Compound1 ("gopher", v0) ->
                    (Ok, v0)
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "gopher" [| v0 |]) :> plTerm); (Ok, v0)
                | t -> (Jit.compound_mismatch t "gopher" 1, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cdr" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "cdr" 1, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "flatten" [| ((pl_callable "cdr" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "flatten" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c21_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(listp(V0),cdr(flatten(V0)),cons(zero,[])) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x565 = xs.(0) in let x567 = xs.(1) in let x570 = xs.(2) in
        let st = match pl_deref x565 with
          | `Compound1 ("listp", x566) ->
              (match Jit.unify_sync v0 x566 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "listp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x567 with
          | `Compound1 ("cdr", x568) ->
              (let st = match pl_deref x568 with
                | `Compound1 ("flatten", x569) ->
                    (match Jit.unify_sync v0 x569 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "flatten" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "cdr" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cdr" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_ground x570 k571 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "cdr" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); k572 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c21_slow a0 a1 ctx cc alt | Ok ->
  p19_c21_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c21_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "flatten" [| ((pl_callable "cdr" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "cdr" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); k573 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c21_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c21_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 22:  equal(gcd(V2,V1),V0):-gcd(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c22 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c22_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: gcd(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("gcd", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "gcd" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "gcd" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c22_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c22_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c22_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "gcd" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c22_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c22_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 23:  equal(get(V1,set(V0,V2,V3)),if(eqp(V1,V0),V2,get(V1,V3))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c23 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c23_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: get(V1,set(V0,V2,V3)) *)
  let st, v1, v0, v2, v3 = match pl_deref a0 with
    | `Compound2 ("get", v1, x574) ->
        (let st, v0, v2, v3 = match pl_deref x574 with
          | `CompoundN ("set", xs) when Array.length xs = 3 ->
              let v0 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in
              (Ok, v0, v2, v3)
          | `V _ as v ->
              let v0 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "set" [| v0; v2; v3 |]) :> plTerm); (Ok, v0, v2, v3)
          | t -> (Jit.compound_mismatch t "set" 3, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0, v2, v3))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "get" [| v1; ((pl_callable "set" [| v0; v2; v3 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0, v2, v3)
    | t -> (Jit.compound_mismatch t "get" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c23_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(eqp(V1,V0),V2,get(V1,V3)) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x575 = xs.(0) in let x578 = xs.(1) in let x579 = xs.(2) in
        let st = match pl_deref x575 with
          | `Compound2 ("eqp", x576, x577) ->
              (match Jit.unify_sync v1 x576 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x577 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "eqp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "eqp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 x578 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x579 with
          | `Compound2 ("get", x580, x581) ->
              (match Jit.unify_sync v1 x580 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v3 x581 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "get" [| v1; v3 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "get" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "eqp" [| v1; v0 |]) :> plTerm); v2; ((pl_callable "get" [| v1; v3 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c23_slow a0 a1 ctx cc alt | Ok ->
  p19_c23_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c23_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "get" [| v1; ((pl_callable "set" [| v0; v2; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "eqp" [| v1; v0 |]) :> plTerm); v2; ((pl_callable "get" [| v1; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c23_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c23_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  cc alt

(* clause 24:  equal(greatereqp(V1,V0),not(lessp(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c24 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c24_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: greatereqp(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("greatereqp", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "greatereqp" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "greatereqp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c24_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: not(lessp(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound1 ("not", x582) ->
        (let st = match pl_deref x582 with
          | `Compound2 ("lessp", x583, x584) ->
              (match Jit.unify_sync v1 x583 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x584 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c24_slow a0 a1 ctx cc alt | Ok ->
  p19_c24_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c24_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "greatereqp" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c24_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c24_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 25:  equal(greatereqpr(V1,V0),not(lessp(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c25 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c25_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: greatereqpr(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("greatereqpr", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "greatereqpr" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "greatereqpr" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c25_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: not(lessp(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound1 ("not", x585) ->
        (let st = match pl_deref x585 with
          | `Compound2 ("lessp", x586, x587) ->
              (match Jit.unify_sync v1 x586 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x587 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c25_slow a0 a1 ctx cc alt | Ok ->
  p19_c25_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c25_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "greatereqpr" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c25_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c25_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 26:  equal(greaterp(V0,V1),lessp(V1,V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c26 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c26_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: greaterp(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("greaterp", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "greaterp" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "greaterp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c26_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: lessp(V1,V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("lessp", x588, x589) ->
        (match Jit.unify_sync v1 x588 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x589 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "lessp" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c26_slow a0 a1 ctx cc alt | Ok ->
  p19_c26_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c26_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "greaterp" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c26_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c26_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 27:  equal(if(if(V0,V1,V4),V2,V3),if(V0,if(V1,V2,V3),if(V4,V2,V3))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c27 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c27_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: if(if(V0,V1,V4),V2,V3) *)
  let st, v0, v1, v4, v2, v3 = match pl_deref a0 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x590 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in
        let st, v0, v1, v4 = match pl_deref x590 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              let v0 = xs.(0) in let v1 = xs.(1) in let v4 = xs.(2) in
              (Ok, v0, v1, v4)
          | `V _ as v ->
              let v0 = plFreshVar () and v1 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "if" [| v0; v1; v4 |]) :> plTerm); (Ok, v0, v1, v4)
          | t -> (Jit.compound_mismatch t "if" 3, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1, v4, v2, v3))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v4 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "if" [| ((pl_callable "if" [| v0; v1; v4 |]) :> plTerm); v2; v3 |]) :> plTerm); (Ok, v0, v1, v4, v2, v3)
    | t -> (Jit.compound_mismatch t "if" 3, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c27_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(V0,if(V1,V2,V3),if(V4,V2,V3)) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x591 = xs.(0) in let x592 = xs.(1) in let x596 = xs.(2) in
        match Jit.unify_sync v0 x591 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x592 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x593 = xs.(0) in let x594 = xs.(1) in let x595 = xs.(2) in
              match Jit.unify_sync v1 x593 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x594 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v3 x595 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v1; v2; v3 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x596 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x597 = xs.(0) in let x598 = xs.(1) in let x599 = xs.(2) in
              match Jit.unify_sync v4 x597 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x598 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v3 x599 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v4; v2; v3 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; v2; v3 |]) :> plTerm); ((pl_callable "if" [| v4; v2; v3 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c27_slow a0 a1 ctx cc alt | Ok ->
  p19_c27_body v0 v1 v4 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c27_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v4 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "if" [| ((pl_callable "if" [| v0; v1; v4 |]) :> plTerm); v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; v2; v3 |]) :> plTerm); ((pl_callable "if" [| v4; v2; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c27_body v0 v1 v4 v2 v3 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c27_body v0 v1 v4 v2 v3 (ctx:pl_context) cc alt =
  cc alt

(* clause 28:  equal(iff(V0,V1),and(implies(V0,V1),implies(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c28 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c28_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: iff(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("iff", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "iff" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "iff" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c28_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: and(implies(V0,V1),implies(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("and", x600, x603) ->
        (let st = match pl_deref x600 with
          | `Compound2 ("implies", x601, x602) ->
              (match Jit.unify_sync v0 x601 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x602 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "implies" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x603 with
          | `Compound2 ("implies", x604, x605) ->
              (match Jit.unify_sync v1 x604 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x605 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "implies" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "implies" [| v0; v1 |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c28_slow a0 a1 ctx cc alt | Ok ->
  p19_c28_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c28_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "iff" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "and" [| ((pl_callable "implies" [| v0; v1 |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c28_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c28_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 29:  equal(implies(V0,V1),if(V0,if(V1,t,f),t)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c29 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c29_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: implies(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("implies", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "implies" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c29_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(V0,if(V1,t,f),t) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x606 = xs.(0) in let x607 = xs.(1) in let x615 = xs.(2) in
        match Jit.unify_sync v0 x606 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x607 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x608 = xs.(0) in let x609 = xs.(1) in let x611 = xs.(2) in
              match Jit.unify_sync v1 x608 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x609 k610 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x611 k612 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v1; k613; k614 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x615 k616 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; k617; k618 |]) :> plTerm); k619 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c29_slow a0 a1 ctx cc alt | Ok ->
  p19_c29_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c29_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "implies" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; k620; k621 |]) :> plTerm); k622 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c29_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c29_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 30:  equal(last(append(V1,V0)),if(listp(V0),last(V0),if(listp(V1),cons(car(last(V1))),V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c30 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c30_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: last(append(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("last", x623) ->
        (let st, v1, v0 = match pl_deref x623 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "last" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "last" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c30_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(listp(V0),last(V0),if(listp(V1),cons(car(last(V1))),V0)) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x624 = xs.(0) in let x626 = xs.(1) in let x628 = xs.(2) in
        let st = match pl_deref x624 with
          | `Compound1 ("listp", x625) ->
              (match Jit.unify_sync v0 x625 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "listp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x626 with
          | `Compound1 ("last", x627) ->
              (match Jit.unify_sync v0 x627 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "last" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "last" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x628 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x629 = xs.(0) in let x631 = xs.(1) in let x635 = xs.(2) in
              let st = match pl_deref x629 with
                | `Compound1 ("listp", x630) ->
                    (match Jit.unify_sync v1 x630 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "listp" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x631 with
                | `Compound1 ("cons", x632) ->
                    (let st = match pl_deref x632 with
                      | `Compound1 ("car", x633) ->
                          (let st = match pl_deref x633 with
                            | `Compound1 ("last", x634) ->
                                (match Jit.unify_sync v1 x634 with (Fail | Slow) as st -> st | Ok ->
                                Ok)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "last" [| v1 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "last" 1 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "car" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "cons" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x635 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "listp" [| v1 |]) :> plTerm); ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "last" [| v0 |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "listp" [| v1 |]) :> plTerm); ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c30_slow a0 a1 ctx cc alt | Ok ->
  p19_c30_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c30_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "last" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "last" [| v0 |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "listp" [| v1 |]) :> plTerm); ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c30_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c30_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 31:  equal(length(V1),V0):-mylength(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c31 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c31_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: length(V1) *)
  let st, v1 = match pl_deref a0 with
    | `Compound1 ("length", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "length" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "length" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c31_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c31_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c31_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "length" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c31_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c31_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 32:  equal(lesseqp(V0,V1),not(lessp(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c32 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c32_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: lesseqp(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("lesseqp", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "lesseqp" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "lesseqp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c32_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: not(lessp(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound1 ("not", x636) ->
        (let st = match pl_deref x636 with
          | `Compound2 ("lessp", x637, x638) ->
              (match Jit.unify_sync v1 x637 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x638 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c32_slow a0 a1 ctx cc alt | Ok ->
  p19_c32_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c32_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "lesseqp" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c32_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c32_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 33:  equal(lessp(V2,V1),V0):-lessp(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c33 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c33_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: lessp(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("lessp", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "lessp" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "lessp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c33_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c33_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c33_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "lessp" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c33_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c33_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 34:  equal(listp(gopher(V0)),listp(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c34 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c34_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: listp(gopher(V0)) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("listp", x639) ->
        (let st, v0 = match pl_deref x639 with
          | `Compound1 ("gopher", v0) ->
              (Ok, v0)
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "gopher" [| v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "gopher" 1, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "listp" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "listp" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c34_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: listp(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("listp", x640) ->
        (match Jit.unify_sync v0 x640 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "listp" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c34_slow a0 a1 ctx cc alt | Ok ->
  p19_c34_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c34_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "listp" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "listp" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c34_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c34_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 35:  equal(mc_flatten(V1,V0),append(flatten(V1),V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c35 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c35_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: mc_flatten(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("mc_flatten", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "mc_flatten" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "mc_flatten" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c35_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: append(flatten(V1),V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("append", x641, x643) ->
        (let st = match pl_deref x641 with
          | `Compound1 ("flatten", x642) ->
              (match Jit.unify_sync v1 x642 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "flatten" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x643 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c35_slow a0 a1 ctx cc alt | Ok ->
  p19_c35_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c35_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "mc_flatten" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "append" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c35_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c35_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 36:  equal(meaning(V2,V1),V0):-meaning(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c36 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c36_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: meaning(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("meaning", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "meaning" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "meaning" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c36_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c36_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c36_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "meaning" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c36_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c36_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 37:  equal(boyer_member(V2,V1),V0):-myboyer_member(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c37 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c37_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: boyer_member(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("boyer_member", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_member" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "boyer_member" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c37_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c37_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c37_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "boyer_member" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c37_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c37_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 38:  equal(not(V0),if(V0,f,t)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c38 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c38_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: not(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("not", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "not" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "not" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c38_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(V0,f,t) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x644 = xs.(0) in let x645 = xs.(1) in let x647 = xs.(2) in
        match Jit.unify_sync v0 x644 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x645 k646 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x647 k648 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v0; k649; k650 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c38_slow a0 a1 ctx cc alt | Ok ->
  p19_c38_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c38_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "not" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; k651; k652 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c38_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c38_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 39:  equal(nth(V2,V1),V0):-nth(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c39 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c39_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: nth(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("nth", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "nth" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "nth" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c39_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c39_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c39_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "nth" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c39_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c39_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 40:  equal(numberp(greatest_factor(V0,V1)),not(and(or(zerop(V1),equal(V1,1)),not(numberp(V0))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c40 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c40_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: numberp(greatest_factor(V0,V1)) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound1 ("numberp", x653) ->
        (let st, v0, v1 = match pl_deref x653 with
          | `Compound2 ("greatest_factor", v0, v1) ->
              (Ok, v0, v1)
          | `V _ as v ->
              let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "greatest_factor" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
          | t -> (Jit.compound_mismatch t "greatest_factor" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "numberp" [| ((pl_callable "greatest_factor" [| v0; v1 |]) :> plTerm) |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "numberp" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c40_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: not(and(or(zerop(V1),equal(V1,1)),not(numberp(V0)))) *)
  let st = match pl_deref a1 with
    | `Compound1 ("not", x654) ->
        (let st = match pl_deref x654 with
          | `Compound2 ("and", x655, x664) ->
              (let st = match pl_deref x655 with
                | `Compound2 ("or", x656, x658) ->
                    (let st = match pl_deref x656 with
                      | `Compound1 ("zerop", x657) ->
                          (match Jit.unify_sync v1 x657 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "zerop" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x658 with
                      | `Compound2 ("equal", x659, x660) ->
                          (match Jit.unify_sync v1 x659 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.match_atomic x660 k661 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; k662 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; k663 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "or" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x664 with
                | `Compound1 ("not", x665) ->
                    (let st = match pl_deref x665 with
                      | `Compound1 ("numberp", x666) ->
                          (match Jit.unify_sync v0 x666 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "numberp" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; k667 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; k668 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c40_slow a0 a1 ctx cc alt | Ok ->
  p19_c40_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c40_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "numberp" [| ((pl_callable "greatest_factor" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "not" [| ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; k669 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c40_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c40_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 41:  equal(or(V0,V1),if(V0,t,if(V1,t,f),f)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c41 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c41_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: or(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("or", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "or" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "or" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c41_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(V0,t,if(V1,t,f),f) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 4 ->
        (let x670 = xs.(0) in let x671 = xs.(1) in let x673 = xs.(2) in let x681 = xs.(3) in
        match Jit.unify_sync v0 x670 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x671 k672 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x673 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x674 = xs.(0) in let x675 = xs.(1) in let x677 = xs.(2) in
              match Jit.unify_sync v1 x674 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x675 k676 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x677 k678 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v1; k679; k680 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x681 k682 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v0; k683; ((pl_callable "if" [| v1; k684; k685 |]) :> plTerm); k686 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 4 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c41_slow a0 a1 ctx cc alt | Ok ->
  p19_c41_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c41_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "or" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; k687; ((pl_callable "if" [| v1; k688; k689 |]) :> plTerm); k690 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c41_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c41_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 42:  equal(plus(V2,V1),V0):-plus(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c42 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c42_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: plus(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("plus", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c42_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c42_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c42_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c42_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c42_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 43:  equal(power_eval(V2,V1),V0):-power_eval(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c43 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c43_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: power_eval(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("power_eval", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "power_eval" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "power_eval" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c43_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c43_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c43_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "power_eval" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c43_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c43_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 44:  equal(prime(V0),and(not(zerop(V0)),and(not(equal(V0,add1(zero))),prime1(V0,decr(V0))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c44 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c44_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: prime(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("prime", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "prime" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "prime" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c44_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: and(not(zerop(V0)),and(not(equal(V0,add1(zero))),prime1(V0,decr(V0)))) *)
  let st = match pl_deref a1 with
    | `Compound2 ("and", x691, x694) ->
        (let st = match pl_deref x691 with
          | `Compound1 ("not", x692) ->
              (let st = match pl_deref x692 with
                | `Compound1 ("zerop", x693) ->
                    (match Jit.unify_sync v0 x693 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x694 with
          | `Compound2 ("and", x695, x702) ->
              (let st = match pl_deref x695 with
                | `Compound1 ("not", x696) ->
                    (let st = match pl_deref x696 with
                      | `Compound2 ("equal", x697, x698) ->
                          (match Jit.unify_sync v0 x697 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.match_ground x698 k699 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k700 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "equal" [| v0; k701 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x702 with
                | `Compound2 ("prime1", x703, x704) ->
                    (match Jit.unify_sync v0 x703 with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x704 with
                      | `Compound1 ("decr", x705) ->
                          (match Jit.unify_sync v0 x705 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "decr" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "decr" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "prime1" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k706 |]) :> plTerm) |]) :> plTerm); ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k707 |]) :> plTerm) |]) :> plTerm); ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c44_slow a0 a1 ctx cc alt | Ok ->
  p19_c44_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c44_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "prime" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k708 |]) :> plTerm) |]) :> plTerm); ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c44_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c44_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 45:  equal(prime_list(append(V1,V0)),and(prime_list(V1),prime_list(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c45 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c45_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: prime_list(append(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("prime_list", x709) ->
        (let st, v1, v0 = match pl_deref x709 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "prime_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "prime_list" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c45_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: and(prime_list(V1),prime_list(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("and", x710, x712) ->
        (let st = match pl_deref x710 with
          | `Compound1 ("prime_list", x711) ->
              (match Jit.unify_sync v1 x711 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "prime_list" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "prime_list" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x712 with
          | `Compound1 ("prime_list", x713) ->
              (match Jit.unify_sync v0 x713 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "prime_list" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "prime_list" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "prime_list" [| v1 |]) :> plTerm); ((pl_callable "prime_list" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c45_slow a0 a1 ctx cc alt | Ok ->
  p19_c45_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c45_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "prime_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "and" [| ((pl_callable "prime_list" [| v1 |]) :> plTerm); ((pl_callable "prime_list" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c45_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c45_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 46:  equal(quotient(V2,V1),V0):-quotient(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c46 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c46_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: quotient(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("quotient", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "quotient" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "quotient" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c46_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c46_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c46_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "quotient" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c46_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c46_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 47:  equal(remainder(V2,V1),V0):-remainder(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c47 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c47_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: remainder(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("remainder", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "remainder" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "remainder" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c47_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c47_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c47_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "remainder" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c47_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c47_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 48:  equal(reverse_(V0),reverse_loop(V0,[])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c48 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c48_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: reverse_(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("reverse_", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "reverse_" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "reverse_" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c48_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: reverse_loop(V0,[]) *)
  let st = match pl_deref a1 with
    | `Compound2 ("reverse_loop", x714, x715) ->
        (match Jit.unify_sync v0 x714 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x715 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "reverse_loop" [| v0; Jit.nil |]) :> plTerm)
    | t -> Jit.compound_mismatch t "reverse_loop" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c48_slow a0 a1 ctx cc alt | Ok ->
  p19_c48_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c48_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "reverse_" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "reverse_loop" [| v0; Jit.nil |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c48_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c48_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 49:  equal(reverse(append(V0,V1)),append(reverse(V1),reverse(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c49 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c49_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: reverse(append(V0,V1)) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound1 ("reverse", x716) ->
        (let st, v0, v1 = match pl_deref x716 with
          | `Compound2 ("append", v0, v1) ->
              (Ok, v0, v1)
          | `V _ as v ->
              let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "reverse" [| ((pl_callable "append" [| v0; v1 |]) :> plTerm) |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "reverse" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c49_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: append(reverse(V1),reverse(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("append", x717, x719) ->
        (let st = match pl_deref x717 with
          | `Compound1 ("reverse", x718) ->
              (match Jit.unify_sync v1 x718 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "reverse" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x719 with
          | `Compound1 ("reverse", x720) ->
              (match Jit.unify_sync v0 x720 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "reverse" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "reverse" [| v1 |]) :> plTerm); ((pl_callable "reverse" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c49_slow a0 a1 ctx cc alt | Ok ->
  p19_c49_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c49_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "reverse" [| ((pl_callable "append" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "append" [| ((pl_callable "reverse" [| v1 |]) :> plTerm); ((pl_callable "reverse" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c49_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c49_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 50:  equal(reverse_loop(V2,V1),V0):-reverse_loop(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c50 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c50_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: reverse_loop(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("reverse_loop", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "reverse_loop" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "reverse_loop" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c50_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c50_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c50_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "reverse_loop" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c50_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c50_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 51:  equal(samefringe(V1,V0),equal(flatten(V1),flatten(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c51 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c51_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: samefringe(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("samefringe", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "samefringe" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "samefringe" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c51_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: equal(flatten(V1),flatten(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("equal", x721, x723) ->
        (let st = match pl_deref x721 with
          | `Compound1 ("flatten", x722) ->
              (match Jit.unify_sync v1 x722 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "flatten" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x723 with
          | `Compound1 ("flatten", x724) ->
              (match Jit.unify_sync v0 x724 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "flatten" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c51_slow a0 a1 ctx cc alt | Ok ->
  p19_c51_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c51_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "samefringe" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "equal" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c51_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c51_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 52:  equal(sigma(zero,V0),quotient(times(V0,add1(V0)),2)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c52 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c52_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: sigma(zero,V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound2 ("sigma", x725, v0) ->
        (match Jit.match_atomic x725 k726 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "sigma" [| k727; v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "sigma" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c52_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: quotient(times(V0,add1(V0)),2) *)
  let st = match pl_deref a1 with
    | `Compound2 ("quotient", x728, x732) ->
        (let st = match pl_deref x728 with
          | `Compound2 ("times", x729, x730) ->
              (match Jit.unify_sync v0 x729 with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x730 with
                | `Compound1 ("add1", x731) ->
                    (match Jit.unify_sync v0 x731 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "add1" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "add1" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x732 k733 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "quotient" [| ((pl_callable "times" [| v0; ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm); k734 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "quotient" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c52_slow a0 a1 ctx cc alt | Ok ->
  p19_c52_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c52_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "sigma" [| k735; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "quotient" [| ((pl_callable "times" [| v0; ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm); k736 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c52_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c52_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 53:  equal(sort2(delete(V1,V0)),delete(V1,sort2(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c53 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c53_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: sort2(delete(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("sort2", x737) ->
        (let st, v1, v0 = match pl_deref x737 with
          | `Compound2 ("delete", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "delete" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "delete" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "sort2" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "sort2" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c53_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: delete(V1,sort2(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("delete", x738, x739) ->
        (match Jit.unify_sync v1 x738 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x739 with
          | `Compound1 ("sort2", x740) ->
              (match Jit.unify_sync v0 x740 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "sort2" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "sort2" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "delete" [| v1; ((pl_callable "sort2" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "delete" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c53_slow a0 a1 ctx cc alt | Ok ->
  p19_c53_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c53_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "sort2" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "delete" [| v1; ((pl_callable "sort2" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c53_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c53_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 54:  equal(tautology_checker(V0),tautologyp(normalize(V0),[])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c54 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c54_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: tautology_checker(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("tautology_checker", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "tautology_checker" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "tautology_checker" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c54_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: tautologyp(normalize(V0),[]) *)
  let st = match pl_deref a1 with
    | `Compound2 ("tautologyp", x741, x743) ->
        (let st = match pl_deref x741 with
          | `Compound1 ("normalize", x742) ->
              (match Jit.unify_sync v0 x742 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "normalize" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "normalize" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x743 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "tautologyp" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
    | t -> Jit.compound_mismatch t "tautologyp" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c54_slow a0 a1 ctx cc alt | Ok ->
  p19_c54_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c54_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "tautology_checker" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "tautologyp" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c54_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c54_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 55:  equal(times(V2,V1),V0):-times(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c55 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c55_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: times(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("times", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c55_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c55_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c55_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c55_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c55_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 56:  equal(times_list(append(V1,V0)),times(times_list(V1),times_list(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c56 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c56_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: times_list(append(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("times_list", x744) ->
        (let st, v1, v0 = match pl_deref x744 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times_list" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c56_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: times(times_list(V1),times_list(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("times", x745, x747) ->
        (let st = match pl_deref x745 with
          | `Compound1 ("times_list", x746) ->
              (match Jit.unify_sync v1 x746 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times_list" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times_list" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x747 with
          | `Compound1 ("times_list", x748) ->
              (match Jit.unify_sync v0 x748 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times_list" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times_list" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| ((pl_callable "times_list" [| v1 |]) :> plTerm); ((pl_callable "times_list" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c56_slow a0 a1 ctx cc alt | Ok ->
  p19_c56_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c56_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "times" [| ((pl_callable "times_list" [| v1 |]) :> plTerm); ((pl_callable "times_list" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c56_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c56_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 57:  equal(value(normalize(V1),V0),value(V1,V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c57 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c57_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: value(normalize(V1),V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("value", x749, v0) ->
        (let st, v1 = match pl_deref x749 with
          | `Compound1 ("normalize", v1) ->
              (Ok, v1)
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "normalize" [| v1 |]) :> plTerm); (Ok, v1)
          | t -> (Jit.compound_mismatch t "normalize" 1, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "value" [| ((pl_callable "normalize" [| v1 |]) :> plTerm); v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "value" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c57_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: value(V1,V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("value", x750, x751) ->
        (match Jit.unify_sync v1 x750 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x751 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "value" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "value" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c57_slow a0 a1 ctx cc alt | Ok ->
  p19_c57_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c57_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "value" [| ((pl_callable "normalize" [| v1 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "value" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c57_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c57_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 58:  equal(zerop(V0),or(equal(V0,zero),not(numberp(V0)))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c58 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c58_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: zerop(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("zerop", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "zerop" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c58_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: or(equal(V0,zero),not(numberp(V0))) *)
  let st = match pl_deref a1 with
    | `Compound2 ("or", x752, x757) ->
        (let st = match pl_deref x752 with
          | `Compound2 ("equal", x753, x754) ->
              (match Jit.unify_sync v0 x753 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x754 k755 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k756 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x757 with
          | `Compound1 ("not", x758) ->
              (let st = match pl_deref x758 with
                | `Compound1 ("numberp", x759) ->
                    (match Jit.unify_sync v0 x759 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "numberp" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| v0; k760 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c58_slow a0 a1 ctx cc alt | Ok ->
  p19_c58_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c58_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "zerop" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "or" [| ((pl_callable "equal" [| v0; k761 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c58_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c58_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:rewrite_args/3

   %% clause 0:  rewrite_args(0,V0,V1):-!.
   %% clause 1:  rewrite_args(V0,V1,V2):-arg(V0,V1,V5),arg(V0,V2,V4),rewrite(V5,V4),V3isV0-1,rewrite_args(V3,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> if Z.equal z k9 then p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc alt) alt) else p0_c1 a0 a1 a2 ctx cc alt
  | _ -> p0_c1 a0 a1 a2 ctx cc alt

(* clause 0:  rewrite_args(0,V0,V1):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 0 *)
  match Jit.match_atomic a0 k1 with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p0_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k2 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  rewrite_args(V0,V1,V2):-arg(V0,V1,V5),arg(V0,V2,V4),rewrite(V5,V4),V3isV0-1,rewrite_args(V3,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p0_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p0_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v1; v5 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0; v2; v4 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v5) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk5 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v3) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k4) with Jit.Not_int -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk5 alt) alt
 | None -> !r7 [| v3; ((pl_callable "-" [| v0; k6 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk5 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:rewrite/2

   %% clause 0:  rewrite(V0,V0):-atomic(V0),!.
   %% clause 1:  rewrite(V1,V0):-functor(V1,V5,V4),functor(V2,V5,V4),rewrite_args(V4,V1,V2),(equal(V2,V3),rewrite(V3,V0);V0=V2),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p9 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  rewrite(V0,V0):-atomic(V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 ctx cc alt | Ok ->
  p9_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p9_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 (ctx:pl_context) cc alt =
  (let kk142 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (if s143 [| v0 |] ctx alt then kk142 alt else plFail alt))

(* clause 1:  rewrite(V1,V0):-functor(V1,V5,V4),functor(V2,V5,V4),rewrite_args(V4,V1,V2),(equal(V2,V3),rewrite(V3,V0);V0=V2),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p9_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p9_c1_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c1_body v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r145 [| v1; v5; v4 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r145 [| v2; v5; v4 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v4) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk144 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt = plPushAlt (fun alt -> plUnify v0 v2 (fun alt -> flush_wakeups kk144 alt) alt) alt in (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk144 alt) alt else plFail alt)) alt) alt else plFail alt)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:boyer_member/2

   %% clause 0:  boyer_member(V1,[V1|V0]):-!.
   %% clause 1:  boyer_member(V2,[V1|V0]):-boyer_member(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p14 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p14_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p14_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  boyer_member(V1,[V1|V0]):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h188 = head_of_CONS c and v0 = tail_of_CONS c in
        match Jit.unify_sync v1 h188 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p14_c0_slow a0 a1 ctx cc alt | Ok ->
  p14_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p14_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  boyer_member(V2,[V1|V0]):-boyer_member(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c1_slow a0 a1 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p14_c1_slow a0 a1 ctx cc alt | Ok ->
  p14_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p14_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v2) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:truep/2

   %% clause 0:  truep(t,V0):-!.
   %% clause 1:  truep(V1,V0):-boyer_member(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p23 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p23_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 ctx cc alt) alt)
  | `Atom s -> (match s with "t" -> p23_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 ctx cc alt) alt) | _ -> p23_c1 a0 a1 ctx cc alt)
  | _ -> p23_c1 a0 a1 ctx cc alt

(* clause 0:  truep(t,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: t *)
  match Jit.match_atomic a0 k821 with
  | Fail -> plFail alt | Slow -> p23_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p23_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k822 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p23_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  truep(V1,V0):-boyer_member(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p23_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p23_c1_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c1_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:falsep/2

   %% clause 0:  falsep(f,V0):-!.
   %% clause 1:  falsep(V1,V0):-boyer_member(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 ctx cc alt) alt)
  | `Atom s -> (match s with "f" -> p7_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 ctx cc alt) alt) | _ -> p7_c1 a0 a1 ctx cc alt)
  | _ -> p7_c1 a0 a1 ctx cc alt

(* clause 0:  falsep(f,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: f *)
  match Jit.match_atomic a0 k117 with
  | Fail -> plFail alt | Slow -> p7_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p7_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k118 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  falsep(V1,V0):-boyer_member(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p7_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p7_c1_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c1_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:tautology/3

   %% clause 0:  tautology(V0,V1,V2):-(truep(V0,V1)->true;falsep(V0,V2)->fail;V0=if(V4,V5,V3)->(truep(V4,V1)->tautology(V5,V1,V2);falsep(V4,V2)->tautology(V3,V1,V2);tautology(V5,[V4|V1],V2),tautology(V3,V1,[V4|V2]))),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p15 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p15_c0 a0 a1 a2 ctx cc alt

(* clause 0:  tautology(V0,V1,V2):-(truep(V0,V1)->true;falsep(V0,V2)->fail;V0=if(V4,V5,V3)->(truep(V4,V1)->tautology(V5,V1,V2);falsep(V4,V2)->tautology(V3,V1,V2);tautology(V5,[V4|V1],V2),tautology(V3,V1,[V4|V2]))),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p15_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p15_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in 
  (let kk190 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt189 = alt in let alt = plPushAlt (fun alt -> (let alt191 = alt in let alt = plPushAlt (fun alt -> (let alt192 = alt in plUnify v0 ((pl_callable "if" [| v4; v5; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun _ -> scc_prune alt192; let alt = alt192 in (let alt193 = alt in let alt = plPushAlt (fun alt -> (let alt194 = alt in let alt = plPushAlt (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v5) ((Jit.cons v4 v1)) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v3) (v1) ((Jit.cons v4 v2)) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk190 alt) alt else plFail alt)) alt) alt else plFail alt)) alt194 in (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v4) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt194; let alt = alt194 in (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v3) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk190 alt) alt else plFail alt)) alt) alt else plFail alt))) alt193 in (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v4) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt193; let alt = alt193 in (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v5) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk190 alt) alt else plFail alt)) alt) alt else plFail alt))) alt) alt)) alt191 in (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt191; let alt = alt191 in plFail alt) alt) alt else plFail alt))) alt189 in (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt189; let alt = alt189 in kk190 alt) alt) alt else plFail alt)))


(* ==========================================================================
   user:tautology/1

   %% clause 0:  tautology(V0):-rewrite(V0,V1),tautology(V1,[],[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p4_c0 a0 ctx cc alt

(* clause 0:  tautology(V0):-rewrite(V0,V1),tautology(V1,[],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p4_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v1) (Jit.nil) (Jit.nil) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-rewrite(V1,V0),tautology(V0,[],[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p11_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-rewrite(V1,V0),tautology(V0,[],[]). *)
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
  (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (Jit.nil) (Jit.nil) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(implies(and(implies(V1,V4),and(implies(V4,V3),and(implies(V3,V2),implies(V2,V0)))),implies(V1,V0))):-V1=f(plus(plus(a,b),plus(c,zero))),V4=f(times(times(a,b),plus(c,d))),V3=f(reverse(append(append(a,b),[]))),V2=equal(plus(a,b),boyer_difference(x,y)),V0=lessp(remainder(a,b),boyer_member(a,length(b))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p21 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p21_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("implies", 2) -> p21_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  data(implies(and(implies(V1,V4),and(implies(V4,V3),and(implies(V3,V2),implies(V2,V0)))),implies(V1,V0))):-V1=f(plus(plus(a,b),plus(c,zero))),V4=f(times(times(a,b),plus(c,d))),V3=f(reverse(append(append(a,b),[]))),V2=equal(plus(a,b),boyer_difference(x,y)),V0=lessp(remainder(a,b),boyer_member(a,length(b))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: implies(and(implies(V1,V4),and(implies(V4,V3),and(implies(V3,V2),implies(V2,V0)))),implies(V1,V0)) *)
  let st, v1, v4, v3, v2, v0 = match pl_deref a0 with
    | `Compound2 ("implies", x783, x793) ->
        (let st, v1, v4, v3, v2, v0 = match pl_deref x783 with
          | `Compound2 ("and", x784, x785) ->
              (let st, v1, v4 = match pl_deref x784 with
                | `Compound2 ("implies", v1, v4) ->
                    (Ok, v1, v4)
                | `V _ as v ->
                    let v1 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "implies" [| v1; v4 |]) :> plTerm); (Ok, v1, v4)
                | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v3, v2, v0 = match pl_deref x785 with
                | `Compound2 ("and", x786, x788) ->
                    (let st, v3 = match pl_deref x786 with
                      | `Compound2 ("implies", x787, v3) ->
                          (match Jit.unify_sync v4 x787 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                          (Ok, v3))
                      | `V _ as v ->
                          let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v4; v3 |]) :> plTerm), v3)
                      | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    let st, v2, v0 = match pl_deref x788 with
                      | `Compound2 ("and", x789, x791) ->
                          (let st, v2 = match pl_deref x789 with
                            | `Compound2 ("implies", x790, v2) ->
                                (match Jit.unify_sync v3 x790 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                                (Ok, v2))
                            | `V _ as v ->
                                let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v3; v2 |]) :> plTerm), v2)
                            | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil) in
                          match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                          let st, v0 = match pl_deref x791 with
                            | `Compound2 ("implies", x792, v0) ->
                                (match Jit.unify_sync v2 x792 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                                (Ok, v0))
                            | `V _ as v ->
                                let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v2; v0 |]) :> plTerm), v0)
                            | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil) in
                          match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                          (Ok, v2, v0))
                      | `V _ as v ->
                          let v2 = plFreshVar () and v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm), v2, v0)
                      | t -> (Jit.compound_mismatch t "and" 2, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    (Ok, v3, v2, v0))
                | `V _ as v ->
                    let v3 = plFreshVar () and v2 = plFreshVar () and v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm), v3, v2, v0)
                | t -> (Jit.compound_mismatch t "and" 2, Jit.nil, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v1, v4, v3, v2, v0))
          | `V _ as v ->
              let v1 = plFreshVar () and v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "and" [| ((pl_callable "implies" [| v1; v4 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v1, v4, v3, v2, v0)
          | t -> (Jit.compound_mismatch t "and" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st = match pl_deref x793 with
          | `Compound2 ("implies", x794, x795) ->
              (match Jit.unify_sync v1 x794 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x795 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "implies" 2 in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v4, v3, v2, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "implies" [| ((pl_callable "and" [| ((pl_callable "implies" [| v1; v4 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v4, v3, v2, v0)
    | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 ctx cc alt | Ok ->
  p21_c0_body v1 v4 v3 v2 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "implies" [| ((pl_callable "and" [| ((pl_callable "implies" [| v1; v4 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p21_c0_body v1 v4 v3 v2 v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c0_body v1 v4 v3 v2 v0 (ctx:pl_context) cc alt =
  plUnify v1 k782 (fun alt -> flush_wakeups (fun alt ->
      plUnify v4 k781 (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 k780 (fun alt -> flush_wakeups (fun alt ->
      plUnify v2 k779 (fun alt -> flush_wakeups (fun alt ->
      plUnify v0 k778 cc alt) alt) alt) alt) alt) alt) alt) alt) alt

let () = Jit.register "d92b568106df0ea467226981e8765c61" (fun () ->
  let batch = "d92b568106df0ea467226981e8765c61" in
  Jit.install batch "user" "rewrite_args" 3 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "lessp" 3 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "exp" 3 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "plus" 3 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "tautology" 1 (fun args ctx cc alt -> p4 args.(0) ctx cc alt);
  Jit.install batch "user" "myboyer_member" 3 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "quotient" 3 (fun args ctx cc alt -> p6 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "falsep" 2 (fun args ctx cc alt -> p7 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "power_eval" 3 (fun args ctx cc alt -> p8 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "rewrite" 2 (fun args ctx cc alt -> p9 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "mylength" 2 (fun args ctx cc alt -> p10 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p11 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "nth" 3 (fun args ctx cc alt -> p12 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "remainder" 3 (fun args ctx cc alt -> p13 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "boyer_member" 2 (fun args ctx cc alt -> p14 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "tautology" 3 (fun args ctx cc alt -> p15 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "eq" 3 (fun args ctx cc alt -> p16 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "gcd" 3 (fun args ctx cc alt -> p17 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "meaning" 3 (fun args ctx cc alt -> p18 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "equal" 2 (fun args ctx cc alt -> p19 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "boyer_difference" 3 (fun args ctx cc alt -> p20 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p21 args.(0) ctx cc alt);
  Jit.install batch "user" "times" 3 (fun args ctx cc alt -> p22 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "truep" 2 (fun args ctx cc alt -> p23 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "reverse_loop" 3 (fun args ctx cc alt -> p24 args.(0) args.(1) args.(2) ctx cc alt);
  ())
