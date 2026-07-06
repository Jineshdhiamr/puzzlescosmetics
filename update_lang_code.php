<?php

function processDirectory($dir) {
    $files = scandir($dir);
    
    foreach ($files as $file) {
        if ($file === '.' || $file === '..') {
            continue;
        }
        
        $path = $dir . '/' . $file;
        
        if (is_dir($path)) {
            processDirectory($path);
        } elseif (is_file($path) && pathinfo($path, PATHINFO_EXTENSION) === 'php') {
            $originalContent = file_get_contents($path);
            $content = $originalContent;
            
            // Matches {{ trans('file.String') }} or {{ trans("file.String") }}
            $content = preg_replace('/\{\{\s*trans\(([\'"])file\.(\S.*?)[\'"]\)\s*\}\}/', '$2', $content);
            $content = preg_replace('/\{\{\s*__\(([\'"])file\.(\S.*?)[\'"]\)\s*\}\}/', '$2', $content);
            // Matches {!! trans(...) !!}
            $content = preg_replace('/\{\!\!\s*trans\(([\'"])file\.(\S.*?)[\'"]\)\s*\!\!\}/', '$2', $content);
            $content = preg_replace('/\{\!\!\s*__\(([\'"])file\.(\S.*?)[\'"]\)\s*\!\!\}/', '$2', $content);
            // Matches @lang('file.String')
            $content = preg_replace('/@lang\(([\'"])file\.(\S.*?)[\'"]\)/', '$2', $content);

            // Matches regular trans('file.String') inside php blocks, replacing with 'String'
            // We use lookaround or just keep the quotes but remove file.
            $content = preg_replace('/trans\(([\'"])file\.(\S.*?)[\'"]\)/', '$1$2$1', $content);
            $content = preg_replace('/__\(([\'"])file\.(\S.*?)[\'"]\)/', '$1$2$1', $content);
            
            // To handle cases without "file." prefix, e.g. trans('Dashboard')
            // This is harder as we might replace standard functions if we are not careful.
            // But Laravel's translations might just be trans('file.X').
            
            if ($originalContent !== $content) {
                file_put_contents($path, $content);
            }
        }
    }
}

// Start processing directories
processDirectory(__DIR__ . '/resources/views');
processDirectory(__DIR__ . '/app');
echo "Script completed.\n";

