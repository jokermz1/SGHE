<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html lang="en">

<head>
  <meta charset="utf-8" />
  <link rel="apple-touch-icon" sizes="76x76" href="../Style/assets/img/apple-icon.png">
  <link rel="icon" type="image/png" href="../Style/assets/img/farmacia.png">
  <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
  <title>
    SGHE Admin Panel
  </title>
  <meta content='width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=0, shrink-to-fit=no' name='viewport' />
  <!--     Fonts and icons     -->
  <link href="https://fonts.googleapis.com/css?family=Montserrat:400,700,200" rel="stylesheet" />
  <link href="https://maxcdn.bootstrapcdn.com/font-awesome/latest/css/font-awesome.min.css" rel="stylesheet">
  <!-- CSS Files -->
  <link href="../Style/assets/css/bootstrap.min.css" rel="stylesheet" />
  <link href="../Style/assets/css/paper-dashboard.css?v=2.0.1" rel="stylesheet" />
  <!-- CSS Just for demo purpose, don't include it in your project -->
  <link href="../Style/assets/demo/demo.css" rel="stylesheet" />
  <script>
	function getDateNow() {
    let today = new Date();
    let date = today.getFullYear() + '-' +(today.getMonth() + 1).toString().padStart(2, '0') + '-' + today.getDate().toString().padStart(2, '0');
    let time = today.getHours().toString().padStart(2, '0') + ':' + today.getMinutes().toString().padStart(2, '0')+':'+ today.getSeconds().toString().padStart(2, '0');
    
    return date +' '+time;
	}
	document.addEventListener('DOMContentLoaded', (event) => {document.getElementById('inputDateNow').value = getDateNow();});	
</script>
  <style>
	/* Removem as setas de incremento nos inputs do tipo number*/
	input.input-number1,input::-webkit-outer-spin-button,input::-webkit-inner-spin-button {
	  	-webkit-appearance: none;
	  	margin: 0;
		}
	input.input-number1,input[type=number]{
	  		-moz-appearance: textfield;
		}
</style>
  
</head>

<body class="">
<%@page import="model.User, dao.UseryDao" %>
<%
	String idusers=request.getParameter("idusers");
	User user = UseryDao.getUserById(Integer.parseInt(idusers));
