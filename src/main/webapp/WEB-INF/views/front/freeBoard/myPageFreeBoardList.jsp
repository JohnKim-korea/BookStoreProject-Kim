<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<script>
$(document).ready(function() {
    $("#pageUnit").val("${searchVO['pageUnit']}");
    $("#searchForm #q").val("${searchVO['q']}");
    $("#searchForm #qw").val("${searchVO['qw']}").prop('selected', true);         
});

function modifyFreeBoard(id){
	location.href = "<c:url value = '/freeBoard/myPage/freeBoardWrite'/>?id="+id+"&mode=modify";	
}

function deleteFreeBoard(id){
	 $('#confirmCancelLayer').show();
	 $('#confirmCancelLayer p').text('삭제하시겠습니까?');
	 
	 $('#confirmButton2').click(function() {
	      $('#confirmCancelLayer').hide();
	      $('#confirmButton2').off('click');      
	      
	      $.ajax({
	        data: { id: id },
	        type: "POST",
	        url: "/freeBoard/myPage/deleteFreeBoard",
	        success: function(data) {
	             $("#confirmationLayer").show();
	             $('#confirmationLayer p').text(data);
	                
	             $('#confirmButton').off('click').click(function() {
	            	 $('#confirmationLayer').hide();
	                 $('#confirmationLayer p').text("");
	                 $('#confirmButton').off('click');
	                 location.reload();
	              });
	          },
	          error: function(xhr, status, error) {
	              alert('삭제 요청 중 오류가 발생했습니다.');
	          }
	       });      
	  });
	    
	  deleteLayer(); 
	  return false;
}

</script>
<div class="main-content">
    <div class="sub-title">
        <h2>나의 자유게시판</h2>
        <div class = "float-right custom-button">
			<a href="<c:url value = "/freeBoard/myPage/freeBoardWrite"/>?mode=new">작성하기</a>
		</div>
        <p>자신이 작성한 자유게시판을 관리하는 곳입니다.</p>
    </div>
    <div class="Boards-content" style="min-height: 500px;"> 	
		  <div class="search-bar_sub">
		    <div class="search_result">
		        검색결과 : ${totalCount}건
		    </div>
		    <div class="search-controls">
			     <form id="searchForm" action="/freeBoard/freeBoardList" method="get" class="form-inline">
			        <input type="hidden" name="pageUnit" value="${searchVO['pageUnit']}">
			        
			        <select id="qw" name = "qw"> 
			            <option value="">전체</option>
			            <option value="TITLE">제목</option>
			            <option value="CONTENT">내용</option>
			            <option value="이름">이름</option>
			        </select>
			
			        <input type="text" id="q" name="q" placeholder="검색">
			        <button type="submit">검색</button>
			     </form>  
		    </div>
		</div>

    
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>행 번호</th>
                    <th>제목</th>
                    <th>등록날짜</th>
                    <th>조회수</th>
                    <th>관리</th>
                </tr>
            </thead>
            <tbody>
                <!-- 여기에 게시글 목록을 출력하는 반복문을 사용 -->
                <c:if test="${not empty dataList}">
	                <c:forEach var="item" items="${dataList}" varStatus="rowStatus">
	                <tr>
	                	<td>${item['rnum']}</td>
	                	<td><a href="<c:url value = "/freeBoard/myPage/freeBoardView"/>?id=${item['ID']}">${item['TITLE']}</a></td>
	                	<td><fmt:formatDate value="${item['등록일']}" pattern="yyyy년 MM월 dd일"/></td>
	                	<td><fmt:formatNumber value="${item['조회수']}" pattern="#,###"/>명</td>
	                	<td class="cart-item">
						    <button type="button" class="purchase-btn purchase-btn-finish" onclick="modifyFreeBoard('${item['ID']}');">수정</button>
						    <button type="button" class="purchase-btn purchase-btn-delete" onclick="deleteFreeBoard('${item['ID']}');">삭제</button>
	                	</td>
	                </tr>
	                </c:forEach>
               </c:if>
               
               <c:if test="${empty dataList}">
                 <tr>
	             	 <td colspan="4">데이터가 없습니다.</td>  	
	             </tr>
               </c:if>
               
            </tbody>
        </table>
		
		<div class="pagination">
			<select class="float-left" id="pageUnit" name="pageUnit" style = "height: 30px; ">
				<option>5</option>
				<option>10</option>
				<option>20</option>
				<option>50</option>
				<option>100</option>
			</select>
			<div class="ml-auto">
	       		<div class="search_result mr-2">
			        검색결과 : ${totalCount}건
			    </div>
			    ${pageing}
		   	</div>
	   </div>
        
    </div>
</div>


    