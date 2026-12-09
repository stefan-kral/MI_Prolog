
let n_test_fails = ref 0;;
let n_test_succeeds = ref 0;;
let n_insert = ref 0;;
let n_raw_insert = ref 0;;
let n_raw_inter = ref 0;;

type stree = 
  | I of Z.t
  | E
  | T of { pos   : int;
           m_and : Z.t;
           m_or  : Z.t;
           s0    : stree;
           s1    : stree };;

let list_of_stree =
  let rec loop (zs:Z.t list) = function
    | E          -> zs
    | I z        -> z::zs
    | T{s0;s1;_} -> loop (loop zs s1) s0 in
  fun  (t:stree) -> loop [] t;;

let z_eq_0 (z:Z.t) = (Obj.magic z : int) = 0;;

let output_stree_to_buffer ~buf =
  let puts    s   = Buffer.add_string buf s
  and putchar ch  = Buffer.add_char   buf ch
  and printf  fmt = Printf.bprintf    buf fmt in
  let rec loop = function
    | E              -> puts "[]"
    | I i            -> puts (Z.to_string i)
    | T{pos;s0;s1;_} -> printf "t(%d," pos; loop s0; putchar ','; loop s1; putchar ')' in
  fun (t:stree) -> loop t;;

let string_of_stree (t:stree) =
  let buf = Buffer.create 11 in
  output_stree_to_buffer ~buf t;
  Buffer.contents buf;;

let   set_bit ~x ~pos = Z.(x lor (one lsl pos));;
let  test_bit ~x ~pos = Z.testbit x pos;;
let  subsumes  x  y   = z_eq_0 Z.(x land (~! y));;
let       msb (x:Z.t) = Z.numbits x - 1;;

