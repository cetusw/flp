module Lab4 where

import Data.Ord (comparing)
import Data.Set
import Data.Char

-- Data.List.maximumBy
-- Функция поиска максимального элемента в списке по заданной функции сравнения двух элементов
myMaximumBy :: (a -> a -> Ordering) -> [a] -> a
myMaximumBy _ [x] = x
myMaximumBy func (x:y:xs) = 
  if (func x y == GT) 
  then myMaximumBy func (x : xs) 
  else myMaximumBy func (y : xs)

-- Data.List.any
-- Функция, которая проверяет наличие элемента в списке, соответствующего определенному условию
myAny :: (a -> Bool) -> [a] -> Bool
myAny _ [] = False
myAny func (x:xs)
    | func x = True
    | otherwise = myAny func xs

-- Data.Set.lookupGT
-- Функция поиска наименьшего элемента в множестве, которое при этом больше исходного (поданного на вход)
myLookupGT :: Ord a => a -> Set a -> Maybe a
myLookupGT x set = findGTlist (Data.Set.toList set)
    where    
        findGTlist [] = Nothing
        findGTlist (y:ys) =
            if y > x
            then Just y
            else findGTlist ys

-- Data.List.span
-- Функция, которая возвращает кортеж из двух списков: разделение происходит при проходе с головы, в момент, когда встречен элемент, который не соответствует условию (он попадет во второй список)      
mySpan :: (a -> Bool) -> [a] -> ([a], [a])
mySpan _ [] = ([], [])
mySpan p list = (takeWhile p list, dropWhile p list)

-- Data.Char.toUpper
-- Функция перевода символьного элемента, представляющего латинский алфавит, в верхний регистр, при условии, что символ находится в нижнем регистре
myToUpper :: Char -> Char
myToUpper x
    | x >= 'a' && x <= 'z' = chr (ord x - 32)
    | otherwise = x
    
main :: IO ()
main = do
  putStrLn "=== myMaximumBy ==="
  print $ myMaximumBy (comparing length) ["cat", "elephant", "dog"]
  print $ myMaximumBy compare [3, 1, 4, 1, 5, 9, 2, 6]
  print $ myMaximumBy (comparing Data.Char.toUpper) "HelloWorld"

  putStrLn "=== myAny ==="
  print $ myAny even []
  print $ myAny even [1, 3, 5, 7]
  print $ myAny (> 10) [1, 2, 3, 11, 4]

  putStrLn "=== myLookupGT ==="
  print $ myLookupGT 3 (fromList [1, 2, 5, 6, 7, 4])
  print $ myLookupGT 10 (fromList [1, 2, 3])
  print $ myLookupGT 0 (fromList [1, 2, 3])

  putStrLn "=== mySpan ==="
  print $ mySpan (< 1) ([1, 2, 5, 6, 7, 4])
  print $ mySpan (< 5) [1, 2, 3, 4, 5, 6, 7]
  print $ mySpan even [2, 4, 6, 1, 8, 10]

  putStrLn "=== myToUpper ==="
  print $ Prelude.map myToUpper ['0'..'z']
  print $ Prelude.map myToUpper "hello, world!"
  print $ Prelude.map myToUpper "ABC123xyz"