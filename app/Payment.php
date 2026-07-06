<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class Payment extends Model
{
    use Auditable;
    protected $fillable =[
        "purchase_id", "user_id", "sale_id", "cash_register_id", "account_id", "payment_reference", "amount", "used_points", "change", "paying_method", "payment_note"
    ];
    public function account()
    {
        return $this->belongsTo('App\Account');
    }
}
