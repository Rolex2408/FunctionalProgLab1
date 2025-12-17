{-# LANGUAGE OverloadedStrings #-}
module CRUD where

import Database.MySQL.Simple
import Database.MySQL.Simple.QueryResults
import Models
import Data.Maybe
import Data.Time (Day, TimeOfDay)

-- Class for database operations
class DatabaseEntity a where
    -- Get all records
    getAll :: Connection -> IO [a]
    -- Get by ID
    getById :: Connection -> Int -> IO (Maybe a)
    -- Insert new record
    insert :: Connection -> a -> IO Int64
    -- Update existing record
    update :: Connection -> Int -> a -> IO Int64
    -- Delete record
    delete :: Connection -> Int -> IO Int64

-- Instance for Student
instance DatabaseEntity Student where
    getAll conn = query_ conn "SELECT student_id, first_name, last_name, email, phone, group_name, enrollment_date FROM students"
    
    getById conn id = do
        results <- query conn "SELECT student_id, first_name, last_name, email, phone, group_name, enrollment_date FROM students WHERE student_id = ?" (Only id)
        return $ if null results then Nothing else Just (head results)
    
    insert conn (Student _ fn ln em ph gn ed) = do
        execute conn "INSERT INTO students (first_name, last_name, email, phone, group_name, enrollment_date) VALUES (?, ?, ?, ?, ?, ?)"
            (fn, ln, em, ph, gn, ed)
    
    update conn id (Student _ fn ln em ph gn ed) = do
        execute conn "UPDATE students SET first_name = ?, last_name = ?, email = ?, phone = ?, group_name = ?, enrollment_date = ? WHERE student_id = ?"
            (fn, ln, em, ph, gn, ed, id)
    
    delete conn id = execute conn "DELETE FROM students WHERE student_id = ?" (Only id)

-- Instance for Teacher
instance DatabaseEntity Teacher where
    getAll conn = query_ conn "SELECT teacher_id, first_name, last_name, email, phone, department, position FROM teachers"
    
    getById conn id = do
        results <- query conn "SELECT teacher_id, first_name, last_name, email, phone, department, position FROM teachers WHERE teacher_id = ?" (Only id)
        return $ if null results then Nothing else Just (head results)
    
    insert conn (Teacher _ fn ln em ph dept pos) = do
        execute conn "INSERT INTO teachers (first_name, last_name, email, phone, department, position) VALUES (?, ?, ?, ?, ?, ?)"
            (fn, ln, em, ph, dept, pos)
    
    update conn id (Teacher _ fn ln em ph dept pos) = do
        execute conn "UPDATE teachers SET first_name = ?, last_name = ?, email = ?, phone = ?, department = ?, position = ? WHERE teacher_id = ?"
            (fn, ln, em, ph, dept, pos, id)
    
    delete conn id = execute conn "DELETE FROM teachers WHERE teacher_id = ?" (Only id)

-- Instance for Topic
instance DatabaseEntity Topic where
    getAll conn = query_ conn "SELECT topic_id, title, description, teacher_id, subject_area, difficulty_level FROM topics"
    
    getById conn id = do
        results <- query conn "SELECT topic_id, title, description, teacher_id, subject_area, difficulty_level FROM topics WHERE topic_id = ?" (Only id)
        return $ if null results then Nothing else Just (head results)
    
    insert conn (Topic _ title desc tid subj diff) = do
        execute conn "INSERT INTO topics (title, description, teacher_id, subject_area, difficulty_level) VALUES (?, ?, ?, ?, ?)"
            (title, desc, tid, subj, diff)
    
    update conn id (Topic _ title desc tid subj diff) = do
        execute conn "UPDATE topics SET title = ?, description = ?, teacher_id = ?, subject_area = ?, difficulty_level = ? WHERE topic_id = ?"
            (title, desc, tid, subj, diff, id)
    
    delete conn id = execute conn "DELETE FROM topics WHERE topic_id = ?" (Only id)

-- Instance for WorkSchedule
instance DatabaseEntity WorkSchedule where
    getAll conn = query_ conn "SELECT schedule_id, student_id, topic_id, scheduled_date, scheduled_time, status, notes FROM work_schedule"
    
    getById conn id = do
        results <- query conn "SELECT schedule_id, student_id, topic_id, scheduled_date, scheduled_time, status, notes FROM work_schedule WHERE schedule_id = ?" (Only id)
        return $ if null results then Nothing else Just (head results)
    
    insert conn (WorkSchedule _ sid tid sdate stime status notes) = do
        execute conn "INSERT INTO work_schedule (student_id, topic_id, scheduled_date, scheduled_time, status, notes) VALUES (?, ?, ?, ?, ?, ?)"
            (sid, tid, sdate, stime, status, notes)
    
    update conn id (WorkSchedule _ sid tid sdate stime status notes) = do
        execute conn "UPDATE work_schedule SET student_id = ?, topic_id = ?, scheduled_date = ?, scheduled_time = ?, status = ?, notes = ? WHERE schedule_id = ?"
            (sid, tid, sdate, stime, status, notes, id)
    
    delete conn id = execute conn "DELETE FROM work_schedule WHERE schedule_id = ?" (Only id)

-- Instance for TaskCompletion
instance DatabaseEntity TaskCompletion where
    getAll conn = query_ conn "SELECT task_id, student_id, topic_id, task_description, completion_date, status, grade, feedback FROM task_completion"
    
    getById conn id = do
        results <- query conn "SELECT task_id, student_id, topic_id, task_description, completion_date, status, grade, feedback FROM task_completion WHERE task_id = ?" (Only id)
        return $ if null results then Nothing else Just (head results)
    
    insert conn (TaskCompletion _ sid tid desc cdate status grade feedback) = do
        execute conn "INSERT INTO task_completion (student_id, topic_id, task_description, completion_date, status, grade, feedback) VALUES (?, ?, ?, ?, ?, ?, ?)"
            (sid, tid, desc, cdate, status, grade, feedback)
    
    update conn id (TaskCompletion _ sid tid desc cdate status grade feedback) = do
        execute conn "UPDATE task_completion SET student_id = ?, topic_id = ?, task_description = ?, completion_date = ?, status = ?, grade = ?, feedback = ? WHERE task_id = ?"
            (sid, tid, desc, cdate, status, grade, feedback, id)
    
    delete conn id = execute conn "DELETE FROM task_completion WHERE task_id = ?" (Only id)

-- Instance for InformationMaterial
instance DatabaseEntity InformationMaterial where
    getAll conn = query_ conn "SELECT material_id, topic_id, title, material_type, file_path, description, upload_date FROM information_materials"
    
    getById conn id = do
        results <- query conn "SELECT material_id, topic_id, title, material_type, file_path, description, upload_date FROM information_materials WHERE material_id = ?" (Only id)
        return $ if null results then Nothing else Just (head results)
    
    insert conn (InformationMaterial _ tid title mtype fpath desc udate) = do
        execute conn "INSERT INTO information_materials (topic_id, title, material_type, file_path, description, upload_date) VALUES (?, ?, ?, ?, ?, ?)"
            (tid, title, mtype, fpath, desc, udate)
    
    update conn id (InformationMaterial _ tid title mtype fpath desc udate) = do
        execute conn "UPDATE information_materials SET topic_id = ?, title = ?, material_type = ?, file_path = ?, description = ?, upload_date = ? WHERE material_id = ?"
            (tid, title, mtype, fpath, desc, udate, id)
    
    delete conn id = execute conn "DELETE FROM information_materials WHERE material_id = ?" (Only id)

-- Instance for StudentQuestion
instance DatabaseEntity StudentQuestion where
    getAll conn = query_ conn "SELECT question_id, student_id, topic_id, question_text, status FROM student_questions"
    
    getById conn id = do
        results <- query conn "SELECT question_id, student_id, topic_id, question_text, status FROM student_questions WHERE question_id = ?" (Only id)
        return $ if null results then Nothing else Just (head results)
    
    insert conn (StudentQuestion _ sid tid qtext status) = do
        execute conn "INSERT INTO student_questions (student_id, topic_id, question_text, status) VALUES (?, ?, ?, ?)"
            (sid, tid, qtext, status)
    
    update conn id (StudentQuestion _ sid tid qtext status) = do
        execute conn "UPDATE student_questions SET student_id = ?, topic_id = ?, question_text = ?, status = ? WHERE question_id = ?"
            (sid, tid, qtext, status, id)
    
    delete conn id = execute conn "DELETE FROM student_questions WHERE question_id = ?" (Only id)

-- Instance for TeacherAnswer
instance DatabaseEntity TeacherAnswer where
    getAll conn = query_ conn "SELECT answer_id, question_id, teacher_id, answer_text FROM teacher_answers"
    
    getById conn id = do
        results <- query conn "SELECT answer_id, question_id, teacher_id, answer_text FROM teacher_answers WHERE answer_id = ?" (Only id)
        return $ if null results then Nothing else Just (head results)
    
    insert conn (TeacherAnswer _ qid tid atext) = do
        execute conn "INSERT INTO teacher_answers (question_id, teacher_id, answer_text) VALUES (?, ?, ?)"
            (qid, tid, atext)
    
    update conn id (TeacherAnswer _ qid tid atext) = do
        execute conn "UPDATE teacher_answers SET question_id = ?, teacher_id = ?, answer_text = ? WHERE answer_id = ?"
            (qid, tid, atext, id)
    
    delete conn id = execute conn "DELETE FROM teacher_answers WHERE answer_id = ?" (Only id)

