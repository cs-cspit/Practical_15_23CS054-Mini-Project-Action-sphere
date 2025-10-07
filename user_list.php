<?php include 'db_connect.php' ?>
<div class="col-12">
	<div class="card card-outline card-success">
		<div class="card-header d-flex justify-content-between align-items-center">
			<h3 class="card-title">User List</h3>
			<div class="card-tools">
				<a class="btn btn-sm btn-default btn-flat border-primary" href="./index.php?page=new_user">
					<i class="fa fa-plus"></i> Add New User
				</a>
			</div>
		</div>
		<div class="card-body table-responsive">
			<table class="table table-hover table-bordered" id="list">
				<thead>
					<tr>
						<th class="text-center">#</th>
						<th>Name</th>
						<th>Email</th>
						<th>Role</th>
						<th>Action</th>
					</tr>
				</thead>
				<tbody>
					<?php
					$i = 1;
					$type = array('',"Admin","Project Manager","Employee");
					$qry = $conn->query("SELECT *,concat(firstname,' ',lastname) as name FROM users order by concat(firstname,' ',lastname) asc");
					while($row= $qry->fetch_assoc()):
					?>
					<tr>
						<th class="text-center"><?php echo $i++ ?></th>
						<td><b><?php echo ucwords($row['name']) ?></b></td>
						<td><b><?php echo $row['email'] ?></b></td>
						<td><b><?php echo $type[$row['type']] ?></b></td>
						<td class="text-center">
							<div class="btn-group">
								<button type="button" class="btn btn-sm btn-default btn-flat border-info dropdown-toggle" data-toggle="dropdown" aria-expanded="true">
		                          Action
		                        </button>
		                        <div class="dropdown-menu">
		                          <a class="dropdown-item view_user" href="javascript:void(0)" data-id="<?php echo $row['id'] ?>">View</a>
		                          <div class="dropdown-divider"></div>
		                          <a class="dropdown-item" href="./index.php?page=edit_user&id=<?php echo $row['id'] ?>">Edit</a>
		                          <div class="dropdown-divider"></div>
		                          <a class="dropdown-item delete_user" href="javascript:void(0)" data-id="<?php echo $row['id'] ?>">Delete</a>
		                        </div>
							</div>
						</td>
					</tr>	
				<?php endwhile; ?>
				</tbody>
			</table>
		</div>
	</div>
</div>
<script>
	$(document).ready(function(){
		$('#list').dataTable()
	$('.view_user').click(function(){
		uni_modal("<i class='fa fa-id-card'></i> User Details","view_user.php?id="+$(this).attr('data-id'))
	})
	$('.delete_user').click(function(){
	_conf("Are you sure to delete this user?","delete_user",[$(this).attr('data-id')])
	})
	})
	function delete_user($id){
		start_load()
		$.ajax({
			url:'ajax.php?action=delete_user',
			method:'POST',
			data:{id:$id},
			success:function(resp){
				if(resp==1){
					alert_toast("Data successfully deleted",'success')
					setTimeout(function(){
						location.reload()
					},1500)

				}
			}
		})
	}
</script>

<style>
	.table-responsive {
		overflow-x: auto;
	}

	/* Responsive padding and font adjustments */
	.table th, .table td {
		vertical-align: middle !important;
		white-space: nowrap;
		font-size: 0.9rem;
	}

	/* Adjust button size for smaller screens */
	.card-tools .btn {
		padding: 5px 10px;
		font-size: 0.875rem;
	}

	@media (max-width: 576px) {
		.card-title {
			font-size: 1rem;
		}
		.card-tools .btn {
			width: 100%;
			margin-top: 5px;
		}
	}
</style>
