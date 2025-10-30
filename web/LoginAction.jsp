<%-- 
    Document   : uSERnaction
    Created on : Mar 12, 2019, 11:56:37 PM
    Author     : Acer
--%>

<%@page import="com.dbcon.Queries"%>
<%@page import="java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%try{
            String uname=request.getParameter("uname");
            String pwd=request.getParameter("pwd");
            String query="select * from ureg where username='"+uname+"'and password='"+pwd+"'";
           ResultSet rs=Queries.getExecuteQuery(query);
          if(rs.next()){
    
         
              String email=rs.getString("email"); 
              String id=rs.getString("id");
              
              session.setAttribute("email",email);
           session.setAttribute("id",id);
              response.sendRedirect("User_Home.jsp?msg=success");
            
          }else{
              response.sendRedirect("Login.jsp?msg=Login Failed Check Username/password");
          }
        }catch(Exception e){
            out.println(e);
        }%>