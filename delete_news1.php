<?php

include "db1.php";

$id = $_GET['id'];

$sql = "UPDATE news SET deleted='1' WHERE id='$id'";

mysqli_query($conn,$sql);

header("location:show_news1.php");

?>