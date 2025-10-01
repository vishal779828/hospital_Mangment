package com.nt.cntroller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class Signincntroller {

@RequestMapping("/signupform")
public String signinform() {
		return "signupform";
}


}
