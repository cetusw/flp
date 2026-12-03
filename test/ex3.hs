helper :: [Int] -> [Int] -> Int -> [Int]
helper [] _ _ = []
helper _ [] _ = []
helper (x:xs) (y:ys) index 
    | odd (x + y) = index : helper xs ys (index + 1)
    | otherwise = helper xs ys (index + 1)

ex3 :: [Int] -> [Int] -> [Int]
ex3 xs ys = helper xs ys 0 

main :: IO ()
main = do
    print(ex3 [1,2,3,4,5,6,7,8] [1,2,3,4,5,6,7,8])
    print(ex3 [1,2,3,4,5] [2,4,7,6,5])
    print(ex3 [1,2,3,4,5,6,7,8] [2,3,4,5,6,7,8,9])
