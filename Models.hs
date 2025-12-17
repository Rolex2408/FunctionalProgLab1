{-# LANGUAGE OverloadedStrings #-}
module Models where

import Database.MySQL.Simple
import Database.MySQL.Simple.QueryResults
import Database.MySQL.Simple.Result
import Database.MySQL.Simple.FromRow
import Data.Text (Text)
import qualified Data.Text as T
import Data.Time (Day, TimeOfDay)

-- Student model
data Student = Student
    { studentId :: Maybe Int
    , firstName :: String
    , lastName :: String
    , email :: String
    , phone :: Maybe String
    , groupName :: Maybe String
    , enrollmentDate :: Maybe Day
    } deriving (Show, Eq)

-- Teacher model
data Teacher = Teacher
    { teacherId :: Maybe Int
    , firstName :: String
    , lastName :: String
    , email :: String
    , phone :: Maybe String
    , department :: Maybe String
    , position :: Maybe String
    } deriving (Show, Eq)

-- Topic model
data Topic = Topic
    { topicId :: Maybe Int
    , title :: String
    , description :: Maybe String
    , teacherId :: Maybe Int
    , subjectArea :: Maybe String
    , difficultyLevel :: Maybe String
    } deriving (Show, Eq)

-- Work Schedule model
data WorkSchedule = WorkSchedule
    { scheduleId :: Maybe Int
    , studentId :: Int
    , topicId :: Int
    , scheduledDate :: Day
    , scheduledTime :: Maybe TimeOfDay
    , status :: String
    , notes :: Maybe String
    } deriving (Show, Eq)

-- Task Completion model
data TaskCompletion = TaskCompletion
    { taskId :: Maybe Int
    , studentId :: Int
    , topicId :: Int
    , taskDescription :: String
    , completionDate :: Maybe Day
    , status :: String
    , grade :: Maybe Int
    , feedback :: Maybe String
    } deriving (Show, Eq)

-- Information Material model
data InformationMaterial = InformationMaterial
    { materialId :: Maybe Int
    , topicId :: Int
    , title :: String
    , materialType :: Maybe String
    , filePath :: Maybe String
    , description :: Maybe String
    , uploadDate :: Maybe Day
    } deriving (Show, Eq)

-- Student Question model
data StudentQuestion = StudentQuestion
    { questionId :: Maybe Int
    , studentId :: Int
    , topicId :: Maybe Int
    , questionText :: String
    , status :: String
    } deriving (Show, Eq)

-- Teacher Answer model
data TeacherAnswer = TeacherAnswer
    { answerId :: Maybe Int
    , questionId :: Int
    , teacherId :: Int
    , answerText :: String
    } deriving (Show, Eq)

-- FromRow instances for database models (used by mysql-simple)
instance FromRow Student where
    fromRow = Student <$> field <*> field <*> field <*> field <*> field <*> field <*> field

instance FromRow Teacher where
    fromRow = Teacher <$> field <*> field <*> field <*> field <*> field <*> field <*> field

instance FromRow Topic where
    fromRow = Topic <$> field <*> field <*> field <*> field <*> field <*> field

instance FromRow WorkSchedule where
    fromRow = WorkSchedule <$> field <*> field <*> field <*> field <*> field <*> field <*> field

instance FromRow TaskCompletion where
    fromRow = TaskCompletion <$> field <*> field <*> field <*> field <*> field <*> field <*> field <*> field

instance FromRow InformationMaterial where
    fromRow = InformationMaterial <$> field <*> field <*> field <*> field <*> field <*> field <*> field

instance FromRow StudentQuestion where
    fromRow = StudentQuestion <$> field <*> field <*> field <*> field <*> field

instance FromRow TeacherAnswer where
    fromRow = TeacherAnswer <$> field <*> field <*> field <*> field

