<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class CustomerGroup extends Model
{
    use Auditable;
    protected $fillable =[

        "name", "percentage", "is_active"
    ];
}
