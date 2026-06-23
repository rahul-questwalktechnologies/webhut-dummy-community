<?php return array (
  'package' => 
  array (
    'type' => 'module',
    'name' => 'sitepageurl',
    'version' => '6.5.0',
    'path' => 'application/modules/Sitepageurl',
    'title' => 'Directory / Pages - Short Page URL Extension',
    'description' => 'Directory / Pages - Short Page URL Extension',
      'author' => '<a href="http://www.socialapps.tech" style="text-decoration:underline;" target="_blank">SocialApps.tech</a>',
      'thumb' => 'application/modules/Sitepageurl/externals/images/thumb.png',
     'actions' => array(
            'install',
            'upgrade',
            'refresh',
            'enable',
            'disable',
        ),
        'callback' => array(
            'path' => 'application/modules/Sitepageurl/settings/install.php',
            'class' => 'Sitepageurl_Installer'
        ),
        'directories' => array(
            'application/modules/Sitepageurl'
        ),
        'files' => array(
            'application/languages/en/sitepageurl.csv'
        )
    )
); ?>
