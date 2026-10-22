import System.Environment (getArgs)
import Data.Char (isSpace)
import Data.List (isInfixOf)
import Text.Read (readMaybe)

showFile :: FilePath -> IO ()
showFile fileName = do
    contents <- readFile fileName
    let numbered = zipWith
            (\n line -> show n ++ ". " ++ line)
            [1 :: Int ..] (lines contents)
    putStr (unlines numbered)

addLine :: FilePath -> IO ()
addLine fileName = do
    putStrLn "Введите новую строку:"
    newLine <- getLine
    appendFile fileName (newLine ++ "\n")

removeLine :: FilePath -> IO ()
removeLine fileName = do
    showFile fileName
    putStrLn "Введите номер удаляемой строки:"
    input <- getLine

    contents <- readFile fileName
    let fileLines = lines contents

    case readMaybe input :: Maybe Int of
        Just n | n >= 1 && n <= length fileLines -> do
            let remaining = take (n - 1) fileLines
                         ++ drop n fileLines
            writeFile fileName (unlines remaining)
        _ -> putStrLn "Некорректный номер строки"

copyFiltered :: FilePath -> (String -> Bool) -> IO ()
copyFiltered source predicate = do
    putStrLn "Введите имя нового файла:"
    destination <- getLine

    if source == destination
        then putStrLn "Имена файлов должны различаться"
        else do
            contents <- readFile source
            let result = filter predicate (lines contents)
            writeFile destination (unlines result)
            putStrLn "Фильтрация завершена"
    
menu :: FilePath -> IO ()
menu fileName = do
    putStrLn "\nСписок доступных операций:"
    putStrLn "1. Просмотр"
    putStrLn "2. Добавление"
    putStrLn "3. Удаление строки"
    putStrLn "4. Копирование непустых строк"
    putStrLn "5. Копирование строк по подстроке"
    putStrLn "0. Выход"

    command <- getLine

    case command of
        "1" -> showFile fileName
        "2" -> addLine fileName
        "3" -> removeLine fileName
        "4" -> copyFiltered fileName (not . all isSpace)
        "5" -> do
            putStrLn "Введите искомую подстроку:"
            substring <- getLine
            copyFiltered fileName (isInfixOf substring)
        "0" -> return ()
        _   -> putStrLn "Неизвестная команда"

    if command == "0"
        then return ()
        else menu fileName

main :: IO ()
main = do
    args <- getArgs

    case args of
        [fileName] -> menu fileName
        _ -> putStrLn "Использование: runghc 03_fileManager.hs input.txt"
