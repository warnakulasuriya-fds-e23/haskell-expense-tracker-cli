module Main (main) where
import Lib(parseDateString) 
main :: IO ()
main = do
    -- putStrLn "Hi, what would you like to do?"
    -- option <- getLine
    -- putStrLn option
    putStrLn "Enter date in mm/dd/yyyy form exactly"
    dateInput <- getLine
    let result = parseDateString dateInput
    putStrLn (show result)
    

