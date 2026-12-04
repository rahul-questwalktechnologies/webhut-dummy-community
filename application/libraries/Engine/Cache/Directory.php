<?php

class Engine_Cache_Directory
{
    /**
     * Resolve CACHE_DIR from the server environment, then the root .env file.
     * Use an absolute path with forward slashes, or leave it empty for the default.
     */
    public static function resolve($default = null)
    {
        $directory = getenv('CACHE_DIR');

        if ($directory === false) {
            $environmentFile = APPLICATION_PATH . '/.env';
            if (is_file($environmentFile)) {
                $environment = parse_ini_file($environmentFile, false, INI_SCANNER_RAW);
                if ($environment === false) {
                    throw new RuntimeException('Unable to parse the root .env file.');
                }
                $directory = isset($environment['CACHE_DIR']) ? $environment['CACHE_DIR'] : '';
            }
        }

        if (is_string($directory) && trim($directory) !== '') {
            return trim($directory);
        }

        return $default !== null ? $default : APPLICATION_PATH . '/temporary/cache';
    }
}
