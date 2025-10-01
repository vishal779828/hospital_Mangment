package com.nt.cntroller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.nt.dao.PatientDao;
import com.nt.entity.PatientEntity;

@Controller
public class Drcntrol {
	
	
	@Autowired
	private PatientDao dao;
	
	@RequestMapping("/doctor")
	public String doctor() {
	return"doctorhome";
}
	
	 

	    @RequestMapping("/add-patient")
	    public String addPatientForm() {
	        return "addpatient";
	    }

	    @RequestMapping("/addpatient")
	    public String addPatient(@ModelAttribute PatientEntity pati, Model model) {
	        boolean added = dao.add(pati);
	        if (added) {
	            model.addAttribute("message", "Record is added");
	            return "message";
	        } else {
	            model.addAttribute("errormessage", "Failed to add the record");
	            return "error";
	        }
	    }
	    @RequestMapping("/get-patient")
	    public String getPatientForm() {
	        return "getpatient";
	    }

	    @RequestMapping("/getpatient")
	    public String getPatient(@RequestParam("id") int id, Model model) {
	        PatientEntity patient = dao.getByIgetByIdd(id);
	        if (patient != null) {
	            model.addAttribute("patient", patient);
	            return "Patientdisplay";
	        } else {
	            model.addAttribute("errormessage", "Patient not found");
	            return "error";
	        }
	    }
	    @RequestMapping("/selectallpatient")
	    public String selectAll(Model model) {
	        List<PatientEntity> list = dao.selectAllPatients();
	        model.addAttribute("patients", list); 
	        return "Patientsalldisplay"; 
	    }
	    
	    @RequestMapping("/deletepatient")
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
	    
	    
	    @RequestMapping("/update_patient")
	    public String update() {
	        return "updatePatient";
	    }

	    @RequestMapping("/updatepatient")
	    public String updatedata( @RequestParam String name, @RequestParam String contact, @RequestParam String address, @RequestParam String gender, @RequestParam int age, @RequestParam String allergy,@RequestParam int id, Model model) {
	        boolean update = dao.uptadepatient( name, contact, address, gender, age, allergy,id);
	        if (update) {
	            model.addAttribute("message", "Update successful");
	            return "redirect:/selectallpatient";
	        } else {
	            model.addAttribute("errorMessage", "Update not successful");
	            return "error";
	        }
	    }
}

