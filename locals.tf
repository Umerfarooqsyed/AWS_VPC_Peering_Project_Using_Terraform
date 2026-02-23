

locals {

  vote_app_data = <<-EOF
    #!/bin/bash
    apt-get update -y
    apt-get install -y apache2
    systemctl start apache2
    systemctl enable apache2
    echo "<h1>VOTING APP</h1>" > /var/www/html/index.html
    echo "<p>SERVER</p>" >> /var/www/html/index.html
  EOF


  result_app_data = <<-EOF
    #!/bin/bash
    apt-get update -y
    apt-get install -y apache2
    systemctl start apache2
    systemctl enable apache2
    echo "<h1>RESULT APP</h1>" > /var/www/html/index.html
    echo "<p>SERVER</p>" >> /var/www/html/index.html
  EOF
}