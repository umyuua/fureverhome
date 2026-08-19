<nav class="navbar navbar-expand-lg navbar-dark shadow-sm py-3" style="background-color: #ff9f43;">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/admin/dashboard">
            <i class="fa-solid fa-paw me-2"></i>FurEver Admin
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#adminNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="adminNav">
            <div class="navbar-nav ms-auto">
                <a class="nav-link text-white fw-bold px-3" href="${pageContext.request.contextPath}/admin/dashboard">
                    <i class="fa-solid fa-gauge-high me-1"></i> Dashboard
                </a>
                <a class="nav-link text-white px-3" href="#" onclick="confirmLogout('${pageContext.request.contextPath}/logout')">
                    <i class="fa-solid fa-right-from-bracket me-1"></i> Logout
                </a>
            </div>
        </div>
    </div>
</nav>

<script>
    function confirmLogout(url) {
        if (confirm("Are you sure you want to log out of the Admin panel?")) {
            window.location.href = url;
        }
    }
</script>
