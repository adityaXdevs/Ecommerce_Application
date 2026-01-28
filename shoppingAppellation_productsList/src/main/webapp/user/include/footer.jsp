<style>
/* ================= FOOTER ================= */
.site-footer {
    background: linear-gradient(135deg, #020617, #0f172a);
    color: #e5e7eb;
    padding: 40px 20px 20px 20px;
    font-family: 'Poppins', sans-serif;
}

/* FOOTER CONTAINER */
.footer-container {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    max-width: 1200px;
    margin: 0 auto;
    gap: 30px;
}

/* FOOTER SECTIONS */
.footer-section {
    flex: 1 1 200px;
}

.footer-section h4 {
    font-size: 16px;
    font-weight: 700;
    color: #f8fafc;
    margin-bottom: 14px;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

/* FOOTER LINKS */
.footer-section ul {
    list-style: none;
    padding: 0;
    margin: 0;
}

.footer-section ul li {
    margin-bottom: 10px;
}

.footer-section ul li a {
    display: inline-block;        /* ensures proper clickable area */
    color: #cbd5f5;
    text-decoration: none;
    font-size: 14px;
    transition: color 0.3s, transform 0.3s;
}

.footer-section ul li a:hover {
    color: #3b82f6;
    text-decoration: underline;
    transform: translateX(3px);   /* subtle hover effect */
}

/* FOOTER BOTTOM */
.footer-bottom {
    text-align: center;
    margin-top: 30px;
    font-size: 14px;
    color: #94a3b8;
    border-top: 1px solid rgba(255,255,255,0.1);
    padding-top: 14px;
}

/* SOCIAL LINKS */
.footer-section ul li.social a {
    display: inline-block;
    margin-right: 10px;
}

/* RESPONSIVE */
@media (max-width: 768px) {
    .footer-container {
        flex-direction: column;
        text-align: center;
        gap: 20px;
    }
    .footer-section {
        flex: 1 1 100%;
    }
}

</style>

<footer class="site-footer">
	<div class="footer-container">

		<div class="footer-section">
			<h4>ABOUT</h4>
			<ul>
				<li><a href="<%=request.getContextPath()%>/contact.jsp">Contact
						Us</a></li>
				<li><a href="<%=request.getContextPath()%>/about.jsp">About
						Us</a></li>
				<li><a href="<%=request.getContextPath()%>/careers.jsp">Careers</a></li>
				<li><a href="<%=request.getContextPath()%>/press.jsp">Press</a></li>


			</ul>
		</div>

		<div class="footer-section">
			<h4>SOCIAL</h4>
			<ul>
				<li><a href="https://www.facebook.com/">Facebook</a></li>
				<li><a href="https://x.com/">Twitter</a></li>
				<li><a href="https://youtu.be/xGs_WQUHTZg?si=ClrN4RYu3QJpr-ge">YouTube</a></li>
			</ul>
		</div>

	</div>

	<div class="footer-bottom">© 2026 Shoppeee. All Rights</div>
</footer>

</body>
</html>
