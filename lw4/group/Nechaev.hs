module Lab4 where

import qualified Data.Map as Map
import qualified Data.Set as Set

-- Data.List.partition :: (a -> Bool) -> [a] -> ([a], [a])
-- Возвращает 2 списка:
-- 1-ый список из элементов удовлетворяющих предикату,
-- 2-ой - не удовлетворяющих предикату
myPartition :: (a -> Bool) -> [a] -> ([a], [a])
myPartition p xs = foldr step ([], []) xs
  where
    step x ~(yes, no)
        | p x       = (x : yes, no)
        | otherwise = (yes, x : no)

myPartition' :: (a -> Bool) -> [a] -> ([a], [a])
myPartition' p = foldr (\x ~(yes, no) -> if p x then (x:yes, no) else (yes, x:no)) ([], [])

myPartitionRec :: (a -> Bool) -> [a] -> ([a], [a])
myPartitionRec _ [] = ([], [])
myPartitionRec p (x:xs)
    | p x       = (x : yes, no)
    | otherwise = (yes, x : no)
  where
    (yes, no) = myPartitionRec p xs

-- Data.List.isPrefixOf :: Eq a => [a] -> [a] -> Bool
-- Является ли первый список префиксом второго
-- (элементы первого списка совпадают с началом второго, по порядку)
myIsPrefixOf :: Eq a => [a] -> [a] -> Bool
myIsPrefixOf [] _          = True
myIsPrefixOf _ []          = False
myIsPrefixOf (x:xs) (y:ys) = x == y && myIsPrefixOf xs ys

-- Data.List.nub :: Eq a => [a] -> [a]
-- Удаляет дублирующиеся элементы из списка, оставляет только первые вхождения элемента
myNub :: Eq a => [a] -> [a]
myNub []     = []
myNub (x:xs) = x : myNub (filter (/= x) xs)

myNubFoldl :: Eq a => [a] -> [a]
myNubFoldl = foldl (\acc x -> if x `elem` acc then acc else acc ++ [x]) []

-- Data.Map.findWithDefault :: Ord k => a -> k -> Map k a -> a
-- Позволяет безопасно получить значение из карты по ключу,
-- возвращая значение по умолчанию, если ключ не найден
myFindWithDefault :: Ord k => a -> k -> Map.Map k a -> a
myFindWithDefault def k m =
    case Map.lookup k m of
        Just val -> val
        Nothing  -> def

-- Data.Set.union :: Ord a => Set a -> Set a -> Set a
-- Выполняет объединение двух множеств (Set a)
-- и возвращает новое множество, содержащее все элементы,
-- которые есть хотя бы в одном из исходных множеств.
-- При равных элементах остаётся элемент из первого множества
mySetUnion :: Ord a => Set.Set a -> Set.Set a -> Set.Set a
mySetUnion x y = foldr Set.insert y (Set.toList x)