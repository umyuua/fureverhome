<%@page contentType="text/html"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login | Furever Home</title>
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; font-family: 'Quicksand', sans-serif; }
        .login-container {
            background: #fff;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
        }
        .side-image {
            background: linear-gradient(135deg, #ff9f43, #feca57);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            padding: 40px;
            text-align: center;
        }
        .btn-primary { 
            background-color: #ff9f43; 
            border: none; 
            font-weight: 700;
            padding: 12px;
            border-radius: 10px;
        }
        .btn-primary:hover { background-color: #e67e22; }
        .form-control { border-radius: 10px; }
        .error-box { background: #fff5f5; color: #d63031; border-left: 5px solid #d63031; border-radius: 10px; }
    </style>
</head>
<body class="d-flex align-items-center min-vh-100">

<div class="container">
    <div class="row justify-content-center">
        <div class="col-lg-10 login-container">
            <div class="row">
                <div class="col-md-5 side-image d-none d-md-flex flex-column">
                    <h3 class="text-white">Welcome Back!</h3>
                    <p>Log in to continue your adoption journey with your new best friend.</p>
                    <i class="fa-solid fa-paw mt-3" style="font-size: 5rem; color: white; opacity: 0.8;"></i>
                </div>

                <div class="col-md-7 p-5">
                    <h2 class="mb-4"><i class="fa-solid fa-right-to-bracket" style="color: #ff9f43;"></i> Login</h2>

                    <c:if test="${not empty error}">
                        <div class="alert error-box mb-4"><strong>Oops!</strong> ${error}</div>
                    </c:if>

                    <form action="login" method="post">
                        <div class="mb-3">
                            <label class="form-label"><i class="fa-solid fa-envelope me-2"></i>Email</label>
                            <input type="email" name="email" class="form-control" required>
                        </div>
                        <div class="mb-4">
                            <label class="form-label"><i class="fa-solid fa-key me-2"></i>Password</label>
                            <input type="password" name="password" class="form-control" required>
                        </div>
                        <button type="submit" class="btn btn-primary w-100"><i class="fa-solid fa-arrow-right-to-bracket me-2"></i>Login</button>
                    </form>

                    <div class="text-center mt-4">
                        Don't have an account? <a href="register" class="text-decoration-none fw-bold" style="color: #ff9f43;">Register here</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<%-- Success Modal --%>
<c:if test="${not empty sessionScope.success}">
    <div class="modal fade show" id="successModal" tabindex="-1" style="display: block; background: rgba(0,0,0,0.5);">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content p-3">
                <div class="modal-header border-0">
                    <h5 class="modal-title"><i class="fa-solid fa-circle-check" style="color: #27ae60;"></i> Success!</h5>
                </div>
                <div class="modal-body">${sessionScope.success}</div>
                <div class="modal-footer border-0">
                    <button type="button" class="btn btn-primary" onclick="this.closest('.modal').style.display='none'">OK</button>
                </div>
            </div>
        </div>
    </div>
    <% session.removeAttribute("success"); %>
</c:if>

</body>
</html>