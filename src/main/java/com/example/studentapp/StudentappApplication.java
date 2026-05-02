package com.example.studentapp;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;
import org.springframework.context.annotation.Bean;
import org.springframework.boot.CommandLineRunner;

import java.util.List;

import com.example.studentapp.entity.Student;
import com.example.studentapp.entity.Course;
import com.example.studentapp.repository.StudentRepository;
import com.example.studentapp.repository.CourseRepository;

@SpringBootApplication
public class StudentappApplication extends SpringBootServletInitializer {

    // 👉 REQUIRED for WAR packaging
    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder application) {
        return application.sources(StudentappApplication.class);
    }

    public static void main(String[] args) {
        SpringApplication.run(StudentappApplication.class, args);
    }

    // ✅ KEEP YOUR DATA LOADER
    @Bean
    CommandLineRunner loadData(StudentRepository studentRepo, CourseRepository courseRepo) {
        return args -> {
            for (int i = 1; i <= 10; i++) {

                Course c = new Course();
                c.setTitle("Course " + i);
                courseRepo.save(c);

                Student s = new Student();
                s.setName("Student " + i);
                s.setEmail("student" + i + "@mail.com");
                s.setCourses(List.of(c));

                studentRepo.save(s);
            }
        };
    }
}