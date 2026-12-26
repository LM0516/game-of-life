# TODO: Use GPU acceleration for linear algembra operations
function sum_around(A::Matrix{Int64}, i::Int64, j::Int64)
     # Sum of the neighbors
     rows = max(first(axes(A, 1)), i - 1):min(last(axes(A, 1)), i + 1)
     cols = max(first(axes(A, 2)), j - 1):min(last(axes(A, 2)), j + 1)

     sum(A[r, c] for r in rows for c in cols if (r, c) != (i, j))
end

function step!(A, B)
  # TODO: Use parallelization to execute multiple checks at the time
  for j in axes(A, 1)
        for k in axes(A, 2)
            neighbors = sum_around(A, j, k)
            # 4 main conditions of the Game of Life
            alive = A[j, k] == 1
            B[j, k] = (neighbors == 3 || (alive && neighbors == 2)) ? 1 : 0
        end
  end
end
