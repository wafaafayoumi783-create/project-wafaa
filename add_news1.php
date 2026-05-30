<?php
// بيستدعي ملف الاتصال بقاعدة البيانات
include "db1.php";
// بيتأكد لو المستخدم ضغط الزر لللحفظ
if(isset($_POST['save'])){
// بياخد النص المكتوب داخل حقل العنوان ويخزنه بمتغير العنوان
$title = $_POST['title'];
// بياخد تفاصيل الخبر من مساحة النص
$details = $_POST['details'];
// ياخد رقم التصنيف المختار من الفائمة
$category_id = $_POST['category_id'];
$image = $_FILES['image']['name'];

$tmp = $_FILES['image']['tmp_name'];

move_uploaded_file($tmp,"images/".$image);
// امر اضافة خبر جديد داخل الجدول
$sql = "INSERT INTO news(title,details,category_id,image)

VALUES('$title','$details','$category_id','$image')";
// يحاول ينفذ امر الاضالفة لو نجحت العملية
if(mysqli_query($conn,$sql)){
    // يعرض كلمة حفظ اثناء الحفظ
    echo "saved";
    // في حال فشل العملية
}else{
    echo mysqli_error($conn);
}

}

?>

<form method="POST" enctype="multipart/form-data">

<input type="text" name="title" placeholder="title">

<br><br>

<textarea name="details" placeholder="details"></textarea>

<br><br>

<select name="category_id">

<?php

$sql = "SELECT * FROM category";

$result = mysqli_query($conn,$sql);

while($row = mysqli_fetch_assoc($result)){

?>

<option value="<?php echo $row['id']; ?>">

<?php echo $row['name']; ?>

</option>

<?php } ?>

</select>

<br><br>
<input type="file" name="image">
<br><br>

<button name="save">save</button>

</form>