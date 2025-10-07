<?php
// Check if a session is already started
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
$twhere = "";
if($_SESSION['login_type'] != 1)
  $twhere = "  ";

$where = "";
if($_SESSION['login_type'] == 2){
  $where = " where manager_id = '{$_SESSION['login_id']}' ";
}elseif($_SESSION['login_type'] == 3){
  $where = " where concat('[',REPLACE(user_ids,',','],['),']') LIKE '%[{$_SESSION['login_id']}]%' ";
}

$where2 = "";
if($_SESSION['login_type'] == 2){
  $where2 = " where p.manager_id = '{$_SESSION['login_id']}' ";
}elseif($_SESSION['login_type'] == 3){
  $where2 = " where concat('[',REPLACE(p.user_ids,',','],['),']') LIKE '%[{$_SESSION['login_id']}]%' ";
}

function getStatusClass($status) {
    switch ($status) {
        case 'Done':
            return 'bg-green-200 text-green-800';
        case 'On-Progress':
            return 'bg-blue-200 text-blue-800';
        case 'Started':
            return 'bg-yellow-200 text-yellow-800';
        case 'On-Hold':
            return 'bg-orange-200 text-orange-800';
        case 'Over Due':
            return 'bg-red-200 text-red-800';
        default:
            return 'bg-gray-200 text-gray-800';
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        body {
            font-family: 'Arial', sans-serif;
        }
        .glassmorphism {
            background: rgba(255, 255, 255, 0.4);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }
    </style>
</head>
<body class="min-h-screen bg-gradient-to-br from-purple-50 to-blue-100 p-8">
    <h1 class="text-4xl font-bold mb-8 text-center text-gray-800">Project Dashboard</h1>
    
    <!-- User Cards Section -->
    <div class="mb-12">
        <h2 class="text-2xl font-semibold mb-4 text-gray-700">Team Members</h2>
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
            <?php
            $user_query = $conn->query("SELECT * FROM users");
            if ($user_query) {
                while($user = $user_query->fetch_assoc()):
                    $full_name = htmlspecialchars($user['firstname'] . ' ' . $user['lastname']);
                    $avatar = htmlspecialchars($user['avatar']);
                    $tasks_assigned_query = $conn->query("SELECT * FROM task_list WHERE project_id = {$user['id']}");
                    $tasks_assigned = $tasks_assigned_query ? $tasks_assigned_query->num_rows : 0;
            ?>
                <div class="glassmorphism rounded-lg overflow-hidden shadow-lg transition-transform duration-300 hover:scale-105" onclick="location.href='index.php?page=view_project&id=<?php echo $user['id']; ?>'">
                    <div class="p-6">
                        <div class="flex items-center space-x-4">
                            <div class="h-16 w-16 rounded-full overflow-hidden">
                                <img src="<?php echo $avatar ? 'assets/uploads/' . $avatar : '/placeholder.svg?height=100&width=100'; ?>" alt="<?php echo $full_name; ?>" class="h-full w-full object-cover">
                            </div>
                            <div>
                                <h3 class="text-xl font-semibold text-gray-800"><?php echo $full_name; ?></h3>
                                <p class="text-sm text-gray-600">Tasks Assigned: <?php echo $tasks_assigned; ?></p>
                            </div>
                        </div>
                        <div class="mt-4">
                            <p class="text-sm text-gray-600">Click to view details</p>
                        </div>
                    </div>
                </div>
            <?php 
                endwhile; 
            } else {
                echo "<p>No users found.</p>";
            }
            ?>
        </div>
    </div>

    <!-- Project Progress Section -->
    <div class="mb-12">
        <h2 class="text-2xl font-semibold mb-4 text-gray-700">Project Progress</h2>
        <div class="space-y-4">
            <?php
            $i = 1;
            $stat = array("Pending","Started","On-Progress","On-Hold","Over Due","Done");
            $qry = $conn->query("SELECT * FROM project_list $where order by name asc");
            if ($qry) {
                while($row = $qry->fetch_assoc()):
                    $prog = 0;
                    $tprog_query = $conn->query("SELECT * FROM task_list where project_id = {$row['id']}");
                    $tprog = $tprog_query ? $tprog_query->num_rows : 0;
                    $cprog_query = $conn->query("SELECT * FROM task_list where project_id = {$row['id']} and status = 3");
                    $cprog = $cprog_query ? $cprog_query->num_rows : 0;
                    $prog = $tprog > 0 ? ($cprog / $tprog) * 100 : 0;
                    $prog = $prog > 0 ? number_format($prog, 2) : $prog;
            ?>
                <div class="glassmorphism rounded-lg overflow-hidden shadow-lg">
                    <div class="p-6">
                        <h3 class="text-xl font-semibold text-gray-800"><?php echo ucwords($row['name']); ?></h3>
                        <p class="text-sm text-gray-600">Due: <?php echo date("Y-m-d", strtotime($row['end_date'])); ?></p>
                        <div class="mt-4">
                            <div class="w-full bg-gray-200 rounded-full h-2.5">
                                <div class="bg-blue-600 h-2.5 rounded-full" style="width: <?php echo $prog; ?>%"></div>
                            </div>
                            <p class="mt-2 text-sm text-gray-600"><?php echo $prog; ?>% Complete</p>
                        </div>
                        <div class="mt-4">
                            <span class="px-2 py-1 rounded-full text-xs font-semibold <?php echo getStatusClass($stat[$row['status']]); ?>">
                                <?php echo $stat[$row['status']]; ?>
                            </span>
                        </div>
                        <div class="mt-4">
                            <a href="./index.php?page=view_project&id=<?php echo $row['id']; ?>" class="text-blue-600 hover:text-blue-800">View Details</a>
                        </div>
                    </div>
                </div>
            <?php 
                endwhile; 
            } else {
                echo "<p>No projects found.</p>";
            }
            ?>
        </div>
    </div>

    <!-- Summary Statistics -->
    <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
        <div class="glassmorphism rounded-lg overflow-hidden shadow-lg">
            <div class="p-6 flex items-center justify-between">
                <div>
                    <p class="text-sm font-medium text-gray-600">Total Projects</p>
                    <p class="text-3xl font-bold text-gray-800"><?php echo $conn->query("SELECT * FROM project_list $where")->num_rows; ?></p>
                </div>
                <svg xmlns="http://www.w3.org/2000/svg" class="h-8 w-8 text-blue-500" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 13.255A23.931 23.931 0 0112 15c-3.183 0-6.22-.62-9-1.745M16 6V4a2 2 0 00-2-2h-4a2 2 0 00-2 2v2m4 6h.01M5 20h14a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
                </svg>
            </div>
        </div>
        <div class="glassmorphism rounded-lg overflow-hidden shadow-lg">
            <div class="p-6 flex items-center justify-between">
                <div>
                    <p class="text-sm font-medium text-gray-600">Total Tasks</p>
                    <p class="text-3xl font-bold text-gray-800"><?php echo $conn->query("SELECT t.*, p.name as pname, p.start_date, p.status as pstatus, p.end_date, p.id as pid FROM task_list t INNER JOIN project_list p ON p.id = t.project_id $where2")->num_rows; ?></p>
                </div>
                <svg xmlns="http://www.w3.org/2000/svg" class="h-8 w-8 text-green-500" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-6 9l2 2 4-4" />
                </svg>
            </div>
        </div>
        <div class="glassmorphism rounded-lg overflow-hidden shadow-lg">
            <div class="p-6 flex items-center justify-between">
                <div>
                    <p class="text-sm font-medium text-gray-600">Team Members</p>
                    <p class="text-3xl font-bold text-gray-800"><?php echo $conn->query("SELECT * FROM users")->num_rows; ?></p>
                </div>
                <svg xmlns="http://www.w3.org/2000/svg" class="h-8 w-8 text-purple-500" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z" />
                </svg>
            </div>
        </div>
    </div>
</body>
</html>