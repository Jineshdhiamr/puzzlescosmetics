<?php

namespace App\Traits;

use App\SystemLog;

trait Auditable
{
    public static function bootAuditable()
    {
        static::created(function ($model) {
            $description = 'Created ' . class_basename($model) . ' record with ID ' . $model->getKey();
            SystemLog::logAction('CREATE', class_basename($model), $model->getKey(), $description);
        });

        static::updated(function ($model) {
            $description = 'Updated ' . class_basename($model) . ' record with ID ' . $model->getKey();
            SystemLog::logAction('UPDATE', class_basename($model), $model->getKey(), $description);
        });

        static::deleted(function ($model) {
            $description = 'Deleted ' . class_basename($model) . ' record with ID ' . $model->getKey();
            SystemLog::logAction('DELETE', class_basename($model), $model->getKey(), $description);
        });
    }
}
