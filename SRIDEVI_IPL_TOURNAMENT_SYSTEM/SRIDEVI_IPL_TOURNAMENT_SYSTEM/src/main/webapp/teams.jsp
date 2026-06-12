<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.ipl.Team" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>IPL Teams</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

body{
    min-height:100vh;
    background: linear-gradient(135deg,#1e3c72,#2a5298,#6dd5ed);
    display:flex;
    justify-content:center;
    align-items:center;
    padding:30px;
}

.container{
    width:95%;
    max-width:1100px;
    background:white;
    border-radius:20px;
    padding:30px;
    box-shadow:0 15px 35px rgba(0,0,0,0.25);
}

h1{
    text-align:center;
    color:#1e3c72;
    margin-bottom:25px;
    font-size:36px;
}

.home-btn{
    display:inline-block;
    text-decoration:none;
    background:#1e3c72;
    color:white;
    padding:12px 20px;
    border-radius:8px;
    margin-bottom:20px;
    transition:0.3s;
}

.home-btn:hover{
    background:#2a5298;
}

table{
    width:100%;
    border-collapse:collapse;
    overflow:hidden;
    border-radius:12px;
}

thead{
    background:#1e3c72;
    color:white;
}

th{
    padding:16px;
    font-size:18px;
}

td{
    padding:14px;
    text-align:center;
    border-bottom:1px solid #ddd;
}

tbody tr:nth-child(even){
    background:#f4f7ff;
}

tbody tr:hover{
    background:#dfe9ff;
    transition:0.3s;
}

.footer{
    text-align:center;
    margin-top:20px;
    color:#555;
}

.no-data{
    text-align:center;
    color:red;
    font-weight:bold;
    padding:20px;
}

</style>

</head>

<body>

<div class="container">

    <h1>🏏 IPL Teams Management</h1>

    <a href="index.jsp" class="home-btn">🏠 Back to Home</a>

    <table>

        <thead>
            <tr>
                <th>Team ID</th>
                <th>Team Name</th>
                <th>Short Name</th>
            </tr>
        </thead>

        <tbody>

        <%
            ArrayList<Team> teams =
                    (ArrayList<Team>)request.getAttribute("teams");

            if(teams != null && !teams.isEmpty()){

                for(Team team : teams){
        %>

        <tr>
            <td><%= team.getTeamId() %></td>
            <td><%= team.getTeamName() %></td>
            <td><%= team.getShortName() %></td>
        </tr>

        <%
                }
            }
            else{
        %>

        <tr>
            <td colspan="3" class="no-data">
                No Teams Found
            </td>
        </tr>

        <%
            }
        %>

        </tbody>

    </table>

    <div class="footer">
        IPL Tournament System © 2026
    </div>

</div>

</body>
</html>