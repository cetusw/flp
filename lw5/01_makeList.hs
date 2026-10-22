
makeList :: Integer -> Int -> Integer -> [Integer]
makeList start count multiple =
    take count [first, first + multiple ..]
  where
    first = start + (multiple - start `mod` multiple) `mod` multiple

main :: IO ()
main = do
    putStrLn "Введите начальное значение:"
    start <- readLn

    putStrLn "Введите количество элементов:"
    count <- readLn

    putStrLn "Введите кратность:"
    multiple <- readLn

    if count < 0 || multiple <= 0
        then putStrLn "Некорректные параметры"
        else print (makeList start count multiple)
