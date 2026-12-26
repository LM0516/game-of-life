using BenchmarkTools

include("life.jl")

rows, cols = displaysize(stdout)
A = rand(0:1, 10, 10)
B = similar(A)

@btime step!($A, $B)

