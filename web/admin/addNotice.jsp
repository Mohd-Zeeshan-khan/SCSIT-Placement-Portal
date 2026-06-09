<!DOCTYPE html>
<html>
<head>
    <title>Add Notice</title>
</head>
<body>

<h2>Add Notice</h2>

<form action="../AddNoticeServlet" method="post">

    Title:
    <input type="text" name="title"><br><br>

    Description:
    <textarea name="description"></textarea><br><br>
    
    Google Form Link:
    <input type="text"
       name="googleFormLink">
       <br><br>

    <input type="submit" value="Publish Notice">

</form>

</body>
</html>