#= 
Save the results in a `CSV` so I can review the changes and see the progress.
First plot:
- X-axis: Grid size, logarithmic scale.
- Y-axis: MCUPS.
- Lines: Different implementations.

Second plot:
- X-axis: Optimization.
- Y-axis: Speedup.
- Bars: Different grid sizes.

Third plot:
- X-axis: Git commits, in chronological order.
- Y-axis: MCUPS.
- Lines: Different grid sizes.

In the future implement a CI that updates the graph in the readme if the
benchmarks are above a certain threshold.

Julia packages:
- BenchmarkTools.jl: Collect measurements
- CSV.jl: Read and write CSV files
- DataFrames.jl: Organize and analyze results
- Plots.jl: Visualize results
=#

using BenchmarkTools
using Random

include("life.jl")

Random.seed!(42)
grid = [10, 100, 1000, 5000]

for i in grid
  println("\nTest with a $(i)x$(i) grid")
  A = rand(0:1, i, i)
  B = similar(A)

  # TODO: Change `@btime` to `@benchmark`
  println("\n`step!()` benchmark:")
  @btime step!($A, $B)

  println("\n`sum_around()` benchmark")
  print("Corner cell: ")
  @btime sum_around($A, 1, 1)
  print("Edge cell: ")
  @btime sum_around($A, 1, 2)
  print("Interior cell: ")
  @btime sum_around($A, 2, 2)

  # TODO: Implement MCUPS for each iteration
  # MCUPS = rows×columns / time in seconds×10⁶
  # the time in seconds is calculated using `benchmark`.
  # NOTE: `benchmark` measure the time in nanoseconds (multiply the time by 1000).

  println("-"^40)
end
