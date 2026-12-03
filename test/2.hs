import Modulemy

ex_1  = do
   print(ex1 [1,2,5,3,6,5,8,6,10] 6)
   print(ex1 [1,2,4,1,3,1,1,6,10] 6)

-- ex_2  = do 
--     print(ex2 3)

ex_3  = do 
    print(ex3 [1,2,3,4,5,6,7,8] [1,2,3,4,5,6,7,8])
    print(ex3 [1,2,3,4,5] [2,4,7,6,5])
    print(ex3 [1,2,3,4,5,6,7,8] [2,3,4,5,6,7,8,9])
  
-- ex_4  = do     
--       ex4 "input.txt" "out.txt"
--       contents <- readFile "out.txt"
--       putStr contents

    
main = do

    startIO <- getLine
    case startIO of 
        "ex1" -> ex_1 
        -- "ex2" -> ex_2
        "ex3" -> ex_3
        -- "ex4" -> ex_4

                    