<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<script>
$(document).ready(function() {
    $("#pageUnit").val("${searchVO['pageUnit']}");
    $("#searchForm #q").val("${searchVO['q']}");
    $("#searchForm #qw").val("${searchVO['qw']}").prop('selected', true);  
    
    $('#purChaseHistoryModal').on('show.bs.modal', function (e) {
        var button = e.relatedTarget; 
        var pid = button.dataset.pid;
        var problem = button.dataset.problem;
        var pbTitle = button.dataset.pbtitle;
        var pIsbn = button.dataset.pisbn;
        var pName = button.dataset.pname;
        var pPhone = button.dataset.phone;
        var pSize = button.dataset.psize;
        var pTotal = parseInt(button.dataset.ptotal, 10);
        var pReicpt = button.dataset.preicpt;
        var bImage = button.dataset.bimage;
        var pub_date = new Date(button.dataset.pdate);

        document.querySelector("#purChaseHistoryModal #p-id").textContent = pid;
        document.querySelector("#purChaseHistoryModal #p-btitle").textContent = pbTitle;
        document.querySelector("#purChaseHistoryModal #p-isbn").textContent = pIsbn;
        document.querySelector("#purChaseHistoryModal #p-name").textContent = pName;
        document.querySelector("#purChaseHistoryModal #p-phone").textContent = pPhone;
        document.querySelector("#purChaseHistoryModal #p-size").textContent = pSize + '개';
        document.querySelector("#purChaseHistoryModal #p-total").textContent = (pTotal ? pTotal.toLocaleString() : "0") + "원";
        document.querySelector("#purChaseHistoryModal #p-date").textContent = 
            pub_date.getFullYear() + '-' + (pub_date.getMonth() + 1).toString().padStart(2, '0') + '-' + pub_date.getDate().toString().padStart(2, '0');

        // 이미지 설정
        var imageElement = document.querySelector("#purChaseHistoryModal #purChaseImage");
        if (bImage) {
            imageElement.src = "/images/" + bImage;
        } else {
            imageElement.src = "/resources/front/images/noImage.png";
        }

        var pReicptElement = document.querySelector("#purChaseHistoryModal #p-reicpt");
        var problemElement = document.querySelector("#purChaseHistoryModal #p-problem");
        var problemWrapper = document.querySelector("#purChaseHistoryModal #problem-section");

        if (pReicpt === "P") {     	
            pReicptElement.style.color = "red";
            problemElement.textContent = (problem)? problem : "원인 정보 없음"; 
            problemWrapper.style.display = "block"; 
            document.querySelector("#purChaseHistoryModal #p-reicpt").textContent = "문제발생";
        } else if (pReicpt === "Y") {
            pReicptElement.style.color = "green"; 
            problemWrapper.style.display = "none"; 
            problemElement.textContent = (problem)? problem : "원인 정보 없음";
            problemWrapper.style.display = "block";
            document.querySelector("#purChaseHistoryModal #p-reicpt").textContent = "접수완료";
        } else if (pReicpt === "N") {
            pReicptElement.style.color = "#d3ad4e"; 
            problemWrapper.style.display = "none";
            problemElement.textContent = (problem)? problem : "원인 정보 없음";
            problemWrapper.style.display = "block";
            document.querySelector("#purChaseHistoryModal #p-reicpt").textContent = "접수중";
        }else{
        	pReicptElement.style.color = "orange"; 
        	problemWrapper.style.display = "none";
        	problemElement.textContent = (problem)? problem : "원인 정보 없음";
        	problemWrapper.style.display = "block";
        	document.querySelector("#purChaseHistoryModal #p-reicpt").textContent = "환불";
        }
    });


});


function goFinishReceipt(pid){
	
    $('#confirmCancelLayer').show();
    $('#confirmCancelLayer p').text('구매완료 처리를 하시겠습니까?');
    $('#confirmButton2').off('click').on('click', function() {
    	$('#confirmCancelLayer p').text('');
        $('#confirmCancelLayer').hide();
        
        $.ajax({
            url: '/myPage/updateReceipt',
            method: 'POST',
            data: { pid: pid},
            success: function (result) {
          	  $("#confirmationLayer").show();
          	  $('#confirmationLayer p').html(result);
                
                $('#confirmButton').click(function() {
                    $('#confirmationLayer').hide();
                    $('#confirmationLayer p').text("");
                    $('#confirmButton').off('click');
                    location.reload();
                });	    	  
            },
            error: function (xhr, status, error) {
            	alert(xhr.status + " : " + status + " : " + error);
            }
        });
    });
    deleteLayer();
}

