package com.nt.cntroller;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.nt.dao.LoginDao;
@Controller
public class logincntroller {
	
	@Autowired
	private LoginDao dao;
	
	

	@RequestMapping( "/login-form" )
	public String loginform() {
		return "login";
	}

	@RequestMapping(value = "/login-user")
	public String login(HttpSession session, @RequestParam String username, @RequestParam String password, @RequestParam String role, Model model) {
	    boolean validationResult = dao.loginValidation(username, password, role);

	    if (validationResult) {
	        session.setAttribute("loginUser", username);
	        if ("hr".equals(role)) {
	            return "home";
	        } else if ("doctor".equals(role)) {
	            return "doctorhome";
	        } else {
	           
	            return "login";
	        }
	    } else {
	        model.addAttribute("errorMsg", "Invalid Username OR Password");
	        return "login";
	    }
	}
	
	
	}




