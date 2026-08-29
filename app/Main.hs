module Main (main) where
import Lib(
    parseDateString,
    parseCategory,
    parseDescription,
    parseAmount
    )
import Data.UUID (UUID)
import Data.UUID.V4 (nextRandom) 

main :: IO ()
main = do
    -- putStrLn "Hi, what would you like to do?"
    -- option <- getLine
    -- putStrLn option
    putStrLn "Enter date in dd/mm/yyyy form exactly"
    dateInput <- getLine
    let result = parseDateString dateInput
    putStrLn (show result)

    putStrLn "Enter Short description of expense"
    descriptionInput <- getLine
    let parsedDescription = parseDescription descriptionInput
    putStrLn (show parsedDescription) 

    putStrLn "Enter category of expense"
    categoryInput <- getLine
    let parsedCategory= parseCategory categoryInput
    putStrLn (show parsedCategory) 

    putStrLn "Enter Amount"
    amountInput <- getLine
    let parsedAmount = parseAmount amountInput
    putStrLn (show parsedAmount)
    
    -- randomUUID <- nextRandom




    

