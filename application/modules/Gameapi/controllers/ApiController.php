<?php
use Zend\Mail;
class Gameapi_ApiController extends Core_Controller_Action_Standard
{

  // action for prizewon
  public function stockinfoAction()
  {
    $stock_infos = Engine_Api::_()->getDbTable('stockinfos','gameapi')->getStockInfos();
    if(!empty($stock_infos)){
      $stock_info_array = $stock_infos->toArray();
      echo json_encode($stock_info_array);
      die;
    }
    else{
      echo "No Record found !";die;
    }
  }

  public function machinetextureAction()
  {
    $game_id = $this->getRequest()->getParam('game_id');
    
    $machine_texture = Engine_Api::_()->getDbTable('machinetextures','gameapi')->getMachineTexture($game_id);
    
    if(!empty($machine_texture)){
      $machine_texture_array = $machine_texture->toArray();
      echo json_encode($machine_texture_array);
      die;
    }
    else{
      echo "No Record found !";die;
    }
  }


  //action for getremoteconfig
  public function getRemoteConfigAction()
  {
    $admin_infos = Engine_Api::_()->getDbTable('admininfos','gameapi')->getadminInfos();
    if(!empty($admin_infos)){
      $admin_info_array = $admin_infos->toArray();
      echo json_encode($admin_info_array);
      die;
    }
    else{
      echo "No Record found !";die;
    }
  }

  //action for updateremoteconfig
  public function updateRemoteConfigAction()
  {
    $request = Zend_Controller_Front::getInstance()->getRequest();
    $jsonData = $request->getRawBody();
    if(!empty($jsonData)){
      $data = Zend_Json::decode($jsonData, Zend_Json::TYPE_ARRAY);
      $db = Engine_Db_Table::getDefaultAdapter();
    }
    if (!empty($data)){
        $admin_Id = $data['adminId'];
        $basicInfo = $data['basicInfo'];
        $starting_keys = $basicInfo['starting_keys'];
        $starting_tokens = $basicInfo['starting_tokens'];
        $req_prize = $basicInfo['req_prize'];
        $keysBonus = $basicInfo['bonus_keys'];
        $tokensBonus = $basicInfo['bonus_tokens'];
        $payoutRange = $basicInfo['payout_range'];
        $dragDropRange = $basicInfo['dragdrop_range'];
        $isRating = $basicInfo['is_rating'];
        $adjustID = $basicInfo['adjust_id'];

        $kola_stock = $basicInfo['kola_stock'];
        $kola_piece = $basicInfo['req_kola_piece'];
        $kola_keys = $basicInfo['req_kola_keys'];
        $kola_tokens = $basicInfo['req_kola_tokens'];
        $kola_isMaintenance = $basicInfo['kola_isMaintenance'];

        $dino_stock = $basicInfo['dino_stock'];
        $dino_piece = $basicInfo['req_dino_piece'];
        $dino_keys = $basicInfo['req_dino_keys'];
        $dino_tokens = $basicInfo['req_dino_tokens'];
        $dino_isMaintenance = $basicInfo['dino_isMaintenance'];

        $mysteryBox_stock = $basicInfo['mysteryBox_stock'];
        $mysteryBox_keys = $basicInfo['req_mysteryBox_keys'];
        $mysteryBox_tokens = $basicInfo['req_mysteryBox_tokens'];
        $mysteryBox_isMaintenance = $basicInfo['mysteryBox_isMaintenance'];

        $dummyPrize1_stock = $basicInfo['dummyPrize1_stock'];
        $dummyPrize1_piece = $basicInfo['req_dummyPrize1_piece'];
        $dummyPrize1_keys = $basicInfo['req_dummyPrize1_keys'];
        $dummyPrize1_tokens = $basicInfo['req_dummyPrize1_tokens'];
        $dummyPrize1_isMaintenance = $basicInfo['dummyPrize1_isMaintenance'];

        $dummyPrize2_stock = $basicInfo['dummyPrize2_stock'];
        $dummyPrize2_piece = $basicInfo['req_dummyPrize2_piece'];
        $dummyPrize2_keys = $basicInfo['req_dummyPrize2_keys'];
        $dummyPrize2_tokens = $basicInfo['req_dummyPrize2_tokens'];
        $dummyPrize2_isMaintenance = $basicInfo['dummyPrize2_isMaintenance'];

        $dummyPrize3_stock = $basicInfo['dummyPrize3_stock'];
        $dummyPrize3_piece = $basicInfo['req_dummyPrize3_piece'];
        $dummyPrize3_keys = $basicInfo['req_dummyPrize3_keys'];
        $dummyPrize3_tokens = $basicInfo['req_dummyPrize3_tokens'];
        $dummyPrize3_isMaintenance = $basicInfo['dummyPrize3_isMaintenance'];

        if($adjustID == 0){
          $dinoAdjust = 0;
          $kolaAdjust = 0;
          $mysteryBoxAdjust = 0;
          $dummyPrize1Adjust = 0;
          $dummyPrize2Adjust = 0;
          $dummyPrize3Adjust = 0;
        }
        else if($adjustID == 1){
          $dinoAdjust = 1;
          $kolaAdjust = 0;
          $mysteryBoxAdjust = 0;
          $dummyPrize1Adjust = 0;
          $dummyPrize2Adjust = 0;
          $dummyPrize3Adjust = 0;
        }
        else if($adjustID == 2){
          $dinoAdjust = 0;
          $kolaAdjust = 1;
          $mysteryBoxAdjust = 0;
          $dummyPrize1Adjust = 0;
          $dummyPrize2Adjust = 0;
          $dummyPrize3Adjust = 0;
        }
        else if($adjustID == 3){
          $dinoAdjust = 0;
          $kolaAdjust = 0;
          $mysteryBoxAdjust = 1;
          $dummyPrize1Adjust = 0;
          $dummyPrize2Adjust = 0;
          $dummyPrize3Adjust = 0;
        }
        else if($adjustID == 4){
          $dinoAdjust = 0;
          $kolaAdjust = 0;
          $mysteryBoxAdjust = 0;
          $dummyPrize1Adjust = 1;
          $dummyPrize2Adjust = 0;
          $dummyPrize3Adjust = 0;
        }
        else if($adjustID == 5){
          $dinoAdjust = 0;
          $kolaAdjust = 0;
          $mysteryBoxAdjust = 0;
          $dummyPrize1Adjust = 0;
          $dummyPrize2Adjust = 1;
          $dummyPrize3Adjust = 0;
        }
        else if($adjustID == 6){
          $dinoAdjust = 0;
          $kolaAdjust = 0;
          $mysteryBoxAdjust = 0;
          $dummyPrize1Adjust = 0;
          $dummyPrize2Adjust = 0;
          $dummyPrize3Adjust = 1;
        }

        $sql = "UPDATE `engine4_gameapi_admininfos` SET `starting_keys` = " . $starting_keys . ", `starting_tokens` = " . $starting_tokens . ", `min_prize_req` = " . $req_prize . ", `bonus_keys` = " . $keysBonus . ", `bonus_tokens` = " . $tokensBonus . ", `payout_range` = '" . $payoutRange . "', `dragdrop_range` = '" . $dragDropRange . "', `isRating` = '" . $isRating . "' WHERE `admin_id` = " . $admin_Id;


        $db->query($sql);
        $db->commit();


        for($i = 1; $i <= 6; $i++){
          if ($i == 1){
            $sql = "UPDATE `engine4_gameapi_stockinfos` 
            SET `stock_count` = " . $dino_stock . " ,`required_piece_count` = " . $dino_piece . ", `key_toplay` = " . $dino_keys . ", `token_toplay` = " . $dino_tokens . ", `isMaintenance` = " . $dino_isMaintenance . "
            ,`prize_adjust` = " . $dinoAdjust . " WHERE `prize_id` = " . $i;
            $db->query($sql);
            $db->commit();
          }

          if ($i == 2){
            $sql = "UPDATE `engine4_gameapi_stockinfos`
            SET `stock_count` = " . $kola_stock . " ,`required_piece_count` = " . $kola_piece . ", `key_toplay` = " . $kola_keys . ", `token_toplay` = " . $kola_tokens . ", `isMaintenance` = " . $kola_isMaintenance . "
            ,`prize_adjust` = " . $kolaAdjust . " WHERE `prize_id` = " . $i;
            $db->query($sql);
            $db->commit();              
          }

          if ($i == 3){
            $sql = "UPDATE `engine4_gameapi_stockinfos`
            SET `stock_count` = " . $mysteryBox_stock . " , `key_toplay` = " . $mysteryBox_keys . ", `token_toplay` = " . $mysteryBox_tokens . ", `isMaintenance` = " . $mysteryBox_isMaintenance . "
            ,`prize_adjust` = " . $mysteryBoxAdjust . " WHERE `prize_id` = " . $i;
            $db->query($sql);
            $db->commit();          
          }

          if ($i == 4){
            $sql = "UPDATE `engine4_gameapi_stockinfos` 
            SET `stock_count` = " . $dummyPrize1_stock . " , `key_toplay` = " . $dummyPrize1_keys . ", `token_toplay` = " . $dummyPrize1_tokens . ", `isMaintenance` = " . $dummyPrize1_isMaintenance . "
            ,`prize_adjust` = " . $dummyPrize1Adjust . " WHERE `prize_id` = " . $i;
            $db->query($sql);
            $db->commit();          
          }

          if ($i == 5){
            $sql = "UPDATE `engine4_gameapi_stockinfos` 
            SET `stock_count` = " . $dummyPrize2_stock . " , `key_toplay` = " . $dummyPrize2_keys . ", `token_toplay` = " . $dummyPrize2_tokens . ", isMaintenance = " . $dummyPrize2_isMaintenance . "
            ,`prize_adjust` = " . $dummyPrize2Adjust . " WHERE `prize_id` = " . $i;
            $db->query($sql);
            $db->commit();          
          }

          if ($i == 6){
            $sql = "UPDATE `engine4_gameapi_stockinfos` 
            SET `stock_count` = " . $dummyPrize3_stock . " , `key_toplay` = " . $dummyPrize3_keys . ", `token_toplay` = " . $dummyPrize3_tokens . ", `prize_name` = '" . $dummyPrize3_name . "', `prize_description` = '" . $dummyPrize3_description . "', `isMaintenance` = " . $dummyPrize3_isMaintenance . "
            ,`prize_adjust` = " . $dummyPrize3Adjust . " WHERE `prize_id` = " . $i;
            $db->query($sql);
            $db->commit();          
          }
        }  
      echo "Data updated successfully";die;
    } else {
      echo "No data found to update.";die;
    }    
  }