function goReFund(pid){
	  $('#confirmCancelLayer').show();
	  $('#confirmCancelLayer p').text('환불하시겠습니까');
	  $('#confirmButton2').off('click').on('click', function() {
	    	$('#confirmCancelLayer p').text('');
	        $('#confirmCancelLayer').hide();
	        
	        $.ajax({
	            url: '/book/goRefund',
	            method: 'POST',
	            data: { pid: pid},
	            success: function (data) {
	            	var url = data.redirectURL;
	           		window.open(url, "_blank", "width=600,height=500,resizable=yes");  
	            },
	            error: function (xhr, status, error) {
	            	alert(xhr.status + " : " + status + " : " + error);
	            }
	        });
	    });
	    deleteLayer();
}


function goInquire(id){
	var p_title = "구매내역 "+ id + "번 문의";
	location.href = "<c:url value = '/myPage/inquiryWrite'/>?p_title="+p_title+"&mode=new";	
}
</script>
<div class="main-content">
    <div class="sub-title">
        <h2>구매내역</h2>
        <p>구매접수 현황을 볼수있는 페이지 입니다. 물품을 받으셨으면 처리완료 버튼을 눌러주세요. 문의 사항이 있으시면 문의접수에 문의 해주세요.</p>
    </div>
    <div class="Boards-content" style="min-height: 500px;">
		  <div class="search-bar_sub">
		    <div class="search_result">
		        검색결과 : ${totalCount}건
		    </div>
		    <div class="search-controls">
			     <form id="searchForm" action="/myPage/getPurChaseList" method="get" class="form-inline">
			        <input type="hidden" name="pageUnit" value="${searchVO['pageUnit']}">
			        
			        <select id="qw" name = "qw"> 
			            <option value="">전체</option>
			            <option value="BOOK_TITLE">제목</option>
			            <option value="PROBLEM">원인내용</option>
			            <option value="RECEIPT">접수현황</option>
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
                    <th>책 제목</th>
                    <th>수량</th>
                    <th>총가격</th>
                    <th>접수현황</th>
                    <th>구매 일시</th>
                    <th>관리</th>
                </tr>
            </thead>
            <tbody>
                <!-- 여기에 게시글 목록을 출력하는 반복문을 사용 -->
                 <c:if test="${not empty dataList}">
	                <c:forEach var="item" items="${dataList}" varStatus="rowStatus">
	                <tr>
	                	<td>${item['rnum']}</td>
		                <td 
						    data-toggle="modal" 
						    data-target="#purChaseHistoryModal"
						    data-pid="${item['p_ID']}"
						    data-pisbn="${item['p_ISBN']}"
						    data-pname="${item['이름']}"
						    data-psize="${item['p_SIZE']}"
						    data-pbtitle="${item['BOOK_TITLE']}"
						    data-preicpt="${item['RECEIPT']}"
						    data-problem="${item['PROBLEM']}"
						    data-phone="${item['전화번호']}"
						    data-ptotal="${item['총가격']}"
						    data-bimage="${item['p_IMGNAME']}"
						    data-pdate="${item['p_DATE']}">
						    ${item['BOOK_TITLE']}
						</td>
	                	<td><fmt:formatNumber value="${item['p_SIZE']}" pattern="#,###"/>개</td>
	                	<td><fmt:formatNumber value="${item['총가격']}" pattern="#,###"/>원</td>     	
		                <c:choose>
		                	<c:when test="${item['RECEIPT'] eq 'Y'}"><td><span style = "color:green;">접수완료</span></td></c:when>
		                	<c:when test="${item['RECEIPT'] eq 'N'}"><td><span style = "color:#d3ad4e;">접수중</span></td></c:when>
		                	<c:when test="${item['RECEIPT'] eq 'P'}"><td><span style = "color:red;">문제발생</span></td></c:when>
		                	<c:otherwise>
			                	<td><span style="color:orange;">환불</span></td>
		                	</c:otherwise>
		                </c:choose>
	                	<td><fmt:formatDate value="${item['p_DATE']}" pattern="yyyy년 MM월 dd일"/></td>
		               <td class="cart-item">
		               	  <button type="button" class="purchase-btn purchase-btn-buy" onclick="goInquire('${item['p_ID']}');">문의하기</button>
		               	  <c:if test="${item['RECEIPT'] ne 'Y' && item['RECEIPT'] ne 'R'}">
		               	  	<button type="button" class="purchase-btn purchase-btn-refund" onclick="goReFund('${item['p_ID']}');">환불하기</button>
		               	  </c:if>
		               	  <c:if test="${item['RECEIPT'] eq 'Y'}">
						 	 <button type="button" class="purchase-btn purchase-btn-finish" onclick="goFinishReceipt('${item['p_ID']}');">처리완료</button>
					   	  </c:if>
					   	<%--   <c:if test="${item['RECEIPT'] eq 'R'}">
						 	 <button type="button" class="purchase-btn purchase-btn-finish" onclick="goFinishReceipt('${item['p_ID']}');">처리완료</button>
					   	  </c:if> --%>
					   </td>
	                </tr>
	                </c:forEach>
               </c:if>
               
               <c:if test="${empty dataList}">
                 <tr>
	             	 <td colspan="7">데이터가 없습니다.</td>  	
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