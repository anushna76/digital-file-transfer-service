<%-- 
    Document   : Register
    Created on : Apr 5, 2019, 10:16:37 AM
    Author     : Acer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">
<html xmlns="http://www.w3.org/1999/xhtml" xml:lang="en" lang="en">
<head>
<title>Model Portfolio template</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<link rel="stylesheet" href="style.css" type="text/css" charset="utf-8" />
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
      
      <div style="width:600px;height:400px;border:1px solid white;">
          <form action="Upload" method="post" enctype="multipart/form-data">
              <h2 style="margin-top:40px;">upload here</h2>
              <table style="margin-top:50px;">
                  <tr><th>UPLoad File</th></tr>
                  <tr><th>File Name</th><td><input type="text" name="fname" required=""/></td></tr>
                   <tr><th>Choose File</th><td><input type="file" name="file" required=""/></td></tr>
                    <tr><th></th><td><input type="submit" value="Upload"/><input type="reset" value="Reset"/></td></tr>
              </table>
          </form>
      </div>
      </center>
       
     
      </div>
  
    
</body>
</html>
