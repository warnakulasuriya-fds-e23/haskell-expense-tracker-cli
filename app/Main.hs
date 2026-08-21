module Main (main) where
import Lib(isValidDate) 
main :: IO ()
main = do
    -- putStrLn "Hi, what would you like to do?"
    -- option <- getLine
    -- putStrLn option
    putStrLn "Enter day?"
    input <- getLine
    let day = read input :: Int
    putStrLn "Enter month?"
    input <- getLine
    let month = read input :: Int
    putStrLn "Enter year?"
    input <- getLine
    let year = read input :: Int
    putStr "validity: "
    let validity = isValidDate day month year
    let output = show validity
    putStrLn output
    

