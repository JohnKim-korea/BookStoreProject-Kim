<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<script>
$(document).ready(function() {
	$("#year").text(getCurrentDate("year"));	
	$("#month").text(getCurrentDate("month"));	
	
    mergeRows("gubun");  
    mergeRows("gubun2"); 
});

function mergeRows(className) {
    let lastValue = null;
    let lastCell = null;
    let rowspan = 1;

    $("." + className).each(function() {
        const currentValue = $(this).text();
        if (currentValue == lastValue) {
            rowspan++;
            $(this).remove();
        } else {
           /*  if (lastCell != null) { // 병합 설정
                lastCell.attr("rowspan", rowspan);
            } */
            lastCell = $(this); 
            lastValue = currentValue;
            rowspan = 1;
        }
        lastCell.attr("rowspan", rowspan);   //병합 설정     
    });
    
    /* if (lastCell != null) { // 마지막 순회를 설정하기 위해서 꼭 필요하기때문에 넣어줌
        lastCell.attr("rowspan", rowspan);
    } */
}

function getCurrentDate(value) {
    var today = new Date();
    var year = today.getFullYear();
    var month = String(today.getMonth() + 1).padStart(2, '0');
    var day = String(today.getDate()).padStart(2, '0');
    
    if(value == "year"){
    	return year;
    }else if(value == "month"){
    	return month
    }else{
    	return day;
    }
}

</script>

<div class="main-content">
	<div class="sub-title">
		<h2>자료현황 </h2>
		<p>도서목록의 종류들을 표를 이용하여 한눈에 볼수있도록만든 페이지입니다. </p>
	</div>
	
	<div class="stat-total text-center">
	  <span id="year"></span>년 <span id="month"></span>월 자료현황 (총합계: <span class="stat"><fmt:formatNumber value="${totalCount}" pattern="#,###"/></span>건)
	</div>

	<div class="Boards-content" style="min-height: 500px;">
		<table class="table-custom">
		    <thead>
		        <tr>
		            <th>대분류</th>
		            <th>중분류</th>
		            <th>세분류</th>
		            <th>자료건수</th>
		        </tr>
		    </thead>
		    <tbody>
		        <c:forEach var="item" items="${storeStat}" varStatus="rowStatus">
		            <tr>
		                <td class="text-left gubun">${item.gubun}</td>
		                <td class="text-left gubun2">${item.gubun2}</td>
		                <td class="text-left gubun3">${item.gubun3}</td>
		                <td class="text-right"><fmt:formatNumber value="${item.count}" pattern="#,###"/>건</td>
		            </tr>
		        </c:forEach>
		    </tbody>
		</table>

	</div>
</div>


    
