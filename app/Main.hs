module Main (main) where
import Lib(
    parseDateString,
    parseDescription,
    parseAmount
    ) 
main :: IO ()
main = do
    -- putStrLn "Hi, what would you like to do?"
    -- option <- getLine
    -- putStrLn option
    -- putStrLn "Enter date in dd/mm/yyyy form exactly"
    -- dateInput <- getLine
    -- let result = parseDateString dateInput
    -- putStrLn (show result)

    -- putStrLn "Enter Short description of expense"
    -- descriptionInput <- getLine
    -- let parsedDescription = parseDescription descriptionInput
    -- putStrLn (show parsedDescription) 

    putStrLn "Enter Amount"
    amountInput <- getLine
    let parsedAmount = parseAmount amountInput
    putStrLn (show parsedAmount)
    

