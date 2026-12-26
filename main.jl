include("life.jl")

function draw_grid(A::Matrix{Int64}, generation::Int64)
     print("\x1b[H")  # Move the cursor to the top-left
     println("Generazione ", generation)

     for row in eachrow(A)
          println(join((cell == 1 ? "J" : "·" for cell in row), " "))
     end

     print("\x1b[J")  # Clear old prompts below the grid
     flush(stdout)
end

function play()
     # Test matrix
     # A = [0 0 0;
     #      0 1 0;
     #      0 0 0]
     # TODO: Genrate the matrix using GPU
     rows, cols = displaysize(stdout)
     A = rand(0:1, max(1, rows - 2), max(1, cols ÷ 2)) # Full-screen rectangular grid

     B = similar(A)

     generation = 0

     print("\x1b[2J")
     draw_grid(A, generation)
     while true
          step!(A, B)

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
