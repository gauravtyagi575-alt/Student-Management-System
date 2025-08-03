package com.studentmanagement.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.studentmanagement.dao.StudentRepository;
import com.studentmanagement.entities.Student;

@Service
public class StudentServiceImp implements StudentService {

	@Autowired
	private StudentRepository studentRepo;
	
	
	// Save the Students............ 
	public Student addStudent(Student s) {
		Student stu = studentRepo.save(s);
		return stu;
	}
	
	// get All the Students........
	public List<Student> getAllStudent(){
		List<Student> list = studentRepo.findAll();
		return list;
	}
	
	// get single student by id............
	
	public Student getById(int id) {
		Student stu = studentRepo.findById(id).orElse(null);
		return stu;
	}
	
	//Update student ................
	public Student updateStudent(Student student) {
	
	  return studentRepo.save(student);
	  
	}
	
	public void deleteStudent(int id) {
		studentRepo.deleteById(id);
	}

	
}
