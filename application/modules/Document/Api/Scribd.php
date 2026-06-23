<?php

/* $Id: scribd.php 1 2010-02-02 09:36:11Z SocialEngineAddOns $ */
/* Unofficial Scribd PHP Class library : THIS FILE HAS BEEN DOWNLOADED FROM THE SCRIBD.COM */

class Scribd {

    public $api_key;
    public $secret;
    private $url;
    public $session_key;
    public $my_user_id;
    private $error;

    public function __construct($api_key, $secret) {
        $this->api_key = $api_key;
        $this->secret = $secret;
        $this->url = "http://api.scribd.com/api?api_key=" . $api_key;
    }

    /**
     * Login as a user
     * @param string $username : username of user to log in
     * @param string $password : password of user to log in
     * @return array containing session_key, name, username, and user_id of the user;
     */
    public function login($username, $password) {
        $method = "user.login";
        $params['username'] = $username;
        $params['password'] = $password;

        $result = $this->postRequest($method, $params);
        $this->session_key = $result['session_key'];
        return $result;
    }

    /**
     * Sign up a new user
     * @param string $username : username of user to create
     * @param string $password : password of user to create
     * @param string $email : email address of user
     * @param string $name : name of user
     * @return array containing session_key, name, username, and user_id of the user;
     */
    public function signup($username, $password, $email, $name = null) {
        $method = "user.signup";
        $params['username'] = $username;
        $params['password'] = $password;
        $params['name'] = $name;
        $params['email'] = $email;

        $result = $this->postRequest($method, $params);
        return $result;
    }

    private function postRequest($method, $params) {
        $params['method'] = $method;
        $params['session_key'] = $this->session_key;
        $params['my_user_id'] = $this->my_user_id;

        $post_params = array();
        foreach ($params as $key => &$val) {
            if (!empty($val)) {
                if (is_array($val))
                    $val = implode(',', $val);
                if ($key != 'file' && substr($val, 0, 1) == "@") {
                    $val = chr(32) . $val;
                }
                $post_params[$key] = $val;
            }
        }

        $secret = $this->secret;
        $post_params['api_sig'] = $this->generate_sig($params, $secret);
        $request_url = $this->url;
        $ch = curl_init();
        curl_setopt($ch, CURLOPT_URL, $request_url);
        curl_setopt($ch, CURLOPT_RETURNTRANSFER, 1);
        curl_setopt($ch, CURLOPT_POST, 1);
        curl_setopt($ch, CURLOPT_POSTFIELDS, $post_params);
        $xml = curl_exec($ch);
        $result = simplexml_load_string($xml);
        curl_close($ch);

        if ($result['stat'] == 'fail') {

            //This is ineffecient.
            $error_array = (array) $result;
            $error_array = (array) $error_array;
            $error_array = (array) $error_array['error'];
            $error_array = $error_array['@attributes'];
            $this->error = $error_array['code'];

            throw new Exception($error_array['message'], $error_array['code']);

            return 0;
        }
        if ($result['stat'] == "ok") {

            //This is shifty. Works currently though.
            $result = $this->convert_simplexml_to_array($result);
            if (urlencode(@(string) $result) == "%0A%0A" && $this->error == 0) {
                $result = "1";
                return $result;
            } else {
                return $result;
            }
        }
    }

    public static function generate_sig($params_array, $secret) {
        $str = '';

        ksort($params_array);
        // Note: make sure that the signature parameter is not already included in
        //       $params_array.
        foreach ($params_array as $k => $v) {
            $str .= $k . $v;
        }
        $str = $secret . $str;

        return md5($str);
    }

    public static function convert_simplexml_to_array($sxml) {
        $arr = array();
        if ($sxml) {
            foreach ($sxml as $k => $v) {
                if (array_key_exists($k, $arr) && $arr[$k]) {
                    $arr[$k . " " . (engine_count($arr) + 1)] = self::convert_simplexml_to_array($v);
                } else {
                    $arr[$k] = self::convert_simplexml_to_array($v);
                }
            }
        }
        if (sizeof($arr) > 0) {
            return $arr;
        } else {
            return (string) $sxml;
        }
    }

    /**
     * This method returns a link you can use to download a static version of a document.
     * @return 
     */
    public function getDownloadUrl($doc_id, $doc_type = "pdf") {
        $method = "docs.getDownloadUrl";
        $params['doc_id'] = $doc_id;
        $params['doc_type'] = $doc_type;

        $result = $this->postRequest($method, $params);
        return $result;
    }

    /**
     * Get a list of the current users files
     * @return array containing doc_id, title, description, access_key, and conversion_status for all documents
     */
    public function getList() {
        $method = "docs.getList";
        $params = array();
        $result = $this->postRequest($method, $params);
        return $result['resultset'];
    }

}
