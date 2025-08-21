type node = {
  x : int;
  y : int;
  g : int; (* coût du début jusqu'à ce noeud *)
  h : int; (* heuristique jusqu'à la cible *)
  f : int; (* g + h *)
  parent : node option;
}

let manhattan a b =
  abs (a.x - b.x) + abs (a.y - b.y)

let neighbors node grid_size =
  let moves = [ (0,1); (1,0); (0,-1); (-1,0) ] in
  List.filter (fun (dx,dy) ->
    let nx = node.x + dx in
    let ny = node.y + dy in
    nx >= 0 && ny >= 0 && nx < grid_size && ny < grid_size
  ) moves
  |> List.map (fun (dx,dy) ->
    { x = node.x + dx; y = node.y + dy; g = 0; h = 0; f = 0; parent = None }
  )

let rec find_in_list pred = function
  | [] -> None
  | x::xs -> if pred x then Some x else find_in_list pred xs

let a_star start goal grid_size =
  let open_set = ref [start] in
  let closed_set = ref [] in

  let rec loop () =
    match !open_set with
    | [] -> None
    | _ ->
      let current = List.hd (List.sort (fun a b -> compare a.f b.f) !open_set) in
      if current.x = goal.x && current.y = goal.y then
        Some current
      else begin
        open_set := List.filter (fun n -> n.x <> current.x || n.y <> current.y) !open_set;
        closed_set := current :: !closed_set;
        let ns = neighbors current grid_size in
        List.iter (fun neighbor ->
          if find_in_list (fun n -> n.x = neighbor.x && n.y = neighbor.y) !closed_set = None then
            let tentative_g = current.g + 1 in
            let in_open = find_in_list (fun n -> n.x = neighbor.x && n.y = neighbor.y) !open_set in
            if in_open = None || tentative_g < neighbor.g then
              let h = manhattan neighbor goal in
              let new_node = { neighbor with g = tentative_g; h; f = tentative_g + h; parent = Some current } in
              open_set := new_node :: (List.filter (fun n -> n.x <> neighbor.x || n.y <> neighbor.y) !open_set)
        ) ns;
        loop ()
      end
  in
  loop ()

(* Exemple d'utilisation *)
let () =
  let grid_size = 5 in
  let start = { x = 0; y = 0; g = 0; h = 0; f = 0; parent = None } in
  let goal = { x = 4; y = 4; g = 0; h = 0; f = 0; parent = None } in
  match a_star start goal grid_size with
  | None -> print_endline "Pas de chemin trouvé."
  | Some node ->
    let rec print_path n =
      match n.parent with
      | None -> Printf.printf "(%d,%d)\n" n.x n.y
      | Some p -> print_path p; Printf.printf "(%d,%d)\n" n.x n.y
    in
    print_path node