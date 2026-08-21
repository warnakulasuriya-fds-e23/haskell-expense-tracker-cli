module Main (main) where

main :: IO ()
main = do
    putStrLn "Hi, what would you like to do?"
    option <- getLine
    putStrLn option

