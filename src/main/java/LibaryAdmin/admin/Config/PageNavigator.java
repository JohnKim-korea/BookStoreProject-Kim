package LibaryAdmin.admin.Config;

public class PageNavigator {

	public static String generatePageNavigator(int page, int totalCount, String param, int pageUnit) { 
	    StringBuilder pageing = new StringBuilder();

	    // 총 페이지 수 계산
	    int totalPages = (int) Math.ceil((double) totalCount / pageUnit);
	    int currentPage = page;

	    // 시작 페이지와 끝 페이지 번호 계산
	    int startPage = ((currentPage - 1) / pageUnit) * pageUnit + 1;
	    int endPage = Math.min(startPage + pageUnit - 1, totalPages);
	    
	    pageing.append("<nav aria-label=\"Page navigation\">\n");
	    pageing.append("<ul class=\"pagination justify-content-center\">\n");

	    // 이전 페이지 블록이 있을 경우 '이전' 버튼 추가
	    if (startPage > 1) {
	        pageing.append("<li class=\"page-item\">\n");
	        pageing.append("<a class=\"page-link\" href=\"?page=").append(startPage - 1)
	                .append("&").append(param).append("\" aria-label=\"Previous\">\n");
	        pageing.append("<span aria-hidden=\"true\">&laquo;</span>\n");
	        pageing.append("</a>\n");
	        pageing.append("</li>\n");
	    }

	    // 페이지 번호 생성
	    for (int i = startPage; i <= endPage; i++) {
	        if (i == currentPage) {
	            pageing.append("<li class=\"page-item active\"><span class=\"page-link\">").append(i).append("</span></li>\n");
	        } else {
	            pageing.append("<li class=\"page-item\"><a class=\"page-link\" href=\"?page=").append(i)
	                    .append("&").append(param).append("\">").append(i).append("</a></li>\n");
	        }
	    }

	    // 다음 페이지 블록이 있을 경우 '다음' 버튼 추가
	    if (endPage < totalPages) {
	        pageing.append("<li class=\"page-item\">\n");
	        pageing.append("<a class=\"page-link\" href=\"?page=").append(endPage + 1)
	                .append("&").append(param).append("\" aria-label=\"Next\">\n");
	        pageing.append("<span aria-hidden=\"true\">&raquo;</span>\n");
	        pageing.append("</a>\n");
	        pageing.append("</li>\n");
	    }

	    pageing.append("</ul>\n");
	    pageing.append("</nav>\n");
	   
	    return pageing.toString();
	}
	
	
	public static String generatePageNavigator_front(int page, int totalCount, String param, int pageUnit,int totalPages) {

	    //int totalPages = (int) Math.ceil((double) totalCount / pageUnit);
		
	    int prevPage = (page > 1) ? page - 1 : 1;
	    int nextPage = (page < totalPages) ? page + 1 : totalPages;

	    StringBuilder pageNav = new StringBuilder();


	    if (page > 1) {
	        pageNav.append("<button class=\"prev-page mr-2\" onclick=\"location.href='?page=")
	               .append(prevPage).append("&").append(param).append("'\">이전 페이지</button>");
	    }

	   
	    pageNav.append("<input type=\"text\" class=\"page-input\" value=\"")
	       .append(page).append("\" id=\"goPage\" oninput=\"if(!/^[0-9]*$/.test(this.value)) this.value='';\" onkeydown=\"if(event.keyCode === 13) handlePageChange('")
	       .append(param).append("');\">");


	    pageNav.append("<span class=\"total-pages mr-2\">/ ").append(totalPages).append("</span>");

	    if (page < totalPages) {
	        pageNav.append("<button class=\"next-page\" onclick=\"location.href='?page=")
	               .append(nextPage).append("&").append(param).append("'\">다음 페이지</button>");
	    }

	    return pageNav.toString();
	}






}

