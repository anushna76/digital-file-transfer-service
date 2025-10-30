<%-- 
    Document   : Register
    Created on : Apr 5, 2019, 10:16:37 AM
    Author     : Acer
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="com.dbcon.Queries"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">
<html xmlns="http://www.w3.org/1999/xhtml" xml:lang="en" lang="en">
<head>
<title>Model Portfolio template</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<link rel="stylesheet" href="style.css" type="text/css" charset="utf-8" />
<link rel="stylesheet" href="table.css" type="text/css"  />
</head>
<body>
<div id="wrapper">
  <div id="header">
    <h1>ONLINE SECURE FILE TRANSFER</h1>
  </div>
  <div id="nav">
    <ul>
      <li class="first"><a href="Admin_Home.jsp"><em>H</em>OME</a></li>
      <li><a href="UploadFile.jsp"><em>U</em>pload File</a></li>
        <li><a href="ViewFiles.jsp"><em>V</em>iew Files</a></li>
      <li><a href="ViewRequest.jsp"><em>V</em>iew Request</a></li>
      <li><a href="Admin.jsp"><em>L</em>ogout</a></li>
       </ul>
  </div>
  <div id="body">
   
    
      <center>  
      
      <div style="width:600px;height:400px;">
          <%String fid=request.getParameter("fid");
          if(fid==null){%>
          <h2 style="margin-top:50px;">UPLOADED FILES</h2>
          <table>
              <tr><th>FILE ID</th><TH>FILE NAME</TH><th>VIEW</th></tr>
         <%
         String query="select * from files";
         try{
             
             ResultSet r=Queries.getExecuteQuery(query);
             while(r.next()){
               %>
              <tr>
                  <td><%=r.getString("fid")%></td>
                  <td><%=r.getString("filename")%></td>
                  <td><a href="ViewFiles.jsp?fid=<%=r.getString("fid")%>"><font color="red">View Full Data</font></a></td>
              </tr>           
             <%}
         }catch(Exception e){
           out.println(e);  
         }
         %>
          </table>
          <%}else{
         %>
         <table>
          <h2 style="margin-top:50px;">FILE FULL DATA</h2>
             <%
             String query1="select * from files where fid='"+fid+"'";
              ResultSet r1=Queries.getExecuteQuery(query1);
             while(r1.next()){
                 %>
                 <tr><th>FILE DATA</th><td><textarea cols="50" rows="20"><%=r1.getString("filedata")%></textarea></td></tr> 
             <%
             }
             
             %>
                 <tr><td><a href="ViewFiles.jsp">BACK</a></td> </tr>
         </table>
         <%
}%>
          
      </div>
      </center>
       
     
      </div>
  
    
</body>
</html>
