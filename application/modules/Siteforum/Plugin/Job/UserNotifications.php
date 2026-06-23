<?php


class Siteforum_Plugin_Job_UserNotifications extends Core_Plugin_Job_Abstract {

    protected function _execute() {
        // Get job and params
        $job = $this->getJob();
        set_time_limit(0);
         // Process

        if (!($post = $this->getParam('post'))) {
            $this->_setState('failed', 'No post provided.');
            $this->_setWasIdle();
            return;
        }

        try {
            $topic = Engine_Api::_()->getItem('forum_topic', $topic_id);
            $siteforum = $topic->getParent();
            $userTable = Engine_Api::_()->getItemTable('user');
            $notifyApi = Engine_Api::_()->getDbtable('notifications', 'activity');
            $viewer = Engine_Api::_()->user()->getViewer();
            $topicOwner = $topic->getOwner();

            // Notifications
            $notifyUserIds = $topicWatchesTable->select()
                    ->from($topicWatchesTable->info('name'), 'user_id')
                    ->where('resource_id = ?', $siteforum->getIdentity())
                    ->where('topic_id = ?', $topic->getIdentity())
                    ->where('watch = ?', 1)
                    ->query()
                    ->fetchAll(Zend_Db::FETCH_COLUMN)
            ;

            foreach ($userTable->find($notifyUserIds) as $notifyUser) {
                // Don't notify self
                if ($notifyUser->isSelf($viewer)) {
                    continue;
                }
                if ($notifyUser->isSelf($topicOwner)) {
                    $type = 'siteforum_topic_response';
                } else {
                    $type = 'siteforum_topic_reply';
                }
                $notifyApi->addNotification($notifyUser, $viewer, $topic, $type, array(
                    'message' => $this->view->BBCode($post->body), // @todo make sure this works
                    //'url' => $this->getRequest()->getServer('HTTP_REFERER'),
                    'postGuid' => $post->getGuid(),
                ));
            }
           
            $this->_setIsComplete(true);
        } catch (Exception $e) {
            $this->_setState('failed', 'Exception: ' . $e->getMessage());
        }
    }
}
?>
