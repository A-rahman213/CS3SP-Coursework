<?php
require_once __DIR__ . '/header.php';

session_start();

$title = 'Blogsite - Sign up';
$error = '';

require_once __DIR__ . '/db-conn.php';

// Creating an account
if($_SERVER['REQUEST_METHOD'] === 'POST'){
    $email = $_POST['email'] ?? '';
    $username = $_POST['username'] ?? '';
    $password = $_POST['password'] ?? '';

    $passwordCheck = preg_match('/^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[a-zA-Z0-9]+$/', $password);
    $emailCheck = preg_match('/^[A-Za-z0-9._%+-]+@(?:[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?\.)+[A-Za-z]{2,63}$/', $email);
    $usernameCheck = preg_match('/[A-Za-z-0-9]/', $username);

    if($passwordCheck){
        if($emailCheck){
          if($usernameCheck){
            $passwordHash = password_hash($password, PASSWORD_DEFAULT);

            $stmnt = $pdo->prepare("INSERT INTO users (email, userpassword, username) VALUES (?, ?, ?)");
            $stmnt->execute([$email, $passwordHash, $username]);
            $user = $stmnt->fetch();

            header('Location: login.php');
          } else{
            $error = "<p style='color: red;'>Error: username does not match requirements</p>";
          }
        } else{
          $error = "<p style='color: red;'>Error: not a valid email</p>";
        }
      } else{
        $error = "<p style='color: red;'>Error: password does not match requirements</p>";
      }
}


    
require_once __DIR__ . '/navbar.php';
?>

<div class="row">

  <div class="col"></div>
  <!--Form-->
  <div class="col-sm-6">
    <form method="post">
      <div class="bg-light">
        <div class="row mb-3">
          <label for=inputEmail class="col-sm-2 col-form-label">Email:</label>
          <div class="col-sm-10">
            <input type="email" class="form-control" name="email" id="inputEmail"/>
          </div>
        </div>
        <div class="row mb-3">
          <label for=inputUser class="col-sm-2 col-form-label">Username:</label>
          <div class="col-sm-10">
            <input class="form-control" name="username" id="inputUser"/>
          </div>
        </div>
        <div class="row mb-3">
          <label for=inputPassword class="col-sm-2 col-form-label">Password:</label>
          <div class="col-sm-10">
            <input type="password" class="form-control" name="password" id=inputPassword></input>
          </div>
        </div>
        <button type="submit" class="btn btn-primary">Submit</button>
        <?php print($error)?>
        <p><a href="login.php" class="link-primary">Have an account? Sign in</a><p>
      </div>
    </form>
  </div>
  <!--password guidance-->
  <div class="col">
    <div class="bg-light">
      <p>Username Requirements</p>
      <p>- Only Alphanumerical characters</p>
      <br>
      <p>Password requirements:</p>
      <p>- Must contain at least 8 characters</p>
      <p>- Must contain at least one number</p>
      <p>- Must contain at least one capitalised letter</p>
      <p>- Must contain no special characters</p>
    </div>
  </div>
</div>

