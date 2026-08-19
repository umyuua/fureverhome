<%@page contentType="text/html"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register | Furever Home</title>
    <!-- Google Font: Quicksand -->
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { 
            background-color: #f8f9fa; 
            font-family: 'Quicksand', sans-serif; /* Applied friendly font */
        }
        .register-container {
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
            font-weight: 700; /* Bolder font for buttons */
            padding: 12px;
            border-radius: 10px;
        }
        .btn-primary:hover { background-color: #e67e22; }
        .form-control { border-radius: 10px; }
        .form-control:focus { border-color: #ff9f43; box-shadow: 0 0 0 0.25rem rgba(255, 159, 67, 0.25); }
        .error-box { background: #fff5f5; color: #d63031; border-left: 5px solid #d63031; border-radius: 10px; }
        h2, h3 { font-weight: 700; color: #2d3436; }
    </style>
</head>
<body class="d-flex align-items-center min-vh-100">

<div class="container">
    <div class="row justify-content-center">
        <div class="col-lg-10 register-container">
            <div class="row">
                <!-- Side Graphic -->
                <div class="col-md-5 side-image d-none d-md-flex flex-column">
                    <h3 class="text-white">Find Your New Best Friend</h3>
                    <p>Join the Furever Home family and start your adoption journey today.</p>
                    <i class="fa-solid fa-paw mt-3" style="font-size: 5rem; color: white; opacity: 0.8;"></i>
                </div>

                <!-- Form Side -->
                <div class="col-md-7 p-5">
                    <h2 class="mb-4">
                        <i class="fa-solid fa-paw" style="color: #ff9f43;"></i> Create Account
                    </h2>
                    
                    <c:if test="${not empty error}">
                        <div class="alert error-box mb-4">
                            <strong>Oops!</strong> ${error}
                        </div>
                    </c:if>

                    <form action="register" method="post">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label"><i class="fa-solid fa-user me-2"></i>Full Name</label>
                                <input type="text" name="fullName" class="form-control" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label"><i class="fa-solid fa-envelope me-2"></i>Email</label>
                                <input type="email" name="email" class="form-control" required>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label"><i class="fa-solid fa-phone me-2"></i>Phone</label>
                            <input type="text" name="phone" class="form-control">
                        </div>
                        <div class="mb-4">
                            <label class="form-label"><i class="fa-solid fa-lock me-2"></i>Password</label>
                            <input type="password" name="password" class="form-control" required>
                        </div>
                        
                        <button type="submit" class="btn btn-primary w-100">Sign Up</button>
                    </form>

                    <div class="text-center mt-4">
                        Already have an account? <a href="login" class="text-decoration-none fw-bold" style="color: #ff9f43;">Login here</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>