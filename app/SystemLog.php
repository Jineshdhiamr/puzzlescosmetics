<?php

namespace App;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class SystemLog extends Model
{
    use HasFactory;

    protected $fillable = [
        'log_date', 'log_time', 'user_name', 'action_type', 'module_name', 'record_id', 'description'
    ];

    public static function logAction($action_type, $module_name, $record_id, $description)
    {
        $user_name = \Auth::check() ? \Auth::user()->name : 'System';
        
        self::create([
            'log_date' => date('Y-m-d'),
            'log_time' => date('H:i:s'),
            'user_name' => $user_name,
            'action_type' => $action_type,
            'module_name' => $module_name,
            'record_id' => $record_id,
            'description' => $description
        ]);
    }
}
