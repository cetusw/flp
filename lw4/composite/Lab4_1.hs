module Lab4_1 (
    -- Prelude
    mySin,
    -- Data.List
    myGroup,
    myUnfoldr,
    myPartition,
    myPartition',
    myPartitionRec,
    myIsPrefixOf,
    myNub,
    myNubFoldl,
    myIntersperse,
    myMaximumBy,
    myAny,
    mySpan,
    -- Data.Maybe
    myMaybe,
    -- Data.Either
    myEither,
    -- Data.Char
    myDigitToInt,
    myToUpper,
    -- Data.Function
    myOn,
    -- Data.Map
    myFindWithDefault,
    myMember,
    myMember2,
    -- Data.Set
    mySetUnion,
    myIsSubsetOf,
    myLookupGT
) where

import Data.Char (ord, chr)
import qualified Data.Map as Map
import qualified Data.Set as Set


-- =====================================================================
-- Prelude
-- =====================================================================

-- Аналог sin из Prelude
-- Вычисляет синус угла, заданного в радианах, с помощью ряда Тейлора.
mySin :: (Floating a, Ord a) => a -> a
mySin x = go x 1 0
  where
    go term n acc
        | abs term < 1e-12 = acc
        | otherwise        = go nextTerm (n + 2) (acc + term)
      where
        nextTerm = -term * x * x / (fromIntegral (n + 1) * fromIntegral (n + 2))
-- mySin x = cos (pi / 2 - x)
-- mySin :: Floating a => a -> a
-- mySin x = sum $ take 20 $ zipWith (*) (iterate (* (-x*x)) x) [ 1 / product [1..n] | n <- [1,3..] ]


-- =====================================================================
-- Data.List
-- =====================================================================

-- Аналог group из Data.List
-- Группирует подряд идущие одинаковые элементы списка в подсписки.
myGroup :: Eq a => [a] -> [[a]]
myGroup []     = []
myGroup (x:xs) = (x : takeWhile (== x) xs) : myGroup (dropWhile (== x) xs)
-- myGroup (x:xs) =
--     let (group, rest) = span (== x) (x:xs)
--     in group : myGroup rest