(* generalize get_count
 ==> get_statistics 
        various counts (#nodes of type X/Y/Z: leaves, inner, inner-augmented)
        min_depth
        max_depth
        avg_depth
*)
let get_counts t = 
  let (ci,ct) = (ref 0,ref 0) in
  let rec loop = function
    | E          -> if !ct > 0 then invalid_arg "get_counts"
    | I _        -> incr ci
    | T{s0;s1;_} -> incr ct; loop s0; loop s1 in
  loop t;
  (!ci,!ct);;

let rec f_member (x:Z.t) = function
  | E                    -> None
  | I e                  -> if subsumes e x then Some e else None
  | T{pos;m_and;s0;s1;_} -> if not (subsumes m_and x) then None
                            else match (if test_bit ~x ~pos then f_member x s1 else None) with
                                 | None        -> f_member x s0
                                 | Some _ as r -> r;;

let andmask_of_stree = function
  | E          -> invalid_arg "andmask_of_stree"
  | I x        -> x
  | T{m_and;_} -> m_and   [@@inline];;

let ormask_of_stree = function
  | E         -> invalid_arg "ormask_of_stree"
  | I x       -> x
  | T{m_or;_} -> m_or   [@@inline];;

let make_node ~pos ~s0 ~s1 =
  let m_and = Z.((andmask_of_stree s0) land (andmask_of_stree s1))
  and m_or  = Z. ((ormask_of_stree s0) lor   (ormask_of_stree s1)) in
  T{pos;m_and;m_or;s0;s1}    [@@inline];;
  
let f_remove_subsumed (x:Z.t) =
  let rec loop = function
    | E -> None
    | I e -> if subsumes x e then Some E else None
    | T{pos;m_and;m_or;s0;s1} ->
       if               subsumes x m_and then Some E
       else if     not (subsumes x m_or) then None
       else match ((if test_bit ~x ~pos  then None else loop s0), loop s1) with
            |    None , None    -> None
            |    None , Some E  -> Some s0
            |    None , Some s1 -> Some (make_node ~pos ~s0 ~s1)
            |  Some E , None    -> Some s1
            |  Some E , Some s1 -> Some s1
            | Some s0 , None    -> Some (make_node ~pos ~s0 ~s1)
            | Some s0 , Some E  -> Some s0
            | Some s0 , Some s1 -> Some (make_node ~pos ~s0 ~s1) in
  fun (t:stree) -> t |> loop |> Option.value ~default:t;;

let raw_insert (x:Z.t) =
  let rec loop ~excluded = function
    | E        -> I x
    | I e as t -> incr n_raw_insert;
                  let pos = msb Z.((x lxor e) land (~! excluded)) in
                  let   u = I x in
                  if test_bit ~x ~pos
                  then make_node ~pos ~s0:t ~s1:u
                  else make_node ~pos ~s0:u ~s1:t
    | T{pos;s0;s1;_} -> let excluded = set_bit ~pos ~x:excluded in
                        incr n_raw_inter;
                        if test_bit ~x ~pos
                        then make_node ~pos ~s0 ~s1:(loop ~excluded s1)
                        else make_node ~pos ~s1 ~s0:(loop ~excluded s0) in
  fun (t:stree) -> t |> loop ~excluded:Z.zero;;

let f_insert (x:Z.t) (t:stree) = incr n_insert; t |> f_remove_subsumed x |> raw_insert x;;

(***)


let findextrema_f n test = 
  let fs = ref E in
  let rec traverse_f_dfs m i ~cont =
    if z_eq_0 m then cont ()
    else let msk = Z.(~! (one lsl (msb m))) in
         let   m = Z.(m land msk) in
         let  i0 = Z.(i land msk) in
         eval_node_f i0 m ~cont:(fun () ->
             if z_eq_0 m then cont ()
             else match f_member i !fs with
                  | Some z -> prepare_split_f m i z ~cont
                  | None   -> traverse_f_dfs  m i   ~cont)
  and prepare_split_f m i z ~cont =
    let i_and_m = Z.(i land m) in
    traverse_f_split Z.(i_and_m land z) i Z.(i_and_m land (~! z)) ~cont
  and traverse_f_split m i rest ~cont =
    if z_eq_0 m then cont ()
    else let msk = Z.(~! (one lsl (msb m))) in
         let  i0 = Z.(i land msk)
         and   m = Z.(m land msk) in
         let  m1 = Z.(m lor rest) in
         eval_node_f i0 m1 ~cont:(fun () -> traverse_f_split m i rest ~cont)
  and eval_node_f x b ~cont =
    match f_member x !fs with
    | Some z -> if z_eq_0 b then cont ()
                else prepare_split_f b x z ~cont
    | None   -> if test x
                then
                  (* return x, as an alternative: continue *)
                  (incr n_test_succeeds; cont ())
                
                else (incr n_test_fails;  fs := f_insert x !fs;  traverse_f_dfs b x ~cont) in

  let (v_0s,v_1s) = Z.(zero, (one lsl n) - one) in
  if not (test v_0s) then fs := I v_0s (* corner cases *)
  else if test v_1s  then ()
  else traverse_f_dfs v_1s v_1s ~cont:(fun _ -> ());
  !fs;;

(***)

let main () =
  let fs0 = ref E in
  for i = 1 to Array.length Sys.argv - 1 do
    let x = int_of_string Sys.argv.(i) in 
    let fs1 = f_insert (Z.of_int x) !fs0 in
    Printf.printf "inserting %x into %s\n==> %s\n" x (string_of_stree !fs0) (string_of_stree fs1);
    fs0 := fs1
  done;;

let main2 () = 
  let n = int_of_string Sys.argv.(1) in
  for m = 0 to n+1 do
    Printf.printf "n=%02d, m=%02d: " n m;
    n_test_fails    := 0;
    n_test_succeeds := 0;
    n_insert := 0;
    n_raw_insert := 0;
    n_raw_inter := 0;

    let t0 = Unix.gettimeofday () in
    let fs = findextrema_f n (fun v -> Z.popcount v < m) in
    let t1 = Unix.gettimeofday () in
    let (i_fs,_) = get_counts fs in

    Printf.printf "#tests = %dT + %dF, #insert = %dF (raw = %d vs %d), #fs = %d ... %.2fs\n" !n_test_succeeds !n_test_fails !n_insert !n_raw_insert !n_raw_inter i_fs (t1 -. t0);

    flush_all ();
  done;;

main2();;

