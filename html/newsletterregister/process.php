<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <style>
        .centered {
            position: fixed;
            top: 50%;
            left: 50%;
            /* bring your own prefixes */
            transform: translate(-50%, -50%);
        }

        body {
            background-color: #bebebe;
            color: #3d42d1;
        }

        h1 {
            text-align: center;
            font-size: 40pt;
        }

        p {
            text-align: center;
        }
    </style>

</head>

<body>
    <div class="centered">
        <h1>Besten Dank.</h1>
        <p>Einen schönen Tag wünscht Biondis Programmierschule.</p>
        <p><a href="https://www.biondi.ch">Zurück</a></p>
    </div>
</body>

</html>

<?php

if ($_SERVER["REQUEST_METHOD"] == "POST") {

  $email = test_input($_POST["email"]);

  $emailText .= "Newsletter_YES;";
  $emailText .= "$email;";

  // Uncomment to debug
  // echo "Resultat:<br><br>$emailText";

  // $receiver = "dasischnurentest@muell.io";
  $receiver = "ebiondi@gmail.com";
  $subject = "Newsletter";

  $headers = 'From: noreply@biondi.ch' . "\r\n" .
    'Reply-To: info@biondi.ch' . "\r\n" .
    'X-Mailer: PHP/' . phpversion();

  mail($receiver, $subject, $emailText, $headers);
}
else {
  echo "Send post data please.";
}

function test_input($data) {
  $data = trim($data);
  $data = stripslashes($data);
  $data = htmlspecialchars($data);
  return $data;
}

?>
