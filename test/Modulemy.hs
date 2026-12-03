module Modulemy where

getSubLists :: [Int] -> Int -> Int -> [Int] -> [[Int]]
getSubLists [] _ _ [] = []
getSubLists [] _ _ subList = [subList]
getSubLists (x:xs) n accSum subList
    | subList == [] = getSubLists xs n x [x]
    | x + accSum <= n = getSubLists xs n (accSum + x) (subList ++ [x])
    | otherwise = subList : getSubLists (x:xs) n 0 []

ex1 :: [Int] -> Int -> [[Int]]
ex1 xs n = getSubLists xs n 0 []

getIndexies :: [Int] -> [Int] -> Int -> [Int]
getIndexies [] _ _ = []
getIndexies _ [] _ = []
getIndexies (x:xs) (y:ys) index 
    | odd (x + y) = index : getIndexies xs ys (index + 1)
    | otherwise = getIndexies xs ys (index + 1)

ex3 :: [Int] -> [Int] -> [Int]
ex3 xs ys = getIndexies xs ys 0 