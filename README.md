# 🚀 3-Tier Architecture Deployment on AWS using Terraform

## 📌 Project Overview

This project demonstrates a **production-style 3-tier architecture** on AWS using **Terraform**. It enables users to submit data via a web form, which is processed by a backend server and stored in a secure database.

---

## 🧱 Architecture

```
Browser
   ↓
Web Tier (Nginx - Public EC2)
   ↓
Application Tier (Apache + PHP - Private EC2)
   ↓
Database Tier (Amazon RDS - MySQL)
```

---

## 📂 Project Structure

```
project-root/
│
├── main.tf
├── variables.tf
├── terraform.tfvars
├── provider.tf
│
├── modules/
│   ├── vpc/
│   ├── ec2/
│   ├── rds/
│   └── security/
│
├── web/
│   ├── index.html
│   └── submit.php
│
├── app/
│   └── submit.php
│
└── README.md
```

---

# 🌐 Web Tier Code (Nginx)

## 📄 `index.html`

```
<!DOCTYPE html>
<html>
<head>
  <title>Registration Form</title>
</head>
<body>

<h2>Registration Form</h2>

<form action="/submit.php" method="POST">
  Name: <input type="text" name="name" required><br><br>
  Email: <input type="email" name="email" required><br><br>
  <input type="submit" value="Submit">
</form>

</body>
</html>
```

---

## 📄 `submit.php` (Web Server Proxy)

```
<?php
$name = $_POST['name'] ?? '';
$email = $_POST['email'] ?? '';

if (empty($name) || empty($email)) {
    die("Name or Email is empty");
}

$url = "http://<APP_PRIVATE_IP>/submit.php";

$data = http_build_query([
    'name' => $name,
    'email' => $email
]);

$options = [
    'http' => [
        'method'  => 'POST',
        'header'  => "Content-type: application/x-www-form-urlencoded",
        'content' => $data
    ]
];

$context = stream_context_create($options);
$result = file_get_contents($url, false, $context);

echo $result;
?>
```

---

# 🧠 Application Tier Code (Apache + PHP)

## 📄 `submit.php` (App Server)

```
<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);

$conn = new mysqli("<RDS-ENDPOINT>", "admin", "StrongPassword123", "studentdb");

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$name = $_POST['name'] ?? '';
$email = $_POST['email'] ?? '';

if (empty($name) || empty($email)) {
    die("Name or Email is empty");
}

$sql = "INSERT INTO users (name, email) VALUES ('$name', '$email')";

if ($conn->query($sql) === TRUE) {
    echo "Data inserted successfully!";
} else {
    echo "Insert Error: " . $conn->error;
}

$conn->close();
?>
```

---

# 🗄️ Database Setup

Run inside MySQL:

```
CREATE DATABASE studentdb;

USE studentdb;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50),
  email VARCHAR(50)
);
```

---

# ⚙️ Terraform Commands

```
terraform init
terraform plan
terraform apply
```

---

# 🌍 Access Application

```
http://<WEB_PUBLIC_IP>
```

---

# 🔄 Application Workflow

1. User submits form from browser
2. Request goes to Web EC2
3. Web forwards request to App EC2 (private IP)
4. App processes request using PHP
5. Data stored in RDS
6. Response returned to browser

---

# 🔐 Security Features

* App & DB in private subnets
* No public DB access
* Security groups restrict traffic
* SSH via key pair

---

# ⚠️ Challenges Faced

* AMI not found issue
* Subnet CIDR conflicts
* RDS multi-AZ requirement
* Private IP access issue
* PHP MySQL extension missing

---

# 🔮 Future Improvements

* Add Load Balancer (ALB)
* Implement Auto Scaling
* Use AWS Secrets Manager
* Add CI/CD pipeline
* Remote Terraform backend (S3 + DynamoDB)

---

# 👨‍💻 Author

**Vansh Deshmukh**

---

# ⭐ If you like this project

Give it a ⭐ on GitHub!
