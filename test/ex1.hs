getSubLists :: [Int] -> Int -> Int -> [Int] -> [[Int]]
getSubLists [] _ _ [] = []
getSubLists [] _ _ subList = [subList]
getSubLists (x:xs) n sum subList
    | subList == [] = getSubLists xs n x [x]
    | x + sum <= n = getSubLists xs n (sum + x) (subList ++ [x])
    | otherwise = subList : getSubLists (x:xs) n 0 []

ex1 :: [Int] -> Int -> [[Int]]
ex1 xs n = getSubLists xs n 0 []
