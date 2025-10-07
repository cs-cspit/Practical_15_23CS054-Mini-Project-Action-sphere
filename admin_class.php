<?php
session_start();
ini_set('display_errors', 1);

class Action {
    private $db;

    public function __construct() {
        ob_start();
        include 'db_connect.php';
        $this->db = $conn;
    }

    function __destruct() {
        $this->db->close();
        ob_end_flush();
    }

    function login() {
        extract($_POST);
        $qry = $this->db->query("SELECT *, concat(firstname, ' ', lastname) as name FROM users WHERE email = '".$this->db->real_escape_string($email)."' AND password = '".md5($password)."'");

        if ($qry->num_rows > 0) {
            foreach ($qry->fetch_array() as $key => $value) {
                if ($key != 'password' && !is_numeric($key)) {
                    $_SESSION['login_' . $key] = $value;
                }
            }
            return 1;
        } else {
            return 2;
        }
    }

    function logout() {
        session_destroy();
        foreach ($_SESSION as $key => $value) {
            unset($_SESSION[$key]);
        }
        header("location:login.php");
    }

    function login2() {
        extract($_POST);
        $qry = $this->db->query("SELECT *, concat(lastname, ', ', firstname, ' ', middlename) as name FROM students WHERE student_code = '".$this->db->real_escape_string($student_code)."'");

        if ($qry->num_rows > 0) {
            foreach ($qry->fetch_array() as $key => $value) {
                if ($key != 'password' && !is_numeric($key)) {
                    $_SESSION['rs_' . $key] = $value;
                }
            }
            return 1;
        } else {
            return 3;
        }
    }

    function save_user() {
        extract($_POST);
        $data = "";
        foreach ($_POST as $k => $v) {
            if (!in_array($k, array('id', 'cpass', 'password')) && !is_numeric($k)) {
                $data .= (empty($data) ? "" : ", ") . "$k='".$this->db->real_escape_string($v)."'";
            }
        }

        if (!empty($password)) {
            $data .= ", password='".md5($password)."'";
        }

        $check = $this->db->query("SELECT * FROM users WHERE email = '".$this->db->real_escape_string($email)."' " . (!empty($id) ? " AND id != {$id} " : ''))->num_rows;
        if ($check > 0) {
            return 2;
            exit;
        }

        if (isset($_FILES['img']) && $_FILES['img']['tmp_name'] != '') {
            $fname = strtotime(date('y-m-d H:i')).'_'.$_FILES['img']['name'];
            move_uploaded_file($_FILES['img']['tmp_name'], 'assets/uploads/'. $fname);
            $data .= ", avatar = '$fname'";
        }

        if (empty($id)) {
            $save = $this->db->query("INSERT INTO users SET $data");
        } else {
            $save = $this->db->query("UPDATE users SET $data WHERE id = $id");
        }

        if ($save) {
            return 1;
        }
    }

    function signup() {
        extract($_POST);
        $data = "";
        foreach ($_POST as $k => $v) {
            if (!in_array($k, array('id', 'cpass')) && !is_numeric($k)) {
                if ($k == 'password') {
                    if (empty($v)) continue;
                    $v = md5($v);
                }
                $data .= (empty($data) ? "" : ", ") . "$k='".$this->db->real_escape_string($v)."'";
            }
        }

        $check = $this->db->query("SELECT * FROM users WHERE email = '".$this->db->real_escape_string($email)."' " . (!empty($id) ? " AND id != {$id} " : ''))->num_rows;
        if ($check > 0) {
            return 2;
            exit;
        }

        if (isset($_FILES['img']) && $_FILES['img']['tmp_name'] != '') {
            $fname = strtotime(date('y-m-d H:i')).'_'.$_FILES['img']['name'];
            move_uploaded_file($_FILES['img']['tmp_name'], 'assets/uploads/'. $fname);
            $data .= ", avatar = '$fname'";
        }

        if (empty($id)) {
            $save = $this->db->query("INSERT INTO users SET $data");
        } else {
            $save = $this->db->query("UPDATE users SET $data WHERE id = $id");
        }

        if ($save) {
            if (empty($id)) $id = $this->db->insert_id;

            foreach ($_POST as $key => $value) {
                if (!in_array($key, array('id', 'cpass', 'password')) && !is_numeric($key)) {
                    $_SESSION['login_'.$key] = $value;
                }
            }
            $_SESSION['login_id'] = $id;
            if (isset($_FILES['img']) && !empty($_FILES['img']['tmp_name'])) {
                $_SESSION['login_avatar'] = $fname;
            }
            return 1;
        }
    }

