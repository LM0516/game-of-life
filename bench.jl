using BenchmarkTools

include("life.jl")

grid = [10, 100, 1000, 5000]

for i in grid
  println("\nTest with a $(i)x$(i) grid")
  A = rand(0:1, i, i)
  B = similar(A)

  println("\n`step!()` benchmark:")
  @btime step!($A, $B)

  println("\n`sum_around()` benchmark")
  @btime sum_around($A, 1, 1) # Corner cell
  @btime sum_around($A, 1, 2) # Edge cell
  @btime sum_around($A, 2, 2) # Interior cell

  println("-"^40)
end
