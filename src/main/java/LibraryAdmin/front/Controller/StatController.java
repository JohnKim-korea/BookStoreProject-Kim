package LibraryAdmin.front.Controller;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import LibraryAdmin.front.service.StatService;

@Controller("statControllerFront")
@RequestMapping("/stat")
public class StatController {
	
	@Autowired
	StatService statService;
	
	@RequestMapping(value = "/storeStat", method=RequestMethod.GET)
	public String getGroupStoreStat(Model model) {
		List<Map<String,String>> storeStat = statService.getGroupStoreStat();
		model.addAttribute("totalCount", statService.getStoreStatCount());
		model.addAttribute("storeStat",storeStat);
		return "front.StoreStat";
	}
}