    function update_user() {
        extract($_POST);
        $data = "";
        foreach ($_POST as $k => $v) {
            if (!in_array($k, array('id', 'cpass', 'table', 'password')) && !is_numeric($k)) {
                $data .= (empty($data) ? "" : ", ") . "$k='".$this->db->real_escape_string($v)."'";
            }
        }

        $check = $this->db->query("SELECT * FROM users WHERE email = '".$this->db->real_escape_string($email)."' " . (!empty($id) ? " AND id != {$id} " : ''))->num_rows;
        if ($check > 0) {
            return 2;
            exit;
        }

        if (isset($_FILES['img']) && $_FILES['img']['tmp_name'] != '') {
            $fname = strtotime(date('y-m-d H:i')).'_'.$_FILES['img']['name'];
            move_uploaded_file($_FILES['img']['tmp_name'], 'assets/uploads/'. $fname);
            $data .= ", avatar = '$fname'";
        }

        if (!empty($password)) {
            $data .= ", password='".md5($password)."'";
        }

        if (empty($id)) {
            $save = $this->db->query("INSERT INTO users SET $data");
        } else {
            $save = $this->db->query("UPDATE users SET $data WHERE id = $id");
        }

        if ($save) {
            foreach ($_POST as $key => $value) {
                if ($key != 'password' && !is_numeric($key)) {
                    $_SESSION['login_'.$key] = $value;
                }
            }
            if (isset($_FILES['img']) && !empty($_FILES['img']['tmp_name'])) {
                $_SESSION['login_avatar'] = $fname;
            }
            return 1;
        }
    }

    function delete_user() {
        extract($_POST);
        $delete = $this->db->query("DELETE FROM users WHERE id = ".$id);
        if ($delete) return 1;
    }

    function save_system_settings() {
        extract($_POST);
        $data = '';
        foreach ($_POST as $k => $v) {
            if (!is_numeric($k)) {
                $data .= (empty($data) ? "" : ", ") . "$k='".$this->db->real_escape_string($v)."'";
            }
        }

        if ($_FILES['cover']['tmp_name'] != '') {
            $fname = strtotime(date('y-m-d H:i')).'_'.$_FILES['cover']['name'];
            move_uploaded_file($_FILES['cover']['tmp_name'], '../assets/uploads/'. $fname);
            $data .= ", cover_img = '$fname'";
        }

        $chk = $this->db->query("SELECT * FROM system_settings");
        if ($chk->num_rows > 0) {
            $save = $this->db->query("UPDATE system_settings SET $data WHERE id = ".$chk->fetch_array()['id']);
        } else {
            $save = $this->db->query("INSERT INTO system_settings SET $data");
        }

        if ($save) {
            foreach ($_POST as $k => $v) {
                if (!is_numeric($k)) {
                    $_SESSION['system'][$k] = $v;
                }
            }
            if ($_FILES['cover']['tmp_name'] != '') {
                $_SESSION['system']['cover_img'] = $fname;
            }
            return 1;
        }
    }

    function save_image() {
        extract($_FILES['file']);
        if (!empty($tmp_name)) {
            $fname = strtotime(date("Y-m-d H:i"))."_".(str_replace(" ","-",$name));
            $move = move_uploaded_file($tmp_name, 'assets/uploads/'. $fname);
            $protocol = strtolower(substr($_SERVER["SERVER_PROTOCOL"], 0, 5)) == 'https' ? 'https' : 'http';
            $url = $protocol."://".$_SERVER['HTTP_HOST']."/assets/uploads/".$fname;
            return json_encode(array('url' => $url));
        }
    }

    function save_task() {
        extract($_POST);
        $data = "";
        foreach ($_POST as $k => $v) {
            if (!in_array($k, array('id')) && !is_numeric($k)) {
                $data .= (empty($data) ? "" : ", ") . "$k='".$this->db->real_escape_string($v)."'";
            }
        }

        if (empty($id)) {
            $save = $this->db->query("INSERT INTO task_list SET $data");
        } else {
            $save = $this->db->query("UPDATE task_list SET $data WHERE id = $id");
        }

        if ($save) {
            return 1;
        } else {
            return 0; // Handle error case here
        }
    }

    function delete_task() {
        extract($_POST);
        $delete = $this->db->query("DELETE FROM task_list WHERE id = ".$id);
        if ($delete) return 1;
    }
}
