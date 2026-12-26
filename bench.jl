using BenchmarkTools

include("life.jl")

A = rand(0:1, 10, 10)
B = similar(A)

@btime step!($A, $B)
