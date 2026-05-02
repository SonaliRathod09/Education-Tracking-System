<html>
<head>
<link rel="stylesheet" href="style.css">
<script type="text/javascript" src="xyz.js">
    
</script>
</head>
<body>
    <%@include file= "menudemo1.jsp" %>

<div id="mydata">
<center>
    
    <%
        String s11=request.getParameter("s1");
        if(s11!=null)
        {
            %>
            <%= s11 %>
                    <%
                    }
            %>
        
    <form action="logindemo1.jsp">

        <table cellpadding="12" style="border-radius: 10px;">


<tr>
<td>Enter Name</td>
<td><input type="text" name="u1" class="t1" placeholder="Enter Name.."></td>
</tr>

<tr>
<td>Enter Password</td>
<td><input type="password" name="u2" class="t1" onkeyup="PassValid()" id="t1" placeholder="Enter Password.."></td><br>
<font id="x"> </font>
</tr>


<tr>
<th colspan="2">
<input type="submit" class="b1" value="Login">
</th>
</tr>
    
</table>
</form>
</center>
</div>
</body>
</html>