%>
  <div class="wrapper ">
    <div class="sidebar" data-color="white" data-active-color="danger">
      <div class="logo">
        <a href="https://www.creative-tim.com" class="simple-text logo-mini">
          <div class="logo-image-small">
            <img src="../Style/assets/img/farmacia.png">
          </div>
          <!-- <p>CT</p> -->
        </a>
        <a href="https://www.creative-tim.com" class="simple-text logo-normal">
          S G H E
          <!-- <div class="logo-image-big">
            <img src="../assets/img/logo-big.png">
          </div> -->
        </a>
      </div>
      <div class="sidebar-wrapper">
        <ul class="nav">
          <li>
            <a href="./admin.jsp">
              <i class="nc-icon nc-bank"></i>
              <p>Dashboard</p>
            </a>
          </li>
          <li>
            <a href="">
              <i class="nc-icon nc-bell-55"></i>
              <p>Notifications</p>
            </a>
          </li>
          <li>
            <a href="./addUser.html">
              <i class="nc-icon nc-single-02"></i>
              <p>Cadastrar Usu&aacute;rio </p>
            </a>
          </li>
          <li>
            <a href="./tables.jsp">
              <i class="nc-icon nc-tile-56"></i>
              <p>Tabelas</p>
            </a>
          </li>
          <li class="active-pro">
            <a href="../index.jsp">
              <i class="nc-icon nc-button-power"></i>
              <p>Terminar Sess&atilde;o </p>
            </a>
          </li>
        </ul>
      </div>
    </div>
    <div class="main-panel">
      <!-- Navbar -->
      <nav class="navbar navbar-expand-lg navbar-absolute fixed-top navbar-transparent">
        <div class="container-fluid">
          <div class="navbar-wrapper">
            <div class="navbar-toggle">
              <button type="button" class="navbar-toggler">
                <span class="navbar-toggler-bar bar1"></span>
                <span class="navbar-toggler-bar bar2"></span>
                <span class="navbar-toggler-bar bar3"></span>
              </button>
            </div>
            <a class="navbar-brand" href="javascript:;">Editar Dados de Usu&aacute;rio </a>
          </div>
          <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navigation" aria-controls="navigation-index" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-bar navbar-kebab"></span>
            <span class="navbar-toggler-bar navbar-kebab"></span>
            <span class="navbar-toggler-bar navbar-kebab"></span>
          </button>
          <div class="collapse navbar-collapse justify-content-end" id="navigation">
            <form>
              <div class="input-group no-border">
                <input type="text" value="" class="form-control" placeholder="Procurar...">
                <div class="input-group-append">
                  <div class="input-group-text">
                    <i class="nc-icon nc-zoom-split"></i>
                  </div>
                </div>
              </div>
            </form>
            <ul class="navbar-nav">
              <li class="nav-item">
                <a class="nav-link btn-magnify" href="javascript:;">
                  <i class="nc-icon nc-layout-11"></i>
                  <p>
                    <span class="d-lg-none d-md-block">Stats</span>
                  </p>
                </a>
              </li>
              <li class="nav-item btn-rotate dropdown">
                <a class="nav-link dropdown-toggle" href="http://example.com" id="navbarDropdownMenuLink" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                  <i class="nc-icon nc-bell-55"></i>
                  <p>
                    <span class="d-lg-none d-md-block">Some Actions</span>
                  </p>
                </a>
                <div class="dropdown-menu dropdown-menu-right" aria-labelledby="navbarDropdownMenuLink">
                  <a class="dropdown-item" href="#">Action</a>
                  <a class="dropdown-item" href="#">Another action</a>
                  <a class="dropdown-item" href="#">Something else here</a>
                </div>
              </li>
              <li class="nav-item">
                <a class="nav-link btn-rotate" href="javascript:;">
                  <i class="nc-icon nc-settings-gear-65"></i>
                  <p>
                    <span class="d-lg-none d-md-block">Account</span>
                  </p>
                </a>
              </li>
            </ul>
          </div>
        </div>
      </nav>
      <!-- End Navbar -->
      <div class="content">
        <div class="row">
          <div class="col-md-4">
            <div class="card card-user">
              <div class="image">
                <img src="../Style/assets/img/damir-bosnjak.jpg" alt="...">
              </div>
              <div class="card-body">
                <div class="author">
                  <a href="#">
                    <img class="avatar border-gray" src="../Style/assets/img/profile.png" alt="...">
                    <h5 class="title">@Admin</h5>
                  </a>
                  <p class="description">
                    @Admin
                  </p>
                </div>
                <p class="description text-center">
                  "Nada a dizer!"
                </p>
              </div>
              <div class="card-footer">
                <hr>
                <div class="button-container">
                  <div class="row">
                    <div class="col-lg-3 col-md-6 col-6 ml-auto">
                      <h5>6<br><small>Files</small></h5>
                    </div>
                    <div class="col-lg-4 col-md-6 col-6 ml-auto mr-auto">
                      <h5>500 MB<br><small>Used</small></h5>
                    </div>
                    <div class="col-lg-3 mr-auto">
                      <h5>0 MZN<br><small>Spent</small></h5>
                    </div>
                  </div>
                </div>
              </div>
            </div>
            <div class="card">
              <div class="card-header">
                <h4 class="card-title">Membros</h4>
              </div>
              <div class="card-body">
                <ul class="list-unstyled team-members">
                  <li>
                    <div class="row">
                      <div class="col-md-2 col-2">
                        <div class="avatar">
                          <img src="../Style/assets/img/user.png" alt="Circle Image" class="img-circle img-no-padding img-responsive">
                        </div>
                      </div>
                      <div class="col-md-7 col-7">
                        Ary Sebastian
                        <br />
                        <span class="text-muted"><small>Offline</small></span>
                      </div>
                      <div class="col-md-3 col-3 text-right">
                        <btn class="btn btn-sm btn-outline-success btn-round btn-icon"><i class="fa fa-envelope"></i></btn>
                      </div>
                    </div>
                  </li>
                  <li>
                    <div class="row">
                      <div class="col-md-2 col-2">
                        <div class="avatar">
                          <img src="../Style/assets/img/usery.png" alt="Circle Image" class="img-circle img-no-padding img-responsive">
                        </div>
                      </div>
                      <div class="col-md-7 col-7">
                        Aristides E.A
                        <br />
                        <span class="text-success"><small>Available</small></span>
                      </div>
                      <div class="col-md-3 col-3 text-right">
                        <btn class="btn btn-sm btn-outline-success btn-round btn-icon"><i class="fa fa-envelope"></i></btn>
                      </div>
                    </div>
                  </li>
                  <li>
                    <div class="row">
                      <div class="col-md-2 col-2">
                        <div class="avatar">
                          <img src="../Style/assets/img/usery.png" alt="Circle Image" class="img-circle img-no-padding img-responsive">
                        </div>
                      </div>
                      <div class="col-ms-7 col-7">
                        SGHE Admin
                        <br />
                        <span class="text-danger"><small>Busy</small></span>
                      </div>
                      <div class="col-md-3 col-3 text-right">
                        <btn class="btn btn-sm btn-outline-success btn-round btn-icon"><i class="fa fa-envelope"></i></btn>
                      </div>
                    </div>
                  </li>
                </ul>
              </div>
            </div>
          </div>
          <div class="col-md-8">
            <div class="card card-user">
              <div class="card-header">
                <h5 class="card-title">Adicionar Usu&aacute;rio </h5>
              </div>
              <div class="card-body">
                <form action="./edit.jsp" method="post">
	
		<tr>
			<td>Nome:</td>
			<td><input type="text" class="form-control" name="username" value="<%=user.getUsername()%>" required></td>
			<td> </td>
			<br>
			<td>Apelido:</td>
			<td><input type="text" class="form-control" name="userlastname" value="<%=user.getUserlastname()%>"  required></td>
		</tr>
		<br>
		<tr>
			<td>Sexo:</td>
			<td>
				<select class="form-control" name="usersex" required>
					<option value="" disabled selected>Selecione</option>
					<option value="M">M</option>
					<option value="F">F</option>
				</select>
			</td>
			<br>
			<td> </td>
			<br>
			<td>Endere&ccedil;o:</td>
			<td><input type="text" class="form-control" name="useraddress" value="<%=user.getUseraddress()%>" required></td>
		</tr>
		<br>
		<tr>
			<td>Contacto:</td>
			<td><input type="text" class="form-control" name="usercontact" value="<%=user.getUsercontact()%>" required></td>
			<td> </td>
			<br>
			<td>Cargo:</td>
			<td>
				<select name="userjob" class="form-control" required>
					<option value="" disabled selected>Selecione um</option>
					<option value="Contabilista">Contabilista</option>
					<option></option>
					<option></option>
					<option></option>
					<option></option>
				</select>
			</td>
		</tr>
		<br>
		<tr>
			<td>Unidade:</td>
			<td>
				<select name="userunity" class="form-control" required>
					<option value="" disabled selected>Selecione um</option>
					<option>Administra&ccedil;&atilde;o</option>
					<option>Oftamologia</option>
					<option>Medicina</option>
					<option>Maternidade</option>
					<option>Pediatria</option>
					<option></option>
					<option></option>
					<option></option>
				</select>
			</td>
		</tr>
		<br>
		<tr>
			<td>Codigo:</td>
			<td>
				<input type="number" name="usercode" class="form-control" disabled="" value="<%=user.getUsercode()%>" step="1" required>
			</td>
			<td></td>
			<br>
			<td>Senha:</td>
			<td>
				<input type="password" name="userpass" class="form-control" value="<%=user.getUserpass()%>" required>
			</td>
			<br>
		</tr>
		<tr>
			<td>Categoria</td>
			<td>
				<select name="usertype" class="form-control" required>
					<option value="" disabled selected>Selecione um</option>
					<option value="admin">admin</option>
					<option value="accountant">contabilista</option>
					<option value="medic">medico</option>
					<option value="rh">registro</option>
          <option value="crematory">crematorio</option>
					<option value="user">user</option>
				</select>
			</td>
			<td></td>
			<br>
			<td>Data de Emiss&atilde;o</td>
			<td>
				<input type="text" name="userrg" id="inputDateNow" class="form-control" readonly>
			</td>
		</tr>
		<br>
		<tr>
			<td>Foto</td>
			<td><input type="file" class="form-control" name="picture" value="<%=user.getPicture()%>"></td>
		</tr>
		<tr>
			<td></td>
		</tr>
		<br>
		<tr>
			<td></td>
			<td>
				<input type="submit" class="btn btn-primary btn-round" value="Salvar">
			</td>
		</tr>
	</table>
