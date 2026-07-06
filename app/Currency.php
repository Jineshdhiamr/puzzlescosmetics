<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class Currency extends Model
{
    use Auditable;
    protected $fillable = ["name", "code", "exchange_rate"];
}
