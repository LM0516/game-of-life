using BenchmarkTools
using Random

include("life.jl")

Random.seed!(42)
grid = [10, 100, 1000, 5000]

for i in grid
  println("\nTest with a $(i)x$(i) grid")
  A = rand(0:1, i, i)
  B = similar(A)

  println("\n`step!()` benchmark:")
  @btime step!($A, $B)

  println("\n`sum_around()` benchmark")
  print("Corner cell: ")
  @btime sum_around($A, 1, 1)
  print("Edge cell: ")
  @btime sum_around($A, 1, 2)
  print("Interior cell: ")
  @btime sum_around($A, 2, 2)

  println("-"^40)
end
