<?php

include "db1.php";

$id = $_GET['id'];

$result = mysqli_query($conn,"select * from news where id='$id'");

$row = mysqli_fetch_assoc($result);

if(isset($_POST['update'])){

$title = $_POST['title'];

$details = $_POST['details'];

$sql = "UPDATE news SET title='$title' , details='$details' WHERE id='$id'";

mysqli_query($conn,$sql);

header("location:show_news1.php");

}

?>

<form method="POST">

<input type="text" name="title" value="<?php echo $row['title']; ?>">

<br><br>

<textarea name="details"><?php echo $row['details']; ?></textarea>

<br><br>

<input type="submit" name="update" value="update">

</form>