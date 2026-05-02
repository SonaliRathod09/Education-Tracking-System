<%@page import="java.sql.*" %>
<html>
    <head>
        <link rel="stylesheet" href="style.css"/>
    </head>
    <body>
        <%@include file="menudemo2.jsp" %>
    <div id="mydata">
    <center>
        <form action="searchdemo.jsp">
        <table cellpadding="12" style="border-radius: 10px;">
            <tr>
                <td>Enter RNO</td>
                <td><input type="text" placeholder="Enter RNO" name="u1" class="t1"></td>
                </tr>
                
            <tr>
                <th colspan="2"><input type="submit" value="Search" name="b1" class="b1"></th>
                </tr>   
                </table>
                <%
                    String s1=request.getParameter("b1");
               
                try
                {
                     if(s1!=null)
                {
                    String s11=request.getParameter("u1");
                Class.forName("com.mysql.cj.jdbc.Driver");
   Connection con=DriverManager.getConnection("jdbc:mysql:///student?allowPublicKeyRetrieval=true&useSSL=false","root","root");
   Statement st=con.createStatement();
   ResultSet rs=st.executeQuery("select * from insdemo where UNAME='"+s11+"'");
   if(rs.next())
   {
       %>
       <table cellpadding="12" style="margin-top:20px; border-radius: 10px;">
       <tr>
       <td>RNO</td>
       <td><%=rs.getString(1) %></td>
       </tr>
       
        <tr>
       <td>NAME</td>
       <td><%=rs.getString(2) %></td>
       </tr>
       
        <tr>
       <td>PHY</td>
       <td><%=rs.getString(3) %></td>
       </tr>
       
        <tr>
       <td>CHE</td>
       <td><%=rs.getString(4) %></td>
       </tr>
       
        <tr>
       <td>MATHS</td>
       <td><%=rs.getString(5) %></td>
       </tr>
           
           <% 
               }
else
   {
%>
<p style="color:white;font-weight: bold">
<%="Invaid RNO"%>
</p>
<%   }
}

                }
                catch(Exception e)
                 {
                 out.print(e);
                 }
                %>
                </table>
                </form>
                </center>
                </div>
                </body>
                </html>