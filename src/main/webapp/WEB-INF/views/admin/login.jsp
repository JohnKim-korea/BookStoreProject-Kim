<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>  
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>          

<div class="container">
    <div class="row">
        <div class="col-xl-6 offset-xl-3">
           <h2 class="text-center" style="margin-bottom: 80px; margin-top:20px;">도서판매 사이트 관리시스템</h2>
            <form action="/admin/login" method="post">
            	<input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                <div class="form-group row">
                    <label for="username" class="col-xl-3 col-form-label text-right">아이디:</label>
                    <div class="col-xl-8">
                        <input type="text" class="form-control" id="username" name="username" placeholder="아이디를 입력하세요">
                    </div>
                </div>
                <div class="form-group row">
                    <label for="password" class="col-xl-3 col-form-label text-right">비밀번호:</label>
                    <div class="col-xl-8">
                        <input type="password" class="form-control" id="password" name="password" placeholder="비밀번호를 입력하세요">
                    </div>
                </div>             
               <div class="form-group row">     			
                    <div class="col-xl-11 text-right">
                        <button type="submit" class="btn btn-primary col-xl-4">로그인</button>
                    </div>
                </div>
                <c:if test="${not empty error_messege}">
					    <div class="alert alert-danger">${error_messege}</div>
				</c:if>
            </form>
        </div>
    </div>
</div>