  //action for PlayerData functionality
  public function getPlayerDataAction(){
    $user_id = $this->getRequest()->getParam('user_id');
    $player_data = Engine_Api::_()->getDbTable('usergameinfos','gameapi')->getPlayerData($user_id);
    if(!empty($player_data)){
      $player_data_array = $player_data->toArray();
      echo json_encode($player_data_array);
      die;
    }
    else{
      echo "No Record found !";die;
    }
  }

  //action for Prize and piece functionality
  public function getPrizeAndPieceCountAction(){
    $user_id = $this->getRequest()->getParam('user_id');
    $in_game_id = Engine_Api::_()->getDbTable('usergameinfos','gameapi')->getGameIdByUserId($user_id);
    $prize_info = Engine_Api::_()->getDbTable('prizeinfos','gameapi')->getPrizeInfos($in_game_id);
    if(!empty($prize_info)){
      $prize_info_array = $prize_info->toArray();
      echo json_encode($prize_info_array);
      die;
    }
    else{
      echo "No Record found !";die;
    }
  }

  //action for Prize and piece functionality
  public function updatePrizeAndPieceAction()
  {
    $request = Zend_Controller_Front::getInstance()->getRequest();
    $jsonData = $request->getRawBody();
    if(!empty($jsonData)){
      $data = Zend_Json::decode($jsonData, Zend_Json::TYPE_ARRAY);
      $db = Engine_Db_Table::getDefaultAdapter();
    }

    if (!empty($data)){
        $in_game_Id = $data['ingameId'];
        $basicInfo = $data['basicInfo'];
        $player_Name = $basicInfo['player_Name'];
        $prize_id = $basicInfo['prize_id'];
        $prize_count = $basicInfo['prize_count'];
        $stock_left = $basicInfo['stock_left'];
        $piece_count = $basicInfo['piece_count'];
        $isAdmin = $basicInfo['isAdmin'];
        $user_freeship = $basicInfo['user_freeship'];


        $tableprizeinfo = Engine_Api::_()->getDbTable('prizeinfos', 'gameapi');
        $where = array(
            'in_game_id = ?' => $in_game_Id,
            'prize_id = ?' => $prize_id
        );
        $tableprizeinfo->update(array('prize_count' => $prize_count, 'piece_count' => $piece_count), $where);

        $tablestockinfo = Engine_Api::_()->getDbTable('stockinfos', 'gameapi');
        $tablestockinfo->update(array('stock_count' => $stock_left ), array('prize_id = ?' => $prize_id));
        $tableusergameinfo = Engine_Api::_()->getDbTable('usergameinfos', 'gameapi');
        $tableusergameinfo->update(array('user_freeship' => $user_freeship ), array('user_name = ?' => $player_Name));
      echo "Data updated successfully!!";die;
    } else {
      echo "No data found to update.";die;
    }    
  }      

