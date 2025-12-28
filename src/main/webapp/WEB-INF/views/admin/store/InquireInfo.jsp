<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<script type="text/javascript">

$(document).ready(function() {
    $("#pageUnit").val("${searchVO['pageUnit']}");
    $("#q").val("${searchVO['q']}");
    $('#gubun').val("${searchVO['gubun5']}").prop('selected',true); // 문의여부
    $("#qw").val("${searchVO['qw']}").prop('selected', true);
});


function _goDeleteByMulti(ids) {
    var url = "/admin/store/deleteByInquiry";
    goDeleteByMulti(ids, url);
}

function goDelete(id){
	var url = "/admin/store/deleteOneByInquiry"
	goDeleteByOne(id,url);
}

function updateInquiry(id){
	var url = "/admin/store/inquiryWrite?id="+id;
	window.open(url, "문의답변", "width=800,height=700,left=100,top=100,resizable=yes,scrollbars=yes");
}

function allSubmit(){
    $("input[name='pageUnit']").val('10');
    $('#qw').val("");
    $('#q').val("");
    $('#gubun').val("");
    $('#searchForm').submit();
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
					<form id="searchForm" action="/admin/store/getInquiryList" method="get" class="form-inline">
					    <input type="hidden" name="pageUnit" value="${searchVO['pageUnit']}">
					 
					     <div class="form-group col mb-2">	
					     	<label class="col-form-label mr-2">문의여부 :</label>
							<select class="mr-3" id="gubun" name="gubun" style="width: 10%;">
							    <option value="">전체</option>
							    <option value="답변완료">답변완료</option>
							    <option value="문의중">문의중</option>
							</select>
					     </div>
					     
					    <div class="form-group mr-2 ml-2" style="width: 16%;">				       
					        <select id="qw" name="qw">
					        	<option value="">전체</option>
					            <option value="TITLE">제목</option>
					            <option value="질문">질문</option>
					            <option value="답변">답변</option>
					            <option value="답변자">답변자</option>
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
									<th class="col-md-3">제목</th>
									<th class="col-md-2">작성자</th>
									<th class="col-md-2">문의여부</th>
									<th class="col-md-1.5">등록일</th>
									<th class="col-md-1.5">수정일</th>
									<th class="col-md-0.5">관리</th>
								</tr>
							</thead>
							<tbody>
													
								<c:if test="${not empty dataList}">
								<c:forEach var="item" items="${dataList}" varStatus="rowStatus">
									<tr>
										<td class="data-checkbox"><input type="checkbox" value="${item['ID']}"> </td>									
										<td class="text-center">${item['rnum']}</td>
										<td>${item['TITLE']}</td> 
										<td>${item['이름']}</td>
										<td>
										    <c:choose>
										        <c:when test="${item['문의여부'] == '문의중'}">
										            <span style="color: green;">${item['문의여부']}</span>
										        </c:when>
										        <c:when test="${item['문의여부'] == '답변완료'}">
										            <span style="color: red;">${item['문의여부']}</span>
										        </c:when>
										        <c:otherwise>
										            <span style="color: black;">${item['문의여부']}</span>
										        </c:otherwise>
										    </c:choose>
										</td>
										
										<td><fmt:formatDate value="${item['등록일']}" pattern="yyyy-MM-dd" /></td>
										<td><fmt:formatDate value="${item['수정일']}" pattern="yyyy-MM-dd" /></td>
										<td style="white-space: nowrap;">
											<button class="btn btn-sm btn-navy mr-1" onclick="updateInquiry('${item['ID']}')">수정</button>
											<button class="btn btn-sm btn-danger" onclick="goDelete('${item['ID']}')">삭제</button>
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