    <div class="success-container">

        <h1>Community Setup Successful!</h1>
        <p>Your community is now up and running.</p>
        <p class="credentials">Login Credentials:</p>
        <p>Email: <?php echo !empty($this->userEmail)?$this->userEmail:'admin@echoit.in' ?> </p>
        <p>Password: @#$Admin1234</p>
        <p>Community URL: <br> <a href="<?php echo $this->adminUrl; ?>" target = "_parent"><?php echo $this->adminUrl;?></a></p> 
    </div>
    <style>
    .success-container {
        max-width: 600px;
        margin: 0 auto;
        background-color: #ffffff;
        border-radius: 8px;
        padding: 20px;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    }

    .success-container >  h1 {
        color: #3498db;
    }

    .success-container >  p {
        font-size: 16px;
        margin-bottom: 20px;
    }

    .success-container >  .credentials {
        font-weight: bold;
    }
    </style>