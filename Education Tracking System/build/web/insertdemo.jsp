<html>
<head>
<link rel="stylesheet" href="style.css">
</head>
<body>
    <%@include file="menudemo2.jsp" %>

<div id="mydata">
<center>

    <form action="insertdemo1.jsp">
<table cellpadding="12" style="border-radius: 10px;">



<tr>
<td>Enter Roll No.</td>
<td><input type="text"  name="u1" class="t1" placeholder="Enter Roll No.."></td>
</tr>

<tr>
<td>Enter Name </td>
<td><input type="text"  name="u2" class="t1" placeholder="Enter Name.."></td>
</tr>

<tr>
<td>Enter Physics </td>
<td><input type="text"  name="u3" class="t1" placeholder="Enter PHY.."></td>
</tr>

<tr>
<td>Enter Chemistry </td>
<td><input type="text"  name="u4" class="t1" placeholder="Enter CHEM..."></td>
</tr>

<tr>
<td>Enter Maths </td>
<td><input type="text"  name="u5" class="t1" placeholder="Enter MATHS.."></td>
</tr>

<tr>
<th colspan="2">
<input type="submit" class="b1" value="INSERT">
</th>
</tr>
</table>
</form>
</center>
</div>
</body>
</html>