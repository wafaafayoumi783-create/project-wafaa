<?php
//بجيب ملف الاتصال بقاعدة البيانات يعني بدل ما نكتب الاتصال بكل مرة , بنستعدي الملف الجاهز
include("db1.php");
// هان بينفذ امر ، بجيب كل البيانات من جدول الاخبار وبيخزنهم داخل متغير النتيجة
$result = mysqli_query($conn,"select * from news where deleted=0");
// لو كان في خطأ اوقف البرنامج ويعرض سبب الخطأ
if(!$result){
    die(mysqli_error($conn));
}

?>

<table border="1">

<tr>
    <th>title</th>
    <th>details</th>
    <th>image</th>
     <th>update</th>
     <th>delete</th>
</tr>

<?php
// حلقة تكرار طالما في اخبار جيب الخبر وخزنه داخل صف

while($row = mysqli_fetch_assoc($result)){

?>

<tr>

<td><?php echo $row['title']; ?></td>


<td><?php echo $row['details']; ?></td>
<td>

<img src="images/<?php echo $row['image']; ?>" width="100">

</td>
<td>
<a href="update_news1.php?id=<?php echo $row['id']; ?>">update</a>
</td>
<td>
<a href="delete_news1.php?id=<?php echo $row['id']; ?>">delete</a>
</td>

</tr>

<?php
}
?>

</table>