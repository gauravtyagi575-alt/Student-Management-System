package com.studentmanagement.service;

import java.util.List;

import com.studentmanagement.entities.Student;

public interface StudentService {

	public Student addStudent(Student student);
	public List<Student> getAllStudent();
	public Student getById(int id);
	public void deleteStudent(int id);
	public Student updateStudent(Student student);
}
