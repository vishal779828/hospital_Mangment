package com.nt.cntroller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.nt.dao.DoctorDao;
import com.nt.entity.DoctorEntity;

@Controller
public class homecntroller {
	
  @Autowired
	private DoctorDao dao;
	
	@RequestMapping("/")
	public String index() {
	return "index";
}
	

@RequestMapping("/hrlogin")
public String hrlogin() {
	return"hrlogin";
}

@RequestMapping("/home")
public String home() {
return "home";
}


@RequestMapping("/add-doctor")
public String adddata()  {
	 return "adddoctor";
}

@RequestMapping("/adddoctor")
public String adddoctor( @ModelAttribute DoctorEntity doc,Model model) {
	

boolean addded = dao.add(doc);
if(addded) {
	model.addAttribute("message","record is added");
	return"message";
}
else {
	model.addAttribute("errormessage","not add the record");
}
return "error";
}

@RequestMapping("/select_doctor")
public String selectDoctorForm() {
    return "select";
}

@RequestMapping("/select")
public String selectDoctor(@RequestParam int id, Model model) {
    DoctorEntity doc = dao.selectDoctor(id);
    if (doc == null) {
        model.addAttribute("errormessage", "Record not found");
        return "error"; 
    } else {
        model.addAttribute("doc"
        		, doc);
        return "display";
    }
}


@RequestMapping("/select_all")
public String selectAll(Model model) {
    List<DoctorEntity> list = dao.selectAll();
    model.addAttribute("doctors", list);
    return "displayall";
}




@RequestMapping("/delete")
public String delete(@RequestParam int id,Model model) {
	boolean delete = dao.delete(id);
	if(delete) {
		model.addAttribute("message", "recrd delete success");
		return"message";
	} else {
		model.addAttribute("errormessage", "record not delete");
		return"error";
	}
	
}

@RequestMapping("/update")
public String update() {
    return "update";
}

@RequestMapping("/updatedata")
public String update(@RequestParam int id,
        @RequestParam String name,
        @RequestParam String contact,
        @RequestParam String experience,
        @RequestParam String degree,
        @RequestParam String speciality,
        @RequestParam int fee, Model model) {
    boolean update = dao.update(id, name, contact, experience, degree, speciality, fee);
    if (update) {
        model.addAttribute("message", "Update successful");
        return "message";
    } else {
        model.addAttribute("errorMessage", "Update not successful");
        return "error";
    }
}



}





