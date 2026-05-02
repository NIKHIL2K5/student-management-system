package com.example.studentapp.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.example.studentapp.entity.Student;
import com.example.studentapp.service.StudentService;

@Controller
public class StudentController {

    @Autowired
    private StudentService service;

    // READ
    @GetMapping("/students")
    public String listStudents(Model model) {
        model.addAttribute("students", service.getAllStudents());
        return "students";
    }

    // CREATE FORM
    @GetMapping("/students/add")
    public String showForm(Model model) {
        model.addAttribute("student", new Student());
        return "add-student";
    }

    // SAVE
   @PostMapping("/students/save")
public String saveStudent(@ModelAttribute Student student, Model model) {
    try {
        service.saveStudent(student);
        return "redirect:/students";
    } catch (Exception e) {
        model.addAttribute("error", "Failed to save student");
        return "error-page";
    }
}

    // UPDATE FORM
    @GetMapping("/students/edit/{id}")
    public String editStudent(@PathVariable Long id, Model model) {
        model.addAttribute("student", service.getStudentById(id));
        return "edit-student";
    }

    // UPDATE SAVE
    @PostMapping("/students/update")
public String updateStudent(@ModelAttribute Student student, Model model) {
    try {
        service.saveStudent(student);
        return "redirect:/students";
    } catch (Exception e) {
        model.addAttribute("error", "Failed to update student");
        return "error-page";
    }
}

}