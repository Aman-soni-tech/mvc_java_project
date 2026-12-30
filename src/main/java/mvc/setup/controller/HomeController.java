package mvc.setup.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import mvc.setup.model.User;
@Controller
public class HomeController {

	@RequestMapping("/home")
	public String home()
	{
		System.out.println("this is our home page");
		
		return "index";	
	}
	
	@RequestMapping(path="/register", method = RequestMethod.GET)
	public String registration(@ModelAttribute User user ,Model model)
	{
	
		return "success";
	}	
	
	
//	@RequestMapping(path="/register", method = RequestMethod.GET)
//	public String registration(HttpServletRequest request)
//	{
//		String full=request.getParameter("fullname");
//		String username=request.getParameter("username");
//		String password=request.getParameter("password");
//		
//		User user=new User();
//		
//		user.setFullname(full);
//		user.setUsername(username);
//		user.setPassword(password);	
//		System.out.println(user);
//		return "success";
//	}
}
