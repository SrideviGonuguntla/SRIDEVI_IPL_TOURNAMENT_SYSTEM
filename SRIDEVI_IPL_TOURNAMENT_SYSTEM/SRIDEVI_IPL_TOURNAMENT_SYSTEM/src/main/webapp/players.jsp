<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.ipl.Player" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>IPL Players</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    min-height:100vh;
    background:linear-gradient(135deg,#ff512f,#dd2476);
    display:flex;
    justify-content:center;
    align-items:center;
    padding:30px;
}

.container{
    width:95%;
    max-width:1200px;
    background:white;
    border-radius:20px;
    padding:30px;
    box-shadow:0 15px 35px rgba(0,0,0,0.25);
}

h1{
    text-align:center;
    color:#dd2476;
    margin-bottom:25px;
}

.home-btn{
    display:inline-block;
    text-decoration:none;
    background:#dd2476;
    color:white;
    padding:12px 20px;
    border-radius:8px;
    margin-bottom:20px;
}

.home-btn:hover{
    background:#c2185b;
}

table{
    width:100%;
    border-collapse:collapse;
}

th{
    background:#dd2476;
    color:white;
    padding:15px;
}

td{
    padding:12px;
    text-align:center;
    border-bottom:1px solid #ddd;
}

tr:nth-child(even){
    background:#fff3f8;
}

tr:hover{
    background:#ffe0ec;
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

<h1>🏏 IPL Players</h1>

<a href="index.jsp" class="home-btn">🏠 Back to Home</a>

<br><br>

<table>

<tr>
    <th>Player ID</th>
    <th>Player Name</th>
    <th>Team ID</th>
    <th>Role</th>
</tr>

<%
ArrayList<Player> players =
        (ArrayList<Player>)request.getAttribute("players");

if(players != null && !players.isEmpty()){

    for(Player player : players){
%>

<tr>
    <td><%= player.getPlayerId() %></td>
    <td><%= player.getPlayerName() %></td>
    <td><%= player.getTeamId() %></td>
    <td><%= player.getRole() %></td>
</tr>

<%
    }
}else{
%>

<tr>
    <td colspan="4" class="no-data">
        No Players Found
    </td>
</tr>

<%
}
%>

</table>

</div>

</body>
</html>