  //action for Prize review Functionality
  public function getPrizeReviewsAction()
  {
    $prize_reviews = Engine_Api::_()->getDbTable('playerreviews','gameapi')->getPrizeReview();
    if(!empty($prize_reviews)){
      $prize_reviews_array = $prize_reviews->toArray();
      echo json_encode($prize_reviews_array);
      die;
    }
    else{
      echo "No Record found !";die;
    }
  }

  //action for Prize review Functionality
  public function updateReviewsAction()
  {     $basePath = $this->getRequest()->getBasePath();
      // Check if it's a POST request
      if ($this->getRequest()->isPost()) {
          // Check if 'media' and 'json' fields are present in the POST request
          if ($this->getRequest()->isPost('media') && $this->getRequest()->isPost('json')) {
              $jsonData = $this->getRequest()->getPost('json');
              $jsonPayload = json_decode($jsonData, true);

              // Access JSON data
              $reviewId = $jsonPayload['basicInfo']['review_id'];
              $prizeId = $jsonPayload['basicInfo']['prize_id'];
              $playerName = $jsonPayload['basicInfo']['player_name'];
              $rating = $jsonPayload['basicInfo']['rating'];
              $comment = $jsonPayload['basicInfo']['comment'];

              // Handle the uploaded media
              $uploadDirectory = APPLICATION_PATH . DIRECTORY_SEPARATOR . "application". DIRECTORY_SEPARATOR ."modules". DIRECTORY_SEPARATOR ."Gameapi". DIRECTORY_SEPARATOR ."externals". DIRECTORY_SEPARATOR ."images". DIRECTORY_SEPARATOR;
              // Initialize the file transfer adapter
              $fileTransfer = new Zend_File_Transfer_Adapter_Http();

              // Set destination directory
              $fileTransfer->setDestination($uploadDirectory);
              // Get the uploaded file information
              $fileData = $fileTransfer->getFileInfo();
              $originalFileName = $fileData['media']['name'];
              $fileExtension = pathinfo($originalFileName, PATHINFO_EXTENSION);
              $uploadedFile = $uploadDirectory . $originalFileName;
              $path = $_SERVER['HTTP_HOST'] .$basePath. "/application/modules/Gameapi/externals/images/" . $originalFileName;
              //echo '<pre>';print_r($path);die;
              //echo '<pre>';print_r($path);die;

              // Determine media type and construct SQL query accordingly
              $mediaType = "";
              switch ($fileExtension) {
                  case 'jpg':
                  case 'jpeg':
                  case 'png':
                  case 'gif':
                      $mediaType = "image_uploaded";
                      break;
                  case 'mp4':
                  case 'mov':
                  case 'avi':
                      $mediaType = "video_uploaded";
                      break;
                  default:
                      die("Unsupported media format");
              }

              // Create and execute SQL query
              $sql = "INSERT INTO `engine4_gameapi_playerreviews` (prize_id, player_name, $mediaType, rating, comment) VALUES ($prizeId, '$playerName', '$path', $rating, '$comment')";
              try {
                  $db = Engine_Db_Table::getDefaultAdapter();
                  $db->query($sql);
                  $db->commit();
                  // Move uploaded file to the server
                  $fileTransfer->receive();
                  $uploadedFileName = $fileTransfer->getFileName('media');
                  move_uploaded_file($uploadedFileName, $uploadedFile);
                  echo "Review posted with media successfully";die;
              } catch (Exception $e) {
                  echo "Error posting review: " . $e->getMessage();die;
              }
          } else {
              echo 'media field or JSON data not found in the request.';die;
          }
      } else {
          echo 'Invalid request method.';die;
      }
  }

    //action for Prize review Functionality
  public function deleteUserCommentAction()
  {
    $request = Zend_Controller_Front::getInstance()->getRequest();
    $jsonData = $request->getRawBody();
    if(!empty($jsonData)){
      $data = Zend_Json::decode($jsonData, Zend_Json::TYPE_ARRAY);
      $db = Engine_Db_Table::getDefaultAdapter();
    }
    //echo '<pre>';print_r($data);die;
    if (!empty($data)){
        $review_id = $data['review_id'];
        $sql = "DELETE FROM `engine4_gameapi_playerreviews` WHERE `review_id` = " . $review_id;
        $db->query($sql);
        $db->commit();

      echo "Comment deleted successfully!!";die;
    } else {
      echo "No Comment found to delete.";die;
    }    
  }

    //action for Prize review Functionality
  public function editUserCommentRatingAction()
  {
    $request = Zend_Controller_Front::getInstance()->getRequest();
    $jsonData = $request->getRawBody();
    if(!empty($jsonData)){
      $data = Zend_Json::decode($jsonData, Zend_Json::TYPE_ARRAY);
      $db = Engine_Db_Table::getDefaultAdapter();
    }
    if (!empty($data)){

        $review_id = $data['review_id'];
        $rating = $data['rating'];
        $comment = $data['comment'];
        
        $tableplayerreviews = Engine_Api::_()->getDbTable('playerreviews', 'gameapi');
        $tableplayerreviews->update(array('comment' => $comment , 'rating' => $rating  ), array('review_id = ?' => $review_id));
      echo  "Comment edited successfully!!";die;
    } else {
      echo "No Comment found to update.";die;
    }    
  }

