P RETAIL CO. FURNITURE RETAIL MANAGEMENT SYSTEM
PHP + MySQL starter project

REQUIREMENTS
- XAMPP (Apache + MySQL)
- PHP 8+ recommended
- Web browser

INSTALLATION
1. Extract the pretail_system folder into XAMPP's htdocs directory.
   Example: C:\xampp\htdocs\pretail_system
2. Start Apache and MySQL in XAMPP Control Panel.
3. Open phpMyAdmin: http://localhost/phpmyadmin
4. Import database.sql. It creates pretail_db and seeds the six furniture products.
5. Open http://localhost/pretail_system/setup_admin.php once to create the starter Admin.
6. Sign in at http://localhost/pretail_system/login.php
   Admin email: admin@pretail.com
   Temporary password: Admin@12345
7. IMPORTANT: Delete setup_admin.php after creating the Admin account. Change the temporary password before using the system.
8. Open the customer store: http://localhost/pretail_system/
9. Open Admin: http://localhost/pretail_system/admin/

DATABASE SETTINGS
Edit includes/db.php if your MySQL host, username, password, or database name is different.
Default XAMPP settings are localhost / root / blank password.

FEATURES INCLUDED
- Customer registration and login with password hashing
- Role-protected Admin dashboard
- Existing six products seeded with prices and stock
- Product create/edit/archive
- Customer list
- Product search and customer storefront
- Session-based shopping cart
- Checkout with stock validation and database transaction
- Orders and order status/payment status management
- Inventory adjustment and stock movement history
- Basic sales and best-selling product report
- Responsive CSS layout

IMPORTANT NOTES
- Product images use external image URLs. Replace them with your own product image URLs in Admin > Product Management if desired.
- Bank transfer and e-wallet are recorded as pending; no payment gateway is integrated.
- This is a functional academic starter/MVP. Before public deployment, add CSRF protection, password reset, stronger account controls, HTTPS, payment gateway integration, and production security review.
