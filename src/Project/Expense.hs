module Project.Expense where
import Data.List.Split
import Debug.Trace
data ExpenseInputError = ExpenseDateError | ExpenseCategoryError | ExpenseDescriptionError | ExpenseAmountError deriving Show

data ExpenseCategory = Food | Transport | Equipment | Software | Office | Other
data ExpenseDate = ExpenseDate {day :: Int, month :: Int, year :: Int} deriving Show
newtype ExpenseDescription = ExpenseDescription String deriving Show
newtype ExpenseAmount = ExpenseAmount Float deriving Show
data ExpenseData = ExpenseData
    {
        id :: String,
        date :: ExpenseDate,
        category :: ExpenseCategory,
        description :: ExpenseDescription,
        amount :: Float
    }
-- TODO: id needs to be its own type auto assigning value programmatically
-- TODO: description needs to be its own type with max 100 characters
-- TODO: amount needs to be its own type or something like that to enforce that its positive and only allowable upto two decimal places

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
        amountStr = show amount
        -- check whether decimal places present
        decimalplacesValidity = if elem '.' amountStr 
            then let
                -- split the amount string and count decimal places
                segments = splitOn "." amountStr
                decimalplaces = segments !! 1
                numDecimalPlaces = length decimalplaces
                valid = if numDecimalPlaces < 2 then True else False
                in valid
            else True
        positivityValidity = amount > 0
        validity = decimalplacesValidity && positivityValidity

parseAmount :: String -> Either ExpenseInputError ExpenseAmount
parseAmount input = returnValue 
    where
        -- TODO implementing readMaybe would be runtime safe
        amount = read input :: Float
        validity = isValidAmount amount
        returnValue = if validity 
            then Right (ExpenseAmount amount) 
            else Left ExpenseAmountError





