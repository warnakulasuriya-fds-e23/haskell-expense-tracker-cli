module Project.Expense where
import Data.List.Split
import Debug.Trace
import Data.UUID (UUID)
import Data.UUID.V4 (nextRandom)
import System.Exit
data ExpenseInputError = ExpenseDateError | ExpenseCategoryError | ExpenseDescriptionError | ExpenseAmountError deriving Show

data ExpenseCategory = Food | Transport | Equipment | Software | Office | Other deriving Show
data ExpenseDate = ExpenseDate {day :: Int, month :: Int, year :: Int} deriving Show
newtype ExpenseDescription = ExpenseDescription String deriving Show
newtype ExpenseAmount = ExpenseAmount Float deriving Show
newtype ExpenseId = ExpenseId UUID
data ExpenseData = ExpenseData
    {
        uuid :: UUID,
        date :: ExpenseDate,
        category :: ExpenseCategory,
        description :: ExpenseDescription,
        amount :: ExpenseAmount
    } deriving Show
-- TODO: id needs to be its own type auto assigning value programmatically

isValidDate :: Int -> Int -> Int -> Bool
isValidDate date month year = validity
    where
        -- TODO: improve date validity checking using external libraries (gregorian calendar based date verification)
        dateValidity =  31 >= date && date > 0
        monthValidity = 12 >= month && month > 0
        yearValidity = 10000 > year && year > 1000
        validity = dateValidity && monthValidity && yearValidity

parseDateString :: String -> Either ExpenseInputError ExpenseDate
parseDateString input = let 
    -- TODO: Try to use external library or regex to make parsing more elegant.
    inputLength = length input
    lengthValidity = inputLength == 10
    returnValue = if lengthValidity 
        then (\inputString -> let
            -- expecting dd/mm/yyyy format
            dayStr = take 2 inputString
            dayInt = read dayStr :: Int
            monthStr = drop 3 (take 5 inputString)
            monthInt = read monthStr :: Int
            yearStr = drop 6 inputString
            yearInt = read yearStr :: Int
            returnValue = if (isValidDate dayInt monthInt yearInt) 
                then Right ExpenseDate {day = dayInt, month = monthInt, year = yearInt }
                else Left ExpenseDateError
        in returnValue ) input
        else Left ExpenseDateError
    in returnValue

parseCategory :: String -> ExpenseCategory
parseCategory input
    | input `elem` ["Food", "food"] = Food
    | input `elem` ["Transport", "transport"] = Food
    | input `elem` ["Equipment", "equipment"] = Food
    | input `elem` ["Software", "software"] = Food
    | input `elem` ["Office", "office"] = Food
    | otherwise = Other

isValidDescryption :: String -> Bool
isValidDescryption descriptionStr = let
    descriptionLength = length descriptionStr
    returnValue = descriptionLength < 100
    in returnValue

parseDescription :: String -> Either ExpenseInputError ExpenseDescription
parseDescription input = returnValue 
    where
        validity = isValidDescryption input
        returnValue = if validity 
            then Right (ExpenseDescription input)
            else Left ExpenseDescriptionError

isValidAmount :: Float -> Bool
isValidAmount amount = validity 
    where
        validity = amount > 0

roundAmount :: Float -> Float
-- Rounds to two decimal places
roundAmount amount  = fromInteger (round (amount * 100))/ 100 

parseAmount :: String -> Either ExpenseInputError ExpenseAmount
parseAmount input = returnValue 
    where
        -- TODO implementing readMaybe would be runtime safe
        amount = read input :: Float
        roundedAmount = roundAmount amount
        validity = isValidAmount roundedAmount
        returnValue = if validity 
            then Right (ExpenseAmount amount) 
            else Left ExpenseAmountError


groupExpenseData :: UUID -> ExpenseDate -> ExpenseCategory -> ExpenseDescription -> ExpenseAmount -> ExpenseData
groupExpenseData uuid date category description amount = ExpenseData
            {
                uuid = uuid,
                date = date ,
                category = category,
                description = description,
                amount = amount
            }

exitDueToExpenseError:: ExpenseInputError -> IO a
exitDueToExpenseError error = do
    -- QUESTION: what does the $ in following statement do?
    putStrLn $ "ExpenseInputError: " ++ (show error)
    exitFailure

processExpense :: UUID -> String -> String -> String -> String -> IO ()
processExpense uuid dateStr categoryStr descriptionStr amountStr = do
    let parsedDate = parseDateString dateStr
    dateValue <- case parsedDate of 
        Left error -> exitDueToExpenseError error
        Right date -> pure date

    let categoryValue = parseCategory categoryStr

    let parsedDescription = parseDescription descriptionStr
    descriptionValue <- case parsedDescription of 
        Left error -> exitDueToExpenseError error
        Right description -> pure description

    let parsedAmount = parseAmount amountStr
    amountValue <- case parsedAmount of 
        Left error -> exitDueToExpenseError error
        Right amount -> pure amount
    
    let expenseData = groupExpenseData uuid dateValue categoryValue descriptionValue amountValue
    putStrLn (show expenseData)







