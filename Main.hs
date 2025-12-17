{-# LANGUAGE OverloadedStrings #-}
module Main where

import Database
import Models
import CRUD
import Database.MySQL.Simple
import Data.Maybe
import Data.Time
import System.IO

-- Main menu
mainMenu :: IO String
mainMenu = do
    putStrLn "\n=== Individual Work of Department with Students ==="
    putStrLn "1. Students"
    putStrLn "2. Teachers"
    putStrLn "3. Topics"
    putStrLn "4. Work Schedule"
    putStrLn "5. Task Completion"
    putStrLn "6. Information Materials"
    putStrLn "7. Student Questions"
    putStrLn "8. Teacher Answers"
    putStrLn "0. Exit"
    putStr "Choose an option: "
    hFlush stdout
    getLine

-- Student menu
studentMenu :: Connection -> IO ()
studentMenu conn = do
    putStrLn "\n=== Students Management ==="
    putStrLn "1. List all students"
    putStrLn "2. Get student by ID"
    putStrLn "3. Add new student"
    putStrLn "4. Update student"
    putStrLn "5. Delete student"
    putStrLn "0. Back to main menu"
    putStr "Choose an option: "
    hFlush stdout
    choice <- getLine
    case choice of
        "1" -> do
            students <- getAll conn :: IO [Student]
            mapM_ print students
            studentMenu conn
        "2" -> do
            putStr "Enter student ID: "
            hFlush stdout
            id <- readLn
            student <- getById conn id :: IO (Maybe Student)
            case student of
                Just s -> print s
                Nothing -> putStrLn "Student not found"
            studentMenu conn
        "3" -> do
            putStr "First name: "
            hFlush stdout
            fn <- getLine
            putStr "Last name: "
            hFlush stdout
            ln <- getLine
            putStr "Email: "
            hFlush stdout
            em <- getLine
            putStr "Phone (optional): "
            hFlush stdout
            ph <- getLine
            putStr "Group (optional): "
            hFlush stdout
            gn <- getLine
            let student = Student Nothing fn ln em (if null ph then Nothing else Just ph) (if null gn then Nothing else Just gn) Nothing
            insert conn student
            putStrLn "Student added successfully"
            studentMenu conn
        "4" -> do
            putStr "Enter student ID to update: "
            hFlush stdout
            id <- readLn
            putStr "First name: "
            hFlush stdout
            fn <- getLine
            putStr "Last name: "
            hFlush stdout
            ln <- getLine
            putStr "Email: "
            hFlush stdout
            em <- getLine
            putStr "Phone (optional): "
            hFlush stdout
            ph <- getLine
            putStr "Group (optional): "
            hFlush stdout
            gn <- getLine
            let student = Student Nothing fn ln em (if null ph then Nothing else Just ph) (if null gn then Nothing else Just gn) Nothing
            update conn id student
            putStrLn "Student updated successfully"
            studentMenu conn
        "5" -> do
            putStr "Enter student ID to delete: "
            hFlush stdout
            id <- readLn
            delete conn id :: IO Int64
            putStrLn "Student deleted successfully"
            studentMenu conn
        "0" -> return ()
        _ -> do
            putStrLn "Invalid option"
            studentMenu conn

-- Teacher menu
teacherMenu :: Connection -> IO ()
teacherMenu conn = do
    putStrLn "\n=== Teachers Management ==="
    putStrLn "1. List all teachers"
    putStrLn "2. Get teacher by ID"
    putStrLn "3. Add new teacher"
    putStrLn "4. Update teacher"
    putStrLn "5. Delete teacher"
    putStrLn "0. Back to main menu"
    putStr "Choose an option: "
    hFlush stdout
    choice <- getLine
    case choice of
        "1" -> do
            teachers <- getAll conn :: IO [Teacher]
            mapM_ print teachers
            teacherMenu conn
        "2" -> do
            putStr "Enter teacher ID: "
            hFlush stdout
            id <- readLn
            teacher <- getById conn id :: IO (Maybe Teacher)
            case teacher of
                Just t -> print t
                Nothing -> putStrLn "Teacher not found"
            teacherMenu conn
        "3" -> do
            putStr "First name: "
            hFlush stdout
            fn <- getLine
            putStr "Last name: "
            hFlush stdout
            ln <- getLine
            putStr "Email: "
            hFlush stdout
            em <- getLine
            putStr "Phone (optional): "
            hFlush stdout
            ph <- getLine
            putStr "Department (optional): "
            hFlush stdout
            dept <- getLine
            putStr "Position (optional): "
            hFlush stdout
            pos <- getLine
            let teacher = Teacher Nothing fn ln em (if null ph then Nothing else Just ph) (if null dept then Nothing else Just dept) (if null pos then Nothing else Just pos)
            insert conn teacher
            putStrLn "Teacher added successfully"
            teacherMenu conn
        "4" -> do
            putStr "Enter teacher ID to update: "
            hFlush stdout
            id <- readLn
            putStr "First name: "
            hFlush stdout
            fn <- getLine
            putStr "Last name: "
            hFlush stdout
            ln <- getLine
            putStr "Email: "
            hFlush stdout
            em <- getLine
            putStr "Phone (optional): "
            hFlush stdout
            ph <- getLine
            putStr "Department (optional): "
            hFlush stdout
            dept <- getLine
            putStr "Position (optional): "
            hFlush stdout
            pos <- getLine
            let teacher = Teacher Nothing fn ln em (if null ph then Nothing else Just ph) (if null dept then Nothing else Just dept) (if null pos then Nothing else Just pos)
            update conn id teacher
            putStrLn "Teacher updated successfully"
            teacherMenu conn
        "5" -> do
            putStr "Enter teacher ID to delete: "
            hFlush stdout
            id <- readLn
            delete conn id :: IO Int64
            putStrLn "Teacher deleted successfully"
            teacherMenu conn
        "0" -> return ()
        _ -> do
            putStrLn "Invalid option"
            teacherMenu conn

-- Topic menu
topicMenu :: Connection -> IO ()
topicMenu conn = do
    putStrLn "\n=== Topics Management ==="
    putStrLn "1. List all topics"
    putStrLn "2. Get topic by ID"
    putStrLn "3. Add new topic"
    putStrLn "4. Update topic"
    putStrLn "5. Delete topic"
    putStrLn "0. Back to main menu"
    putStr "Choose an option: "
    hFlush stdout
    choice <- getLine
    case choice of
        "1" -> do
            topics <- getAll conn :: IO [Topic]
            mapM_ print topics
            topicMenu conn
        "2" -> do
            putStr "Enter topic ID: "
            hFlush stdout
            id <- readLn
            topic <- getById conn id :: IO (Maybe Topic)
            case topic of
                Just t -> print t
                Nothing -> putStrLn "Topic not found"
            topicMenu conn
        "3" -> do
            putStr "Title: "
            hFlush stdout
            title <- getLine
            putStr "Description (optional): "
            hFlush stdout
            desc <- getLine
            putStr "Teacher ID (optional): "
            hFlush stdout
            tidStr <- getLine
            putStr "Subject area (optional): "
            hFlush stdout
            subj <- getLine
            putStr "Difficulty level (optional): "
            hFlush stdout
            diff <- getLine
            let tid = if null tidStr then Nothing else Just (read tidStr)
            let topic = Topic Nothing title (if null desc then Nothing else Just desc) tid (if null subj then Nothing else Just subj) (if null diff then Nothing else Just diff)
            insert conn topic
            putStrLn "Topic added successfully"
            topicMenu conn
        "4" -> do
            putStr "Enter topic ID to update: "
            hFlush stdout
            id <- readLn
            putStr "Title: "
            hFlush stdout
            title <- getLine
            putStr "Description (optional): "
            hFlush stdout
            desc <- getLine
            putStr "Teacher ID (optional): "
            hFlush stdout
            tidStr <- getLine
            putStr "Subject area (optional): "
            hFlush stdout
            subj <- getLine
            putStr "Difficulty level (optional): "
            hFlush stdout
            diff <- getLine
            let tid = if null tidStr then Nothing else Just (read tidStr)
            let topic = Topic Nothing title (if null desc then Nothing else Just desc) tid (if null subj then Nothing else Just subj) (if null diff then Nothing else Just diff)
            update conn id topic
            putStrLn "Topic updated successfully"
            topicMenu conn
        "5" -> do
            putStr "Enter topic ID to delete: "
            hFlush stdout
            id <- readLn
            delete conn id :: IO Int64
            putStrLn "Topic deleted successfully"
            topicMenu conn
        "0" -> return ()
        _ -> do
            putStrLn "Invalid option"
            topicMenu conn

-- Main loop
mainLoop :: Connection -> IO ()
mainLoop conn = do
    choice <- mainMenu
    case choice of
        "1" -> do
            studentMenu conn
            mainLoop conn
        "2" -> do
            teacherMenu conn
            mainLoop conn
        "3" -> do
            topicMenu conn
            mainLoop conn
        "0" -> do
            putStrLn "Goodbye!"
            close conn
        _ -> do
            putStrLn "Invalid option"
            mainLoop conn

-- Main function
main :: IO ()
main = do
    putStrLn "Connecting to database..."
    conn <- connectDB defaultConfig
    putStrLn "Connected successfully!"
    mainLoop conn

