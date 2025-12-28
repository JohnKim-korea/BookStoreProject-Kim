package LibaryAdmin.admin.Controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
//import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import LibaryAdmin.admin.model.AdminLogVO;
import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.admin.service.AdminLogService;

import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.web.authentication.logout.SecurityContextLogoutHandler;


@Controller
@RequestMapping("/admin")
public class adminController {
	// AdminUserVO adminVO = AdminUserVO.getCurrentAdminUser(); 어드민VO 사용할때 이런식으로 쓰시오
	
	@Autowired
	AdminLogService adminLogService;
	
	@RequestMapping(value = {"/","/home"}, method=RequestMethod.GET)
	public String adminHome(HttpServletRequest request,Model model) {
		BaseSearchVO vo = new BaseSearchVO();
		List<AdminLogVO> dataList = adminLogService.getByAdminLog(vo);	    
		model.addAttribute("dataList", dataList);
		return "admin.home";
	}
		
	@RequestMapping(value = "/login",method=RequestMethod.GET)
	public String login(@RequestParam(value = "error",required = false) boolean error,
						Model model,HttpServletRequest request,HttpServletResponse response) {
		if(error) model.addAttribute("error_messege",request.getParameter("message"));	
		return "admin.login";
	}
	
	@RequestMapping("/logout")
	public String logout(HttpServletRequest request, HttpServletResponse response) {
	   
//		HttpSession session = request.getSession(false);
//	    
//	    if (session != null) {
//	        session.removeAttribute("SPRING_SECURITY_CONTEXT");
//	    }
		
		Authentication auth = SecurityContextHolder.getContext().getAuthentication();

	    if (auth != null) {
	        new SecurityContextLogoutHandler().logout(request, response, auth);
	    } // 2025-12-28 추가

	    return "redirect:/admin/login";
	}



}
