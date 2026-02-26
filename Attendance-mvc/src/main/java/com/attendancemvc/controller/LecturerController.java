package com.attendancemvc.controller;

import com.attendancemvc.model.Lecturer;
import com.attendancemvc.service.DepartmentService;
import com.attendancemvc.service.LecturerService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/lecturers")
public class LecturerController {

    private final LecturerService lecturerService;
    private final DepartmentService departmentService;

    public LecturerController(LecturerService lecturerService, DepartmentService departmentService) {
        this.lecturerService = lecturerService;
        this.departmentService = departmentService;
    }

    @GetMapping
    public String list(Model model) {
        model.addAttribute("lecturers", lecturerService.getAllLecturers());
        return "lecturers/list";
    }

    @GetMapping("/new")
    public String showForm(Model model) {
        model.addAttribute("lecturer", new Lecturer());
        model.addAttribute("departments", departmentService.getAllDepartments());
        return "lecturers/form";
    }

    @PostMapping("/save")
    public String save(@ModelAttribute Lecturer lecturer) {
        lecturerService.saveLecturer(lecturer);
        return "redirect:/lecturers";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Integer id, Model model) {
        model.addAttribute("lecturer", lecturerService.getLecturerById(id));
        model.addAttribute("departments", departmentService.getAllDepartments());
        return "lecturers/form";
    }

    @PostMapping("/update")
    public String update(@ModelAttribute Lecturer lecturer) {
        lecturerService.updateLecturer(lecturer);
        return "redirect:/lecturers";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Integer id) {
        lecturerService.deleteLecturer(id);
        return "redirect:/lecturers";
    }
}
