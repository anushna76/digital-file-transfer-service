<%-- 
    Document   : Request
    Created on : Apr 5, 2019, 12:48:59 PM
    Author     : Acer
--%>

<%@page import="com.mail.Mail"%>
<%@page import="java.util.Random"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@page import="java.sql.ResultSet"%>
<%@page import="com.dbcon.Queries"%>

<!DOCTYPE html>
<%
   
    String rid=request.getParameter("rid");
    String remail=request.getParameter("remail");
          String fid=request.getParameter("fid");
          
          Random r=new Random();
          int ii=r.nextInt(1000000-5000)+50000;
          String ff=""+ii;
          
          String msg="This is your private key :"+ff;
          
            String query="update request set status1='"+ff+"',status='Accepted' where fid='"+fid+"'and rid='"+rid+"'and remail='"+remail+"'";
           int rs=Queries.getExecuteUpdate(query);
          if(rs>0){
              Mail.secretMail(msg,remail,remail);
          %>
          <script type="text/javascript">
              window.alert("successfully Sent Request");
              window.location="ViewRequest.jsp";
              </script>
          <%
          }else{
%>
          <script type="text/javascript">
              window.alert("failed Request");
              window.location="ViewRequest.jsp";
              </script>
          <%
}
           %>