{-# LANGUAGE OverloadedStrings #-}
module Database where

import Database.MySQL.Simple
import Database.MySQL.Simple.QueryResults
import Database.MySQL.Simple.Result
import Control.Monad
import Data.Text (Text)
import qualified Data.Text as T

-- Database connection configuration
data DBConfig = DBConfig
    { dbHost :: String
    , dbPort :: Int
    , dbUser :: String
    , dbPassword :: String
    , dbDatabase :: String
    }

-- Default database configuration
defaultConfig :: DBConfig
defaultConfig = DBConfig
    { dbHost = "localhost"
    , dbPort = 3306
    , dbUser = "root"
    , dbPassword = "password"
    , dbDatabase = "department_students_db"
    }

-- Connect to database
connectDB :: DBConfig -> IO Connection
connectDB config = connect defaultConnectInfo
    { connectHost = dbHost config
    , connectPort = fromIntegral $ dbPort config
    , connectUser = dbUser config
    , connectPassword = dbPassword config
    , connectDatabase = dbDatabase config
    }

-- Execute a query and return results
executeQuery :: (QueryResults r) => Connection -> Query -> [Action] -> IO [r]
executeQuery conn query params = query conn query params

-- Execute an update/insert/delete
executeUpdate :: Connection -> Query -> [Action] -> IO Int64
executeUpdate conn query params = execute conn query params

