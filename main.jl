# TODO: Create a NxN grid with the size of the screen
function draw_grid(A::Matrix{Int64}, generation::Int64)
     print("\x1b[H")  # Move the cursor to the top-left
     println("Generazione ", generation)

     for row in eachrow(A)
          println(join((cell == 1 ? "J" : "·" for cell in row), " "))
     end

     print("\x1b[J")  # Clear old prompts below the grid
     flush(stdout)
end

# TODO: Use GPU acceleration for linear algembra operations
function sum_around(A::Matrix{Int64}, i::Int64, j::Int64)
     # Sum of the neighbors
     rows = max(first(axes(A, 1)), i - 1):min(last(axes(A, 1)), i + 1)
     cols = max(first(axes(A, 2)), j - 1):min(last(axes(A, 2)), j + 1)

     sum(A[r, c] for r in rows for c in cols if (r, c) != (i, j))
end

function play()
     # Test matrix
     # A = [0 0 0;
     #      0 1 0;
     #      0 0 0]
     # TODO: Genrate the matrix using GPU
     A = rand([0, 1], 13, 13)

     B = copy(A)

     generation = 0

     print("\x1b[2J")
     draw_grid(A, generation)
     while true
          # TODO: Use parallelization to execute multiple checks at the time
          for j in axes(A, 1)
               for k in axes(A, 2)
                    neighbors = sum_around(A, j, k)
                    # 4 main conditions of the Game of Life
                    alive = A[j, k] == 1
                    B[j, k] = (neighbors == 3 || (alive && neighbors == 2)) ? 1 : 0
               end
          end

          A, B = B, A
          generation += 1
          # println("Generazione ", generation)
          # display(A)
          draw_grid(A, generation)

          # Checks the results and ask to play again
          extinct = all(iszero, A)
          unchanged = A == B  # B now holds the previous generation

          if extinct || unchanged
               println(extinct ? "You lost. All cells died." : "The grid reached a still life.")
               println("Play again? [y/N]")
               lowercase(strip(readline())) == "y" || break

               A .= rand(0:1, size(A)...)
               generation = 0
          end

          # readline()
          sleep(1)
     end
end

play()
