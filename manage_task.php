<?php 
include 'db_connect.php';
if(isset($_GET['id'])){
    $qry = $conn->query("SELECT * FROM task_list where id = ".$_GET['id'])->fetch_array();
    foreach($qry as $k => $v){
        $$k = $v;
    }
}
?>
<div class="container-fluid">
    <form action="" id="manage-task" enctype="multipart/form-data">
        <input type="hidden" name="id" value="<?php echo isset($id) ? $id : '' ?>">
        <input type="hidden" name="project_id" value="<?php echo isset($_GET['pid']) ? $_GET['pid'] : '' ?>">
        
        <div class="form-group">
            <label for="task">Task</label>
            <input type="text" class="form-control form-control-sm" name="task" id="task" value="<?php echo isset($task) ? $task : '' ?>" required>
        </div>
        
        <div class="form-group">
            <label for="description">Description</label>
            <textarea name="description" id="description" cols="30" rows="5" class="form-control"><?php echo isset($description) ? trim($description) : '' ?></textarea>
        </div>
        
        <div class="form-group">
            <label for="status">Status</label>
            <select name="status" id="status" class="custom-select custom-select-sm">
                <option value="1" <?php echo isset($status) && $status == 1 ? 'selected' : '' ?>>Pending</option>
                <option value="2" <?php echo isset($status) && $status == 2 ? 'selected' : '' ?>>On-Progress</option>
                <option value="3" <?php echo isset($status) && $status == 3 ? 'selected' : '' ?>>Done</option>
            </select>
        </div>
        
        <div class="form-group">
            <label for="uploaded_file">Upload File</label>
            <input type="file" name="uploaded_file" id="uploaded_file" class="form-control-file">
        </div>
        
        <button type="submit" class="btn btn-primary btn-block">Save Task</button>
    </form>
</div>

<script>
    $(document).ready(function(){
        $('#manage-task').submit(function(e){
            e.preventDefault();
            start_load();
            $.ajax({
                url: 'ajax.php?action=save_task',
                data: new FormData($(this)[0]),
                cache: false,
                contentType: false,
                processData: false,
                method: 'POST',
                type: 'POST',
                success: function(resp){
                    if(resp == 1){
                        alert_toast('Data successfully saved', "success");
                        setTimeout(function(){
                            location.reload();
                        }, 1500);
                    } else {
                        alert_toast('Error saving data', "error");
                    }
                }
            });
        });
        
        // Make modal dialog full-screen on mobile
        $('.modal-dialog').css({
            'max-width': '100% !important',
            'width': '100% !important',
            'height': 'auto !important',
            'max-height': '100vh !important',
            'margin': '0 !important',
            'padding': '0 !important'
        });
        $('.modal-content').css({
            'border-radius': '0 !important',
            'height': '100% !important',
            'padding': '10px !important'
        });
    });
</script>

<style>
    /* Full-width adjustments with !important */
    .container-fluid {
        width: 100% !important;
        padding: 10px !important;
    }

    .form-group label {
        font-weight: 600 !important;
    }

    .btn-block {
        width: 100% !important;
    }

    .form-control, .custom-select, .form-control-file, .btn-block {
        font-size: 1rem !important;
    }

    /* Responsive adjustments for textarea and other elements */
    @media (max-width: 576px) {
        #description {
            height: 150px !important;
        }
    }
</style>

<?php 
// Handle file upload in the backend
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $task_id = $_POST['id'];
    $uploaded_file = '';

    // File upload logic
    if(isset($_FILES['uploaded_file']) && $_FILES['uploaded_file']['error'] == 0){
        $target_dir = "assets/uploaded-files/";
        $target_file = $target_dir . basename($_FILES["uploaded_file"]["name"]);

        // Check if the directory exists and create it if not
        if (!file_exists($target_dir)) {
            mkdir($target_dir, 0777, true);
        }

        // Move the uploaded file to the target directory
        if (move_uploaded_file($_FILES["uploaded_file"]["tmp_name"], $target_file)) {
            $uploaded_file = $target_file;
        } else {
            echo "Error uploading the file.";
        }
    }

    // Update the database with the file path
    $sql = "UPDATE task_list SET uploaded_file = '$uploaded_file' WHERE id = $task_id";
    if ($conn->query($sql) === TRUE) {
        echo 1; // Success
    } else {
        echo "Error: " . $conn->error; // Error handling
    }
}
?>
