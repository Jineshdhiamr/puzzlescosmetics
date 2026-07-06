<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class Deposit extends Model
{
    use Auditable;
    protected $fillable =[
        "amount", "customer_id", "user_id", "note"
    ];
}
