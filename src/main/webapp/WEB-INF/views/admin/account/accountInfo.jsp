<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>	

<script type="text/javascript">
$(document).ready(function() {
    $("#pageUnit").val("${searchVO['pageUnit']}");
    $("#q").val("${searchVO['q']}");
    $("#qw").val("${searchVO['qw']}").prop('selected', true);
});


function searchSubmit(){
	return true;
}


function allSubmit(){
    $("input[name='pageUnit']").val('10');
    $('#qw').val("");
    $('#q').val("");
    $('#searchForm').submit();
}

function _goDeleteByMulti(ids) {
    var url = "/admin/account/deleteByAccount";
    goDeleteByMulti(ids, url);
}

function goAddAccount(){
	window.open("/admin/account/addAccount", "계정등록", "width=700,height=600,left=100,top=100,resizable=yes,scrollbars=yes");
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
					<form id="searchForm" action="/admin/account/accountInfo" method="get" class="form-inline" onsubmit="return searchSubmit();">
					    <input type="hidden" name="pageUnit" value="${searchVO['pageUnit']}">
					    <div class="form-group mr-2" style="width: 15%;">				       
					        <select id="qw" name="qw">
					        	<option value="">전체</option>
					            <option value="username">아이디</option>
					            <option value="name">이름</option>
					            <option value="전화번호">전화번호</option>
					            <option value="email">이메일</option>
					            <option value="권한">권한</option>
					        </select>
					    </div>
						
						<div class="form-group mr-2" style="width: 40%;">				     
						    <input type="text" class="form-control searchText" id="q" name="q" placeholder="검색어 입력">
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
		<button class="btn btn-primary btn-sm" onclick="goAddAccount()">계정등록</button>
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
									<th class="col-md-2">아이디</th>
									<th class="col-md-2">이름</th>
									<th class="col-md-2">전화번호</th>
									<th class="col-md-2">이메일</th>
									<th class="col-md-1.5">등록일</th>
									<th class="col-md-1.5">수정일</th>
								</tr>
							</thead>
							<tbody>
													
								<c:if test="${not empty dataList}">
								<c:forEach var="item" items="${dataList}" varStatus="rowStatus">
									<tr style="white-space: nowrap;">
										<td class="data-checkbox"><input type="checkbox" value="${item['username']}"> </td>									
										<td class="text-center">${item['rnum']}</td>
										<th>${item['username']}</th> 
										<td>${item['name']}</td>
										<td>${item['전화번호']}</td>
										<td>${item['email']}</td>
										<td><fmt:formatDate value="${item['등록일']}" pattern="yyyy-MM-dd" /></td><!-- yyyy-MM-dd HH:mm:ss -->						
										<td><fmt:formatDate value="${item['수정일']}" pattern="yyyy-MM-dd" /></td>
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
