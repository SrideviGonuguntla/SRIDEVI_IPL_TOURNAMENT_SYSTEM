<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add IPL Player</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#ff512f,#dd2476);
}

.container{

    width:500px;
    background:white;
    padding:35px;
    border-radius:20px;

    box-shadow:
    0 10px 30px rgba(0,0,0,0.25);
}

h1{
    text-align:center;
    color:#dd2476;
    margin-bottom:25px;
}

input,
select{

    width:100%;
    padding:12px;
    margin-top:8px;
    margin-bottom:18px;

    border:1px solid #ccc;
    border-radius:8px;
}

label{
    font-weight:bold;
    color:#444;
}

button{

    width:100%;
    padding:14px;

    border:none;
    border-radius:8px;

    background:#dd2476;
    color:white;

    font-size:16px;
    cursor:pointer;
}

button:hover{

    background:#c2185b;
}

.back{

    display:block;
    text-align:center;
    margin-top:15px;
    text-decoration:none;
    color:#dd2476;
}

</style>

</head>

<body>

<div class="container">

<h1>🏏 Add IPL Player</h1>

<form action="addPlayer" method="post">

<label>Player Name</label>

<input
type="text"
name="playerName"
required>

<label>Team ID</label>

<input
type="number"
name="teamId"
required>

<label>Role</label>

<select name="role">

<option value="Batsman">Batsman</option>

<option value="Bowler">Bowler</option>

<option value="All-Rounder">All-Rounder</option>

<option value="Wicket Keeper">Wicket Keeper</option>

</select>

<button type="submit">

Add Player

</button>

</form>

<a href="index.jsp" class="back">

← Back To Home

</a>

</div>

</body>
</html>