</form>
              </div>
            </div>
          </div>
        </div>
      </div>
      <footer class="footer footer-black  footer-white ">
        <div class="container-fluid">
          <div class="row">
            <nav class="footer-nav">
              <ul>
                <li><a href="" target="_blank">SGHE</a></li>
                <li><a href="" target="_blank">Blog</a></li>
                <li><a href="" target="_blank">Licenses</a></li>
              </ul>
            </nav>
            <div class="credits ml-auto">
              <span class="copyright">
                © <script>
                  document.write(new Date().getFullYear())
                </script>, made with <i class="nc-icon nc-air-baloon"></i> by Aristides Est&ecirc;v&atilde;o
              </span>
            </div>
          </div>
        </div>
      </footer>
    </div>
  </div>
  <!--   Core JS Files   -->
  <script src="../assets/js/core/jquery.min.js"></script>
  <script src="../assets/js/core/popper.min.js"></script>
  <script src="../assets/js/core/bootstrap.min.js"></script>
  <script src="../assets/js/plugins/perfect-scrollbar.jquery.min.js"></script>
  <!--  Google Maps Plugin    -->
  <script src="https://maps.googleapis.com/maps/api/js?key=YOUR_KEY_HERE"></script>
  <!-- Chart JS -->
  <script src="../assets/js/plugins/chartjs.min.js"></script>
  <!--  Notifications Plugin    -->
  <script src="../assets/js/plugins/bootstrap-notify.js"></script>
  <!-- Control Center for Now Ui Dashboard: parallax effects, scripts for the example pages etc -->
  <script src="../assets/js/paper-dashboard.min.js?v=2.0.1" type="text/javascript"></script><!-- Paper Dashboard DEMO methods, don't include it in your project! -->
  <script src="../assets/demo/demo.js"></script>
</body>

</html>