/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.upload;

import com.oreilly.servlet.MultipartRequest;
import com.sun.org.apache.xerces.internal.impl.dv.util.Base64;
import com.dbcon.*;
import java.io.IOException;
import java.io.*;
import java.sql.*;
import javax.crypto.KeyGenerator;
import javax.crypto.SecretKey;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


public class Upload extends HttpServlet {

   final String filepath="E://";
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out=response.getWriter();
        HttpSession session=request.getSession();
       String email=(String)session.getAttribute("email");
        MultipartRequest mr=new MultipartRequest(request,filepath);
        try{
       
          String filename=mr.getParameter("fname");  
            
           File f=mr.getFile("file");
           
           String fname=f.getName();
           
           BufferedReader br=new BufferedReader(new FileReader(f));
           StringBuffer sb=new StringBuffer();
          String temp="null";
          while((temp=br.readLine())!=null){
               sb.append(temp);
          }
           String data=sb.toString();
           KeyGenerator keygen=KeyGenerator.getInstance("AES");
           keygen.init(128);
           SecretKey s=keygen.generateKey();
           //converting secret keyto string
           byte[] b=s.getEncoded();//encoding secret key
           String skey=Base64.encode(b);
          System.out.println("secret key:"+skey);   
          String cipher=new encryption().encrypt(data,s);
     try{
          Connection con=DBCon.getCon();
          String query="select count(*) from files where filename='"+fname+"'";
          Statement st=con.createStatement();
          int count=0;
          ResultSet r=st.executeQuery(query);
          
          while(r.next()){
             count=r.getInt(1); 
          }
        
          
           if(count==0){
             Statement st1=con.createStatement();  
            int i=st1.executeUpdate("insert into files values(null,'"+fname+"','"+data+"','"+cipher+"','"+skey+"','waiting')");
           if(i>0){
       
             
                                response.sendRedirect("UploadFile.jsp?msg=success");
          }else{
           response.sendRedirect("UploadFile.jsp?msg=failed");   
          }
             
               
           }else{
             
            response.sendRedirect("UploadFile.jsp?msg=file already exist");  
           }
         }catch(Exception e){
          out.println(e);  
        }
               
        }catch(Exception e){
          out.println(e);  
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
