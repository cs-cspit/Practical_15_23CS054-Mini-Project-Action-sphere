<?php include 'db_connect.php' ?>
<div class="col-12 col-md-10 offset-md-1">
	<div class="card card-outline card-success">
		<div class="card-header d-flex justify-content-between align-items-center">
            <?php if ($_SESSION['login_type'] != 3): ?>
				<div class="card-tools">
					<a class="btn btn-sm btn-default btn-flat border-primary" href="./index.php?page=new_project">
						<i class="fa fa-plus"></i> Add New Project
					</a>
				</div>
            <?php endif; ?>
		</div>
		<div class="card-body table-responsive">
			<table class="table table-hover table-condensed" id="list">
				<colgroup>
					<col width="5%">
					<col width="35%">
					<col width="15%">
					<col width="15%">
					<col width="20%">
					<col width="10%">
				</colgroup>
				<thead>
					<tr>
						<th class="text-center">#</th>
						<th>Project</th>
						<th>Date Started</th>
						<th>Due Date</th>
						<th>Status</th>
						<th>Action</th>
					</tr>
				</thead>
				<tbody>
					<?php
					$i = 1;
					$stat = array("Pending", "Started", "On-Progress", "On-Hold", "Over Due", "Done");
					$where = "";
					if ($_SESSION['login_type'] == 2) {
						$where = " where manager_id = '{$_SESSION['login_id']}' ";
					} elseif ($_SESSION['login_type'] == 3) {
						$where = " where concat('[',REPLACE(user_ids,',','],['),']') LIKE '%[{$_SESSION['login_id']}]%' ";
					}
					$qry = $conn->query("SELECT * FROM project_list $where order by name asc");
					while ($row = $qry->fetch_assoc()):
						$desc = strip_tags(html_entity_decode($row['description']));
						$tprog = $conn->query("SELECT * FROM task_list where project_id = {$row['id']}")->num_rows;
		                $cprog = $conn->query("SELECT * FROM task_list where project_id = {$row['id']} and status = 3")->num_rows;
						$prog = $tprog > 0 ? ($cprog / $tprog) * 100 : 0;
		                $prog = $prog > 0 ? number_format($prog, 2) : $prog;
		                $prod = $conn->query("SELECT * FROM user_productivity where project_id = {$row['id']}")->num_rows;
						if ($row['status'] == 0 && strtotime(date('Y-m-d')) >= strtotime($row['start_date'])):
							if ($prod > 0 || $cprog > 0) $row['status'] = 2;
							else $row['status'] = 1;
						elseif ($row['status'] == 0 && strtotime(date('Y-m-d')) > strtotime($row['end_date'])):
							$row['status'] = 4;
						endif;
					?>
					<tr>
						<th class="text-center"><?php echo $i++ ?></th>
						<td>
							<p><b><?php echo ucwords($row['name']) ?></b></p>
							<p class="text-truncate"><?php echo $desc ?></p>
						</td>
						<td><b><?php echo date("M d, Y", strtotime($row['start_date'])) ?></b></td>
						<td><b><?php echo date("M d, Y", strtotime($row['end_date'])) ?></b></td>
						<td class="text-center">
							<?php
							  // Adding color to each status badge
							  switch ($stat[$row['status']]) {
								  case 'Pending':
								  	echo "<span class='badge badge-secondary'>{$stat[$row['status']]}</span>";
								  	break;
								  case 'Started':
								  	echo "<span class='badge badge-primary'>{$stat[$row['status']]}</span>";
								  	break;
								  case 'On-Progress':
								  	echo "<span class='badge badge-info'>{$stat[$row['status']]}</span>";
								  	break;
								  case 'On-Hold':
								  	echo "<span class='badge badge-warning'>{$stat[$row['status']]}</span>";
								  	break;
								  case 'Over Due':
								  	echo "<span class='badge badge-danger'>{$stat[$row['status']]}</span>";
								  	break;
								  case 'Done':
								  	echo "<span class='badge badge-success'>{$stat[$row['status']]}</span>";
								  	break;
							  }
							?>
						</td>
						<td class="text-center">
							<button type="button" class="btn btn-default btn-sm dropdown-toggle" data-toggle="dropdown">
		                      Action
		                    </button>
		                    <div class="dropdown-menu">
		                      <a class="dropdown-item view_project" href="./index.php?page=view_project&id=<?php echo $row['id'] ?>">View</a>
		                      <?php if ($_SESSION['login_type'] != 3): ?>
		                      <div class="dropdown-divider"></div>
		                      <a class="dropdown-item" href="./index.php?page=edit_project&id=<?php echo $row['id'] ?>">Edit</a>
		                      <div class="dropdown-divider"></div>
		                      <a class="dropdown-item delete_project" href="javascript:void(0)" data-id="<?php echo $row['id'] ?>">Delete</a>
		                      <?php endif; ?>
		                    </div>
						</td>
					</tr>	
					<?php endwhile; ?>
				</tbody>
			</table>
		</div>
	</div>
</div>
<style>
	.table-responsive {
		overflow-x: auto;
	}
	table p {
		margin: 0 !important;
	}
	table td {
		vertical-align: middle !important;
	}
	.text-truncate {
		max-width: 150px;
		white-space: nowrap;
		overflow: hidden;
		text-overflow: ellipsis;
	}
</style>
<script>
	$(document).ready(function() {
		$('#list').dataTable();
		$('.delete_project').click(function() {
			_conf("Are you sure to delete this project?", "delete_project", [$(this).attr('data-id')]);
		});
	});
	function delete_project($id) {
		start_load();
		$.ajax({
			url: 'ajax.php?action=delete_project',
			method: 'POST',
			data: {id: $id},
			success: function(resp) {
				if (resp == 1) {
					alert_toast("Data successfully deleted", 'success');
					setTimeout(function() {
						location.reload();
					}, 1500);
				}
			}
		});
	}
</script>
