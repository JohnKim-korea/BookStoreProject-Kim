<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="/taglibs/mytagConfig.tld" prefix="minseckTag" %>

<script type="text/javascript">

$(document).ready(function() {
    $("#pageUnit").val("${searchVO['pageUnit']}");
    $("#q").val("${searchVO['q']}");
    $('#gubun').val("${searchVO['gubun']}").prop('selected',true); // P_ID 
    $('#gubun2').val("${searchVO['gubun2']}").prop('selected',true); // 접수여부
    $('#gubun3').val("${searchVO['gubun3']}"); // 구매일
    $("#qw").val("${searchVO['qw']}").prop('selected', true);
    
   // document.querySelector("#gubun").value = ("${searchVO['gubun']}" == "") ? 0 : "${searchVO['gubun']}";
    
    // datePiker
    $("#gubun3").datepicker({
    	 closeText: "Clear",
         currentText: "오늘",
    	 dateFormat: "yy-mm-dd",
         prevText: '이전',
         nextText: '다음',
         currentText: '오늘',
         closeText: '닫기',
         monthNames: ['1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월'],
         monthNamesShort: ['1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월'],
         dayNames: ['일', '월', '화', '수', '목', '금', '토'],
         dayNamesShort: ['일', '월', '화', '수', '목', '금', '토'],
         dayNamesMin: ['일', '월', '화', '수', '목', '금', '토'],
         weekHeader: '주',
         firstDay: 0,
         showOtherMonths: true,
         showMonthAfterYear:true,
         changeYear: true, 
         changeMonth: true,
         isRTL: false
    });
    
    $("#todayBtn").on("click", function() {
        var today = $.datepicker.formatDate("yy-mm-dd", new Date());
        $("#gubun3").datepicker("setDate", today); // 현재 날짜 설정
    });
       
});


function allSubmit(){
    $("input[name='pageUnit']").val('10');
    $('#qw').val("");
    $('#q').val("");
    $('#gubun').val("");
    $('#gubun2').val("");
    $('#gubun3').val("");
    $('#searchForm').submit();
}

function _goDeleteByMulti(ids) {
    var url = "/admin/store/deleteByPurChase";
    goDeleteByMulti(ids, url);
}

function goDelete(id){
	var url = "/admin/store/deleteByOnePurChase"
	goDeleteByOne(id,url);
}

function updatePurChase(id){
	var url = "/admin/store/purChaseWrite?id="+id;
	window.open(url, "구매내역수정", "width=800,height=700,left=100,top=100,resizable=yes,scrollbars=yes");
}

function _excelDownload(ids){
	var url = "/admin/store/purChaseDownload";
	excelDownload(ids,url);
}

</script>

