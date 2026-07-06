<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class Department extends Model
{
    use Auditable;
    protected $fillable =[
        "name", "is_active"
    ];
}
