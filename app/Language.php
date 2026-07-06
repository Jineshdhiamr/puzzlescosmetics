<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class Language extends Model
{
    use Auditable;
    protected $fillable =[
        "code"
    ];
}