  //action for Prize review Functionality
  public function replyUserCommentAction(){

    $request = $this->getRequest();
    $jsonData = $request->getContent();
    $db = Engine_Db_Table::getDefaultAdapter();

    // Decode JSON data into a PHP array
    $data = json_decode($jsonData, true);

    $review_id = $data['review_id'];
    $comment = $data['comment'];
    $name = $data['name'];

    $sql = "UPDATE `engine4_gameapi_playerreviews` SET `admin_reply` = '$comment', `admin_name` = '$name' WHERE review_id = ?";
    // Assuming $db is your database adapter instance
    $db->query($sql, $review_id);


    try {
        $sql1 = "SELECT player_name FROM `engine4_gameapi_playerreviews` WHERE review_id = ?";
        $playerName = $db->fetchOne($sql1, $review_id);

        if ($playerName) {
            $sql2 = "SELECT user_mail FROM `engine4_gameapi_usergameinfos` WHERE user_name = ?";
            $userMail = $db->fetchOne($sql2, $playerName);


            if ($userMail) {
                $mail = new Mail\Message();
                $mail->setBodyText("Admin's reply: $comment");
                $mail->setFrom('subodh.arora@echoit.in', 'Admin');
                $mail->addTo($userMail);
                $mail->setSubject("Admin's reply");

                $transport = new Mail\Transport\Sendmail();
                $transport->send($mail);

                echo "Mail sent successfully";die;
            } else {
                echo "User's email not found";die;
            }
        } else {
            echo "Player name not found";die;
        }
    } catch (\Exception $e) {
        echo "Error: " . $e->getMessage();die;
    }

  }

  //action for Machine Availabilty Functionality
  public function updateMachineAvailableAction()
  {
    $request = Zend_Controller_Front::getInstance()->getRequest();
    $jsonData = $request->getRawBody();
    if(!empty($jsonData)){
      $data = Zend_Json::decode($jsonData, Zend_Json::TYPE_ARRAY);
      $db = Engine_Db_Table::getDefaultAdapter();
    }
    //echo '<pre>';print_r($data);die;
    if (!empty($data)){
        $prize_Id = $data['prize_id'];
        $is_available = $data['isAvailable'];
        
        $tablestockinfo = Engine_Api::_()->getDbTable('stockinfos', 'gameapi');
        $tablestockinfo->update(array('isAvailable' => $is_available ), array('prize_id = ?' => $prize_Id));
      echo "Machine updated successfully!!";die;
    } else {
      echo "No Machine found to update.";die;
    }    
  }

