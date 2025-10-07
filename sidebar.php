<aside class="main-sidebar">
  <div class="sidebar-wrapper">
    <div class="brand-container">
      <a href="./" class="brand-link">
        <?php if($_SESSION['login_type'] == 1): ?>
          <h3 class="brand-text">ADMIN</h3>
        <?php else: ?>
          <h3 class="brand-text">USER</h3>
        <?php endif; ?>
      </a>
    </div>
    <div class="sidebar-content">
      <nav class="sidebar-nav">
        <ul class="nav-list">
          <li class="nav-item">
            <a href="./" class="nav-link nav-home">
              <i class="nav-icon fas fa-home"></i>
              <span>Dashboard</span>
              <i class="submenu-icon fas fa-chevron-right"></i>
            </a>
          </li>
          <li class="nav-item has-submenu">
            <a href="#" class="nav-link nav-edit_project nav-view_project">
              <i class="nav-icon fas fa-project-diagram"></i>
              <span>Projects</span>
              <i class="submenu-icon fas fa-chevron-right"></i>
            </a>
            <ul class="nav-submenu">
              <?php if($_SESSION['login_type'] != 3): ?>
                <li class="nav-item">
                  <a href="./index.php?page=new_project" class="nav-link nav-new_project">
                    <i class="fas fa-plus nav-icon"></i>
                    <span>Add New</span>
                  </a>
                </li>
              <?php endif; ?>
              <li class="nav-item">
                <a href="./index.php?page=project_list" class="nav-link nav-project_list">
                  <i class="fas fa-list nav-icon"></i>
                  <span>List</span>
                </a>
              </li>
            </ul>
          </li>
          <li class="nav-item">
            <a href="./index.php?page=task_list" class="nav-link nav-task_list">
              <i class="nav-icon fas fa-tasks"></i>
              <span>Tasks</span>
              <i class="submenu-icon fas fa-chevron-right"></i>
            </a>
          </li>
          <?php if($_SESSION['login_type'] != 3): ?>
            <li class="nav-item">
              <a href="./index.php?page=reports" class="nav-link nav-reports">
                <i class="nav-icon fas fa-chart-bar"></i>
                <span>Reports</span>
                <i class="submenu-icon fas fa-chevron-right"></i>
              </a>
            </li>
          <?php endif; ?>
          <?php if($_SESSION['login_type'] == 1): ?>
            <li class="nav-item has-submenu">
              <a href="#" class="nav-link nav-edit_user">
                <i class="nav-icon fas fa-users"></i>
                <span>Users</span>
                <i class="submenu-icon fas fa-chevron-right"></i>
              </a>
              <ul class="nav-submenu">
                <li class="nav-item">
                  <a href="./index.php?page=new_user" class="nav-link nav-new_user">
                    <i class="fas fa-user-plus nav-icon"></i>
                    <span>Add New</span>
                  </a>
                </li>
                <li class="nav-item">
                  <a href="./index.php?page=user_list" class="nav-link nav-user_list">
                    <i class="fas fa-user-friends nav-icon"></i>
                    <span>List</span>
                  </a>
                </li>
              </ul>
            </li>
          <?php endif; ?>
        </ul>
      </nav>
    </div>
  </div>
</aside>

<style>
  .main-sidebar {
    background: linear-gradient(to bottom, #1a1a2e, #16213e);
    color: #ffffff;
    width: 250px;
    height: 100vh;
    position: fixed;
    top: 0;
    left: 0;
    overflow-y: auto;
    transition: all 0.3s ease;
  }

  .sidebar-wrapper {
    padding: 20px 0;
  }

  .brand-container {
    padding: 20px;
    text-align: center;
  }

  .brand-link {
    text-decoration: none;
  }

  .brand-text {
    font-size: 24px;
    font-weight: 600;
    color: #ffffff;
    margin: 0;
    letter-spacing: 1px;
  }

  .sidebar-content {
    padding: 0 10px;
  }

  .nav-list {
    list-style-type: none;
    padding: 0;
    margin: 0;
  }

  .nav-item {
    margin-bottom: 5px;
  }

  .nav-link {
    display: flex;
    align-items: center;
    padding: 12px 15px;
    color: #ffffff;
    text-decoration: none;
    border-radius: 8px;
    transition: all 0.3s ease;
    justify-content: space-between; /* Adds space between text and arrow */
  }

  .nav-link:hover, .nav-link.active {
    background-color: rgba(255, 255, 255, 0.1);
  }

  .nav-icon {
    font-size: 18px;
    text-align: center;
    margin-right: 10px;
    flex-shrink: 0; /* Keeps icon to the left */
  }

  .submenu-icon {
    font-size: 12px;
    transition: transform 0.3s ease;
  }

  .nav-link span {
    flex-grow: 1; /* Fills available space */
    margin-left: 10px; /* Adds space between icon and text */
    font-size: 16px;
  }

  .nav-item.has-submenu > .nav-link {
    justify-content: space-between;
  }

  .nav-item.has-submenu.open > .nav-link .submenu-icon {
    transform: rotate(90deg);
  }

  .nav-submenu {
    list-style-type: none;
    padding-left: 25px;
    max-height: 0;
    overflow: hidden;
    transition: max-height 0.3s ease;
  }

  .nav-item.has-submenu.open .nav-submenu {
    max-height: 500px;
  }

  .nav-submenu .nav-link {
    padding: 8px 15px;
    justify-content: flex-start;
  }
</style>

<script>
  $(document).ready(function(){
    var page = '<?php echo isset($_GET['page']) ? $_GET['page'] : 'home' ?>';
    var s = '<?php echo isset($_GET['s']) ? $_GET['s'] : '' ?>';
    if(s!='')
      page = page+'_'+s;
    if($('.nav-link.nav-'+page).length > 0){
      $('.nav-link.nav-'+page).addClass('active');
      if($('.nav-link.nav-'+page).closest('.nav-submenu').length > 0){
        $('.nav-link.nav-'+page).closest('.nav-submenu').siblings('.nav-link').addClass('active');
        $('.nav-link.nav-'+page).closest('.nav-item.has-submenu').addClass('open');
      }
    }

    $('.nav-item.has-submenu > .nav-link').click(function(e){
      e.preventDefault();
      $(this).parent().toggleClass('open');
    });
  });
</script>
