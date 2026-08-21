module Project.Expense where

data ExpenseInputError = ExpenseDateError | ExpenseCategoryError | ExpenseDescriptionError | ExpenseAmountError

data ExpenseCategory = Food | Transport | Equipment | Software | Office | Other
data Date = Date {day :: Int, month :: Int, year :: Int}
data ExpenseData = ExpenseData
    {
        id :: String,
        date :: String,
        category :: ExpenseCategory,
        description :: String,
        amount :: Float
    }
-- TODO: id needs to be its own type auto assigning value programmatically
-- TODO: date needs to be its own type
-- TODO: description needs to be its own type with max 100 characters
-- TODO: amount needs to be its own type or something like that to enforce that its positive and only allowable upto two decimal places

isValidDate :: Int -> Int -> Int -> Bool
isValidDate date month year = validity
    where
        dateValidity =  31 >= date && date > 0
        monthValidity = 12 >= month && month > 0
        yearValidity = 10000 > year && year > 1000
        validity = dateValidity && monthValidity && yearValidity
