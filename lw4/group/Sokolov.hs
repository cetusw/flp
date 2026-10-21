module Lab4 (
    mySin,
    myGroup,
    myUnfoldr,
    myMaybe,
    myEither
) where

-- 1. Аналог sin из Prelude
-- Вычисляет синус угла, заданного в радианах, с помощью ряда Тейлора.
mySin :: (Floating a, Ord a) => a -> a
mySin x = helper x x 1 0
  where
    helper x term n acc =
        if abs term < 1e-12
        then acc
        else helper x nextTerm (n + 2) (acc + term)
      where
        nextTerm = term * (-1) * x * x
            / (fromIntegral (n + 1) * fromIntegral (n + 2))

-- mySin x = cos (pi/2 - x)
-- mySin :: Floating a => a -> a
-- mySin x = sum $ take 20 $ zipWith (*) (iterate (* (-x*x)) x) [ 1 / product [1..n] | n <- [1,3..] ]


-- 2. Аналог group из Data.List
-- Группирует подряд идущие одинаковые элементы списка в подсписки.
myGroup :: Eq a => [a] -> [[a]]
myGroup [] = []
myGroup (x:xs) =
    (x : takeWhile (== x) xs) : myGroup (dropWhile (== x) xs)

-- myGroup (x:xs) =
--     let (group, rest) = span (== x) (x:xs)
--     in group : myGroup rest


-- 3. Аналог unfoldr из Data.List
-- Строит список из начального значения («семени»),
-- пока переданная функция возвращает Just.
myUnfoldr :: (b -> Maybe (a, b)) -> b -> [a]
myUnfoldr f b =
    case f b of
        Nothing      -> []
        Just (a, b') -> a : myUnfoldr f b'


-- 4. Аналог maybe из Data.Maybe
-- Если значение — Nothing, возвращает значение по умолчанию,
-- иначе применяет функцию к содержимому Just.
myMaybe :: b -> (a -> b) -> Maybe a -> b
myMaybe def _ Nothing  = def
myMaybe _ f (Just x)   = f x

-- myMaybe def f m =
--     case m of
--         Nothing -> def
--         Just x  -> f x


-- 5. Аналог either из Data.Either
-- Применяет первую функцию к значению Left,
-- вторую функцию — к значению Right.
myEither :: (a -> c) -> (b -> c) -> Either a b -> c
myEither f _ (Left x)  = f x
myEither _ g (Right y) = g y

-- myEither f g e =
--     case e of
--         Left x  -> f x
--         Right y -> g y
