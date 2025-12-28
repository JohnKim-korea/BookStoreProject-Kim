package LibraryAdmin.front.Controller;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import LibaryAdmin.common.model.MemberVO;
import LibraryAdmin.front.service.FreeBoardService;
import LibraryAdmin.front.service.LoginService;
import LibraryAdmin.front.service.StoreService;

@Controller
public class MainController {
	
	@Autowired
	StoreService storeService;
	
	@Autowired
	FreeBoardService boardService;

	
	@RequestMapping(value = {"/","/home"}, method=RequestMethod.GET)
	public String frontHome(HttpServletRequest request,HttpServletResponse response,Model model,HttpSession session) {
		MemberVO member = (MemberVO) session.getAttribute("member");
		if(member != null) {
			System.out.println("주소 : " + member.getADDRESS());
			System.out.println("닉네임 : " + member.getNICKNAME());
		}
		
		model.addAttribute("selectTop10Board",boardService.selectTop10Board());
		model.addAttribute("selectTop2Board",boardService.selectTop2Board());
		model.addAttribute("getNoticeTop10",storeService.getNoticeTop10());
		model.addAttribute("getSuggestBook", storeService.getSuggestBooks());	
		model.addAttribute("getNoticeTop5",storeService.getNoticeTop5());
		return "front.home";
	}
}
