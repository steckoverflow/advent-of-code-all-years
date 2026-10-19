import gleam/list

pub type Tree {
  Nil
  Node(data: Int, left: Tree, right: Tree)
}

fn add_node(t: Tree, v: Int) -> Tree {
  case t {
    Nil -> Node(data: v, left: Nil, right: Nil)
    Node(d, l, r) if d >= v -> Node(d, add_node(l, v), r)
    Node(d, l, r) if d < v -> Node(d, l, add_node(r, v))
    Node(_, _, _) -> t
  }
}

pub fn to_tree(data: List(Int)) -> Tree {
  list.fold(data, Nil, fn(t, v) { add_node(t, v) })
}

fn sort_tree(t: Tree) -> List(Int) {
  case t {
    Nil -> []
    Node(v, left, right) ->
      list.append(sort_tree(left), [v, ..sort_tree(right)])
  }
}

pub fn sorted_data(data: List(Int)) -> List(Int) {
  to_tree(data) |> sort_tree()
}
