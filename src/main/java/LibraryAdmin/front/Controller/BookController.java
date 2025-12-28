package LibraryAdmin.front.Controller;

import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import LibaryAdmin.admin.Config.PageNavigator;
import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.common.model.BooksVO;
import LibaryAdmin.common.model.MemberVO;
import LibaryAdmin.common.model.PurChaseVO;
import LibraryAdmin.front.service.BookService;
import LibraryAdmin.front.service.KaKaoService;

@Controller
@RequestMapping("/book")
public class BookController {
	
	@Autowired
	BookService bookService;
	
	@Autowired
	KaKaoService kakaoService;
	
	
	@RequestMapping(value = "/bookList",method=RequestMethod.GET)
	public String getFrontBookList(Model model,@ModelAttribute("searchVO") BaseSearchVO vo) {
		System.out.println("searchQuery : " +vo.getSearchQuery());
		int totalCount = bookService.totalCountByFrontBooks(vo);
		List<BooksVO> dataList = bookService.getFrontBookList(vo);	
		vo.setTotalCount(totalCount);
		
		String param = "pageUnit=" + vo.getPageUnit() + "&swr="+vo.isSwr()+
				   (StringUtils.isNotEmpty(vo.getQ()) ? "&q=" + vo.getQ() : "") +
				   (StringUtils.isNotEmpty(vo.getQw()) ? "&qw=" + vo.getQw() : "")+
				   (StringUtils.isNotEmpty(vo.getGubun()) ? "&gubun=" + vo.getGubun() : "")+
				   (StringUtils.isNotEmpty(vo.getGubun2()) ? "&gubun2=" + vo.getGubun2() : "")+
				   (StringUtils.isNotEmpty(vo.getGubun3()) ? "&gubun3=" + vo.getGubun3() : "")+
				   (StringUtils.isNotEmpty(vo.getSearchQuery()) ? "&searchQuery=" + URLEncoder.encode(vo.getSearchQuery(), StandardCharsets.UTF_8) : "");
		
		model.addAttribute("gubunList",bookService.getFrontGubunList());
		model.addAttribute("gubun2List",(StringUtils.isNotEmpty(vo.getGubun())) ? bookService.getFrontGubun2List(vo):null);
		model.addAttribute("gubun3List",(StringUtils.isNotEmpty(vo.getGubun()) && StringUtils.isNotEmpty(vo.getGubun2())) ? bookService.getFrontGubun3List(vo):null);
		model.addAttribute("totalCount",totalCount);
		model.addAttribute("dataList",dataList);
		if(StringUtils.isNotEmpty(vo.getSearchQuery())) {
			model.addAttribute("swrQuery", 
				    vo.getSearchQuery()
				        .replaceAll("(\\w+) LIKE CONCAT\\('%', '(.*?)', '%'\\)", "$1: $2")
				        .replace(" OR ", " OR "));
		}
		
	    model.addAttribute("pageing", 
	    	PageNavigator.generatePageNavigator_front(
		    		vo.getPage(),
		    		totalCount,
		    		param,
		    		vo.getPageUnit(),
		    		vo.getTotalPage()));
		
		return "front.BookList";
	}
	
	
	@RequestMapping(value = "/bookView", method=RequestMethod.GET)
	@ResponseBody
	public BooksVO getFrontBookView(Model model,@RequestParam(value="id")String id) {
		System.out.println("id = " + id);
		BooksVO bookVO = bookService.selectOneByBook(id);
		return bookVO;
	}
	
