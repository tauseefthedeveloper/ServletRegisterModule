<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Signup Page</title>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css">
<script
	src="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/js/materialize.min.js"></script>
</head>
<body
	style="background: url(img/bac.jpg); background-size: cover; background-attachment: fixed; height: 100vh">
	<div class="container">
		<div class="row">
			<div class="col m6 offset-m3">
				<div class="card">
					<div class="card-content">
						<h3 style="margin-top: 10px" class="center-align">Register
							here !!</h3>
						<h5 id="msg" class="center-align"></h5>
						<div class="form center-align">
							<form action="register1" method="post" id="myform" enctype="multipart/form-data">
								<input type="text" name="user_name"
									placeholder="Enter user name" /> <input type="password"
									name="user_password" placeholder="Enter user password" /> <input
									type="email" name="user_email" placeholder="Enter user email" />
								<div class="file-field input-field">
                                   <div class="btn">
                                       <span>File</span> <input name="user_image"
											type="file">
									</div>
                                   <div class="file-path-wrapper">
                                           <input class="file-path validate" type="text">
                                    </div>
                                 </div>
								<button type="submit" class="btn red">Submit</button>
							</form>
						</div>
						<div class="loader center-align"
							style="margin-top: 10px; display: none;">
							<div class="progress">
								<div class="indeterminate"></div>
							</div>
							<div>
								<h5>Please wait...</h5>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<script src="https://code.jquery.com/jquery-3.7.1.min.js"
		integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo="
		crossorigin="anonymous"></script>
<script>
document.addEventListener("DOMContentLoaded", function () {
    var form = document.getElementById("myform");

    form.addEventListener("submit", function (event) {
        event.preventDefault();

        var formData = new FormData(form);

        document.querySelector(".loader").style.display = "block";
        document.querySelector(".form").style.display = "none";

        fetch("register1", {
            method: "POST",
            body: formData // ✅ No need to manually set Content-Type
        })
        .then(function (response) {
            return response.text();
        })
        .then(function (data) {
            document.querySelector(".loader").style.display = "none";
            document.querySelector(".form").style.display = "block";

            if (data.trim() === "done") {
                document.getElementById("msg").innerHTML = "Successfully Registered.";
                document.getElementById("msg").style.color = "green";
            } else {
                document.getElementById("msg").innerHTML = "Something went wrong.";
                document.getElementById("msg").style.color = "red";
            }
        })
        .catch(function (error) {
            document.querySelector(".loader").style.display = "none";
            document.querySelector(".form").style.display = "block";
            document.getElementById("msg").innerHTML = "Something went wrong with Server.";
            document.getElementById("msg").style.color = "red";
        });
    });
});
</script>
</body>
</html>