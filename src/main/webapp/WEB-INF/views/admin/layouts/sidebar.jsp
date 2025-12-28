<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>


<div class="panel panel-info pull-left">
  <ul class="list-group">
    <c:if test="${adminUserVO['권한'] eq 'ROLE_시스템관리자'}">
      <li class="list-group-item group-header">
        <a data-toggle="collapse" href="#menuCollapse1" role="button" aria-expanded="false" aria-controls="menuCollapse1">
         <i class="fas fa-users-cog mr-2"></i>
          회원관리
        </a>
      </li>
      <div class="collapse" id="menuCollapse1">
        <ul class="list-group sub-list-group">
          <li class="list-group-item <c:if test="${fn:contains(currentURI,'/account/accountInfo')}">active</c:if>"><a href="/admin/account/accountInfo">계정관리</a></li>
          <!-- 필요하면 추가 -->
        </ul>
      </div>
    </c:if>

    <li class="list-group-item group-header">
      <a data-toggle="collapse" href="#menuCollapse2" role="button" aria-expanded="false" aria-controls="menuCollapse2">
       <i class="fas fa-user-edit mr-2"></i>
        사용자정보
      </a>
    </li>
    <div class="collapse" id="menuCollapse2">
      <ul class="list-group sub-list-group">
        <li class="list-group-item <c:if test="${fn:contains(currentURI,'/account/updateAccount')}">active</c:if>"><a href="/admin/account/updateAccount">계정정보 수정</a></li>
        <!-- 필요하면 추가 -->
      </ul>
    </div>
    
     <li class="list-group-item group-header">
      <a data-toggle="collapse" href="#menuCollapse3" role="button" aria-expanded="false" aria-controls="menuCollapse3">
      <i class="fas fa-file-alt mr-3"></i>
        자료관리
      </a>
    </li>
    <div class="collapse" id="menuCollapse3">
      <ul class="list-group sub-list-group">
        <li class="list-group-item <c:if test="${fn:contains(currentURI,'/store/logList')}">active</c:if>"><a href="/admin/store/logList">로그관리</a></li>
        <li class="list-group-item <c:if test="${fn:contains(currentURI,'/store/bookInfo')}">active</c:if>"><a href="/admin/store/bookInfo">도서관리</a></li>
      	<li class="list-group-item <c:if test="${fn:contains(currentURI,'/store/noticeInfo')}">active</c:if>"><a href="/admin/store/noticeInfo">공지사항 관리</a></li>
      	<li class="list-group-item <c:if test="${fn:contains(currentURI,'/store/FreeBoardInfo')}">active</c:if>"><a href="/admin/store/FreeBoardInfo">자유게시판 관리</a></li>
      	<li class="list-group-item <c:if test="${fn:contains(currentURI,'/store/getInquiryList')}">active</c:if>"><a href="/admin/store/getInquiryList">1:1문의 관리</a></li>
      	<li class="list-group-item <c:if test="${fn:contains(currentURI,'/store/getPurChaseList')}">active</c:if>"><a href="/admin/store/getPurChaseList">구매내역 관리</a></li>
      </ul>
    </div>
    
      <li class="list-group-item group-header">
      <a data-toggle="collapse" href="#menuCollapse4" role="button" aria-expanded="false" aria-controls="menuCollapse4">
      <i class="fas fa-chart-bar mr-2"></i>
        통계관리
      </a>
    </li>
    <div class="collapse" id="menuCollapse4">
      <ul class="list-group sub-list-group">
        <li class="list-group-item <c:if test="${fn:contains(currentURI,'/stat/storeStat')}">active</c:if>"><a href="/admin/stat/storeStat">자료현황</a></li>
      </ul>
    </div>
  </ul>
</div>




