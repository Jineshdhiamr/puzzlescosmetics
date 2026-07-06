<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class HrmSetting extends Model
{
    use Auditable;
    protected $fillable =[
        "checkin", "checkout"
    ];
}
