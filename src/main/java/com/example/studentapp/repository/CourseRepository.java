package com.example.studentapp.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.example.studentapp.entity.Student;
import com.example.studentapp.entity.Course;

public interface CourseRepository extends JpaRepository<Course, Long> {

    @Query("SELECT s FROM Student s JOIN s.courses c WHERE c.title = :title")
    List<Student> findStudentsByCourseTitle(String title);
}