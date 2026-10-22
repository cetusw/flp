
import System.Environment (getArgs)
import Data.Char (isPunctuation)

replacePunctuation :: Char -> String -> String
replacePunctuation replacement = map replace
  where
    replace char
        | isPunctuation char = replacement
        | otherwise = char

copyFile :: FilePath -> FilePath -> Char -> IO ()
copyFile source destination replacement = do
    contents <- readFile source
    writeFile destination (replacePunctuation replacement contents)
    putStrLn "Копирование завершено"

readReplacement :: IO (Maybe Char)
readReplacement = do
    putStrLn "Введите символ замены:"
    input <- getLine

    case input of
        [char] -> return (Just char)
        _ -> return Nothing

main :: IO ()
main = do
    args <- getArgs

    case args of
        [source, destination]
            | source == destination ->
                putStrLn "Имена файлов должны различаться"
            | otherwise -> do
                replacement <- readReplacement

                case replacement of
                    Just char -> copyFile source destination char
                    Nothing -> putStrLn "Необходимо ввести один символ"

        _ -> putStrLn "Использование: runghc 02_replacePunctuation.hs input.txt output.txt"
