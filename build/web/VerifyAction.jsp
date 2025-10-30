<%-- 
    Document   : VerifyAction
    Created on : Apr 5, 2019, 2:43:50 PM
    Author     : Acer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@page import="java.sql.ResultSet"%>
<%@page import="com.dbcon.Queries"%>

<!DOCTYPE html>
<%
    String email=(String)session.getAttribute("email");
    String id=(String)session.getAttribute("id");
    
    String fid=(String)session.getAttribute("fid");
    String fname=(String)session.getAttribute("filename");
    String fkey=request.getParameter("fkey");
          
            String query="select * from request where remail='"+email+"'and rid='"+id+"'and fid='"+fid+"'and status1='"+fkey+"'";
           ResultSet rs=Queries.getExecuteQuery(query);
          if(rs.next()){
          response.sendRedirect("Download?"+fname);
          }else{
%>
          <script type="text/javascript">
              window.alert("failed Verification");
              window.location="Download.jsp";
              </script>
          <%
}
           %>