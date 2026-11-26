(* Najdłuższy palindrom w pliku 1984.txt.
   Założenia: wielkość liter jest ignorowana, znaki inne niż litery a-z są pomijane
   (spacje, cyfry, interpunkcja). Szukamy palindromu wokół każdego środka (metoda "rozszerzania"). *)

let () =
  let filename = if Array.length Sys.argv > 1 then Sys.argv.(1) else "1984.txt" in
  let ic = open_in_bin filename in
  let raw = really_input_string ic (in_channel_length ic) in
  close_in ic;

  (* Oczyszczenie tekstu: same małe litery *)
  let buf = Buffer.create (String.length raw) in
  String.iter
    (fun c ->
      match c with
      | 'a' .. 'z' -> Buffer.add_char buf c
      | 'A' .. 'Z' -> Buffer.add_char buf (Char.lowercase_ascii c)
      | _ -> ())
    raw;
  let s = Buffer.contents buf in
  let m = String.length s in

  (* Rozszerzanie palindromu od środka (l, r); zwraca zakres [l+1, r-1] *)
  let expand l r =
    let l = ref l and r = ref r in
    while !l >= 0 && !r < m && s.[!l] = s.[!r] do
      decr l;
      incr r
    done;
    (!l + 1, !r - 1)
  in

  let best_l = ref 0 and best_r = ref (-1) in
  let consider (l, r) =
    if r - l > !best_r - !best_l then begin
      best_l := l;
      best_r := r
    end
  in
  for c = 0 to m - 1 do
    consider (expand c c);          (* palindromy nieparzystej długości *)
    if c + 1 < m then consider (expand c (c + 1))  (* parzystej długości *)
  done;

  let len = !best_r - !best_l + 1 in
  Printf.printf "Dlugosc: %d\n" len;
  Printf.printf "Palindrom: %s\n" (String.sub s !best_l len)
