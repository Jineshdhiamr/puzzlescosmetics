<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class Coupon extends Model
{
    use Auditable;
    protected $fillable =[
        "code", "type", "amount", "minimum_amount", "user_id", "quantity", "used", "expired_date", "is_active"  
    ];
}
