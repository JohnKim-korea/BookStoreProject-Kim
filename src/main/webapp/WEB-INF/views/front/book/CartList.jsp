<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>


<script>
$(document).ready(function() {
    $("#pageUnit").val("${searchVO['pageUnit']}");
    $("#searchForm #q").val("${searchVO['q']}");
    $("#searchForm #qw").val("${searchVO['qw']}").prop('selected', true);         
});

function changePrice(id, price, e) {
    var size = $(e.target).val();
    var changePrice = (price * size).toLocaleString() + '원';
    $("#" + id).text(changePrice);
    $("#" + id).val(changePrice);
}


function goPurchaseCartKaKaoPay(id,totalSize) {
    var size = $("#P_SIZE_" + id).val()
    var csize = parseInt(size, 10);
    var ctotalSize = parseInt(totalSize, 10);
    if (csize > ctotalSize) {
     	$("#confirmationLayer").show();
        $('#confirmationLayer p').text("구매수량이 물량보다 많습니다.");   
        $('#confirmButton').click(function () {
            $('#confirmationLayer').hide();
            $('#confirmationLayer p').text("");
            $('#confirmButton').off('click');
         });    
       return false;
     }
    
	$.ajax({
	    url: '/book/goKaKaoPay',
	    method: 'GET',
	    data: { id: id, size: size},
	    success: function (data) {
	        console.log("data:", data); // 전체 데이터 확인
	        if (data.status) {
	            var url = data.next_redirect_pc_url;
	            var tid = data.tid;
	            setCookie("tid",tid,1);
	            window.open(url, "_blank", "width=600,height=500,resizable=yes");
	        } else {
	            alert("URL not found in response.");
	        }
	    },
	    error: function (error) {
	        console.error("Error:", error);
	        alert("An error occurred. Check console for details.");
	    }
	});

  
}

</script>
<div class="main-content">
    <div class="sub-title">
        <h2>장바구니</h2>
        <p>장바구니에 담은 도서들을 구매하기 위한 뷰입니다.</p>
    </div>
    <div class="Boards-content" style="min-height: 500px;"> 	
		  <div class="search-bar_sub">
		    <div class="search_result">
		        검색결과 : ${totalCount}건
		    </div>
		    <div class="search-controls">
			     <form id="searchForm" action="/book/myPage/shoppingCart" method="get" class="form-inline">
			        <input type="hidden" name="pageUnit" value="${searchVO['pageUnit']}">
			        
			        <select id="qw" name = "qw"> 
			            <option value="">전체</option>
				        <option value="TITLE">제목</option>
				        <option value="AUTHOR">저자</option>
				        <option value="PUBLISHER">출판사</option>
				        <option value="DESCRIPTION">출판사</option>
				        <option value="ISBN">시리얼넘버</option>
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
                    <th>출판일</th>
                    <th>총 수량</th>
                    <th>가격</th>
                    <th>주문관리</th>
                </tr>
            </thead>
            <tbody>
                <c:if test="${not empty dataList}">
	                <c:forEach var="item" items="${dataList}" varStatus="rowStatus">
	                <tr>
	                	<td>${item['rnum']}</td>
	                	<td data-id="${item['BOOK_ID']}" data-toggle="modal" data-target="#bookModal">${item['TITLE']}</td>
	                	<td><fmt:formatDate value="${item['PUB_DATE']}" pattern="yyyy년 MM월 dd일"/></td>
	                	<td>${item['수량']}개</td>
	                	<td id="p_${item['BOOK_ID']}"><fmt:formatNumber value="${item['PRICE']}" pattern="#,###"/>원</td>
		               <td class="cart-item">
						    <input type="number" id="P_SIZE_${item['BOOK_ID']}" class="quantity-input" min="1" value="1" 
       								onchange="changePrice('p_${item['BOOK_ID']}', '${item['PRICE']}', event);">개

						    <button type="button" class="purchase-btn purchase-btn-kakaoPay" onclick="goPurchaseCartKaKaoPay('${item['BOOK_ID']}','${item['수량']}');">카카오페이</button>
						    <%-- <button type="button" class="purchase-btn purchase-btn-naverPay" onclick="goPurchaseCartNaverPay('${item['BOOK_ID']}','${item['수량']}');">네이버페이</button> --%>
						    <button type="button" class="purchase-btn purchase-btn-delete" onclick="deleteCookie('${item['BOOK_ID']}')">삭제</button>
						</td>
	                </tr>
	                </c:forEach>
               </c:if>
               
               <c:if test="${empty dataList}">
                 <tr>
	             	 <td colspan="6">데이터가 없습니다.</td>  	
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