  public function dummyPrizeActivateSceneAction(){

    $db = Engine_Db_Table::getDefaultAdapter();
    $basePath = $this->getRequest()->getBasePath();
    //echo $_SERVER['HTTP_HOST'] . $basePath ;die;
    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        // Check if the 'image' field is present in the POST request
        if (isset($_FILES['image1']) && isset($_POST['json'])) {

            // Access the JSON data
            $jsonPayload = json_decode($_POST['json'], true);

            $dummyPrizeId = $jsonPayload['dummy_prize_id'];
            $dummyPrizeName = $jsonPayload['setName'];
            $dummyPrizeDescription = $jsonPayload['setDescription'];
            $dummyPrizeAtive = $jsonPayload['setActive'];
            $frontName = $jsonPayload['setFront'];
            $sideName = $jsonPayload['setSide'];

            if ($dummyPrizeId == 1) {
                // Handle the uploaded image
                $basePath = $this->getRequest()->getBasePath();
                //$uploadDirectory = $basePath . "/application/modules/Gameapi/externals/images/DummyPrize1/";
                $uploadDirectory = APPLICATION_PATH . DIRECTORY_SEPARATOR . "application". DIRECTORY_SEPARATOR ."modules". DIRECTORY_SEPARATOR ."Gameapi". DIRECTORY_SEPARATOR ."externals". DIRECTORY_SEPARATOR ."images". DIRECTORY_SEPARATOR ."DummyPrize1". DIRECTORY_SEPARATOR;
                // Check if the directory exists
                if (is_dir($uploadDirectory)) {
                    // Open the directory
                    if ($dirHandle = opendir($uploadDirectory)) {
                        // Loop through the directory
                        while (($file = readdir($dirHandle)) !== false) {
                            // Ignore special directories
                            if ($file != "." && $file != "..") {
                                // Delete files
                                unlink($uploadDirectory . $file);
                            }
                        }
                        // Close the directory handle
                        closedir($dirHandle);

                        // Output success message
                        //echo "Folder emptied successfully.";
                        $uploadDirectory1 = APPLICATION_PATH . DIRECTORY_SEPARATOR . "application". DIRECTORY_SEPARATOR ."modules". DIRECTORY_SEPARATOR ."Gameapi". DIRECTORY_SEPARATOR ."externals". DIRECTORY_SEPARATOR ."images". DIRECTORY_SEPARATOR ."DummyPrize1". DIRECTORY_SEPARATOR . $frontName;

                        if (isset($_FILES['image2'])) {
                            $uploadDirectory2 = APPLICATION_PATH . DIRECTORY_SEPARATOR . "application". DIRECTORY_SEPARATOR ."modules". DIRECTORY_SEPARATOR ."Gameapi". DIRECTORY_SEPARATOR ."externals". DIRECTORY_SEPARATOR ."images". DIRECTORY_SEPARATOR ."DummyPrize1". DIRECTORY_SEPARATOR . $sideName;
                        }
                    } else {
                        // Output error message if unable to open directory
                        echo "Unable to open directory.";
                    }
                } else {
                    // Output error message if directory doesn't exist
                    //echo "Directory does not exist.";
                }
            } else if ($dummyPrizeId == 2) {
                // Handle the uploaded image
                $uploadDirectory = APPLICATION_PATH . DIRECTORY_SEPARATOR . "application". DIRECTORY_SEPARATOR ."modules". DIRECTORY_SEPARATOR ."Gameapi". DIRECTORY_SEPARATOR ."externals". DIRECTORY_SEPARATOR ."images". DIRECTORY_SEPARATOR ."DummyPrize2". DIRECTORY_SEPARATOR;

                // Check if the directory exists
                if (is_dir($uploadDirectory)) {
                    // Open the directory
                    if ($dirHandle = opendir($uploadDirectory)) {
                        // Loop through the directory
                        while (($file = readdir($dirHandle)) !== false) {
                            // Ignore special directories
                            if ($file != "." && $file != "..") {
                                // Delete files
                                unlink($uploadDirectory . $file);
                            }
                        }
                        // Close the directory handle
                        closedir($dirHandle);

                        // Output success message
                        //echo "Folder emptied successfully.";
                        $uploadDirectory1 = APPLICATION_PATH . DIRECTORY_SEPARATOR . "application". DIRECTORY_SEPARATOR ."modules". DIRECTORY_SEPARATOR ."Gameapi". DIRECTORY_SEPARATOR ."externals". DIRECTORY_SEPARATOR ."images". DIRECTORY_SEPARATOR ."DummyPrize2". DIRECTORY_SEPARATOR . $frontName;
                        if (isset($_FILES['image2'])) {
                            $uploadDirectory2 = APPLICATION_PATH . DIRECTORY_SEPARATOR . "application". DIRECTORY_SEPARATOR ."modules". DIRECTORY_SEPARATOR ."Gameapi". DIRECTORY_SEPARATOR ."externals". DIRECTORY_SEPARATOR ."images". DIRECTORY_SEPARATOR ."DummyPrize2". DIRECTORY_SEPARATOR . $sideName;
                        }
                    } else {
                        // Output error message if unable to open directory
                        echo "Unable to open directory.";
                    }
                } else {
                    // Output error message if directory doesn't exist
                    echo "Directory does not exist.";
                }
            } else if ($dummyPrizeId == 3) {
                // Handle the uploaded image
                $uploadDirectory = APPLICATION_PATH . DIRECTORY_SEPARATOR . "application". DIRECTORY_SEPARATOR ."modules". DIRECTORY_SEPARATOR ."Gameapi". DIRECTORY_SEPARATOR ."externals". DIRECTORY_SEPARATOR ."images". DIRECTORY_SEPARATOR ."DummyPrize3". DIRECTORY_SEPARATOR;

                // Check if the directory exists
                if (is_dir($uploadDirectory)) {
                    // Open the directory
                    if ($dirHandle = opendir($uploadDirectory)) {
                        // Loop through the directory
                        while (($file = readdir($dirHandle)) !== false) {
                            // Ignore special directories
                            if ($file != "." && $file != "..") {
                                // Delete files
                                unlink($uploadDirectory . $file);
                            }
                        }
                        // Close the directory handle
                        closedir($dirHandle);

                        // Output success message
                        //echo "Folder emptied successfully.";
                        $uploadDirectory1 = APPLICATION_PATH . DIRECTORY_SEPARATOR . "application". DIRECTORY_SEPARATOR ."modules". DIRECTORY_SEPARATOR ."Gameapi". DIRECTORY_SEPARATOR ."externals". DIRECTORY_SEPARATOR ."images". DIRECTORY_SEPARATOR ."DummyPrize3". DIRECTORY_SEPARATOR . $frontName;

                        if (isset($_FILES['image2'])) {
                            $uploadDirectory2 = APPLICATION_PATH . DIRECTORY_SEPARATOR . "application". DIRECTORY_SEPARATOR ."modules". DIRECTORY_SEPARATOR ."Gameapi". DIRECTORY_SEPARATOR ."externals". DIRECTORY_SEPARATOR ."images". DIRECTORY_SEPARATOR ."DummyPrize3". DIRECTORY_SEPARATOR . $sideName;
                        }
                    } else {
                        // Output error message if unable to open directory
                        echo "Unable to open directory.";
                    }
                } else {
                    // Output error message if directory doesn't exist
                    echo "Directory does not exist.";
                }
            }

            // Append the original file extension to the new file name
            $originalFileName1 = basename($_FILES['image1']['name']);
            $fileExtension1 = pathinfo($originalFileName1, PATHINFO_EXTENSION);
            $uploadedFile1 = $uploadDirectory1 . "." . $fileExtension1;

            if (isset($_FILES['image2'])) {
                $originalFileName2 = basename($_FILES['image2']['name']);
                $fileExtension2 = pathinfo($originalFileName2, PATHINFO_EXTENSION);
                $uploadedFile2 = $uploadDirectory2 . "." . $fileExtension2;
            }

            if ($dummyPrizeId == 1) {
                // Handle the uploaded image
                $path1 = $_SERVER['HTTP_HOST'] . $basePath . "/application/modules/Gameapi/externals/images/DummyPrize1/" . $frontName . "." . $fileExtension1;

                if (isset($_FILES['image2'])) {
                    $path2 = $_SERVER['HTTP_HOST'] . $basePath . "/application/modules/Gameapi/externals/images/DummyPrize1/" . $sideName . "." . $fileExtension2;
                } else {
                    $path2 = "";
                }


                $sql = "INSERT INTO `engine4_gameapi_stockinfos` (prize_id, prize_name, prize_description, isActive, prize_image, side_image) VALUES (4, '$dummyPrizeName', '$dummyPrizeDescription', $dummyPrizeAtive, '$path1', '$path2')";

                $sql1 = "INSERT INTO `engine4_gameapi_managemysteryboxs` (prizeId, prize_tag) VALUES (4, 'DummyPrize1')";
            } else if ($dummyPrizeId == 2) {
                // Handle the uploaded image
                $path1 = $_SERVER['HTTP_HOST'] .$basePath. "/application/modules/Gameapi/externals/images/DummyPrize2/" . $frontName . "." . $fileExtension1;

                if (isset($_FILES['image2'])) {
                    $path2 = $_SERVER['HTTP_HOST'] .$basePath. "/application/modules/Gameapi/externals/images/DummyPrize2/" . $sideName . "." . $fileExtension2;
                } else {
                    $path2 = "";
                }

                $sql = "INSERT INTO `engine4_gameapi_stockinfos` (prize_id, prize_name, prize_description, isActive, prize_image, side_image) VALUES (5, '$dummyPrizeName', '$dummyPrizeDescription', $dummyPrizeAtive, '$path1', '$path2')";

                $sql1 = "INSERT INTO `engine4_gameapi_managemysteryboxs` (prizeId, prize_tag) VALUES (5, 'DummyPrize2')";
            } else if ($dummyPrizeId == 3) {
                // Handle the uploaded image
                $path1 = $_SERVER['HTTP_HOST'] .$basePath. "/application/modules/Gameapi/externals/images/DummyPrize3/" . $frontName . "." . $fileExtension1;

                if (isset($_FILES['image2'])) {
                    $path2 = $_SERVER['HTTP_HOST'] . $basePath . "/application/modules/Gameapi/externals/images/DummyPrize3/" . $sideName . "." . $fileExtension2;
                } else {
                    $path2 = "";
                }

                $sql = "INSERT INTO `engine4_gameapi_stockinfos` (prize_id, prize_name, prize_description, isActive, prize_image, side_image) VALUES (6, '$dummyPrizeName', '$dummyPrizeDescription', $dummyPrizeAtive, '$path1', '$path2')";

                $sql1 = "INSERT INTO `engine4_gameapi_managemysteryboxs` (prizeId, prize_tag) VALUES (6, 'DummyPrize3')";
            }

            if ($db->query($sql) && $db->query($sql1)) {
                if (move_uploaded_file($_FILES['image1']['tmp_name'], $uploadedFile1)) {
                    if (isset($_FILES['image2'])) {
                        if (move_uploaded_file($_FILES['image2']['tmp_name'], $uploadedFile2)) {
                            echo "image successfully uploaded";die;
                        } else {
                            echo "image not uploaded";die;
                        }
                    } else {
                        echo "No side image found";die;
                    }
                    echo "Scene Activated successfully";die;
                }
            } else {
                echo "Error Activating Scene: " . $db->getErrorMsg();die;
            }
        } else {
            echo 'Image field or JSON data not found in the request.';die;
        }
    } else {
        echo 'Invalid request method.';die;
    }
  }


  public function dummyPrizeDeactivateSceneAction()
  {
    $request = Zend_Controller_Front::getInstance()->getRequest();
    $jsonData = $request->getRawBody();
    if(!empty($jsonData)){
      $data = Zend_Json::decode($jsonData, Zend_Json::TYPE_ARRAY);
      $db = Engine_Db_Table::getDefaultAdapter();
    }
    //echo '<pre>';print_r($data);die;
    if (!empty($data)){
      $dummyPrizeId = $data['dummy_prize_id'];
      $data = json_decode($jsonData, true);

      if($dummyPrizeId == 1){
                  
          $sql = "DELETE FROM `engine4_gameapi_stockinfos` WHERE prize_id = 4";
          $sql1 = "DELETE FROM `engine4_gameapi_managemysteryboxs` WHERE prizeId = 4";
      }
      else if($dummyPrizeId == 2){

          $sql = "DELETE FROM `engine4_gameapi_stockinfos` WHERE prize_id = 5";
          $sql1 = "DELETE FROM `engine4_gameapi_managemysteryboxs` WHERE prizeId = 5";
      }
      else if($dummyPrizeId == 3){
                  
          $sql = "DELETE FROM `engine4_gameapi_stockinfos` WHERE prize_id = 6";
          $sql1 = "DELETE FROM `engine4_gameapi_managemysteryboxs` WHERE prizeId = 6";
      }
      if ($db->query($sql) && $db->query($sql1)) {
          echo "Scene Deactivated Successfully";die;
      } else {
          echo "Error Activating Scene: " . $db->getErrorMsg();die;
      }  
    }
  } 


  //action for Key Token Data Functionality
  public function updateKeyTokenAction()
  {
    $request = Zend_Controller_Front::getInstance()->getRequest();
    $jsonData = $request->getRawBody();
    if(!empty($jsonData)){
      $data = Zend_Json::decode($jsonData, Zend_Json::TYPE_ARRAY);
      $db = Engine_Db_Table::getDefaultAdapter();
    }
    // echo '<pre/>';print_r($data);die;
    if (!empty($data)){
    $player_Id = $data['playerId'];
    $basicInfo = $data['basicInfo'];
    $player_Name = $basicInfo['player_Name'];
    $available_Tokens = $basicInfo['available_Tokens'];
    $available_Keys = $basicInfo['available_Keys'];
    $date = $basicInfo['last_login'];
    $isAdmin = $basicInfo['isAdmin'];

    try {
        $tableusergameinfo = Engine_Api::_()->getDbTable('usergameinfos', 'gameapi');
        $result = $tableusergameinfo->update(
            array(
                'available_keys' => $available_Keys,
                'available_tokens' => $available_Tokens,
                'last_playedOn' => new Zend_Db_Expr('NOW()'),
                'last_login' => $date
            ),
            array('user_id = ?' => $player_Id)
        );
        
        if ($result) {
            echo "Keys/Tokens updated successfully!!!";die;
        } else {
            echo "No rows updated.";die;
        }
      } catch (Exception $e) {
          echo "Error: " . $e->getMessage();die;
      }
  } else {
      echo "Data is empty.";die;
  }
  
  }


  //action for Machine Maintenance update Functionality
  public function updateMachineMaintenanceAction()
  {
    $request = Zend_Controller_Front::getInstance()->getRequest();
    $jsonData = $request->getRawBody();
    if(!empty($jsonData)){
      $data = Zend_Json::decode($jsonData, Zend_Json::TYPE_ARRAY);
      $db = Engine_Db_Table::getDefaultAdapter();
    }
    if (!empty($data)){
        $prize_Id = $data['prize_id'];
        $is_maintenance = $data['isMaintenance'];
        
        $tablestockinfo = Engine_Api::_()->getDbTable('stockinfos', 'gameapi');
        $tablestockinfo->update(array('isMaintenance' => $is_maintenance ), array('prize_id = ?' => $prize_Id));
      echo  "Record updated successfully!!";die;
    } else {
      echo "No Record found to update.";die;
    }    
  }

  //action for Prize Adjustment update Functionality
  public function updatePrizeAdjustmentAction()
  {
    $request = Zend_Controller_Front::getInstance()->getRequest();
    $jsonData = $request->getRawBody();
    if(!empty($jsonData)){
      $data = Zend_Json::decode($jsonData, Zend_Json::TYPE_ARRAY);
      $db = Engine_Db_Table::getDefaultAdapter();
    }
    if (!empty($data)){

        $adjust_Id = $data['adjustId'];
        
        $tablestockinfo = Engine_Api::_()->getDbTable('stockinfos', 'gameapi');
        $tablestockinfo->update(array('prize_adjust' => 0 ), array('prize_id = ?' => $adjust_Id));
      echo  "Prize adjustment updated successfully!!";die;
    } else {
      echo "No Record found to update.";die;
    }    
  }



  //action for Prize Mystery Box Functionality
  public function getMysteryBoxAction()
  {
    $mystery_box = Engine_Api::_()->getDbTable('managemysteryboxs','gameapi')->getMysterybox();
    if(!empty($mystery_box)){
      $mystery_box_array = $mystery_box->toArray();
      echo json_encode($mystery_box_array);
      die;
    }
    else{
      echo "No Record found !";die;
    }
  }

 //action for Prize Mystery Box Functionality
  public function updateMysteryBoxAction()
  {
    $request = Zend_Controller_Front::getInstance()->getRequest();
    $jsonData = $request->getRawBody();
    if(!empty($jsonData)){
      $data = Zend_Json::decode($jsonData, Zend_Json::TYPE_ARRAY);
      $db = Engine_Db_Table::getDefaultAdapter();
    }
    //echo '<pre>';print_r($data);die;
    if (!empty($data)){
        $emptyBox = $data["prizeCountEmptyBox"];
        $dino = $data["prizeCountDino"];
        $kola = $data["prizeCountKola"];
        $dummyPrize1 = $data["prizeCountDummyPrize1"];
        $dummyPrize2 = $data["prizeCountDummyPrize2"];
        $dummyPrize3 = $data["prizeCountDummyPrize3"];

        for($i = 1; $i <= 6; $i++){
          if ($i == 1){
            $sql = "UPDATE `engine4_gameapi_managemysteryboxs` SET prizeCount = " . $dino . " WHERE prizeId = " . $i;
            $db->query($sql);
            $db->commit();
          }

          if ($i == 2){
            $sql = "UPDATE `engine4_gameapi_managemysteryboxs` SET prizeCount = " . $kola . " WHERE prizeId = " . $i;
            $db->query($sql);
            $db->commit();              
          }

          if ($i == 3){
            $sql = "UPDATE `engine4_gameapi_managemysteryboxs` SET prizeCount = " . $emptyBox . " WHERE prizeId = " . $i;
            $db->query($sql);
            $db->commit();          
          }

          if ($i == 4){
            $sql = "UPDATE `engine4_gameapi_managemysteryboxs` SET prizeCount = " . $dummyPrize1 . " WHERE prizeId = " . $i;
            $db->query($sql);
            $db->commit();          
          }

          if ($i == 5){
            $sql = "UPDATE `engine4_gameapi_managemysteryboxs` SET prizeCount = " . $dummyPrize2 . " WHERE prizeId = " . $i;
            $db->query($sql);
            $db->commit();          
          }

          if ($i == 6){
           $sql = "UPDATE `engine4_gameapi_managemysteryboxs` SET prizeCount = " . $dummyPrize3 . " WHERE prizeId = " . $i;
            $db->query($sql);
            $db->commit();          
          }
        }

      echo "Data updated successfully!!";die;
    } else {
      echo "No data found to update.";die;
    }    
  }


 //action for Contfroller and keybord keys Functionality
  public function getControllerUserKeysAction(){

    $user_id = $this->getRequest()->getParam('user_id'); 
    $db = Engine_Db_Table::getDefaultAdapter();

    if(!empty($user_id)){
      $countSql = $db->select()->from('engine4_gameapi_manageuserkeys', array('count' => new Zend_Db_Expr('COUNT(*)')))
                                ->where('user_id = ?', $user_id);
      $count = $db->fetchOne($countSql);

      if ($count > 0) {

          $select = $db->select()->from('engine4_gameapi_manageuserkeys')
                                  ->where('user_id = ?', $user_id);
          $data = $db->fetchRow($select);
                                //echo '<pre>';print_r($data);die;
          echo Zend_Json::encode($data);die;
      } else {

          $selectDefault = $db->select()->from('engine4_gameapi_managedefaultkeys', array('default_con_lift', 'default_con_place', 'default_con_adjust', 'default_kb_lift', 'default_kb_place', 'default_kb_adjust'));
          $defaultValues = $db->fetchRow($selectDefault);

          $insertData = array(
              'user_id' => $user_id,
              'user_con_lift' => $defaultValues['default_con_lift'],
              'user_con_place' => $defaultValues['default_con_place'],
              'user_con_adjust' => $defaultValues['default_con_adjust'],
              'user_kb_lift' => $defaultValues['default_kb_lift'],
              'user_kb_place' => $defaultValues['default_kb_place'],
              'user_kb_adjust' => $defaultValues['default_kb_adjust']
          );
          $db->insert('engine4_gameapi_manageuserkeys', $insertData);

          $selectInserted = $db->select()->from('engine4_gameapi_manageuserkeys')
                                        ->where('user_id = ?', $user_id);
          $insertedData = $db->fetchRow($selectInserted);
          echo Zend_Json::encode($insertedData);die;
      }
    }
    else{
      echo "No Record found !";die;
    }  
  }


 //action for Contfroller and keybord keys Functionality
  public function updateControllerUserKeysAction()
  {
    $request = Zend_Controller_Front::getInstance()->getRequest();
    $jsonData = $request->getRawBody();
    if(!empty($jsonData)){
      $data = Zend_Json::decode($jsonData, Zend_Json::TYPE_ARRAY);
      $db = Engine_Db_Table::getDefaultAdapter();
    }

    if (!empty($data)){
        $user_Id = $data['userId'];
    
        $keysInfo = $data['keysInfo'];
        $user_con_lift = $keysInfo['user_con_lift'];
        $user_con_place = $keysInfo['user_con_place'];
        $user_con_adjust = $keysInfo['user_con_adjust'];
        
        $user_kb_lift = $keysInfo['user_kb_lift'];
        $user_kb_place = $keysInfo['user_kb_place'];
        $user_kb_adjust = $keysInfo['user_kb_adjust'];


        $tableusergameinfo = Engine_Api::_()->getDbTable('manageuserkeys', 'gameapi');
        $tableusergameinfo->update(array('user_con_lift' => $user_con_lift , 'user_con_place' => $user_con_place , 'user_con_adjust' => $user_con_adjust, 'user_kb_lift' => $user_kb_lift , 'user_kb_place' => $user_kb_place , 'user_kb_adjust' => $user_kb_adjust ), array('user_id = ?' => $user_Id));
      echo "User Keys Updated successfully!!";;die;
    } else {
      echo "No data found to update.";die;
    }    
  }

  public function deleteDisabledUserAction()
  {
      $request = Zend_Controller_Front::getInstance()->getRequest();
      $jsonData = $request->getRawBody();
      if(!empty($jsonData)){
        $data = Zend_Json::decode($jsonData, Zend_Json::TYPE_ARRAY);
        $db = Engine_Db_Table::getDefaultAdapter();
      }
       if (!empty($data)){

        $game_id = $data['game_id'];
        $machine_id = $data['machine_id'];
        $db = Engine_Db_Table::getDefaultAdapter();
        $sql = "DELETE FROM `engine4_gameapi_activeusers` WHERE `status` = 0 And `game_id` = $game_id And `machine_id` = $machine_id";

        if ($db->query($sql)) {
          $db->commit();
          echo "Record deleted successfully";die;
        } else {
          echo "Error updating record: " . $db->getErrorMsg();die;
        }
      }else{
      echo "No data found to delete.";die;
    }    
  }


  public function addActiveUserAction()
  {
    $request = Zend_Controller_Front::getInstance()->getRequest();
    $jsonData = $request->getRawBody();
    if(!empty($jsonData)){
      $data = Zend_Json::decode($jsonData, Zend_Json::TYPE_ARRAY);
      $db = Engine_Db_Table::getDefaultAdapter();
    }
    //echo '<pre>';print_r($data);die;
    if (!empty($data)){
        $game_id = $data['game_id'];
        $machine_id = $data['machine_id'];
        $user_id = $data['user_id'];
        $photon_id = $data['photon_id'];
        $user_name = $data['user_name'];
        $creation_date = new Zend_Db_Expr('NOW()');
        
         $sql1 = "INSERT INTO `engine4_gameapi_activeusers` (user_id, game_id, machine_id,user_name, photon_id, status, creation_date ) VALUES ($user_id,$game_id,$machine_id,'$user_name',$photon_id,1,$creation_date)";
      if ($db->query($sql1)) {
        $db->commit();
        echo "Record added successfully";die;
      } else {
        echo "Error updating record: " . $db->getErrorMsg();die;
      }
    }else{
      echo "No data found to insert.";die;
    }   
  }

  public function deleteUserRowAction()
  {
    $request = Zend_Controller_Front::getInstance()->getRequest();
    $jsonData = $request->getRawBody();
    if(!empty($jsonData)){
      $data = Zend_Json::decode($jsonData, Zend_Json::TYPE_ARRAY);
      $db = Engine_Db_Table::getDefaultAdapter();
    }
    //echo '<pre>';print_r($data);die;
    if (!empty($data)){
        $user_id = $data['user_id'];
        $game_id = $data['game_id'];
        $machine_id = $data['machine_id'];
        $sql = "DELETE FROM `engine4_gameapi_activeusers` WHERE `user_id` = $user_id And `game_id` = $game_id And `machine_id` = $machine_id; ";
        $db->query($sql);
        if ($db->query($sql)) {
        $db->commit();
        echo "Record deleted successfully";die;
      } else {
        echo "Error updating record: " . $db->getErrorMsg();die;
      }    
    } else {
      echo "No User found to delete.";die;
    }    
  }

  public function updateUserStatusAction()
  {
    $request = Zend_Controller_Front::getInstance()->getRequest();
    $jsonData = $request->getRawBody();
    if(!empty($jsonData)){
      $data = Zend_Json::decode($jsonData, Zend_Json::TYPE_ARRAY);
      $db = Engine_Db_Table::getDefaultAdapter();
    }
    if (!empty($data)){
        $user_id = $data['user_id'];
        $status = $data['user_status'];
        $game_id = $data['game_id'];
        $machine_id = $data['machine_id'];

        $modify_date = new Zend_Db_Expr('NOW()');

        if((isset($user_id) && !empty($user_id)) && (isset($status) && !empty($status)) && (isset($game_id) && !empty($game_id)) && (isset($machine_id) && !empty($machine_id))){
              echo 'first query';die;
            $tableactiveuserinfo = Engine_Api::_()->getDbTable('activeusers', 'gameapi');
            $tableactiveuserinfo->update(array('status' => $status , 'modify_date'=> $modify_date), array('user_id = ?' => $user_id , 'game_id =?' => $game_id , 'machine_id = ?' => $machine_id));

        }elseif((isset($game_id) && !empty($game_id)) && (isset($machine_id) && !empty($machine_id))){
              echo 'second query';die;
            $tableactiveuserinfo = Engine_Api::_()->getDbTable('activeusers', 'gameapi');
            $tableactiveuserinfo->update(array('status' => 0, 'modify_date'=> $modify_date) , array('game_id =?' => $game_id , 'machine_id = ?' => $machine_id));
        }

      echo  "User Status updated successfully!!";die;
    } else {
      echo "No data found to update.";die;
    }    
  }

  public function getActiveUserAction(){
    $game_id = $this->getRequest()->getParam('game_id');
    $machine_id = $this->getRequest()->getParam('machine_id');
    $user_data = Engine_Api::_()->getDbTable('activeusers','gameapi')->getActiveUser($game_id , $machine_id);
    if(!empty($user_data)){
      $user_data_array = $user_data->toArray();
      echo json_encode($user_data_array);
      die;
    }
    else{
      echo "No Record found !";die;
    }
  }


  public function addPlayingPlayerAction()
  {
    $request = Zend_Controller_Front::getInstance()->getRequest();
    $jsonData = $request->getRawBody();
    if(!empty($jsonData)){
      $data = Zend_Json::decode($jsonData, Zend_Json::TYPE_ARRAY);
      $db = Engine_Db_Table::getDefaultAdapter();
    }
    //echo '<pre>';print_r($data);die;
    if (!empty($data)){
        $game_id = $data['game_id'];
        $machine_id = $data['machine_id'];
        $user_id = $data['user_id'];

         $sql1 = "INSERT INTO `engine4_gameapi_playingusers` (user_id, game_id, machine_id) VALUES ($user_id,$game_id,$machine_id)";
      if ($db->query($sql1)) {
        $db->commit();
        echo "Player added successfully";die;
      } else {
        echo "Error updating record: " . $db->getErrorMsg();die;
      }
    }else{
      echo "No data found to insert.";die;
    }   
  }

  public function deletePlayingPlayerAction()
  {
    $request = Zend_Controller_Front::getInstance()->getRequest();
    $jsonData = $request->getRawBody();
    if(!empty($jsonData)){
      $data = Zend_Json::decode($jsonData, Zend_Json::TYPE_ARRAY);
      $db = Engine_Db_Table::getDefaultAdapter();
    }
    //echo '<pre>';print_r($data);die;
    if (!empty($data)){
        $user_id = $data['user_id'];
        $game_id = $data['game_id'];
        $machine_id = $data['machine_id'];
        $sql = "DELETE FROM `engine4_gameapi_playingusers` WHERE `user_id` = $user_id And `game_id` = $game_id And `machine_id` = $machine_id; ";
        $db->query($sql);
        if ($db->query($sql)) {
        $db->commit();
        echo "Player remove from queue successfully";die;
      } else {
        echo "Error updating record: " . $db->getErrorMsg();die;
      }    
    } else {
      echo "No User found to delete.";die;
    }    
  }

  //action for PlayerData functionality
  public function getPlayingPlayerAction(){
    $game_id = $this->getRequest()->getParam('game_id');
    $machine_id = $this->getRequest()->getParam('machine_id');

    $player_datas = Engine_Api::_()->getDbTable('playingusers','gameapi')->getPlayingPlayer($game_id , $machine_id);
    if(!empty($player_datas)){
      if (count($player_datas) == 1) {
    
        $player_data = $player_datas->current(); 
        $row = $player_data->toArray(); 
      } else {
        $row = $player_datas->toArray(); 
      }
      echo json_encode($row);
      die;
    }
    else{
      echo "No Record found !";die;
    }
  }

}
