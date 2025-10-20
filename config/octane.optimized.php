<?php

return [
    'server' => env('OCTANE_SERVER', 'frankenphp'),
    'host' => env('OCTANE_HOST', '0.0.0.0'),
    'port' => env('OCTANE_PORT', 8000),
    'https' => env('OCTANE_HTTPS', false),
    'workers' => env('OCTANE_WORKERS', 1),
    'max_requests' => env('OCTANE_MAX_REQUESTS', 500),
    'watch' => [
        'app',
        'bootstrap',
        'config',
        'database',
        'resources/**/*.php',
        'routes',
        '.env',
    ],
    'warm' => [
        'app',
        'bootstrap',
        'config',
        'database',
        'resources/**/*.php',
        'routes',
    ],
    'gzip' => env('OCTANE_GZIP', true),
    'http2' => env('OCTANE_HTTP2', true),

    // FrankenPHP-specific configuration (default)
    'frankenphp' => [
        'worker' => env('OCTANE_FRANKENPHP_WORKER', 'app/Http/Kernel.php'),
        'max_requests' => env('OCTANE_MAX_REQUESTS', 500),
        'memory' => env('OCTANE_MEMORY', 128),
        'timeout' => env('OCTANE_TIMEOUT', 30),
    ],

    // Swoole-specific configuration (optional)
    'swoole' => [
        'options' => [
            'log_file' => storage_path('logs/swoole.log'),
            'log_level' => env('OCTANE_LOG_LEVEL', 0),
            'package_max_length' => 10 * 1024 * 1024,
            'buffer_output_size' => 10 * 1024 * 1024,
            'socket_buffer_size' => 128 * 1024 * 1024,
            'max_request' => env('OCTANE_MAX_REQUESTS', 500),
            'enable_coroutine' => true,
            'max_coroutine' => 100000,
            'hook_flags' => defined('SWOOLE_HOOK_ALL') ? SWOOLE_HOOK_ALL : 0,
            'worker_num' => env('OCTANE_WORKERS', 1),
            'reactor_num' => env('OCTANE_REACTOR_NUM', 2),
            'task_worker_num' => env('OCTANE_TASK_WORKERS', 1),
            'task_max_request' => env('OCTANE_TASK_MAX_REQUESTS', 500),
            'pid_file' => storage_path('logs/swoole.pid'),
            'daemonize' => env('OCTANE_DAEMONIZE', false),
            'heartbeat_check_interval' => 60,
            'heartbeat_idle_time' => 600,
        ],
    ],
];