<div class="container">
	<div class="widget-box border mx-auto width-custom">
		<div class="widget-title d-flex justify-content-between align-items-center">
			<span>검색 조건</span>
			<button id="toggleBtn1" class="btn btn-link" data-toggle="collapse"
				data-target="#widgetBody1" aria-expanded="true"
				aria-controls="widgetBody1">
				<i class="fas fa-chevron-up"></i>
			</button>
		</div>	
	
		<div id="widgetBody1" class="collapse show">
			<div class="widget-content">
				<div class="clearfix text-center">
					<form id="searchForm" action="/admin/store/getPurChaseList" method="get" class="form-inline">
					    <input type="hidden" name="pageUnit" value="${searchVO['pageUnit']}">
					 
					     <div class="form-group col mb-2">	
					     	<label class=" col-form-label mr-4"> 구매내역:<input style="width: 50px;" class="form-control ml-2" type="number" id="gubun" name="gubun" min="1" /> 번호</label>
					     	
					     	<label class=" col-form-label mr-2"><i class="fas fa-clipboard-list mr-2"></i>접수현황 :</label>
					     	<select class="mr-3" id="gubun2" name="gubun2" style="width: 10%;">
							    <option value="">전체</option>
							    <option value="Y">접수완료</option>
							    <option value="N">접수중</option>
							    <option value="P">문제발생</option>
							    <option value="F">처리완료</option>
							    <option value="R">환불</option>
							</select>
							
							<label class="col-form-label mr-2"><i class="fas fa-calendar-alt mr-2"></i>구매일시 :</label>
							<input type="text" id="gubun3" name="gubun3" class="form-control" placeholder="YYYY-MM-DD"/>
							<button type="button" id="todayBtn" class="btn btn-sm btn-navy" style="height: 33px;">오늘날짜</button>			     	
					     </div>
					     
					    <div class="form-group mr-2 ml-2" style="width: 16%;">				       
					        <select id="qw" name="qw">
					        	<option value="">전체</option>
					            <option value="BOOK_TITLE">책 제목</option>
					            <option value="PROBLEM">문제원인</option>
					            <option value="NAME">구매자</option>
					            <option value="P_ISBN">시리얼넘버</option>
					            <option value="USER_ID">사용자아이디</option>
					        	<option value="ADDRESS">구매주소</option>
					        </select>
					    </div>
						
						<div class="form-group mr-2" style="width: 40%;">				     
						    <input type="text" class="form-control searchText mr-2" id="q" name="q" placeholder="검색어 입력">
						</div>
				
						<button type="submit" class="btn btn-primary mr-2">검색</button>
						<button onclick="allSubmit()" class="btn btn-white-blue">전체목록</button>
					</form>				
				</div>
			</div>
		</div>
	</div>
	<!-- 사이드 버튼 -->
	<div class="sideButton mr-2" >
		<button id = "selectAll" class="btn btn-primary btn-sm" onclick="allCheck()">전체선택</button>
		<button class="btn btn-primary btn-sm" onclick="allNotCheck()">전체해제</button>
		<button class="btn btn-danger btn-sm" onclick="deleteByMulti()">선택삭제</button>
		
		<div class="float-right">
			<button id="excel" class="btn btn-info btn-sm" onclick="excelDownloadMulti()">
			    <i class="fas fa-file-excel"></i> 엑셀다운로드
			</button>
		</div>
	</div>
	
	<div class="widget-box border mx-auto width-custom">
		<div
			class="widget-title d-flex justify-content-between align-items-center">
			<span>검색 목록</span>
			<div class = "data-count col-10" >건수: (${totalCount}건)</div>		
			<select class="float-right" id="pageUnit" name="pageUnit">
				<option>5</option>
				<option>10</option>
				<option>20</option>
				<option>50</option>
				<option>100</option>
			</select>
			<button id="toggleBtn2" class="btn btn-link" data-toggle="collapse"
				data-target="#widgetBody2" aria-expanded="true"
				aria-controls="widgetBody2">
				<i class="fas fa-chevron-up"></i>
			</button>
		</div>
			
		<div id="widgetBody2" class="collapse show">
			<div class="widget-content mh-300">
				<div class="clearfix">
						<!-- 테이블 시작 -->
						<table class="table table-striped table-bordered">
							<thead>
								<tr>
									<th class="col-md-0.5">#</th>
									<th class="col-md-0.5"style="white-space: nowrap;">번호</th>
									<th class="col-md-3">책 제목</th>
									<th class="col-md-2">사용자아이디</th>
									<th class="col-md-2">구매자</th>
									<th class="col-md-2">접수현황</th>
									<th class="col-md-2">구매일시</th>
									<th class="col-md-0.5">관리</th>
								</tr>
							</thead>
							<tbody>
													
								<c:if test="${not empty dataList}">
								<c:forEach var="item" items="${dataList}" varStatus="rowStatus">
									<tr>
										<td class="data-checkbox"><input type="checkbox" value="${item['p_ID']}"> </td>									
										<td class="text-center">${item['rnum']}</td>
										<td>${item['BOOK_TITLE']}</td> 
										<td><minseckTag:hideID id ="${item['USER_ID']}"/></td>
										<td>${item['이름']}</td>
										<td>
											<c:choose>
											    <c:when test="${item['RECEIPT'] eq 'Y'}">
											        <span style="color:green;">접수완료</span>
											    </c:when>
											    <c:when test="${item['RECEIPT'] eq 'N'}">
											        <span style="color:#d3ad4e;">접수중</span>
											    </c:when>
											    <c:when test="${item['RECEIPT'] eq 'P'}">
											        <span style="color:red;">문제발생</span>
											    </c:when>
											    <c:when test="${item['RECEIPT'] eq 'F'}">
											        <span style="color:blue;">처리완료</span>
											    </c:when>
											    <c:otherwise><span style="color:orange;">환불</span></c:otherwise>
											</c:choose>
										</td>
										<td><fmt:formatDate value="${item['p_DATE']}" pattern="yyyy-MM-dd" /></td>
										<td style="white-space: nowrap;">
											<button class="btn btn-sm btn-navy mr-1" onclick="updatePurChase('${item['p_ID']}')">수정</button>
											<button class="btn btn-sm btn-danger" onclick="goDelete('${item['p_ID']}')">삭제</button>
										</td>								
									</tr>
								</c:forEach>
								</c:if>
								<c:if test="${empty dataList}">
								    <tr>
								        <td colspan="8">데이터가 없습니다.</td>
								    </tr>
								</c:if>
							</tbody>
						</table>
						<!-- 테이블 끝 -->
						<div class="pagination">
							${pageing}
						</div>
										
						<div class="float-right">
					        <input class="text-center" type="text" id="goToPage" value="${searchVO['page']}" size="3" /> /${searchVO['totalPage']}
					    </div> 
				</div>
			</div>
		</div>
	</div>
</div>