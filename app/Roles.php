<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class Roles extends Model
{
    use Auditable;
    protected $fillable =[
        "name", "description", "guard_name", "is_active"
    ];
}
