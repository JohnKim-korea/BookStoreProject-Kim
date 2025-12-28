package LibaryAdmin.admin.model;

import org.apache.commons.lang3.StringUtils;
import org.apache.ibatis.type.Alias;

@Alias("BaseSearchVO")
public class BaseSearchVO {
   
	private int page = 1;           // 현재 페이지 디폴트 : 1
    private int pageUnit = 10;      // 한 페이지당 보여줄 항목 수
    private String q;    			// 검색어
    private String qw;       		// 검색 타입
    private int rnum; 				// 행번호
    private int totalPage;			// 마지막 페이지
    
    private String gubun;			// 구분1
    private String gubun2;			// 구분2
    private String gubun3;			// 구분3
    private String gubun4;			// 구분4 프론트 단에서 쿠키 값들 담는 그릇으로 사용
    private String gubun5;			// 구분5

    // 페이징에 필요한 계산된 값들
    private int totalCount;          // 전체 항목 수
    private int startRow;            // 시작 항목 번호
    private int endRow;              // 끝 항목 번호
    
    private boolean swr;
    private String searchQuery;
    
    public boolean isSwr() {
		return swr;
	}

	public void setSwr(boolean swr) {
		this.swr = swr;
		 if (this.swr) { 
	            makeSearchQuery();
	     }
	}

    public BaseSearchVO() {   	 	
        calculateRows();
    }

    public BaseSearchVO(int page, int pageUnit) {   	
        this.page = page;
        this.pageUnit = pageUnit;
        calculateRows();
    }
    
    public void makeSearchQuery() {
        StringBuilder result = new StringBuilder();

        if (!StringUtils.isEmpty(searchQuery)) {
            result.append(searchQuery);
        }

        if ("TITLE".equals(this.qw)) {
            result.append(" OR TITLE LIKE CONCAT('%', '").append(this.q).append("', '%')");
        }

        if ("AUTHOR".equals(this.qw)) {
            result.append(" OR AUTHOR LIKE CONCAT('%', '").append(this.q).append("', '%')");
        }

        if ("PUBLISHER".equals(this.qw)) {
            result.append(" OR PUBLISHER LIKE CONCAT('%', '").append(this.q).append("', '%')");
        }

        if ("DESCRIPTION".equals(this.qw)) {
            result.append(" OR DESCRIPTION LIKE CONCAT('%', '").append(this.q).append("', '%')");
        }

        if ("ISBN".equals(this.qw)) {
            result.append(" OR ISBN LIKE CONCAT('%', '").append(this.q).append("', '%')");
        }
        

        setSearchQuery(result.toString());
    }


	
	public String getSearchQuery() {
		if (searchQuery != null && searchQuery.startsWith(" OR ")) {
	        return searchQuery.substring(4); 
	    }
		return searchQuery;
	}

	public void setSearchQuery(String searchQuery) {
		this.searchQuery = searchQuery;
	}// 결과내 검색
	
    public int getPage() {
        return page;
    }

    public void setPage(int page) {
        this.page = page;
        calculateRows();
    }

    public int getPageUnit() {
        return pageUnit;
    }

    public void setPageUnit(int pageUnit) {
        this.pageUnit = pageUnit;
        calculateRows();
    }
    
    public int getTotalPage() {
		totalPage = (int) Math.ceil((double) totalCount / pageUnit);
		return totalPage;
	}
    

    public String getQ() {
        return q != null ? q.trim() : null;
    }

    public void setQ(String q) {
        this.q = q;
    }

    public String getQw() {
        return qw;
    }

    public void setQw(String qw) {
        this.qw = qw;
    }

    public int getTotalCount() {
        return totalCount;
    }

    public void setTotalCount(int totalCount) {
        this.totalCount = totalCount;
    }

    public int getStartRow() {
        return startRow;
    }

    public int getEndRow() {
        return endRow;
    }

    private void calculateRows() {
        this.startRow = (this.page - 1) * this.pageUnit + 1;
        this.endRow = this.page * this.pageUnit;
    }
    
    public int getRnum() {
		return rnum;
	}

	public void setRnum(int rnum) {
		this.rnum = rnum;
	}
	
	public String getGubun() {
		return gubun;
	}

	public void setGubun(String gubun) {
		this.gubun = gubun;
	}
	
	public String getGubun2() {
		return gubun2;
	}

	public void setGubun2(String gubun2) {
		this.gubun2 = gubun2;
	}

	public String getGubun3() {
		return gubun3;
	}

	public void setGubun3(String gubun3) {
		this.gubun3 = gubun3;
	}

	public String getGubun4() {
		return gubun4;
	}

	public void setGubun4(String gubun4) {
		this.gubun4 = gubun4;
	}
	
	public String getGubun5() {
		return gubun5;
	}

	public void setGubun5(String gubun5) {
		this.gubun5 = gubun5;
	}

    @Override
    public String toString() {
        return "BaseSearchVO [page=" + page + ", pageUnit=" + pageUnit + 
                ", q=" + q + ", qw=" + qw +
                ", totalCount=" + totalCount +
                ", startRow=" + startRow + ", endRow=" + endRow + ", rnum="+ rnum +
                ", gubun=" +gubun +",gubun2="+gubun2+",gubun3="+gubun3+",gubun4="+gubun4+
                ", gubun5="+gubun5+"]";
    }

	

}

