<%-- 
    Document   : Request
    Created on : Apr 5, 2019, 12:48:59 PM
    Author     : Acer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@page import="java.sql.ResultSet"%>
<%@page import="com.dbcon.Queries"%>

<!DOCTYPE html>
<%
    String email=(String)session.getAttribute("email");
    String id=(String)session.getAttribute("id");
    String fid=request.getParameter("fid");
    String fname=request.getParameter("filename");
          
            String query="insert into request values('"+id+"','"+email+"','"+fid+"','"+fname+"','waiting','waiting')";
           int rs=Queries.getExecuteUpdate(query);
          if(rs>0){
          %>
          <script type="text/javascript">
              window.alert("successfully Sent Request");
              window.location="ViewFiles1.jsp";
              </script>
          <%
          }else{
%>
          <script type="text/javascript">
              window.alert("failed Request");
              window.location="ViewFiles1.jsp";
              </script>
          <%
}
           %>