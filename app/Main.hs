module Main (main) where
import Lib(
    processExpense
    )
import Data.UUID.V4 (nextRandom) 

main :: IO ()
main = do
    -- putStrLn "Hi, what would you like to do?"
    -- option <- getLine
    -- putStrLn option
    putStrLn "Enter date in dd/mm/yyyy form exactly"
    dateInput <- getLine

    putStrLn "Enter Short description of expense"
    descriptionInput <- getLine


    putStrLn "Enter category of expense"
    categoryInput <- getLine


    putStrLn "Enter Amount"
    amountInput <- getLine

    
    randomUUID <- nextRandom

    processExpense randomUUID dateInput descriptionInput categoryInput amountInput





    

