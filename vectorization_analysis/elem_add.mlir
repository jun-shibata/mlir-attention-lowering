#map = affine_map<(d0, d1) -> (d0, d1)>

module {
  func.func @add(
      %A: tensor<8x8xf32>,
      %B: tensor<8x8xf32>)
      -> tensor<8x8xf32> {

    %init = tensor.empty() : tensor<8x8xf32>

    %C = linalg.generic
      {indexing_maps = [#map, #map, #map],
       iterator_types = ["parallel", "parallel"]}
      ins(%A, %B : tensor<8x8xf32>, tensor<8x8xf32>)
      outs(%init : tensor<8x8xf32>) {
    ^bb0(%a: f32, %b: f32, %c: f32):
      %sum = arith.addf %a, %b : f32
      linalg.yield %sum : f32
    } -> tensor<8x8xf32>

    return %C : tensor<8x8xf32>
  }
}