-- Аналог unfoldr из Data.List
-- Строит список из начального значения («семени»),
-- пока переданная функция возвращает Just.
myUnfoldr :: (b -> Maybe (a, b)) -> b -> [a]
myUnfoldr f b = case f b of
    Nothing      -> []
    Just (a, b') -> a : myUnfoldr f b'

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

-- Data.List.intersperse :: a -> [a] -> [a]
-- Вставляет указанный элемент между соседними элементами списка.
myIntersperse :: a -> [a] -> [a]
myIntersperse _ []       = []
myIntersperse _ [x]      = [x]
myIntersperse sep (x:xs) = x : sep : myIntersperse sep xs

-- Data.List.maximumBy
-- Функция поиска максимального элемента в списке по заданной функции сравнения двух элементов
myMaximumBy :: (a -> a -> Ordering) -> [a] -> a
-- добавить ошибку для пустого списка
myMaximumBy _ [x] = x
myMaximumBy func (x:y:xs) =
    if func x y == GT
    then myMaximumBy func (x : xs)
    else myMaximumBy func (y : xs)

-- Data.List.any
-- Функция, которая проверяет наличие элемента в списке, соответствующего определенному условию
myAny :: (a -> Bool) -> [a] -> Bool
myAny _ [] = False
myAny func (x:xs)
    | func x    = True
    | otherwise = myAny func xs

-- Data.List.span
-- Функция, которая возвращает кортеж из двух списков: разделение происходит при проходе с головы, в момент, когда встречен элемент, который не соответствует условию (он попадет во второй список)
mySpan :: (a -> Bool) -> [a] -> ([a], [a])
mySpan _ []   = ([], [])
mySpan p list = (takeWhile p list, dropWhile p list)


-- =====================================================================
-- Data.Maybe
-- =====================================================================

-- Аналог maybe из Data.Maybe
-- Если значение — Nothing, возвращает значение по умолчанию,
-- иначе применяет функцию к содержимому Just.
myMaybe :: b -> (a -> b) -> Maybe a -> b
myMaybe def _ Nothing  = def
myMaybe _ f (Just x)   = f x
-- myMaybe def f m = case m of
--     Nothing -> def
--     Just x  -> f x


-- =====================================================================
-- Data.Either
-- =====================================================================

-- Аналог either из Data.Either
-- Применяет первую функцию к значению Left,
-- вторую функцию — к значению Right.
myEither :: (a -> c) -> (b -> c) -> Either a b -> c
myEither f _ (Left x)  = f x
myEither _ g (Right y) = g y
-- myEither f g e = case e of
--     Left x  -> f x
--     Right y -> g y


-- =====================================================================
-- Data.Char
-- =====================================================================

-- Data.Char.digitToInt :: Char -> Int
-- Преобразует символ цифры в число. Причём работает не только с '0'..'9', но и с шестнадцатеричными 'a'..'f' и 'A'..'F'.
myDigitToInt :: Char -> Int
myDigitToInt c
    | c >= '0' && c <= '9' = ord c - ord '0'
    | c >= 'a' && c <= 'f' = ord c - ord 'a' + 10
    | c >= 'A' && c <= 'F' = ord c - ord 'A' + 10
    | otherwise = error "Not a digit"

-- Data.Char.toUpper
-- Функция перевода символьного элемента, представляющего латинский алфавит, в верхний регистр, при условии, что символ находится в нижнем регистре
myToUpper :: Char -> Char
myToUpper x
    | x >= 'a' && x <= 'z' = chr (ord x - 32)
    | otherwise            = x


-- =====================================================================
-- Data.Function
-- =====================================================================

-- Data.Function.on :: (b -> b -> c) -> (a -> b) -> a -> a -> c
-- Позволяет сначала преобразовать два значения функцией g, а затем сравнить или обработать результаты функцией f.
myOn :: (b -> b -> c) -> (a -> b) -> a -> a -> c
myOn f g x y = f (g x) (g y)


-- =====================================================================
-- Data.Map
-- =====================================================================

-- Data.Map.findWithDefault :: Ord k => a -> k -> Map k a -> a
-- Позволяет безопасно получить значение из карты по ключу,
-- возвращая значение по умолчанию, если ключ не найден
myFindWithDefault :: Ord k => a -> k -> Map.Map k a -> a
myFindWithDefault def k m =
    case Map.lookup k m of
        Just val -> val
        Nothing  -> def

-- Data.Map.member :: Ord k => k -> Map k a -> Bool
-- Проверяет, существует ли ключ в Map.
myMember :: Eq k => k -> Map.Map k a -> Bool
myMember key m = any (\(k, _) -> k == key) (Map.toList m)

-- Алтернативный вариант реализации Data.Map.member
myMember2 :: Ord k => k -> Map.Map k a -> Bool
myMember2 key m =
    case Map.lookup key m of
        Just _  -> True
        Nothing -> False


-- =====================================================================
-- Data.Set
-- =====================================================================

-- Data.Set.union :: Ord a => Set a -> Set a -> Set a
-- Выполняет объединение двух множеств (Set a)
-- и возвращает новое множество, содержащее все элементы,
-- которые есть хотя бы в одном из исходных множеств.
-- При равных элементах остаётся элемент из первого множества
mySetUnion :: Ord a => Set.Set a -> Set.Set a -> Set.Set a
mySetUnion x y = foldr Set.insert y (Set.toList x)

-- Data.Set.isSubsetOf :: Ord a => Set a -> Set a -> Bool
-- Проверяет, является ли одно множество подмножеством другого.
myIsSubsetOf :: Ord a => Set.Set a -> Set.Set a -> Bool
myIsSubsetOf a b =
    all (`Set.member` b) (Set.toList a)

-- Data.Set.lookupGT
-- Функция поиска наименьшего элемента в множестве, которое при этом больше исходного (поданного на вход)
myLookupGT :: Ord a => a -> Set.Set a -> Maybe a
myLookupGT x set = findGTlist (Set.toList set)
  where
    findGTlist [] = Nothing
    findGTlist (y:ys) =
        if y > x
        then Just y
        else findGTlist ys
