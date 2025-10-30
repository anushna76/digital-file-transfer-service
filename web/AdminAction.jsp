<%-- 
    Document   : AdminAction
    Created on : Apr 5, 2019, 10:48:17 AM
    Author     : Acer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%
String uname=request.getParameter("uname");
String pwd=request.getParameter("pwd");

if(uname.equalsIgnoreCase("Admin")&& pwd.equalsIgnoreCase("Admin")){
 response.sendRedirect("Admin_Home.jsp?msg=success");   
}else{
    response.sendRedirect("Admin.jsp?msg=failed");    
}
%>