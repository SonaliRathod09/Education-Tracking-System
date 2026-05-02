<%@page import="java.sql.*" %>
<html>
    <head>
        <link rel="stylesheet" href="style.css"/>
    </head>
<body>   
    <%@include file="menudemo2.jsp" %>
<div id="mydata">
<center>
<form action="updatedemo.jsp">
<table cellpadding="12" style="border-radius:10px;">
<tr>
<td>Enter RNO</td>
<td><input type="text" name="u1" class="t1" placeholder="Enter RNO"></td>
</tr>    
    
    <tr>
<th colspan="2"><input type="submit" name="b1" class="b1" value="search"></th>
</tr> 
<%
String s11=request.getParameter("b1");
if(s11!=null)
{
String s1=request.getParameter("u1");
try
{
 Class.forName("com.mysql.cj.jdbc.Driver");
   Connection con=DriverManager.getConnection("jdbc:mysql:///student?allowPublicKeyRetrieval=true&useSSL=false","root","root");
   Statement st=con.createStatement();
   ResultSet rs=st.executeQuery("select * from insdemo where UNAME='"+s1+"' ");
   if(rs.next())
   {
       %>
       </table>
       </form>
       <form action="updatedemo.jsp">
           <table cellpadding="12" style="border-radius: 10px;">
               <tr>
                   <td>RNO</td>
                   <td><input type="text" value=<%=rs.getString(1) %> name="n1" class="t1"></td>
                   </tr>
             
               <tr>
                   <td>RNO</td>
                   <td><input type="text" value=<%=rs.getString(2) %> name="n2" class="t1"></td>
                   </tr>
                   
                <tr>
                   <td>PHY</td>
                   <td><input type="text" value=<%=rs.getString(3) %> name="n3" class="t1"></td>
                   </tr>
                   
                 <tr>
                   <td>CHE</td>
                   <td><input type="text" value=<%=rs.getString(4) %> name="n4" class="t1"></td>
                   </tr>
                   
                   <tr>
                   <td>MATHS</td>
                   <td><input type="text" value=<%=rs.getString(5) %> name="n5" class="t1"></td>
                   </tr>
                   
                    <tr>
                   <th colspan="2"><input type="submit" value="update" name="b2" class="b1"></th>
                   </tr>
   <%
   }
else
{ %>
<p style="color:black;font-weight: bold">
<%="Invaid RNO"%>
</p>
<%  }

}
catch(Exception e)
{
out.print(e);
}
}

String s2=request.getParameter("b2");
if(s2!=null)
{
String s21=request.getParameter("n1");
String s22=request.getParameter("n2");
String s23=request.getParameter("n3");
String s24=request.getParameter("n4");
String s25=request.getParameter("n5");

try
{
 Class.forName("com.mysql.cj.jdbc.Driver");
   Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/student?allowPublicKeyRetrieval=true&useSSL=false","root","root");
   Statement st=con.createStatement();
   int x=st.executeUpdate("update insdemo set UNAME='"+s22+"',UPHY='"+s23+"',UCHE='"+s24+"',UMATH='"+s25+"' where UNAME='"+s21+"'");
if(x!=0)
{
response.sendRedirect("ShowAll.jsp");
}
con.close();
}
catch(Exception e)
{
out.print(e);
}
}

%>
</table>
    </form>
    </center>
    </div>
</body>    
</html>