	@RequestMapping(value = "/paymentPage", method = RequestMethod.GET)
	public String paymentPage(@RequestParam(value = "result", defaultValue = "cancel") String result,
	                          @RequestParam(value = "pg_token", defaultValue = "") String pg_token,
	                          @RequestParam(value = "id",required = false) String id, 
	                          @RequestParam(value = "size" ,defaultValue = "0") int size,
	                          @RequestParam(value = "order_id",required = false) String order_id,
	                          @RequestParam(value = "user_id",required = false) String user_id,
	                          @RequestParam(value = "payMethod",required = false) String payMethod,
	                          @RequestParam(value = "refund_result",required = false) String refund_result,
	                          HttpServletRequest request, Model model,
	                          HttpSession session) throws IOException {
	  
	    if ("cancel".equals(result)) {
	    	model.addAttribute("result", result);
	 	    return "front.payment";
	    }
	    
	    Map<String, Object> map = new HashMap<>();
	    if("refund".equals(result) &&StringUtils.isNoneEmpty(refund_result)) { // 환불
	    	map.put("refund_result", refund_result);
	    	model.addAttribute("result", result);
	 	    model.addAttribute("dataMap", map);
	 	    return "front.payment";
	    }
	    
	    Cookie[] cookies = request.getCookies();
	    MemberVO member = (MemberVO) session.getAttribute("member");
	    String tid = null;

	    // 쿠키에서 tid 추출
	    if (cookies != null) {
	        for (Cookie cookie : cookies) {
	            if ("tid".equals(cookie.getName())) {
	                tid = cookie.getValue();
	                break;
	            }
	        }
	    }

	    if ("fail".equals(result)) {
	        map.put("error", "결제에 실패하였습니다.");
	        result = "fail";
	    }else {
	        try {
	            // 결제 상태를 먼저 확인
	            boolean paymentApproved = kakaoService.checkPaymentStatus(pg_token, tid, order_id, user_id);
	            if (paymentApproved) {
	                map = bookService.bookPurChase(id, size, member, payMethod,tid);
	                if (map.containsKey("bsuccess")) {
	                    result = "success";
	                } else {
	                    result = "fail";
	                }
	            } else {
	                result = "fail";
	            }

	        } catch (Exception e) {
	            map.put("error", e.getMessage());
	            result = "fail";
	        }
	    }
	    
	    
	    model.addAttribute("result", result);
	    model.addAttribute("dataMap", map);
	    return "front.payment";
	}

	@RequestMapping(value = "/goRefund", method = RequestMethod.POST)
	@ResponseBody
	public Map<String, Object> goRefund(@RequestParam(value = "pid") String pid) {
	    Map<String, Object> responseMap = new HashMap<>();
	    PurChaseVO vo = bookService.selectOneByPurChase(pid);
	    responseMap = kakaoService.KaKaoReFund(vo);
	    
	    if ("success".equals(responseMap.get("refund_result"))) {
	        bookService.updatePurChaseRefund(pid);
	        bookService.updateRefundBook(pid); // 책 +수량
	    }
	    
	    String redirectURL = "http://localhost:8080/book/paymentPage?result=" 
	                         + responseMap.get("result") 
	                         + "&refund_result=" 
	                         + responseMap.get("refund_result");
	    responseMap.put("redirectURL", redirectURL);
	    return responseMap;
	}



	
	@RequestMapping(value = "/goKaKaoPay", method = RequestMethod.GET)
	@ResponseBody
	public Map<String, Object> goKaKaoPay(@RequestParam(value = "id") String id, @RequestParam(value = "size") int size ,HttpSession session) {
	    Map<String, Object> responseMap = new HashMap<>();
	    MemberVO member = (MemberVO) session.getAttribute("member");
	    responseMap = kakaoService.KaKaoPayConnect(id, size, member);
	    return responseMap; 
	}
	
	
	@RequestMapping(value = "/myPage/shoppingCart",method=RequestMethod.GET)
	public String ShoppingCartList (Model model,HttpServletRequest req,@ModelAttribute("searchVO") BaseSearchVO vo) throws UnsupportedEncodingException {
		Cookie[] cookies = req.getCookies();
		Cookie shoppingCartCookie = null;
		int totalCount = 0;
		List<BooksVO> dataList = new ArrayList<>();
		if (cookies != null) {
		    for (Cookie cookie : cookies) {
		        if ("shoppingCart".equals(cookie.getName())) { // 쿠키 값을 가져옴
		        	shoppingCartCookie = cookie;
		            String cartValue = cookie.getValue(); 
		            String decodedValue = URLDecoder.decode(cartValue, "UTF-8");
		            String replaceValue = decodedValue.replace("[", "").replace("]", "").replace("\"", "");
		            vo.setGubun4(replaceValue);              
		            break;
		        }
		    }
		}
		
		if (shoppingCartCookie != null) {
			totalCount = bookService.totalCountByFrontBooks(vo);
			dataList = bookService.getFrontBookList(vo);	
		}
		vo.setTotalCount(totalCount);
		String param = "pageUnit=" + vo.getPageUnit() +
				   (StringUtils.isNotEmpty(vo.getQ()) ? "&q=" + vo.getQ() : "") +
				   (StringUtils.isNotEmpty(vo.getQw()) ? "&qw=" + vo.getQw() : "");
		
		model.addAttribute("totalCount",totalCount);
		model.addAttribute("dataList",dataList);
	    model.addAttribute("pageing", 
	    	PageNavigator.generatePageNavigator_front(
		    		vo.getPage(),
		    		totalCount,
		    		param,
		    		vo.getPageUnit(),
		    		vo.getTotalPage()));
	    
		return "front.CartList";
	}
	
}
