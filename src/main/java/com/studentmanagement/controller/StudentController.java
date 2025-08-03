package com.studentmanagement.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

import com.studentmanagement.entities.Student;
import com.studentmanagement.service.StudentService;

@Controller
public class StudentController {

	@Autowired
	private StudentService studentService;
	
	// Show Add student from.............
	@GetMapping("/add")
	public String addStudent(Model model) {
		model.addAttribute("student",new Student());
   
		return "addStudent"; // addStudent.jsp
	}
	
	// Show all students ............
	@GetMapping("/students")
	public String getAllStudent(Model model){
		List<Student> list = studentService.getAllStudent();
		model.addAttribute("students",list);
		return "index"; // index.jsp
	}
	
	// save new students.....
	@PostMapping("/save")
	public String saveStudent(@ModelAttribute Student student) {
		studentService.addStudent(student);
		return "redirect:/students";
	}
	
	//show edit form
	@GetMapping("/edit/{id}")
	public String editStudent(@PathVariable int id,Model model) {
		Student student = studentService.getById(id);
		model.addAttribute("student",student);
		return "editStudent"; //editStudent.jsp
	}
	
	//update student......
	@PostMapping("/update")
	public String updateStudent(@ModelAttribute Student student) {
		studentService.updateStudent(student);  //save work from both add and update
		return "redirect:/students";
	}
	
	// delete student
	@GetMapping("/delete/{id}")
	public String deleteStudent(@PathVariable int id) {
		studentService.deleteStudent(id);
		return "redirect:/students";
	}
}
